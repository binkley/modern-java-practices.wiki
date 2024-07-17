#!/usr/bin/bash

# Better debugging output when using `bash -x <script>`
export PS4='+${BASH_SOURCE}:${LINENO}:${FUNCNAME[0]:+${FUNCNAME[0]}():} '

# Enable good runtime checks by Bash when executing the script
set -e
set -u
set -o pipefail

repo_dirs=( modern-java-practices modern-java-practices.wiki )

# TODO: To be really over the top, provide long-arg variants for the flags
function print_usage() {
    echo "Usage: $0 [-Schluv] [book|code]"
}

function exit_error_bad_usage() {
    message="$1"
    cat <<EOM >&2
$0: $message
$( print_usage )
Try '$0 -h' for help.
EOM
    exit 2
}

function print_help() {
    cat <<EOH
$(print_usage)
Show word counts for the build pipeline book and sample code.
A "word count" means non-whitespace sequences. See wc(1).

Options:
  -P   Show page counts from default PDF (only applies to the book repo)
  -S   Show totals for book and code in human format
  -c   Sort files by increasing word count (default: order by most recent)
       The -l flag is implied, and either 'book' or 'code' are required.
  -h   Show usage and help, and exit nicely
  -l   List word counts for each file (default: repo totals only)
       Either 'book' or 'code' are required.
  -u   Update local clones of the repos for book and code before processing
  -v   Include showing script progress (default: only show results)

The '-P', '-S', and '-u' flags are standalone.
Other flags (or no flags) requires either the 'book' or 'code' argument.

Assumptions: the GitHub repo directories are local to your current directory.
* book -- git@github.com:binkley/modern-java-practices.wiki.git
          is cloned to modern-java-practices.wiki
* code -- git@github.com:binkley/modern-java-practices.git
          is cloned to modern-java-practices
EOH
}

for repo_dir in "${repo_dirs[@]}"; do
    let errors=0 || true

    if [[ ! -d "$repo_dir/.git" ]]; then
        let ++errors
        echo "$0: Missing local repo clone: $repo_dir"
        continue
    fi

    # Wait to exit on error until checking all repos so that the exit code
    # tells you how many repos are missing, and you see each one.
    if (( errors > 0 )); then
        cat <<EOM >&2
Are you in the right directory (the parent of the repo clones)?
Have you cloned both repos (book and code)?
Run $0 -h and look at Assumptions.
I will bravely quit so you can set things up.
EOM
        exit $errors
    fi
done

only_total=true
pdf_page_count=false
sort_by_count=false
summary=false
update=false
verbose=false
while getopts :PSchluv opt ; do
    case $opt in
    P ) pdf_page_count=true ;;
    S ) summary=true ;;
    c )
        only_total=false
        sort_by_count=true
        ;;
    h ) print_help ; exit 0 ;;
    l ) only_total=false ;;
    u ) update=true ;;
    v ) verbose=true ;;
    * ) exit_error_bad_usage "Unknown flag: -$opt" ;;
    esac
done
shift $(( OPTIND - 1 ))

if $update; then
    flags='-q'
    $verbose && flags=''

    for repo_dir in "${repo_dirs[@]}"; do
        $verbose && echo "$0: Pulling remote changes: $repo_dir" >&2
        (cd "$repo_dir"; git pull $flags) >&2
    done

    exit
fi

if $summary; then
    let book_word_count=$("$0" book)
    let code_word_count=$("$0" code)

    # Default to comma for thousands separator.
    # The "printf" command respects language settings in the environment.
    # Sure, you could try Czech or India number formatting :)
    : ${LC_NUMERIC:=en_US.UTF-8}
    printf "all: %'.0f\n" $(( book_word_count + code_word_count ))
    printf "book: %'.0f\n" $book_word_count
    printf "code: %'.0f\n" $code_word_count

    exit
fi

if $pdf_page_count; then
    let errors=0 || true
    cd modern-java-practices.wiki
    for p in *.md ; do
        pdf_file="${p%.md}.pdf"
        $verbose && echo "Converting $p to $pdf_file:"
        pandoc "$p" -o "$pdf_file" --from=gfm --pdf-engine-opt=-interaction=nonstopmode --pdf-engine=xelatex || {
            let ++errors
            continue
        }
        echo -n "$p: "
        pdfinfo "$pdf_file" | sed -n 's/^Pages: *//p'
    done
    exit $errors
fi

# Special case flags were handled above, check for required "book|code"
case $# in
1 ) ;;
* ) exit_error_bad_usage "Provide one of -P, -S, -u, or 'book' or 'code'" ;;
esac

case $1 in
book ) repo_dirs=( modern-java-practices.wiki ) ;;
code ) repo_dirs=( modern-java-practices ) ;;
* ) exit_error_bad_usage "Provide either 'book' or 'code'" ;;
esac

function find_interesting_files_in() {
    repo_dir="$1"
    $verbose && echo "$0: $repo_dir: Exclude ignored files and images" >&2

    # Move to repo directory so git commands work
    pushd "$repo_dir" >/dev/null

    # Let Git do most of the work -- ignore files that git ignores
    git ls-files | while read f; do
        case $f in
        # Ignore images in git
        *.jpg | *.png | *.svg ) ;;
        # Ignore boilerplate in git
        gradlew* | gradle/wrapper/* | mvnw* | .mvn/wrapper/* | \
            config/checkstyle/sun_checks.xml | \
            config/checkstyle/google_checks.xml | \
            config/ide/eclipse-java-google-style.xml | \
            config/ide/intellij-java-google-style.xml ) ;;
        * ) echo "$repo_dir/$f" ;;
        esac
    done

    # Restore working directory
    popd >/dev/null
}

function sort_by_file_edit_date() {
    $verbose && echo "$0: Move recent file edits to bottom" >&2
    xargs ls -rt
}

function count_words() {
    $verbose && echo "$0: Count non-whitespace words" >&2
    xargs wc -w
}

function maybe_sort_by_increasing_count() {
    if $sort_by_count; then
        $verbose && echo "$0: Move larger word counts to bottom" >&2
        sort -n
    else
        cat
    fi
}

function maybe_only_show_total() {
    if $only_total; then
        $verbose && echo "$0: Show totals only" >&2
        sed -n 's/^ *\([1-9][0-9]*\) total/\1/p'
    else
        $verbose && echo "$0: Listing each file" >&2
        cat
    fi
}

for repo_dir in "${repo_dirs[@]}"; do
    find_interesting_files_in "$repo_dir" \
        | sort_by_file_edit_date \
        | count_words \
        | maybe_sort_by_increasing_count \
        | maybe_only_show_total
done

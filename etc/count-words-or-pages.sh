#!/usr/bin/env bash

# Better debugging output when using `bash -x <script>`
export PS4='+${BASH_SOURCE}:${LINENO}:${FUNCNAME[0]:+${FUNCNAME[0]}():} '

# Enable good runtime checks by Bash when executing the script
set -e
set -u
set -o pipefail

book_repo_dir=modern-java-practices.wiki
code_repo_dir=modern-java-practices

# TODO: To be really over the top, provide long-arg variants for the flags
function print_usage() {
    echo "Usage: $0 [-3Schluv] [book|code]"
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

function is_git_repo() {
    local repo_dir="${1-.}"
    [[ -d "$repo_dir/.git" ]]
}

function print_help() {
    cat <<EOH
$(print_usage)
Show word counts for the build pipeline book and sample code.
A "word count" means non-whitespace sequences. See wc(1).

Options:
  -3   Show word counts as 300 words/page rounded down.
       This changes file and summary counts into page counts.
       This is distinct from PDF page counts.
       This only makes sense combined wtih the "S" flag
  -P   Show page counts from default PDF.
       Uses default PDF conversion, and leaves PDF files behind to explore.
       Only applies to the book repo, and ignores the 3 option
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
* book -- git@github.com:binkley/$book_repo_dir.git
          ./$book_repo_dir ($( is_git_repo "$book_repo_dir" && echo 'local' || echo 'missing' ))
* code -- git@github.com:binkley/$code_repo_dir.git
          ./$book_repo_dir ($( is_git_repo "$code_repo_dir" && echo 'local' || echo 'missing' ))
EOH
}

for repo_dir in "$book_repo_dir" "$code_repo_dir"; do
    # Track errors while checking all repos
    let errors=0 || true

    if ! is_git_repo "$repo_dir"; then
        let ++errors
        echo "$0: Missing local repo clone: $repo_dir"
        continue
    fi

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
threehundred_words_per_page=false
update=false
verbose=false
while getopts :3PSchluv opt ; do
    case $opt in
    3 ) threehundred_words_per_page=true ;;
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

if $pdf_page_count && $threehundred_words_per_page; then
    exit_error_bad_usage "-3 and -P make no sense together"
fi

if $update; then
    flags='-q'
    $verbose && flags=''

    for repo_dir in "$book_repo_dir" "$code_repo_dir"; do
        $verbose && echo "$0: Pulling remote changes: $repo_dir" >&2
        (cd "$repo_dir"; git pull $flags) >&2
    done

    exit
fi

function pages_at_300_words_per() {
    local words="$1"
    local pages=$(( words / 300 )) # Rounding drops the last page
    if (( words > pages * 300 )); then
        let ++pages # Extra page for words from an incomplete page
    fi
    echo $pages
}

if $summary; then
    let book_count="$("$0" book)"
    let code_count="$("$0" code)"

    # TODO: Move calcs up to a higher function?
    if $threehundred_words_per_page; then
        measure=pages
        let book_count=$(pages_at_300_words_per $book_count)
        let code_count=$(pages_at_300_words_per $code_count)
    else
        measure=words
    fi

    # Default to comma for thousands separator.
    # The "printf" command respects language settings in the environment.
    # Sure, you could try Czech or India number formatting :)
    : ${LC_NUMERIC:=en_US.UTF-8}
    printf "all: %'.0f $measure\n" $(( book_count + code_count ))
    printf "book: %'.0f $measure\n" $book_count
    printf "code: %'.0f $measure\n" $code_count

    exit
fi

if $pdf_page_count; then
    let errors=0 || true

    cd "$book_repo_dir"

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
# TODO: Not all corner cases are covered. Caveat emptor
case $# in
1 ) ;;
* ) exit_error_bad_usage "Provide one of -P, -S, -u, or 'book' or 'code'" ;;
esac

case $1 in
book ) repo_dir=$book_repo_dir ;;
code ) repo_dir=$code_repo_dir ;;
* ) exit_error_bad_usage "Provide either 'book' or 'code'" ;;
esac

function find_interesting_files_in() {
    repo_dir="$1"
    $verbose && echo "$0: $repo_dir: Exclude ignored files and images" >&2

    # Move to repo directory so git commands work
    cd "$repo_dir" >/dev/null

    # Let Git do most of the work -- ignore files that git ignores
    git ls-files | while read f; do
        case $f in
        # Ignore any build artifacts
        build/* | target/* ) ;;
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
}

function sort_by_file_edit_date() {
    $verbose && echo "$0: Move recent file edits to bottom" >&2
    xargs ls -rt
}

function count_words() {
    $verbose && echo "$0: Count non-whitespace words" >&2
    xargs wc -w
}

function maybe_threehundred_words_per_page() {
    cat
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

find_interesting_files_in "$repo_dir" \
    | sort_by_file_edit_date \
    | count_words \
    | maybe_threehundred_words_per_page \
    | maybe_sort_by_increasing_count \
    | maybe_only_show_total

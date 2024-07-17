#!/usr/bin/bash

# Better debugging output when using `bash -x <script>`
export PS4='+${BASH_SOURCE}:${LINENO}:${FUNCNAME[0]:+${FUNCNAME[0]}():} '

# Enable good runtime checks by Bash when executing the script
set -e
set -u
set -o pipefail

repos=(modern-java-practices modern-java-practices.wiki)

function print_usage() {
    echo "Usage: $0 [-Schsuv] all|book|code"
}

function print_help() {
    cat <<EOH
$(print_usage)
Show word counts for the build pipeline book and sample code.
A "word count" means non-whitespace sequences. See wc(1).

Options:
  -P   Show page counts from default PDF (implies "book")
  -S   Show a total count summary
  -c   Sort files by increasing word count (default: order by most recent)
  -h   Show usage and help, and exit nicely
  -s   Show only total counts (default: list files and their word counts)
  -u   Update local clones of the repos for book and code before processing
  -v   Show progress (default: only show results)

Mandatory single argument (unless "help", "summary" or "update"):
  all    Show counts across the book and the code
  book   Show counts for only the book writing
  code   Show counts for only the sample code

Assumption: the GitHub repos are local to your current directory.
* book -- git@github.com:binkley/modern-java-practices.wiki.git
* code -- git@github.com:binkley/modern-java-practices.wiki
The "update" flag writes into the current directory assuming you have cloned.
EOH
}

# TODO: Fix to not use a list of repos
for repo in "${repos[@]}"; do
    let errors=0 || true

    if [[ ! -r "$repo/.git/config" ]]; then
        let ++errors
        cat <<EOM >&2
$0: Missing (one or more) local repo clones in $PWD:
  - ./$repo
Are you in the right directory? Have you cloned the source and the wiki?
Here are the repos to clone:
  - git@github.com:binkley/$repo.git (the example source)
  - git@github.com:binkley/$repo.wiki.git (the writing)
I will bravely quit so you can setup things.
EOM
        continue
    fi

    (( 0 < errors )) && exit $errors
done

pdf_page_count=false
sort_by_count=false
summary=false
total=false
update=false
verbose=false
while getopts :PSchsuv opt ; do
    case $opt in
    P ) pdf_page_count=true ;;
    S ) summary=true ;;
    c ) sort_by_count=true ;;
    h ) print_help ; exit 0 ;;
    s ) total=true ;;
    u ) update=true ;;
    v ) verbose=true ;;
    * ) print_usage >&2 ; exit 2 ;;
    esac
done
shift $(( OPTIND - 1 ))

if $sort_by_count && $total; then
    echo "$0: -c and -s options are not compatible" >&2
    exit 2
fi

if $update; then
    flags=''
    if $verbose; then
        echo "$0: Pull remote changes: $repo" >&2
    else
        flags='-q'
    fi

    for repo in "${repos[@]}"; do
        (cd $repo; git pull $flags) >&2
    done

    exit
fi

if $summary; then
    : ${LC_NUMERIC:=en_US.UTF-8}  # Default to comma for thousands separator
    for x in all book code; do
        printf "%s: %'.0f\n" "$x" "$("$0" -s $x)"
    done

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

case $# in
1 ) ;;  # Mandatory argument
* ) print_usage >&2 ; exit 2 ;;
esac

case $1 in
all ) ;;  # repos already lists book and code
book ) repos=(modern-java-practices.wiki) ;;
code ) repos=(modern-java-practices) ;;
* ) print_usage >&2; exit 2 ;;
esac

function filter_out_uninteresting_files() {
    $verbose && echo "$0: Exclude images and irrelevant files" >&2
    egrep -v '(/\.git/|\.pdf|\.jpg|\.png|\.svg|\.jar|MavenWrapper|gradlew|mvnw|google|sun_check|LICENSE\.md|_Sidebar.md|_Footer.md|\.gradle|build/|target/)' || true
}

function sort_by_file_edit_date() {
    $verbose && echo "$0: Move recent file edits to bottom" >&2
    xargs ls -rt
}

function count_non_whitespace_words() {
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

function show_total_only() {
    $verbose && echo "$0: Show totals only" >&2
    sed -n 's/^ *\([1-9][0-9]*\) total/\1/p'
}

function maybe_only_show_total() {
    if $total; then
        show_total_only
    else
        cat
    fi
}

find "${repos[@]}" -type f \
    | filter_out_uninteresting_files \
    | sort_by_file_edit_date \
    | count_non_whitespace_words \
    | maybe_sort_by_increasing_count \
    | maybe_only_show_total

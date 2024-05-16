## Reporting your build

Both Gradle and Maven plugins produce reports in multiple formats for you to
peruse and reuse.
If you are unsure where a report appears, try searching in the `build`
(Gradle) or `target` (Maven) directories.
An example with the command line after a full local build:

```bash
$ find ./build -name \*.html  # Gradle
# OR
$ find ./target -name \*.html  # Maven
```

Exact reporting formats and file extensions in your search depend on how you
configured your build.

### Gradle

Canonically all reports appear somewhere underneath `$PROJECT_ROOT/build`
unless you have configured them for elsewhere.

### Maven

Canonically all reports appear somewhere underneath `$PROJECT_ROOT/target`
unless you have configured them for elsewhere.

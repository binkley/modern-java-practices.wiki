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

### Common report formats

You may likely want to save various result reports for example to share with a
security team at your company.
There has been progress on this in the open source community with support from
signicant software companies such as Microsoft and others:
[SARIF specification and documentation](https://sarifweb.azurewebsites.net/)
(yes, the home page is _that geeky_ ☺).
The results file(s) are in JSON.

This not a sure thing: a lot of tooling is catching up to provide results in
this format, so it's a work in progress but a good way to provide common
result files usable and interchangeabe with other languages (such as
JavaScript) and tools.

There are many sources for reading more, some are:
- [_SARIF support for code
  scanning_](https://docs.github.com/en/code-security/code-scanning/integrating-with-code-scanning/sarif-support-for-code-scanning)
  (GitHub documentation)
- [_What is SARIF and how it could revolutionize software
  security_](https://blog.convisoappsec.com/en/what-is-sarif-and-how-it-could-revolutionize-software-security/)
- [_How to Get Nice Error Reports Using SARIF in GitHub_](https://dzone.com/articles/how-to-get-nice-error-reports-using-sarif-in-githu)

Presently the _Checkstyle_ plugin for Gradle supports SARIF output.
As more tooling supports SARIF, I'll update the build and documentation.

### Gradle

Canonically all reports appear somewhere underneath `$PROJECT_ROOT/build`
unless you have configured them for elsewhere.

### Maven

Canonically all reports appear somewhere underneath `$PROJECT_ROOT/target`
unless you have configured them for elsewhere.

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

#### SARIF

You may want to save build reports for sharing with other projects or teams,
or for aggregated reporting, for example to share with a security team at your
company.
There has been progress on this in the open source community (OASIS) with
support from signicant software companies (Microsoft and others):
[SARIF specification and documentation](https://sarifweb.azurewebsites.net/).
SARIF writes build result files in JSON.

Tooling is catching up to provide their results as SARIF format when projects
decide to use this format.
It is a good way to provide common result files usable and interchangeable
independent of source language (such as JavaScript) and tools.

Current tooling that support SARIF report format includes:
- Checkstyle (Gradle only)
- SpotBugs (Gradle and Maven)

When looking for SARIF files in your build directory, typical file names are
`*.sarif`.

Here are sample files from Gradle:
- [Checkstyle main](./sarif-gradle-checkstyle-main.json)
- [Checkstyle test](./sarif-gradle-checkstyle-test.json)
- [Checkstyle integration test](./sarif-gradle-checkstyle-integrationTest.json)
- [SpotBugs main](./sarif-gradle-spotbugs-main.json)
- [SpotBugs test](./sarif-gradle-spotbugs-test.json)
- [SpotBugs integration test](./sarif-gradle-spotbugs-integrationTest.json)

> [!NOTE]
> The Checkstyle SARIF files show no results as there were no style
> violations.

And from Maven:
- [SpotBugs main](./sarif-maven-spotbugs-main.json)

There are many sources for reading more, some are:
- [_SARIF support for code
  scanning_](https://docs.github.com/en/code-security/code-scanning/integrating-with-code-scanning/sarif-support-for-code-scanning)
  (GitHub documentation)
- [_What is SARIF and how it could revolutionize software
  security_](https://blog.convisoappsec.com/en/what-is-sarif-and-how-it-could-revolutionize-software-security/)
- [_How to Get Nice Error Reports Using SARIF in GitHub_](https://dzone.com/articles/how-to-get-nice-error-reports-using-sarif-in-githu)

### Gradle

Canonically all reports appear somewhere underneath `$PROJECT_ROOT/build`
unless you have configured them for elsewhere.

### Maven

Canonically all reports appear somewhere underneath `$PROJECT_ROOT/target`
unless you have configured them for elsewhere.

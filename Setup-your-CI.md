<a href="http://www.ambysoft.com/essays/whyAgileWorksFeedback.html"
title="Why Agile Software Development Techniques Work: Improved Feedback">
<img src="./img/bug-costs.jpg" alt="Length of Feedback Cycle" align="right" width="20%" height="auto"/>
</a>

# Setting up your CI

Your CI is your "source of truth" for successful builds. Your goal:
_Everyone trusts a "green" CI build is solid_.

Typically your CI runs on a [_devops
platform_](https://en.wikipedia.org/wiki/DevOps) such as
[ADO](https://azure.microsoft.com/en-us/products/devops/),
[GitHub](https://github.com/about/), [GitLab](https://about.gitlab.com/), or
similar offerings.
Your CI build pipeline most commonly uses features of the platform (such as
"actions" for GitHub), but you may prefer other options such as Jenkins,
[and
similiar](https://www.browserstack.com/guide/best-jenkins-alternatives-for-developer-teams).

## Configuring your build in CI

When using GitHub, a simple starting point is
[`ci-earthly-gradle.yml`](https://github.com/binkley/modern-java-practices/blob/master/.github/workflows/ci-earthly-gradle.yml)
or
[`ci-earthly-maven.yml`](https://github.com/binkley/modern-java-practices/blob/master/.github/workflows/ci-earthly-maven.yml)
This project includes a workflows for Gradle and Maven in the _Earthly_
container.

If you use GitLab, read about the equivalent pipelines in
[_GitLab CI/CD_](https://docs.gitlab.com/ee/ci/), or for Jenkins in
[_Pipeline_](https://www.jenkins.io/doc/book/pipeline/).

When publishing your project, consider
[_Publishing Java packages with
Maven_](https://docs.github.com/en/actions/guides/publishing-java-packages-with-maven)
for GitHub, or equivalent for other CI systems.
**Do not publish from local builds.**
Seriously, relying on local publishing of artifacts will lead to headaches and
problems, and back to _it worked on my machine_ issues.

For GitHub, note the limitations of
[_Download from Github Package Registry without
authentication_.](https://github.community/t/download-from-github-package-registry-without-authentication/14407)

## Working with your devops platform

Several devops platforms provides tooling for remote work without leaving the
command line, or helpful in scripts such as GitHub's "Pages" feature (which
uses the `gh` tool in your CI pipeline):

Some examples:
- ADO &mdash; [`az`](https://learn.microsoft.com/en-us/azure/devops/cli/)
- GitHub &mdash; [`gh`](https://cli.github.com/)
- GitLab &mdash; [`glab`](https://gitlab.com/gitlab-org/cli)

What does a [devops platform](https://en.wikipedia.org/wiki/DevOps) do when
you push code changes?
It varies depending on platform features and your project configuration.
A good example is [this discussion from
GitHub](https://github.blog/2024-06-11-how-we-improved-push-processing-on-github/).

## Save your CI artifacts

It is helpful to preserve your build artifacts from CI, for example, to 
download built jars from different CI runs for comparing their behavior 
between commits without needing to rebuild locally, and also to confirm that 
your local build makes the same jars as CI does.

The "Build with Gradle" and "Build with Maven" CI workflows each provide a 
download named "jars", and the Maven build a "site" download.

There are services to provide links to the most recent build artifacts.
One example is [nightly.link](https://nightly.link/) (this is not an 
endorsement).
You can use these links in your `README.md` or share as makes sense.
An example is
[downloading the Maven-built jar](https://nightly.link/binkley/modern-java-practices/workflows/ci-maven/master/jars.zip)
from this project.

## Tips

* Ignore edits to `README.md` and similar files in our code repository.
  This is a simple edit to your CI workflow file:
  - [GitHub](https://docs.github.com/en/actions/using-workflows/workflow-syntax-for-github-actions#onpushpull_requestpull_request_targetpathspaths-ignore)
    ```yaml
    on:
      push:
        paths-ignore:
          # Note the double asterisk; a single asterisk does not suffice
          - '**.md'
    ```
  - [GitLab](https://docs.gitlab.com/ee/ci/yaml/#ruleschanges) is more complex
    but you can also ignore `README.md` changes to avoid unnecessary CI runs.
* To disable ASCII colorizing printing as control sequences in CI, or
  Gradle trying to overwrite lines (control sequences make for hard-to-read 
  CI logs), a simple approach is to use an environment setting:
  ```shell
  TERM=dumb
  ```
  This does not make sense for local builds, and your CI system (_eg_, GitHub)
  may manage this problem already
* With Gradle, use the `--warning-mode=all` flag for CI: this shows _all_
  warnings Gradle generates, not just a summary. See
  [_Showing or hiding
  warnings_](https://docs.gradle.org/current/userguide/command_line_interface.html#sec:command_line_warnings)
  for details
* With Maven, use the `--no-transfer-progress` flag for CI: this avoids spamming
  CI logs with download progress messages

## Going further

**TODO: Placeholder section**

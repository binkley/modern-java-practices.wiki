## Use static code analysis

There are different stages or phases to static code analysis depending on (1)
what is analyized (source, compiled code, etc), and (2) the purpose of the
analysis (bugs, code style, etc).

| Analysis subject | Analysis type | Example |
|-------|-------|---------|
| Source | Build tool version | Maven enforcer |
| Source | Security (dependencies) | DependencyCheck |
| Source | Bugs | PMD |
| Source | Style | Checkstyle |
| Source | Legacy code | Modernizer |
| Compiling | | The compiler |
| Compiling | Bugs | error\_prone compiler |
| Bytecode | Bugs | SpotBugs |
| Bytecode | Security | FindSecurityBugs extension to SpotBugs |

### Spotbugs

_Static code analysis_ is important in your build. This is analysis of your
source and compiled bytecode which finds known
[issues](https://spotbugs.readthedocs.io/en/latest/bugDescriptions.html)
ranging among other things:

* Idioms that your team finds poor or hard to read
* Dangerous anti-patterns (_eg_, missing `null` checks in Java; your language
  may aid you in this, _eg_, Kotlin or Scala)
* Insecure code (see [Shift security
  left](https://github.com/binkley/modern-java-practices/wiki/Shift-security-left))
* Use of outdated code patterns (_eg_, Java 5 patterns might be better expressed
  with Java 21 improvements)
* [Fail your 
  build](https://spotbugs.github.io/spotbugs-maven-plugin/examples/violationChecking.html)
  if issues are detected

The Gradle and Maven demonstration builds use these to help you:

* [PMD](https://pmd.github.io/latest/)
* [SpotBugs](https://spotbugs.github.io/)

And use the [Find Security Bugs](https://find-sec-bugs.github.io/) extension
for [Spotbugs](https://spotbugs.github.io/).

* CPD for Gradle &mdash; see https://github.com/aaschmid/gradle-cpd-plugin. CPD
  works for MavenA

#### Security

SpotBugs uses an outdated version of
[BCEL](https://commons.apache.org/proper/commons-bcel/).
There is a [CVE](https://nvd.nist.gov/vuln/detail/CVE-2022-42920)
(vulnerability) aginst BCEL that is resolved, however SpotBugs uses a version
of BCEL prior to the fix.
This project uses a forced update of BCEL for SpotBugs, however that breaks
the plugin (Gradle and Maven).

#### Tips

* Edit
  [`config/pmd/custom-rules.xml`](https://github.com/binkley/modern-java-practices/blob/master/config/pmd/custom-rules.xml)
  to adjust how PMD reviews your code (the sample in this project is from the
  PMD website.)
* To open the report for Spotbugs, build locally and use the
  `<project root>/build/reports/spotbugs/` (Gradle) or
  `<project root>/target/site/` (Maven) path.
  Run `./mvnw site` for the latter.
  The path shown in a Docker build is relative to the interior of the container
* To open the report for PMD, build locally and use the
  `<project root>/build/reports/pmd/` (Gradle) or
  `<project root/target/site/` (Maven) path.
  The path shown in a Docker build is relative to the interior of the container

### Modernizer

Another static code analysis tool is _Modernizer_ to check of use of obsolete
APIs and types; this is related to but not identical to _deprecated_ APIs. An
example is moving to the JDK's `Objects.equals` from Guava's `Objects.equal`.

Note that Modernizer works at the bytecode level (not source code), so is
suitable for any JVM language, not just Java.

* [Gradle plugin](https://github.com/andygoossens/gradle-modernizer-plugin)
* [Maven plugin](https://github.com/gaul/modernizer-maven-plugin)

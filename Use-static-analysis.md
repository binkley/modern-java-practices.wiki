## Use static analysis

There are different stages or phases to static code analysis depending on (1)
what is analyzed (source, compiled code, etc), and (2) the purpose of the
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

"Linting" is static code analysis with an eye towards style and dodgy source
code constructs.
The term [derives from early
UNIX](https://en.wikipedia.org/wiki/Lint_(software)).

Some languages and their compilers do this for you; this is the case, for
example, in Golang.
See [[Leverage the compiler]] for more in depth on this.

On the style and formatting side, having common team agreements is a boon for
avoiding [bikeshedding](https://en.wikipedia.org/wiki/Law_of_triviality), and
aids in:

* Reading a code base, relying on a similar style throughout
* Code reviews, focusing on substantive over superficial changes
* Merging code, avoiding trivial or irrelevant conflicts

Code style and formatting are _entirely_ a matter of team discussion and
agreement.
In Java, there is no recommended style, and `javac` is good at parsing almost
anything thrown at it.
However, humans reading code are not as well-equipped.

**Pick a team style, stick to it, and _enforce_ it with tooling.**
See [[Choose your code style]] for more in depth.

See the section [_Checkstyle_](#checkstyle) for more details on enforcement.

### Enforcing versions

Ultimately you want to have consistent build tools for all environments; that
is, every build is the same in local and in CI so that you trust outcomes.
This means keeping versions the same not just for dependencies but for the
_tools themselves_.

From this need comes the "enforcer" plugins which let you require specific
versions of Gradle or Maven.

#### Gradle

Gradle will complain at you when there is a newer Gradle version to use, but
this is not quite what you want.
So, it complains at you when you are using an older Gradle version.
For you, there is [_Enforcer Gradle
Plugin_](https://kordamp.org/enforcer-gradle-plugin/).

#### Maven

The [_Maven Enforcer
Plugin_](https://maven.apache.org/enforcer/maven-enforcer-plugin/) lets you
put hard restrictions in your `pom.xml` for an exact version of Maven.
You are looking at the `maven-enforcer-plugin` plugin configuration in
`pom.xml`.

### Modernizer

Another static code analysis tool is _Modernizer_ to check of use of obsolete
APIs and types; this is related to but not identical to _deprecated_ APIs. An
example is moving to the JDK's `Objects.equals` from Guava's `Objects.equal`.

Note that Modernizer works at the bytecode level (not source code), so is
suitable for any JVM language, not just Java.

* [Gradle plugin](https://github.com/andygoossens/gradle-modernizer-plugin)
* [Maven plugin](https://github.com/gaul/modernizer-maven-plugin)

### SpotBugs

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
for [SpotBugs](https://spotbugs.github.io/).

* CPD for Gradle &mdash; see https://github.com/aaschmid/gradle-cpd-plugin. CPD
  works for MavenA

### Tips

* Edit
  [`config/pmd/custom-rules.xml`](https://github.com/binkley/modern-java-practices/blob/master/config/pmd/custom-rules.xml)
  to adjust how PMD reviews your code (the sample in this project is from the
  PMD website.)
* To open the report for SpotBugs, build locally and use the
  `<project root>/build/reports/spotbugs/` (Gradle) or
  `<project root>/target/site/` (Maven) path.
  Run `./mvnw site` for the latter.
  The path shown in a Docker build is relative to the interior of the container
* To open the report for PMD, build locally and use the
  `<project root>/build/reports/pmd/` (Gradle) or
  `<project root/target/site/` (Maven) path.
  The path shown in a Docker build is relative to the interior of the container
* If you use Google Java coding conventions, consider
  [Spotless](https://github.com/diffplug/spotless) which can autoformat your
  code
* Consider use of [EditorConfig](https://editorconfig.org/) for teams when
  editor choice is up to each developer.
  EditorConfig is a cross-IDE standard means of specifying code formatting
  respected by common code editors (either directly, or through popular
  plugins)
* To open the report for Checkstyle, build locally and use the
  `<project root>/build/reports/checkstyle/` path.
  The path shown in a Docker build is relative to the interior of the container

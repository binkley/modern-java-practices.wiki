<a href="./LICENSE"> <img src="./img/public-domain.svg" alt="Public Domain"
align="left" width="10%" height="auto"/> </a>

<a href="https://modernagile.org/" title="Modern Agile">
<img src="./img/modern-agile-wheel-english.png" alt="Modern Agile"
align="right" width="20%" height="auto"/>
</a>

Welcome to the modern-java-practices wiki!

[_Go and try it!_](#try-it)
_Jump to [the project card wall](https://github.com/users/binkley/projects/1)
to see upcoming changes._

> [!NOTE]
> This project's wiki is the size of a small book or pamphlet, all written in
> [Markdown](https://docs.github.com/en/get-started/writing-on-github/getting-started-with-writing-and-formatting-on-github/quickstart-for-writing-on-github)
> including any
> [diagrams](https://github.blog/2022-02-14-include-diagrams-markdown-files-mermaid/).
>
> If you'd like to see other ways to leverage your project wiki:
> https://github.com/binkley/wiki-docs.
> This applies not just to _wiki pages_ but also to your `README.md`:
> you can apply all formatting rules for wikis to your "front door" for your
> projects.

---

<a title="Try it">
<img src="./img/try.png" alt="Run from a local script" align="right" width="20%" height="auto"/>
</a>

## Try it

You should "kick the tires" and get a feel for what parts of this project
you'd like to pull into your own projects and builds.
You run across lots of projects:
Let's make this one helpful for you.

After cloning or forking this project to your machine, try out the local build
that makes sense for you:

```shell
$ ./gradlew build  # Local-only build
$ earthly +build-with-gradle  # CI build with Earthly
$ ./mvnw verify  # Local-only build
$ earthly +build-with-maven  # CI build with Earthly
```

Notice that you can run the build purely localy, or _in a container_?

I want to convince you that running your builds in a container fixes the "it
worked on my machine" problem, and show you how to pick up improvements for
your build that helps you and others be _awesome_.

See what the starter "run" program does:

```shell
$ ./run-with-gradle.sh
$ ./run-with-maven.sh
```

A "starter" program is the simplest of all possible ["smoke
tests"](https://en.wikipedia.org/wiki/Smoke_testing_(software)), meaning,
the minimal things _just work_, and when you check other things, maybe smoke
drifts from your computer as circuits burn out[^1].

[^1]: No, I'm just kidding.
Amazon or Microsoft or Google cloud would have quite different problems than
"white smoke" from computers[^2].

[^2]: Actually, this really happened me in a data center before the cloud.

---

<a href="https://modernagile.org/" title="Modern Agile">
<img src="./img/modern-agile-wheel-english.png" alt="Modern Agile"
align="right" width="20%" height="auto"/>
</a>

## Introduction

Hi! I want you to have _awesome builds_ 🟢. If you're on a *Java* project,
or a project on any
[JVM language](https://en.wikipedia.org/wiki/List_of_JVM_languages)
(Clojure, Groovy, JRuby, Java, Jython, Kotlin, Scala, _et al_), this article is
for you.
This article assumes you are using Gradle or Maven for your build locally, and
in CI.
Some of you are using other build systems native to your source language.
Please follow along!

**What is the goal of this article?** I want to highlight modern practies in
building Java/JVM projects with Gradle or Maven, and provide guidance, or at
least food for thought.
The sample Gradle and Maven projects use Java, but most recommendations apply to
builds for _any_ JVM language.
I'll never be as clever or as talented as [_why the lucky
stiff_](http://poignant.guide/book/), but I hope writing this makes you,
developers, and others happy.

See the wheel to the right?
_No, you do not need to be agile!_
(But I encourage you to explore the benefits of Agile.)
This article is for you regardless of how your team approaches software.
The point is to _"make people awesome"_ for any project, possibly the most key
value of the Agile approach to software.

### Principles for your build

0. _Build agreement_
    - Is the team onboard with your software build practices?
    - Do stakeholders understand the broad picture and agree?
    - Does the build contribute to meeting project goals?
1. _Make it work_
    - Can I build deployable software that I believe in?
    - Can I as a Day 1 developer build the project locally?
    - Can I hand the project off to someone else to try?
2. _Make it right_
    - Can I reproduce issues in the CI build, and fix it locally?
    - Can I find code and security issues from running the build?
    - Is the code clean? Am I happy to explore the project?
    - Do I have metrics on the build I can use to drive improvement?
3. _Make it fast_
    - Can I run the local build as frequently as I like, and be productive?
    - Can I have [a fast cycle of code &amp; test](Cycle-time)? What about
      red-green-refactor?
    - Can I update my dependencies and plugins quickly and easily?

### Goals for this project

* A **containerized**[^3] build that I can run on my laptop and in CI so I have
  confidence in the results, and can deploy to production for real users of my
  work.
* Shift _problems to the left_ ("to the left" meaning earlier in the development
  cycle).
  You'll get earlier feedback while still having a fast local build.
  Time spent fixing issues locally is better than waiting on CI to fail, or
  worse, finding problems when production fails.
* Starter build scripts for Modern Java/JVM builds in Gradle and Maven, helpful
  for new projects, or refurbishing existing projects
* Quick solutions for raising project quality and security in your local build
* The article focuses on Gradle and Maven: these are the most used build tools
  for Modern Java/JVM projects.
  However, if you use a different build tool, the principals still apply.

[^3]: This is the most technical goal, and discussed throughout.
  Think "Docker" for my build.

I want to help with:
_I am in Day 1 on my project_:
How do I begin with a local build that supports my team through the project
lifetime?
And how do I make others awesome on an existing project?

[_Make people awesome_](https://modernagile.org/) (that means _you_).
This project is based on the experiences of many, and experiments with Modern
Java/JVM builds, and shares lessons learned with you.

---

<a title="Changes">
<img src="./img/changes.png" alt="Changes" align="right" width="20%" height="auto"/>
</a>

## Recent significant changes

> [!IMPORTANT]
> I'm summarizing changes but without links to commits, and that does not help
> the reader.
> **TODO** Add commit links for each significant change pointing out which
> _last_ commit did not require the change.

> [!TIP]
> Programming is a lot about moving fast, and documentation might lag.
> I find it successful with delivery teams to include a "task" for a given
> features (how you do this depends on the tech for your card/task tracking) to
> include updating your documentation.

- Drop use of Maven site.
  Quite rarely these days does someone publish a Maven project with its
  [_site_](https://maven.apache.org/guides/mini/guide-site.html).
  Typically projects use other software for this.
- Move sections from `README.md` to GitHub wiki pages.
  This is for breaking up an overlong (14k words and counting) README into
  digestible sections.
- Batect: Remove support for Batect as the author has archived that project.
  Please use _Earthly_ for local containerized builds.
  I'll be researching other options, and updating to show those and examples.
  Advice remains the same: Run your local build in a container for
  reproducibility, and have CI do the same to exactly repeat your local
  builds.
- This project uses JDK 21.
  Here is [the previous commit using JDK 17](https://github.com/binkley/modern-java-practices/commit/039f6f45fade51da0c548bf5d61b8013423ab8b9)
- Gradle: build with Gradle 8.x.
- Gradle: remove use of `testsets` plugin for integration testing in favor of
  native Gradle.
  This is in support of Gradle 8 and may be helpful in seeing changes you need
  for Gradle 8 support.

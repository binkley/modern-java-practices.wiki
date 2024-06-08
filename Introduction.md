<a href="https://modernagile.org/" title="Modern Agile">
<img src="./img/modern-agile-wheel-english.png" alt="Modern Agile"
 align="right" width="20%" height="auto"/>
</a>

Hi! I want you to have _awesome builds_ 🟢. 
If you're on a *Java* project, or a project on any [JVM
language](https://en.wikipedia.org/wiki/List_of_JVM_languages) (Clojure,
Groovy, JRuby, Java, Jython, Kotlin, Scala, _et al_), this article is for you.
This article assumes you are using Gradle or Maven for your build locally, and
in CI.
Some of you are using other build systems native to your source language.
Please follow along!

## What does an awesome build look like?

I want to highlight modern practices in
building Java/JVM projects with Gradle or Maven, and provide guidance, or at
least food for thought.
The sample Gradle and Maven projects use Java, but most recommendations apply to
builds for _any_ JVM language.
I'll never be as clever or as talented as [_why the lucky
stiff_](http://poignant.guide/book/), but I hope writing this makes you,
developers, and others happy.

## See the wheel to the top-right?

_No, you do not need to be agile!_
(But I encourage you to explore the benefits of Agile.)
This article is for you regardless of how your team approaches software.
The point is to _"make people awesome"_ for any project, possibly the most key
value of the Agile approach to software.

## There are simple ways to make your project awesome

Some goals to strive for:
* Visitors and new developers get off to a quick start, and can understand what
  the build does (if they are interested)
* Users of your project trust it&mdash;the build does what it says on the
  tin&mdash;, and they feel safe relying on your project
* You don't get peppered with questions that are answered "in the source"
  &mdash;because not everyone wants to read the source, and you'd rather be
  coding than answering questions ☺
* Coding should feel easy. You solve _real_ problems, and do not spend overmuch
  much time on build details: your build supports you
* Your code passes "smell tests": no simple complaints, and you are proud of
  what others see. _Hey!_ You're a professional, and it shows. (This is one of
  my personal fears as a programmer)
* Your project is "standard", meaning, the build is easily grasped by those
  familiar with standard techniques and tooling
* I want to help with:
  _I am in Day 1 on my project_:
  How do I begin with a local build that supports my team through the project
  lifetime?
  And how do I make others awesome on an existing project?
* [_Make people awesome_](https://modernagile.org/) (that means _you_).

## How do I get there?

So let's start off with a few ideas on that.
First and foremost you  need to define what is important to you.  Build
pipelines are not one size fits so it will help to define in advance what truly
matters. Here are some questions you should have a pretty good understanding of
what the answers to them might be when designing your pipeline:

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
    - Can I have
      [a fast cycle of code and test](What-is-a-build-pipeline#cycle-time)?
    - Can I see CI finish fast, and get quick feedback?
    - Can I update my dependencies and plugins quickly and easily?

## Using this on your build

Using the practices and example from this project:

* Have a **containerize build**[^3] that I can run on my laptop and in CI so I
  have confidence in the results, and can deploy to production for real users of
  my work.
* Shift _problems to the left_ ("to the left" meaning earlier in the development
  cycle). You'll get earlier feedback while still having a fast local build.
  Time spent fixing issues locally is better than waiting on CI to fail, or
  worse, finding problems when production fails.
* Starter build scripts for Modern Java/JVM builds in Gradle and Maven, helpful
  for new projects, or refurbishing existing projects
* Quick solutions for raising project quality and security in your local build
* The article focuses on Gradle and Maven: these are the most used build tools
  for Modern Java/JVM projects. However, if you use a different build tool, the
  principals still apply.

_[^3]: This is the most technical goal, and discussed throughout.
Think "Docker" for my build._

## End goal

These practices help you have something you make your self and others awesome.
The project is based on the experiences from many others and many projects,
and experiments with Modern Java/JVM builds, and shares lessons learned with
you.
We hope this project helps you build software with confidence, and your work
inspires others.

## The ten thousand ft view

(_Jump to the [ground view](#ground-view)._)

The point of this project is to show you ways to improve your _build
pipeline_, specifically [your _cycle time_](#cycle-time).
But what is a build pipeline?
Essentially it is:

> The software steps that take you from an idea to something reliable and
> useful for your users.

To further break this down:
* What is a "user"?
* What are "steps"?
* What is "reliable"?
* What is an "idea"?

**TODO: Dup images; see Cycle Time section below**

Rather than overload you with a bunch of text, let me show you some diagrams
to explain the questions (imagine you and I are together at a whiteboard):

```mermaid
flowchart TB

idea("Idea for improvement")
card("Turn idea into potential work")
analysis("Flesh out work needed")
process("Discussion and moving work to &quot;ready&quot;")
dev("Programmers pick up ready work")
progress("Programmers turn work into feature")
push("Feature goes to the CI pipeline")
ci("CI pipeline builds work")
ready("Feature ready to deploy")
deploy("Feature goes into production")
users("Use software")

subgraph idea_steps [Idea]
  idea-->card
  card-->analysis
  analysis-->process
end

subgraph work_steps [Work]
  process-->dev
  dev-->progress
  progress-->push
  push-->ci
  ci-->ready
  ready-->deploy
end

style work_steps stroke:black,stroke-width:4px

work_steps-->|New ideas|idea_steps

subgraph deploy_steps [Users]
  deploy-->|Feature|users
  users-->|Start again|idea
end

deploy_steps-->|New ideas|idea_steps
```

OK, this is complicated, but where do I fit in, and how can I improve this
process? How can we develop a process that will allow us to be productive and
and satisfied about the work that we do?

> [!NOTE]
> The above diagram shows the ["value stream
> map"](https://en.wikipedia.org/wiki/Value-stream_mapping) at a high-level
> for your work.
> More detailed analysis breaks down these into individual areas; this page is
> interested in the work for developers.
>
> _Your_ ideas are a key part of this!
> They can be anything.
> Some examples but **not limited to**:
> - UI changes
> - API changes
> - Deployment changes
> - Monitoring &amp; alerting changes
> - Workflow process changes ("ways of working")
> - Business process changes
> - [Tech debt](https://en.wikipedia.org/wiki/Technical_debt)

Now let me draw a second diagram that drills down on the "work" part:

**TODO: Dup images; see Cycle Time section below**

```mermaid
flowchart TB

write("Write some code")

red("Work on programming")
green("Local tests pass (unit, et al)")
refactor("Clean up code before sharing")

coverage("Local coverage passes")
local_checks("Local checks pass")
push("Push to shared CI")

pushed("New changes in CI")
ci("Run full build")
ci_checks("Same checks as local + CI-specific checks")
ready("Result ready to deploy")

  subgraph dev_steps [Developer]
    write
  end

  dev_steps-->work_steps


  subgraph work_steps [Red-green-refactor]
  refactor-->red
  green-->refactor
  red-->green
end

work_steps-->push_steps

subgraph push_steps [Prepare Git push]
  coverage-->local_checks
  local_checks-->push
end

push_steps-->ci_steps

subgraph ci_steps [CI]
  pushed-->ci
  ci-->ci_checks
  ci_checks-->ready
end
```
So in this project I want to walk you through your "build pipeline", and break
down the parts.
The goal is to make your project _awesome_ for yourself, for other developers,
and for your users.

### Really answer the questions

Enough teasing, let's answer the questions. Notice that each answer to a
question gets more open-ended:

<dl>
  <dt>What is a "user"?<dt>
  <dd>This is anyone or any other system that benefits from your changes to
  your software or system.
  For a web frontend, this is obvious&mdash;people using your web application!
  For integration to other systems, this may be indirect&mdash;the remote
  system&mdash;but ultimately people are enjoying your work even when they do
  not know it.
  And it can be a manager (an actual person) in operations wanting to monitor
  your system and compare to other systems.</dd>

  <dt>What are "steps"?</dt>
  <dd>This is a tough question.  "Steps" are anything in your process that can
  be discussed and evaluated separately from other steps.

  At an immediate level, you may consider compiling your code as a separate
  step from automated code quality checks even though you have compiler
  plugins that are checking for quality (confusing, yes, more on this in
  another chapter). At a higher level, you may talk about local work on your
  machine as a separate step from what your CI system does to build your code.

  So "step" is context-dependent.</dd>

  <dt>What is "reliable"?</dt>
  <dd>This is really **2 questions**:
  1. Is my _build_ reliable? Can I trust it from local through production?
  2. Is my _code_ reliable? Do users and stakeholders have confidence?
  This project talks about both questions.

  A _key point_ is to **containerize** your build, that is, be able to run
  your build via Docker in some form (or potentially a VM&mdash;virtual
  machine) that is identical between local and CI environments.
  This is what a reliable build looks like.
  It is the same regardless of running the build on a laptop on a disconnected
  airplane flight, and running in a multi-machine parallel CI environment.

  Reliable code is much tougher to ensure.
  Now we are getting into a truly open-ended area, one where answers ask
  more questions:
  <ul>
    <li>If someone wants to measure code quality, can they do so (metrics)?
    What if they compare apples to oranges, and match your numbers against
    other projects?</li>
    <li>There's a new dependency vulnerability problem in the press.
    How is your software affected (security)?</li>
    <li>Can your system be down more than 0.01% of the year (SLA)?</li>
    <li>When there are bugs (and all software has bugs), how fast do fixes
    deploy to production (cycle time)?</li>
  </ul>
  This project does not answer these open questions, but points you to tools
  to help you with answers.</dd>

  <dt>What is an "idea"?</dt>
  <dd>There are lots of great ideas to improve your softare or system; they
  come from all sorts of places: users, other developers, product owners,
  managers, other systems, cool thing you recently read about.
  How to you sort and manage these, and decide on what is important to work on
  now or later? _This is outside the scope of this project._

  For this writing, assume you've had discussions, and relevant stakeholders
  are agreed on ordering of software changes: magically assume that work
  (cards) have all needed information.
  When you have a fast, reliable build pipeline, you can tell others in
  confidence that "yes, we can do that, and show you the result".
  This project shows you means to approach that happy place.</dd>
</dl>

## The ground view

A pipeline for local developers through CI ready to deploy looks like:

```mermaid
flowchart LR

local("Local all green")
ci("CI all green")
ready("Ready to show users")

local-->|Push code|ci
ci-->|Green build|ready
```

Let's break that up into more detail:

```mermaid
flowchart TB

headerMain["MAIN CODE"]
generateMain("Possibly generate code<br>(such as with annotations)")
preCompileMain("Pre-compile linting<br>of production code<br>such as code style")
compileMain("Compiler builds production code<br>or fails with suggestions")
staticMain("Static analysis of built code<br>such as security and bugs")

headerTest["UNIT TEST"]
generateTest("Possibly generate code")
preCompileTest("Pre-compile linting<br>of unit tests")
compileTest("Compiler builds unit test code")
staticTest("Static analysis of built code<br>(uncommon for tests but helpful)")
runTest("Run unit tests<br>THESE are where you spend most time")

headerIntegration["INTEGRATION TEST"]
generateIntegration("Possibly generate code")
preCompileIntegration("Pre-compile linting<br>of integration tests")
compileIntegration("Compiler builds integration test code")
staticIntegration("Static analysis of built code")
runIntegration("Run integration tests<br>THESE are often a pain point")

headerSystem["SYSTEM TEST"]
generateSystem("Possibly generate code")
preCompileSystem("Pre-compile linting<br>of system tests")
compileSystem("Compiler builds system test code")
staticSystem("Static analysis of built code")
runSystem("Run system tests<br>THESE need a lot of setup")

headerMain~~~generateMain-->preCompileMain-->compileMain-->staticMain
headerTest~~~generateTest-->preCompileTest-->compileTest-->staticTest-->runTest
headerIntegration~~~generateIntegration-->preCompileIntegration-->compileIntegration-->staticIntegration-->runIntegration
headerSystem~~~generateSystem-->preCompileSystem-->compileSystem-->staticSystem-->runSystem
```

And all of this is local **before** pushing to CI!
But your _build_ does this for you: you are writing the code and tests, and
adjusting the build to meet your needs.

Common examples of local-vs-CI steps range from "everything in CI can be done
local" including setting up other databases and remote systems, to "only CI
can talk to other systems" in which case you need to babysit code pushes in CI
to ensure they worked (a _build monitor_ is helpful for this).

Wow, there is a lot to unpack here!  Maybe we need a simpler way to think about your build and how it affects you.

![Introducing the build pyramid](./img/pyramid.png)
_Ex. 1 -  Introducing the build pyramid_ <sup>1</sup>

Consider the above diagram visualizing a build pipeline as a pyramid.
Upon starting a new project, working with a new client or even starting a
new job, one of the first questions might be: when should these steps happen?
Should my IDE do some of the steps automatically?  Do I want them to happen
before I make a local commit, before I push to a server somewhere or even
later?
There are many tradeoffs to consider with regards to this question.
For instance, the more steps you run locally, the faster you get feedback.
On the other hand, the more time you spend gathering feedback, the less time
you spend coding.


In the pages to follow, we will explore these tradeoffs (as well as others)
and present some guidelines on best practices and strategies.
Their applicability will vary based on your software, dependencies and other
technical artifacts as well as social forces such as team composition,
organizational culture and even geographical distribution.
So start thinking about what it is that your needs are, as that will inform
the decisions you make.
As you read through this guide, we will present to you insights and strategies
that will help your build process to align with those needs, which in turn
will allow you to focus on your primary goal of writing good software.

<sup>1</sup> _Although it may look similar to a test pyramid,
there is an important distinction._
_The shape of a test pyramid usually represents the **quantity** of tests for
each layer._
_For the build pyramid, the shape represents the **frequency** with which the
steps are run for each layer._
_More on this later._

## Cycle time

**TODO: Raw copied from the "cycle time" page. Needs editing to fit into this
page**

An important concept for writing programs is _cycle time_.
This is how long it takes from having an idea until users see benefits.
There are other definitions that break up this general concept into specific
portions of development.

Each project should develop their own notion of cycle time(s)!
This is a great discussion with others on "ways of working":

- What do we measure during development?
- Who is interested in improving these measurements?
- Who benefits from going faster?
- Do benefits depend on particular kinds of work? (documentation, deployments,
  new features, managing projects, etc)
- Are folks on project _happy_?
  Do they like the pace of improving the project?
  (No one finds slow work fun.
  I wanted to say "slow work is unfun", but maybe it should be _anti-fun_, the
  enemy of enjoying your work.)

For this project, I'm focused on:
_How long from when programmers start work until it is ready to deploy from
CI._
So discussion is **not** about:

- Time from forming a new idea until turning it into work you can start
- Time from a deployable CI build until when users see your changes
- Time for management to track different kinds of work

This is my focus because I am focused on your build pipeline.
You should have _awesome_ build pipelines that make you happy!
The above "not" list is important, and worth your effort, but not what I'm
writing about.

### In pictures

Here might be a picture of Cycle Time end-to-end (these are **duplicated** in
[[What is a build pipeline]]):

```mermaid
flowchart TB

idea("Idea for improvement")
card("Turn idea into potential work")
analysis("Flesh out work needed")
process("Discussion and moving work to &quot;ready&quot;")
dev("Programmers pick up ready work")
progress("Programmers turn work into feature")
push("Feature goes to the CI pipeline")
ci("CI pipeline builds work")
ready("Feature ready to deploy")
deploy("Feature goes into production")
users("Use software")

subgraph idea_steps [Idea]
  idea-->card
  card-->analysis
  analysis-->process
end

subgraph work_steps [Work]
  process-->dev
  dev-->progress
  progress-->push
  push-->ci
  ci-->ready
  ready-->deploy
end

style work_steps stroke:black,stroke-width:4px

work_steps-->|New ideas|idea_steps

subgraph deploy_steps [Users]
  deploy-->|Feature|users
  users-->|Start again|idea
end

deploy_steps-->|New ideas|idea_steps
```

And here is a more focused picture:

```mermaid
flowchart TB

write("Write some code")

red("RED:<br>Work on programming")
green("GREEN:<br>Local tests pass (unit, et al)")
refactor("REFACTOR:<br>Improve and clean up code")

coverage("Local coverage passes")
local_checks("Local checks pass")
push("Push to shared CI")

pushed("New changes in CI")
ci("Run full build")
ci_checks("Same checks as local + CI-specific checks")
ready("Result ready to deploy")

subgraph dev_steps [Developer]
  write
end

dev_steps-->work_steps

subgraph work_steps [Red-green-refactor]
  refactor-->red
  green-->refactor
  red-->green
end

work_steps-->push_steps

subgraph push_steps [Prepare Git push]
  coverage-->local_checks
  local_checks-->push
end

push_steps-->ci_steps

subgraph ci_steps [CI]
  pushed-->ci
  ci-->ci_checks
  ci_checks-->ready
end
```

### But what should I do?

The key tools for improving cycle time are _measure_ and _decide_.
Yes, that is all!
With such generic advice, maybe examples would help.

#### Example 1 &mdash; nothing to decide

Everything works as expected:

* Developers are happy with local build times.
* CI completes quick enough to meet everyone's expectations.
* Project quality and security are solid.

This really is the _happy path_, and what you strive for.
And ... _there is nothing to change_.
Your project is in a sweet spot, so be happy.
However, **keep measuring**: you want to stay in this place, and tracking is
minimal effort so worth it to stay on top of things.

### Tips

**TODO: This has too much command line stuff for an early chapter. Where
should it go?**

Let's say you are most interested locally in the red-green-refactor cycle as
you write unit tests and passing code, and want to wait until time to push for
a full local build with style checks and static analysis.
You can do this!

```bash
# Run only tests, no other tools to check your code.
# Wait until "push" time for a full build including all checks
$ ./gradlew test 
# OR
$ ./mvnw test
```

Then after you are happy with the tests and code, you can look for other
concerns before sharing work with others:

```bash
$ ./gradlew clean build
# OR
$ ./mvnw clean verify
# THEN if all is green
$ git push  # Your commits
```

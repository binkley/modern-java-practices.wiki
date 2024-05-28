![A typical build pyramid](./img/pyramid.png)
_Ex. 1 -  A typical build pyramid_ <sup>1</sup>

Consider the above diagram for what a typical build pyramid might look like.
Many developers may be familiar with something like this.
But upon starting a new project, working with a new client or even starting a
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


<sup>1</sup> _Although a build pyramid looks similar to a test pyramid,
there is an important distinction._
_The shape of a test pyramid usually represents the **quantity** of tests for
each layer._
_For the build pyramid, the shape represents the **frequency** with which the
steps are run for each layer._
_More on this later._

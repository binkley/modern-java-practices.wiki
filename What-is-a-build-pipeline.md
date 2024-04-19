# What is a build pipeline?

The point of this project is to show you ways to improve your _build
pipeline_.
But what is a build pipeline?
Essentially it is the software steps that takes you from an idea to something
relilable and useful for your users.
But that definition begs further questions:

* What is a "user"?
* What are "steps"?
* What is "reliable"?
* What is an "idea"?

Rather than overload you with a bunch of text, let me show you some diagrams
(imagine you and I are together at a whiteboard):

```mermaid
flowchart TB

idea("Idea for improvement")
card("Turn idea into potential work")
process("Discussion and moving work to &quot;ready&quot;")
dev("Programmers pick up ready work")
progress("Programmers turn work into reality")
push("Work goes to the CI pipeline")
ci("CI pipeline builds work")
ready("Work ready to deploy")
deploy("Work goes into production")
users("Users benefit from work")

subgraph idea_steps [Idea]
  idea-->card
  card-->process
end

subgraph work_steps [Work]
  process-->dev
  dev-->progress
  progress-->push
  push-->ci
  ci-->ready
end

subgraph deploy_steps [Users]
  ready-->deploy
  deploy-->users
  users-->|Start again|idea
end
```

OK, this is complicated, but where do I fit in, and how do I improve this
process?
How do me and my fellows be happy about the work that we do?

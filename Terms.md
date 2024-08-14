# Terms

Every group of people working in similar areas develop their own distinct
terms or words or phrases.
Software folks are no different.

Here is a list of terms commonly used in these pages:

<dl>
  <dt>Build pipeline</dt>
  <dd>
    This is the configuration and the build scripts used locally and in CI to
    construct and check your software, and build confidence to deploy to
    production.
    Since this process is linear (possibly with some parallel steps), it is
    pictured as a pipeline with code and artifacts flowing through steps and
    stages, and amenable to workflow diagrams.
  </dd>

  <dt>CI</dt>
  <dd>
    Always referring to <em>Continuous Integration</em>.
    This is a <a
    href="https://en.wikipedia.org/wiki/Continuous_integration">foundational
    practice</a> and central to this book.
    Your CI build is your "system of record" for changes, and follows best
    practices for your project.
    It is a shared remote system that builds your software suitable for review
    and production deployment.
    Essentially, you want your shared CI build to be solid and consistent, and
    your local build (on your machine) to stay in sync with how CI builds your
    work.
  </dd>

  <dt>Continuous improvement</dt>
  <dd>
    Your goal is to support as many improvements (small or large) as often as
    possible in your projects, and leave things better than you found them.
    Not to be confused with "CI" (see above).
    This writing is about options for you to continually improve your build
    process and developer experience so that you can deploy awesome solutions
    to your users with confidence.
  </dd>

  <dt>Cycle time</dt>
  <dd>
    A key metric for you to evaluate your build checking how quickly local
    work flows through to deployed systems.
    Your build is often a bottleneck to quick releases, balancing quality
    against speed.
    This is closely related to the <a
    href="https://www.atlassian.com/devops/frameworks/devops-metrics">4 key
    metrics</a> from DevOps practices.
  </dd>

  <dt>DevOps platform</dt>
  <dd>
    These are typically commercial remote providers for a CI system for your
    project.
    Common examples include Azure DevOps, GitHub, and GitLab.
    This project uses GitHub for examples, however advice on principles for
    your build applies to any devops platform while features and details vary.
  </dd>

  <dt>Shift security left</dt>
  <dd>
    The concept of moving security to a <em>first-class concern</em>, and
    exposing security issues as early as sensible during development, and with
    as much automation as feasible.
    "Left" here means towards local development (if you picture your build as
    a pipeline moving from left to right).
    Examples include: checking project dependencies for known vulnerabilities,
    and calling out suspect code patterns or API usage.
    This project relies on <em>static analysis</em> and <em>dependency
    checking</em> to spot potential vulnerabilies locally, and again in CI, so
    that developers can address these before sharing work with users.
  </dd>

  <dt>Software supply chain</dt>
  <dd>
    There are many definitions such as 
    <a
    href="https://www.redhat.com/en/topics/security/what-is-software-supply-chain-security"><em>What
    is software supply chain security?</em></a> (RedHat).
    This writing understands <em>Software Supply Chain</em> to be evidence you
    show for <b>confidence</b> in software built locally and in CI.
    That evidence is artifacts and reporting constructed automatically as part
    of your build.
  </dd>

  <dt>Static analysis</dt>
  <dd>
    These are automation tools&mdash;part of your build process&mdash;that
    automatically check for quality and security concerns without manual
    effort.
    Automation is key here.
    The tools may run directly against project configuration, against source
    code, during compilation, or in steps after compilation.
    Examples include: code style, design constraints, known dependency
    vulnerabilities, suspect logic or missing corner case handling, use of
    outdated APIs etc.
  </dd>
</dl>

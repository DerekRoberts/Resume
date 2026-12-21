# Derek Roberts

[github.com/derekroberts](https://github.com/derekroberts) | [linkedin.com/in/derekroberts](https://www.linkedin.com/in/derekroberts/)

## Experience

### BC Ministry of Citizens' Services, Forestry Digital Services
**DevOps Specialist** | *Feb 2018 – Present*

Develop and maintain applications, tooling and infrastructure. Automation with GitHub Actions and deployment to Red Hat OpenShift (enterprise Kubernetes). Most projects are public.

#### Core platform

* **Shared CI/CD platform** ([bcgov/actions](https://github.com/bcgov/actions), [bcgov/actions-openshift](https://github.com/bcgov/actions-openshift)) — fragmented, per-team pipelines → authored the standalone actions ([builder-ghcr](https://github.com/bcgov/action-builder-ghcr), [deployer-openshift](https://github.com/bcgov/action-deployer-openshift), [test-and-analyse](https://github.com/bcgov/action-test-and-analyse), [pr-description-add](https://github.com/bcgov/action-pr-description-add), [get-pr](https://github.com/bcgov/action-get-pr), [oc-runner](https://github.com/bcgov/action-oc-runner), [crunchy](https://github.com/bcgov/action-crunchy), [diff-triggers](https://github.com/bcgov/action-diff-triggers), [quickstart-openshift-helpers](https://github.com/bcgov/quickstart-openshift-helpers)) used by hundreds of repositories, then authored their consolidation into two suites with consumers migrating mechanically via Renovate → 20+ actions covering build, deploy, PR validation, security scanning, notifications and cleanup; builder used by 220+ repositories ([current](https://github.com/bcgov/actions/network/dependents?package_id=UGFja2FnZS03MTU0NjY5MTc5), [legacy](https://github.com/bcgov/action-builder-ghcr/network/dependents)), generating Syft SBOMs (CycloneDX, SPDX). Shipped v1.0.0 of both suites in December 2026 with a stability promise for supported actions and canary-soaked releases
* **[QuickStart for OpenShift](https://github.com/bcgov/quickstart-openshift)** — authored and maintain the standard BC government starter template for rapid application modernization (PR pipelines, sandboxed PR environments, analysis/coverage, security scanning, unit and end-to-end tests, image promotion, dependency updates); ministry-leading PR-based pipeline, co-presented to the DevOps Guild and at other government meetings; template pattern is portable to other clouds (Azure/AWS) — build or fork the QuickStart rather than starting pipelines from scratch; companion [quickstart-openshift-modules](https://github.com/bcgov/quickstart-openshift-modules) provides pluggable Java (Quarkus/GraalVM), Java+Oracle and Python (FastAPI) backends for the template
* Cut teams' typical initial application deployment time from several weeks to under an hour with QuickStart, with automated, consistent and repeatable deployments
* Addressed the shortage of DevOps Specialists by creating tooling to administer multiple projects
* **[Renovate Config](https://github.com/bcgov/renovate-config)** — stale dependencies across the estate → lead the shared Mend Renovate configuration → [120+ repositories](https://github.com/search?q=org%3Abcgov+path%3Arenovate.json+%22bcgov%2Frenovate-config%22&type=code) on automated updates, canaries on a zero-day wait, seven-day soak for the rest, major updates automerged except database images

#### Maintenance Mode

* **Maintenance Mode Automation** — sustainment applications still need security and dependency updates long after active development ends → developed a hands-off system, built into QuickStart and driven by the shared Renovate configuration, that automates the majority of updates (canary-soaked, seven-day soak for the rest, major updates automerged except database images) → applications stay patched on autopilot across the product lifecycle, with developer involvement limited to critical issues, drastically reducing labour cost and making modernization sustainable after launch

#### Supporting platform and delivery tooling

* **[GitHub Project Automator](https://github.com/bcgov/project-automator)** — project boards drifted from reality → lead automations for issue/PR intake, sprint stamping and status sync → boards stay current across hundreds of items
* **GitHub administration** — administer the bcgov-nr organization, including AI credit allocations and organization-wide agent instructions, with its contents being transitioned out; repository governance and CODEOWNERS; branch protection, rulesets and security policies baked into QuickStart — its `setup-github.sh` applies the main ruleset (required status checks, CodeQL gate, private vulnerability reporting) to each new repository, rather than org-level rulesets
* **Build and artifact management** — GitHub Actions and GHCR image builds with SBOM generation, image promotion/retagging between environments, extensive Docker Hub container publishing; Open Container Initiative (OCI)-compliant container images authored via Dockerfiles/Containerfiles, developed with Podman/Docker and deployed to OpenShift; npm and Maven packages consumed in builds (Maven-based Java builds worked on with AI assistance); worked with JFrog Artifactory
* **[nr-containers](https://github.com/bcgov/nr-containers) / [nr-metabase](https://github.com/bcgov/nr-metabase)** — supporting container platform: imported/mirrored container images for other applications, with Metabase deployed as a reporting container for those apps rather than a standalone application
* **Terraform / AWS (support)** — supported Terraform-managed AWS infrastructure on [nr-forests-access-management](https://github.com/bcgov/nr-forests-access-management) (CloudFront, WAF, API Gateway, Aurora, Lambda) in a support role, alongside Terraform Associate and AWS Cloud Practitioner certifications
* **Security tooling and reporting** — OWASP ZAP scanning, Trivy container/dependency scanning, CodeQL analysis and SARIF reporting into GitHub code scanning across the platform and applications, alongside automated penetration testing, static analysis, coverage and dependency analysis (see Forestry applications)
* **Certificate lifecycle** — authored [cert-keeper](https://github.com/bcgov/actions-openshift/tree/main/cert-keeper), an action that keeps OpenShift Route TLS certificates valid with automated Let's Encrypt issuance/renewal (no Service Desk ticket or paid certificate per renewal, as lifetimes shrink toward 47 days), paired with [nr-cert-monitor](https://github.com/bcgov/nr-cert-monitor), a declarative weekly monitor that checks Natural Resources production vanity URLs via TLS handshakes and opens/updates idempotent alert issues before expiry

#### AI workflows and guardrails

* **[Action Repo Reporter](https://github.com/bcgov/action-repo-reporter)** — security posture was scattered → built a monthly assessment pipeline across Forestry Digital Services public repositories: deterministic scanners and GitHub security alerts, scripts compile findings and scores, plus a bounded least-privilege agentic triage step that groups findings and drafts remediation for human review — citation-validated (invented or uncited claims are rejected), token- and deadline-capped, deterministic scoring keeps authority, published by pull request with human merge control
* **AI-assisted development guardrails** — strict lint (actionlint, ShellCheck) and title validation, canary-soaked releases, adversarial review for gate/workflow/data-touching changes, automated PR feedback handling; AI coding agents inside tested, reversible pipelines with human merge control
* **AI-era testing strategy** — AI-generated and AI-assisted changes are treated as untrusted until tested: extensive automated test suites grow with the system, every break or edge case found in production or review becomes a regression test, and changes run in production-like pull-request environments and on a permanent canary group before wide rollout, so failures surface in test rather than in production
* **Agentic workflows operated (Muse, Grok Bots)** — Muse for monitoring dashboards, briefings, reporting, specifications and PR feedback follow-up, Grok Bots for automatic issue pickup; agents prepare checked options and draft work inside tested, reversible pipelines, deterministic scripts handle comparisons against known state, and human approval/merge control stays with the maintainer

#### Forestry applications — lead developer

End to end: start new applications, turn around troubled ones and move mature ones into maintenance mode. Several adopted after other teams stalled:

* *Public-facing and operations:* [nr-fom](https://github.com/bcgov/nr-fom) (Forestry Operations Map — public map, API, pipeline), [pubcode](https://github.com/bcgov/pubcode) (public code asset management), [nr-old-growth](https://github.com/bcgov/nr-old-growth) (old growth field verification), [nr-seedtransfer-map](https://github.com/bcgov/nr-seedtransfer-map) (seed transfer mapping)
* *Data and internal services:* [nr-hydrometric-rating-curve](https://github.com/bcgov/nr-hydrometric-rating-curve) (stage/discharge datasets, rating models), [nr-epd-organics-info](https://github.com/bcgov/nr-epd-organics-info), [signature-verifier](https://github.com/bcgov/signature-verifier), [nr-forest-client-commons](https://github.com/bcgov/nr-forest-client-commons), [nr-mof-db](https://github.com/bcgov-c/nr-mof-db) (private), [nr-oracle-service](https://github.com/bcgov/nr-oracle-service)
* *Completed:* [nr-results-exam](https://github.com/bcgov/nr-results-exam) — RESULTS exam application, since decommissioned and archived
* *Architecture:* developed secure and extensible application architectures: APIs, frontends, backends, databases
* *Security:* automated penetration testing, static analysis, coverage and dependency analysis; internal-to-external service transitions and hardening; task-scoped service accounts limiting breach severity. November 2023 NRIDS Spotlight Award

#### Community and advisory

* **[The Equity Maturity Model](https://github.com/Equitizers/Equity-Model)** — subject matter expert

### BC General Employees' Union (BCGEU)
**Shop Steward** | *Dec 2025 – Present*

Represent and advise members on collective agreement rights, benefits and workplace issues.

* **[Vexilon](https://github.com/MinionTech/vexilon)** ([live](https://bcgeu-navigator.hf.space)) — sole developer of an independent steward product: live Chainlit retrieval-augmented generation app (Qwen 3, FAISS) over collective agreements, statutes and steward resources, with structured scope/report responses (answered/partial/out/refer; citations as data), tiered suitability evaluation gates (~50 prompts; hard core gates merges, full suite nightly, TEST evaluation gates PROD promotion on Hugging Face Spaces), privacy-by-design under BC PIPA (ephemeral sessions; privacy-respecting GoatCounter analytics keeping only minimal aggregate usage data), plus a Grievance Builder wizard → shared with other stewards in early adoption; BCGEU is aware, not a formal endorsement or adoption
* **Informal steward tech support** — online surveys, Google Groups and general technology help for stewards and members

### MinionTech
**Full Stack Contractor / Owner** | *Apr 2008 – Apr 2018*

#### Health data — Health Data Coalition / Physicians Data Collaborative
**DevOps / Systems Analyst** | *Oct 2014 – Apr 2018*

Designed and deployed a growing, privacy-critical, multi-vendor analytic network with 75 participating doctors and 225,000 patients. Led containerization, automation and recovery across server, endpoint and development stacks.

* **Analytic Bridge** — authored the parallel/in-place transition from legacy to next-generation analytics tools
* **MapReduce API overhaul** — introduced retroactive (point-in-time) querying → query authoring time down 90%, database calls down 75%, supported query types expanded, collected data quadrupled (4x)
* **Clinic and cloud platform** — built cloud and clinic solutions for electronic medical record products, including OSCAR and Osler, used in 35% of BC family physicians' offices → endpoint hardware cost down 80%, distribution cost down 90%
* **Disaster recovery** — recovered all data with minimal downtime in an actual disaster

#### BC Ministry of Social Development and Poverty Reduction
**Technical Lead / Packager (via Quartech Systems, Ltd.)** | *Sep 2013 – Oct 2014*

* Discovered and reported a record-leaking flaw exposing 6-million+ documents in a multi-ministry system
* Took over a behind-schedule Windows 7 refresh and finished early and under budget
* Packaged and remediated 12 line-of-business applications; wrote user deployment guides and supplied software for 5 smaller deployments

#### Mitochondrion Group
**Systems Analyst / Webmaster** | *Apr 2011 – June 2011, May 2014 – Oct 2014*

Architected and deployed systems, website and infrastructure for a startup medical advertising agency.

#### BC Ministry of Children and Family Development
**Packager (via TP Systems)** | *Sep 2008 – Aug 2009*

* Packaged and remediated 24 line-of-business applications, saving $240,000 vs outsourcing
* Largest packages, such as Adobe Acrobat Reader, distributed to 30,000+ workstations

#### Various
**Technical Support Analyst / Webmaster** | *Apr 2008 – Oct 2014*

### McCann Canada (formerly MacLaren McCann)
**Technical Support Specialist** | *July 2001 – Apr 2008*

* Led migration/rollout teams in multi-agency infrastructure consolidation, saving millions of dollars
* Introduced in-house onboarding and training for 500+ staff (BlackBerry PDAs, printers, LANs)
* Ran two successful emergency virus containment teams, preventing significant downtime
* Restored $15,000 in hardware; raised over $2,000 in annual United Way fundraisers

## Education

**University of Victoria** — Bachelor of Science in Mathematics and Computer Science | *2013*

## Skills

* **Languages:** Bash, JavaScript/TypeScript, Node.js, Python
* **Platforms and tools:** OpenShift/Kubernetes, Docker/Podman, GitHub Actions, Git, Linux, Hugging Face, actionlint, ShellCheck
* **Databases:** PostgreSQL/PostGIS, MongoDB
* **Security:** OWASP ZAP, SonarCloud, Syft, gitleaks
* **Frameworks supported:** Angular, NestJS, React, Express, Django
* **Testing:** Jest, Playwright, pytest

## Certifications

* **Navigating AI: A Practical Guide for Public Servants** — Institute of Public Administration of Canada (2025)
* **Certified Scrum Product Owner (CSPO)** — Scrum Alliance (2022)
* **Supervising in the BC Public Sector** — BC Public Service Agency (2022)
* **HashiCorp Certified: Terraform Associate** — HashiCorp (2021)
* **AWS Certified Cloud Practitioner** — Amazon Web Services (2021)

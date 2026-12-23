# Derek Roberts

[derek.roberts@gmail.com](mailto:derek.roberts@gmail.com) | [github.com/derekroberts](https://github.com/derekroberts) | [linkedin.com/in/derekroberts](https://www.linkedin.com/in/derekroberts/)

## Experience

### BC Ministry of Citizens' Services, Forestry Digital Services
**DevOps Specialist** | *Feb 2018 – Present*

Develop and maintain applications, tooling and infrastructure. Automation with GitHub Actions and deployment to Red Hat OpenShift (IBM enterprise Kubernetes). Most projects are public.

#### Core platform

* **Shared CI/CD platform** ([bcgov/actions](https://github.com/bcgov/actions), [bcgov/actions-openshift](https://github.com/bcgov/actions-openshift)) — Built the standalone actions ([builder-ghcr](https://github.com/bcgov/action-builder-ghcr), [deployer-openshift](https://github.com/bcgov/action-deployer-openshift), [test-and-analyse](https://github.com/bcgov/action-test-and-analyse), [pr-description-add](https://github.com/bcgov/action-pr-description-add), [get-pr](https://github.com/bcgov/action-get-pr), [oc-runner](https://github.com/bcgov/action-oc-runner), [crunchy](https://github.com/bcgov/action-crunchy), [diff-triggers](https://github.com/bcgov/action-diff-triggers), [quickstart-openshift-helpers](https://github.com/bcgov/quickstart-openshift-helpers)) used by hundreds of repositories, then consolidated them into two suites. Consumers migrate systematically via Renovate.
* The suites provide 20+ actions for build, deploy, PR validation, security scanning, notifications and cleanup. The builder is used by 220+ repositories ([current](https://github.com/bcgov/actions/network/dependents?package_id=UGFja2FnZS03MTU0NjY5MTc5), [legacy](https://github.com/bcgov/action-builder-ghcr/network/dependents)) and generates Syft SBOMs (CycloneDX, SPDX). Shipped v1.0.0 of both suites in December 2026, with a stability promise for supported actions and canary-soaked releases.
* **[QuickStart for OpenShift](https://github.com/bcgov/quickstart-openshift)** — Created and maintain the standard BC government starter template for rapid application modernization, revolving around a PR-based GHCR pipeline that promotes images from PR environments through TEST to PROD. Includes sandboxed PR environments, analysis and coverage, security scanning, unit and end-to-end tests and dependency updates. The template pattern is portable to other clouds (Azure/AWS). Teams consume the template rather than starting apps and pipelines from scratch.
* **[quickstart-openshift-modules](https://github.com/bcgov/quickstart-openshift-modules)** — Companion modules providing pluggable Java (Quarkus/GraalVM), Java+Oracle and Python (FastAPI) backends for QuickStart.
* Cut teams' typical initial application deployment time from several weeks to under an hour with QuickStart, through automated, consistent and repeatable deployments.
* Built tooling to administer multiple projects with minimal DevOps resources.
* **[Renovate Config](https://github.com/bcgov/renovate-config)** — Lead the shared Mend Renovate configuration keeping [120+ repositories](https://github.com/search?q=org%3Abcgov+path%3Arenovate.json+%22bcgov%2Frenovate-config%22&type=code) on automated updates: canaries on a zero-day wait, a seven-day soak for the rest, and major updates automerged except database images.

#### Maintenance Mode

* **Maintenance Mode Automation** — Built a hands-off update system into QuickStart, driven by the shared Renovate configuration, so sustainment applications stay patched long after active development ends. Developer involvement is limited to critical issues.

#### Supporting platform and delivery tooling

* **[GitHub Project Automator](https://github.com/bcgov/project-automator)** — Lead automations for issue/PR intake, sprint stamping and status sync, keeping project boards current across hundreds of items.
* **GitHub administration** — Administer the bcgov-nr organization, including AI credit allocations and organization-wide agent instructions. Set repository governance and CODEOWNERS standards.
* QuickStart's `setup-github.sh` applies branch protection, the main ruleset (required status checks, CodeQL gate, private vulnerability reporting) and security policies to each new repository.
* **Build and artifact management** — GitHub Actions and GHCR image builds with SBOM generation and image promotion/retagging between environments. Extensive Docker Hub container publishing.
* Author Open Container Initiative (OCI)-compliant container images via Dockerfiles/Containerfiles, developed with Podman/Docker and deployed to OpenShift. Consume npm and Maven packages in builds. Moved teams from JFrog Artifactory to GHCR (GitHub Container Registry) for container images.
* **[nr-containers](https://github.com/bcgov/nr-containers) / [nr-metabase](https://github.com/bcgov/nr-metabase)** — Maintain imported/mirrored container images for other applications and deploy Metabase for application reporting.
* **Security tooling and reporting** — OWASP ZAP scanning, Trivy container/dependency scanning, CodeQL analysis and SARIF reporting into GitHub code scanning across the platform and applications.
* **Certificate lifecycle** — Built [cert-keeper](https://github.com/bcgov/actions-openshift/tree/main/cert-keeper) to automate certificate issuance and renewal for OpenShift Routes, supporting SwissSign (the BC government official choice) and self-requested Let's Encrypt certificates, eliminating manual tickets as lifetimes shrink toward 47 days.
* **[nr-cert-monitor](https://github.com/bcgov/nr-cert-monitor)** — Declarative weekly monitor that checks Natural Resources production vanity URLs via TLS handshakes and opens or updates idempotent alert issues before expiry.

#### AI workflows and guardrails

* **[Action Repo Reporter](https://github.com/bcgov/action-repo-reporter)** — Built a monthly security assessment pipeline across Forestry Digital Services public repositories. Deterministic scanners and GitHub security alerts feed scripts that compile findings and scores.
* A bounded, least-privilege agentic triage step groups findings and drafts remediation for human review. It is citation-validated (invented or uncited claims are rejected), token- and deadline-capped, and published by pull request with human merge control; deterministic scoring keeps authority.
* **AI-assisted development guardrails** — Strict lint (actionlint, ShellCheck) and title validation, canary-soaked releases, adversarial review for gate/workflow/data-touching changes and automated PR feedback handling. AI coding agents work inside tested, isolated and sandboxed pipelines, contained outside production, with human merge control.
* **Automated verification** — Treat AI-generated and AI-assisted changes as untrusted until tested. Test suites grow with the system, every break or edge case found in production or review becomes a regression test, and changes run in production-like pull-request environments and on a permanent canary group before wide rollout.
* **Agentic workflows** — Operate AI agents, currently including Antigravity Automations, for orchestration and judgment across monitoring, briefings, reporting, specifications, issue pickup and PR feedback follow-up; tool choice varies by task. Deterministic scripts handle repeatable checks and comparisons against known state affordably and reproducibly, agents prepare checked options and draft work inside tested, isolated and sandboxed pipelines, contained outside production, and human approval/merge control stays with the maintainer.

#### Forestry applications — full stack developer

Full-stack delivery from greenfield builds and project turnarounds through handoff to maintenance mode. Often take over and maintain existing projects, so coding is more often fixes than new features. Several adopted after other teams started:

* *Public-facing and operations:* [nr-fom](https://github.com/bcgov/nr-fom) (Forestry Operations Map), [pubcode](https://github.com/bcgov/pubcode) (public code asset management), [nr-old-growth](https://github.com/bcgov/nr-old-growth) (old growth field verification), [nr-epd-organics-info](https://github.com/bcgov/nr-epd-organics-info), [nr-seedtransfer-map](https://github.com/bcgov/nr-seedtransfer-map) (seed transfer mapping)
* *Data and internal services:* [nr-hydrometric-rating-curve](https://github.com/bcgov/nr-hydrometric-rating-curve) (stage/discharge datasets, rating models), [signature-verifier](https://github.com/bcgov/signature-verifier), [nr-forest-client-commons](https://github.com/bcgov/nr-forest-client-commons), [nr-mof-db](https://github.com/bcgov-c/nr-mof-db) (private), [nr-oracle-service](https://github.com/bcgov/nr-oracle-service)
* *Completed:* [nr-results-exam](https://github.com/bcgov/nr-results-exam) — RESULTS exam application, since decommissioned and archived
* *Architecture:* Develop secure and extensible application architectures: APIs, frontends, backends and databases.
* *Security:* Automated penetration testing, static analysis, coverage and dependency analysis; internal-to-external service transitions and hardening; task-scoped service accounts limiting breach severity. November 2023 NRIDS Spotlight Award.

#### Community and advisory

* **[The Equity Maturity Model](https://github.com/Equitizers/Equity-Model)** — Subject matter expert.

### BC General Employees' Union (BCGEU)
**Shop Steward** | *Dec 2025 – Present*

Represent and advise members on collective agreement rights, benefits and workplace issues.

* **Informal steward tech support** — Online surveys, Google Groups and general technology help for stewards and members.

### Independent project
**[Vexilon](https://github.com/MinionTech/vexilon)** ([live](https://bcgeu-navigator.hf.space)) | *Sole developer*

Retrieval-augmented generation app that helps union stewards search collective agreements, statutes and steward resources. Independent of BCGEU; shared with other stewards in early adoption.

* **Application** — Chainlit, Qwen 3 and FAISS, with structured responses, citations as data and a Grievance Builder wizard.
* **Evaluation gates** — About 50 prompts in tiers: core gates block merges, the full suite runs nightly, and TEST evaluation gates PROD promotion on Hugging Face Spaces.
* **Privacy** — Ephemeral sessions and minimal, aggregate-only usage analytics.

### MinionTech
**Full Stack Contractor / Owner** | *Apr 2008 – Apr 2018*

#### Health data — Health Data Coalition / Physicians Data Collaborative
**DevOps / Systems Analyst** | *Oct 2014 – Apr 2018*

Designed and deployed a growing, privacy-critical, multi-vendor analytic network with 75 participating doctors and 225,000 patients. Led containerization, automation and recovery across server, endpoint and development stacks.

* **Analytic Bridge** — Authored the parallel/in-place transition from legacy to next-generation analytics tools.
* **MapReduce API overhaul** — Introduced retroactive (point-in-time) querying, cutting query authoring time 90% and database calls 75%, expanding supported query types and quadrupling collected data (4x).
* **Clinic and cloud platform** — Built cloud and clinic solutions for electronic medical record products, including OSCAR and Osler, used in 35% of BC family physicians' offices, cutting endpoint hardware cost 80% and distribution cost 90%.
* **Disaster recovery** — Recovered all data with minimal downtime in an actual disaster.

#### BC Ministry of Social Development and Poverty Reduction
**Technical Lead / Packager (via Quartech Systems, Ltd.)** | *Sep 2013 – Oct 2014*

* Discovered and reported a record-leaking flaw exposing 6-million+ documents in a multi-ministry system.
* Took over a behind-schedule Windows 7 refresh and finished early and under budget.
* Packaged and remediated 12 line-of-business applications; wrote user deployment guides and supplied software for 5 smaller deployments.

#### Mitochondrion Group
**Systems Analyst / Webmaster** | *Apr 2011 – June 2011, May 2014 – Oct 2014*

Architected and deployed systems, website and infrastructure for a startup medical advertising agency.

#### BC Ministry of Children and Family Development
**Packager (via TP Systems)** | *Sep 2008 – Aug 2009*

* Packaged and remediated 24 line-of-business applications, saving $240,000 vs outsourcing.
* Largest packages, such as Adobe Acrobat Reader, distributed to 30,000+ workstations.

#### Various
**Technical Support Analyst / Webmaster** | *Apr 2008 – Oct 2014*

Technical support and webmaster work for multiple clients.

### McCann Canada (formerly MacLaren McCann)
**Technical Support Specialist** | *July 2001 – Apr 2008*

* Led migration/rollout teams in multi-agency infrastructure consolidation, saving millions of dollars.
* Introduced in-house onboarding and training for 500+ staff (BlackBerry PDAs, printers, LANs).
* Ran two successful emergency virus containment teams, preventing significant downtime.
* Restored $15,000 in hardware.
* Raised over $2,000 in annual United Way fundraisers.

## Education

**University of Victoria** — Bachelor of Science in Mathematics and Computer Science | *2013*

## Skills

* **Languages:** Bash, JavaScript/TypeScript, Node.js, Python
* **Platforms and tools:** OpenShift/Kubernetes, Docker/Podman, GitHub Actions, Git, Linux, Hugging Face, actionlint, ShellCheck
* **Databases:** PostgreSQL/PostGIS, MongoDB
* **Security:** OWASP ZAP, Trivy, CodeQL, SonarCloud, Syft, gitleaks
* **Frameworks supported:** Angular, NestJS, React, Express, Django
* **Testing:** Jest, Playwright, pytest

## Certifications

* **Navigating AI: A Practical Guide for Public Servants** — Institute of Public Administration of Canada (2025)
* **Certified Scrum Product Owner (CSPO)** — Scrum Alliance (2022)
* **Supervising in the BC Public Sector** — BC Public Service Agency (2022)
* **HashiCorp Certified: Terraform Associate** — HashiCorp (2021)
* **AWS Certified Cloud Practitioner** — Amazon Web Services (2021)

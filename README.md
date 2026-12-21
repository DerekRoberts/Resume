# Derek Roberts

[github.com/derekroberts](https://github.com/derekroberts) | [linkedin.com/in/derekroberts](https://www.linkedin.com/in/derekroberts/)

## Experience

### BC Ministry of Citizens' Services, Forestry Digital Services
**DevOps Specialist** | *Feb 2018 – Present*

Develop and maintain applications, tooling and infrastructure, with automation in GitHub Actions and deployment to Red Hat OpenShift (Kubernetes). Most projects are public.

#### Core platform

* **Shared CI/CD platform** ([bcgov/actions](https://github.com/bcgov/actions), [bcgov/actions-openshift](https://github.com/bcgov/actions-openshift)) — replaced fragmented, per-team pipelines with 20+ shared GitHub Actions covering build, deploy, PR validation, security scanning, notifications and cleanup. The container builder is used by 200+ repositories ([current](https://github.com/bcgov/actions/network/dependents?package_id=UGFja2FnZS03MTU0NjY5MTc5), [legacy](https://github.com/bcgov/action-builder-ghcr/network/dependents); December 2026)
* **Platform consolidation** — authored the original standalone actions, including [builder-ghcr](https://github.com/bcgov/action-builder-ghcr), [deployer-openshift](https://github.com/bcgov/action-deployer-openshift) and [test-and-analyse](https://github.com/bcgov/action-test-and-analyse), then consolidated them into two suites. Released v1.0.0 of both in December 2026; consumers are migrating via Renovate
* **[QuickStart for OpenShift](https://github.com/bcgov/quickstart-openshift)** — authored and maintain a BC government starter template with sandboxed pull request environments, unit and end-to-end tests, coverage, security scanning, image promotion and dependency updates. Co-presented to the DevOps Guild and at other government meetings. Companion [modules](https://github.com/bcgov/quickstart-openshift-modules) provide pluggable Java (Quarkus/GraalVM), Java+Oracle and Python (FastAPI) backends
* **Deployment time** — QuickStart cut a team's typical initial application deployment from several weeks to under an hour, with automated, consistent and repeatable deployments
* **GitHub administration** — administer the bcgov-nr organization, including AI credit allocations, organization-wide agent instructions, repository governance and CODEOWNERS; its contents are being transitioned out. Built rulesets, required status checks, a CodeQL gate and private vulnerability reporting into QuickStart's repository setup script
* **[Renovate Config](https://github.com/bcgov/renovate-config)** — lead the shared Mend Renovate configuration that keeps dependencies current across [120+ repositories](https://github.com/search?q=org%3Abcgov+path%3Arenovate.json+%22bcgov%2Frenovate-config%22&type=code), with a seven-day soak and automerge that includes major updates, except database images

#### Maintenance Mode

* **Maintenance Mode Automation** — developed a system, built into QuickStart and driven by the shared Renovate configuration, that keeps sustainment applications patched after active development ends. Automates the majority of security and dependency updates, reducing labour cost and limiting developer involvement to critical issues

#### Security, delivery and support

* **Security tooling and reporting** — automated penetration testing with OWASP ZAP; Trivy and CodeQL scanning, with SARIF reporting into GitHub code scanning, plus static analysis, coverage and dependency analysis across the platform and applications
* **Certificate lifecycle** — authored [cert-keeper](https://github.com/bcgov/actions-openshift/tree/main/cert-keeper), an action that automates Let's Encrypt issuance and renewal for OpenShift Routes, and [nr-cert-monitor](https://github.com/bcgov/nr-cert-monitor), a weekly monitor that opens alert issues before production certificates expire
* **Build and artifact management** — Open Container Initiative (OCI)-compliant container images authored via Dockerfiles/Containerfiles, developed with Podman/Docker, built with GitHub Actions, published to GHCR with Syft SBOMs (CycloneDX, SPDX) and to Docker Hub, and promoted between environments; npm and Maven packages consumed in builds (Maven-based Java builds worked on with AI assistance); worked with JFrog Artifactory
* **[nr-containers](https://github.com/bcgov/nr-containers) / [nr-metabase](https://github.com/bcgov/nr-metabase)** — supporting container platform: mirrored container images for other applications, with Metabase deployed as their reporting container
* **Terraform / AWS (support)** — supported [nr-forests-access-management](https://github.com/bcgov/nr-forests-access-management), a Terraform-managed AWS application (CloudFront, WAF, API Gateway, Aurora, Lambda)
* **[GitHub Project Automator](https://github.com/bcgov/project-automator)** — lead automations for issue and PR intake, sprint stamping and status sync across project boards

#### AI workflows and guardrails

* **[Action Repo Reporter](https://github.com/bcgov/action-repo-reporter)** — built a monthly security assessment pipeline across Forestry Digital Services public repositories. Deterministic scripts scan and score; a least-privilege AI step groups findings and drafts remediation, with citation validation, token and time caps, and human review by pull request
* **AI-assisted development guardrails** — strict linting (actionlint, ShellCheck) and title validation, canary-soaked releases, adversarial review for gate, workflow and data changes, and human control of merges
* **AI-era testing strategy** — AI-generated changes are treated as untrusted until tested: automated suites grow as breaks and edge cases become regression tests, and changes run in production-like pull request environments and on a permanent canary group before wide rollout
* **Agentic workflows operated (Muse, Grok Bots)** — Muse for monitoring dashboards, briefings, reporting, specifications and PR feedback follow-up; Grok Bots for automatic issue pickup. Agents draft work inside tested, reversible pipelines, with human approval of merges

#### Forestry applications — startup, recovery and sustainment

Lead developer across the application lifecycle: start new applications, turn around troubled ones, and move mature ones into maintenance mode. Inherited many of these in poor condition and did the heavy work to repair and stabilize them:

* *Public-facing and operations:* [nr-fom](https://github.com/bcgov/nr-fom) (Forestry Operations Map — public map, API, pipeline), [pubcode](https://github.com/bcgov/pubcode) (public code asset management), [nr-old-growth](https://github.com/bcgov/nr-old-growth) (old growth field verification), [nr-seedtransfer-map](https://github.com/bcgov/nr-seedtransfer-map) (seed transfer mapping)
* *Data and internal services:* [nr-hydrometric-rating-curve](https://github.com/bcgov/nr-hydrometric-rating-curve) (stage/discharge datasets, rating models), [nr-epd-organics-info](https://github.com/bcgov/nr-epd-organics-info), [signature-verifier](https://github.com/bcgov/signature-verifier), [nr-forest-client-commons](https://github.com/bcgov/nr-forest-client-commons), [nr-mof-db](https://github.com/bcgov-c/nr-mof-db) (private), [nr-oracle-service](https://github.com/bcgov/nr-oracle-service)
* *Completed:* [nr-results-exam](https://github.com/bcgov/nr-results-exam) — RESULTS exam application, since decommissioned and archived
* *Hardening:* internal-to-external service transitions and task-scoped service accounts
* *Recognition:* NRIDS Spotlight Award, November 2023

#### Community and advisory

* **[The Equity Maturity Model](https://github.com/Equitizers/Equity-Model)** — subject matter expert

### BC General Employees' Union (BCGEU)
**Shop Steward** | *Dec 2025 – Present*

Represent and advise members on collective agreement rights, benefits and workplace issues.

* **Informal steward tech support** — online surveys, Google Groups and general technology help for stewards and members

### Independent project
**[Vexilon](https://github.com/MinionTech/vexilon)** ([live](https://bcgeu-navigator.hf.space)) | *Sole developer*

Retrieval-augmented generation app that helps union stewards search collective agreements, statutes and steward resources. Independent of BCGEU; shared with other stewards in early adoption.

* **Application** — Chainlit, Qwen 3 and FAISS, with structured responses, citations as data and a Grievance Builder wizard
* **Evaluation gates** — about 50 prompts in tiers: core gates block merges, the full suite runs nightly, and TEST evaluation gates PROD promotion on Hugging Face Spaces
* **Privacy** — ephemeral sessions and minimal, aggregate-only usage analytics

### MinionTech
**Full Stack Contractor / Owner** | *Apr 2008 – Apr 2018*

#### Health data — Health Data Coalition / Physicians Data Collaborative
**DevOps / Systems Analyst** | *Oct 2014 – Apr 2018*

Privacy-critical, multi-vendor analytic network with 75 participating doctors and 225,000 patients. Led containerization, automation and recovery across server, endpoint and development stacks.

* **Analytic Bridge** — authored the parallel/in-place transition from legacy to next-generation analytics tools
* **MapReduce API overhaul** — introduced retroactive (point-in-time) querying, cutting query authoring time by 90% and database calls by 75%, expanding supported query types and quadrupling collected data
* **Clinic and cloud platform** — built cloud and clinic solutions for electronic medical record products, including OSCAR and Osler, used in 35% of BC family physicians' offices, cutting endpoint hardware cost by 80% and distribution cost by 90%
* **Disaster recovery** — recovered all data with minimal downtime in an actual disaster

#### Other contracts

* **BC Ministry of Social Development and Poverty Reduction — Windows 7 refresh** (Technical Lead / Packager, via Quartech Systems, Ltd.; *Sep 2013 – Oct 2014*) — took over a behind-schedule refresh, finished early and under budget; packaged/remediated 12 line-of-business applications, wrote deployment guides, supplied software for 5 smaller deployments
* **Security discovery** (*during the Windows 7 refresh contract*) — discovered and reported a record-leaking flaw exposing 6-million+ documents in a multi-ministry system
* **Mitochondrion Group — startup systems and web** (Systems Analyst / Webmaster; *Apr 2011 – June 2011, May 2014 – Oct 2014*) — architected and deployed systems, website and infrastructure for a startup medical advertising agency
* **BC Ministry of Children and Family Development — application packaging** (Packager, via TP Systems; *Sep 2008 – Aug 2009*) — packaged/remediated 24 line-of-business applications, saving $240,000 vs outsourcing; distributed to 30,000+ workstations
* **Various** — technical support and webmaster contracts (*Apr 2008 – Oct 2014*)

### McCann Canada (formerly MacLaren McCann)
**Technical Support Specialist** | *July 2001 – Apr 2008*

* Led migration/rollout teams in a multi-agency consolidation of IT departments, servers and infrastructure, saving millions of dollars
* Introduced in-house onboarding and training for 500+ staff (BlackBerry PDAs, printers, LANs)
* Ran two successful emergency virus containment teams, preventing significant downtime

## Education

**University of Victoria** — Bachelor of Science in Mathematics and Computer Science | *2013*

## Skills

* **Languages:** Bash, JavaScript/TypeScript, Node.js, Java, Python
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

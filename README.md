# Derek Roberts

[github.com/derekroberts](https://github.com/derekroberts) | [linkedin.com/in/derekroberts](https://www.linkedin.com/in/derekroberts/)

## Experience

### BC Ministry of Citizens' Services
**DevOps Specialist** | *Feb 2018 – Present*

Development, platform engineering and automation for Forestry Digital Services, on GitHub Actions and Red Hat OpenShift (enterprise Kubernetes). Projects in this role are grouped below; most are public.

#### Platform and delivery tooling

Related projects that together form the shared delivery platform for Forestry Digital Services and, increasingly, the wider BC government:

* **Shared CI/CD platform** — one initiative, from standalone actions to consolidated suites: built the original single-purpose actions — [action-builder-ghcr](https://github.com/bcgov/action-builder-ghcr), [action-deployer-openshift](https://github.com/bcgov/action-deployer-openshift), [action-test-and-analyse](https://github.com/bcgov/action-test-and-analyse), [action-pr-description-add](https://github.com/bcgov/action-pr-description-add), [action-get-pr](https://github.com/bcgov/action-get-pr), [action-oc-runner](https://github.com/bcgov/action-oc-runner), [action-crunchy](https://github.com/bcgov/action-crunchy), [action-diff-triggers](https://github.com/bcgov/action-diff-triggers), [action-sysdig-monitor](https://github.com/bcgov/action-sysdig-monitor) and the [quickstart-openshift-helpers](https://github.com/bcgov/quickstart-openshift-helpers) reusable workflows — used by hundreds of repositories, then consolidated them into [bcgov/actions](https://github.com/bcgov/actions) and [bcgov/actions-openshift](https://github.com/bcgov/actions-openshift), migrating consumers mechanically via Renovate. The consolidated suites carry 20+ actions covering build, deploy, PR validation, security scanning, notifications and cleanup; the builder alone is used by 220+ repositories ([current version](https://github.com/bcgov/actions/network/dependents?package_id=UGFja2FnZS03MTU0NjY5MTc5) and [legacy version](https://github.com/bcgov/action-builder-ghcr/network/dependents)) and generates SBOMs (Syft, CycloneDX and SPDX) for the images it builds. Shipped v1.0.0 of both suites in December 2026, with a stability promise for supported actions; releases soak on a permanent canary group of repositories before wide rollout
* **[QuickStart for OpenShift](https://github.com/bcgov/quickstart-openshift)** — maintainer of the standard starter template for OpenShift applications in the BC government: full-stack starter app with PR-based pipelines, sandboxed PR environments, code analysis/coverage, security scanning, unit and end-to-end testing, image promotion and dependency updating. Ran a ministry-leading pull request-based pipeline, used in many government-promotional talks
* **[Renovate Config](https://github.com/bcgov/renovate-config)** — project lead for the shared Mend Renovate configuration: 100+ repositories on automated dependency updating, with canary repositories on a zero-day wait and a seven-day soak for everyone else, including automerged major updates
* **[GitHub Project Automator](https://github.com/bcgov/project-automator)** — project lead for automations that keep GitHub Projects boards current: intake of issues and pull requests, sprint stamping and status synchronization across hundreds of items
* **[Action Repo Reporter](https://github.com/bcgov/action-repo-reporter)** — built a central dashboard for automated security assessments across Forestry Digital Services public repositories, running deterministic scanners and collecting GitHub security alerts
* Cut initial application deployment time from several weeks to under an hour, with automated, consistent and repeatable deployments

#### Forestry applications (sole primary developer)

End-to-end development and operations — APIs, frontends, backends, databases, pipelines — for 11 applications, several adopted after other teams stalled, grouped by theme:

*Public-facing and operations:*

* [nr-fom](https://github.com/bcgov/nr-fom) — Forestry Operations Map; handled end-to-end, including its public map, API and deployment pipeline
* [pubcode](https://github.com/bcgov/pubcode) — public code asset management for the BC government
* [nr-old-growth](https://github.com/bcgov/nr-old-growth) — old growth field verification
* [nr-seedtransfer-map](https://github.com/bcgov/nr-seedtransfer-map) — seed transfer mapping

*Data and internal services:*

* [nr-hydrometric-rating-curve](https://github.com/bcgov/nr-hydrometric-rating-curve) — upload stage/discharge datasets, develop and optimize hydrometric rating models
* [nr-epd-organics-info](https://github.com/bcgov/nr-epd-organics-info) — organics information service
* [signature-verifier](https://github.com/bcgov/signature-verifier) — standards-based signature verification
* [nr-forest-client-commons](https://github.com/bcgov/nr-forest-client-commons), [nr-metabase](https://github.com/bcgov/nr-metabase), [nr-mof-db](https://github.com/bcgov-c/nr-mof-db), [nr-oracle-service](https://github.com/bcgov/nr-oracle-service)

*Completed and decommissioned:*

* [nr-results-exam](https://github.com/bcgov/nr-results-exam) — RESULTS exam application, since decommissioned and archived

Across these: tightened security with penetration testing, static analysis, code coverage and dependency analysis; reduced attack vectors by transitioning from internal to external services and system hardening; limited breach severity with task-scoped service accounts. Recognized with the November 2023 NRIDS Spotlight Award.

**GitHub Administration and AI-Assisted Development**

* Administer GitHub repositories and organization automation at scale (2018–present): repository governance, CODEOWNERS, branch protection and rulesets, required status checks, code-scanning gates, secret/dependency scanning policies, and reusable workflow standards across the shared platform and application repositories
* Built deterministic guardrails for AI-assisted development: strict lint/title validation, canary-soaked releases, adversarial review standards for gate/workflow/data-touching changes, and automated PR feedback handling — AI coding agents operate inside tested, reversible pipelines with human merge control
* Build and artifact management through GitHub Actions and GHCR: container image builds with SBOM generation, image promotion/retagging between environments, npm-based frontend/backend builds in sole-developer applications, and dependency automation via Renovate across 100+ repositories. Maven-based Java builds have been worked on with AI assistance; no Maven build administration, deep Maven expertise, or JFrog Artifactory experience is claimed
* Infrastructure is OpenShift/Kubernetes-based (2018–present), including deployment automation, PR environments, and hybrid internal/external service patterns. Terraform experience is certification-level (Terraform Associate, 2021) rather than production infrastructure provisioning; no production Azure, AKS, Azure API Management, OCI, or Ansible Tower/AWX experience is claimed, though Azure is an area of interest

#### Community and advisory

* **[The Equity Maturity Model](https://github.com/Equitizers/Equity-Model)** — subject matter expert

---

### BC General Employees' Union (BCGEU)
**Shop Steward** | *Dec 2025 – Present*

Represent and advise members on collective agreement rights, benefits, and workplace issues.

#### [Vexilon](https://github.com/MinionTech/vexilon)

Independent community project, sole developer: a Chainlit web app that helps BCGEU stewards find answers in collective agreements, statutes and steward resources, using retrieval-augmented generation (Qwen 3, FAISS) with privacy-by-design under BC PIPA, plus a Grievance Builder wizard. Actively shared with other stewards. BCGEU is aware of the tool; it is not formally endorsed or adopted.

* [Live deployment](https://bcgeu-navigator.hf.space)

---

### MinionTech, Inc.
**Full Stack Contractor / Owner** | *Apr 2008 – Apr 2018*

Contract projects in this role are grouped below. The most notable contracts were in health data, with the Health Data Coalition and Physicians Data Collaborative.

#### Health data — Health Data Coalition / Physicians Data Collaborative
**DevOps / Systems Analyst** | *Oct 2014 – Apr 2018*

Related health-data projects on a growing privacy-critical, multi-vendor, analytic network servicing 75 doctors and 225,000 patients. Led containerization, automation and recovery for server, endpoint and development stacks.

* **Analytic Bridge** — author; completed the parallel/in-place transition between legacy and next-gen data analytics tools
* **MapReduce API overhaul** — introduced retroactive (point-in-time) querying; cut query authoring time by 90% and database calls by 75%; expanded supported query types and quadrupled (4x) collected data
* **Clinic and cloud platform** — built cloud and clinic-based solutions representing 35% of BC primary-care market; reduced the cost of endpoint hardware 80% and distribution 90%
* **Disaster recovery** — recovered all data and ensured minimal downtime in actual disaster recovery

#### Other contracts

* **BC Ministry of Social Development and Poverty Reduction — Windows 7 refresh** (Technical Lead / Packager, via Quartech Systems, Ltd.; *Sep 2013 – Oct 2014*) — took over behind-schedule refresh project to finish early and under budget; packaged and remediated 12 line-of-business applications, wrote user deployment guides and supplied software for 5 smaller deployments; discovered and reported a record-leaking flaw exposing 6-million+ documents in a multi-ministry system
* **Mitochondrion Group — startup systems and web** (Systems Analyst / Webmaster; *Apr 2011 – June 2011, May 2014 – Oct 2014*) — architected and deployed systems, website and infrastructure for a startup medical advertising agency
* **BC Ministry of Children and Family Development — application packaging** (Packager, via TP Systems; *Sep 2008 – Aug 2009*) — packaged and remediated 24 line-of-business applications, saving $240,000 vs outsourcing; packages distributed to over 30,000 workstations
* **Various — technical support and webmaster contracts** (*Apr 2008 – Oct 2014*)

---

### McCann Canada (formerly MacLaren McCann)
**Technical Support Specialist** | *July 2001 – Apr 2008*

* Led migration and rollout teams in multi-agency infrastructure consolidation, saving millions of dollars
* Introduced in-house onboarding and training, aiding over 500 staff (BlackBerry PDAs, printers, LANs)
* Ran two successful emergency virus containment teams, preventing significant office downtime
* Restored $15,000 in hardware and raised over $2000 in annual United Way fundraisers

---

## Education

### University of Victoria | *2013*
**Bachelor of Science in Mathematics and Computer Science**

## Skills

Contributed to 100+ repositories, with 50+ as DevOps lead.

* **Languages:** Bash, JavaScript/TypeScript, Node.js, Java, Python
* **Platforms and tools:** OpenShift/Kubernetes, Docker/Podman, GitHub Actions, Git, Linux, Hugging Face, ShellCheck
* **Databases:** PostgreSQL/PostGIS, MongoDB
* **Security:** OWASP ZAP, Nuclei, SonarCloud, Sysdig, Syft, gitleaks
* **Frameworks:** Angular, NestJS, React, Express, Django
* **Testing:** Jest, Playwright, pytest

## Certifications

* **Navigating AI: A Practical Guide for Public Servants** — Institute of Public Administration of Canada (2025)
* **Certified Scrum Product Owner (CSPO)** — Scrum Alliance (2022)
* **Supervising in the BC Public Sector** — BC Public Service Agency (2022)
* **HashiCorp Certified: Terraform Associate** — HashiCorp (2021)
* **AWS Certified Cloud Practitioner** — Amazon Web Services (2021)

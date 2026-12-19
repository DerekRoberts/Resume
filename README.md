# Derek Roberts

[github.com/derekroberts](https://github.com/derekroberts) | [linkedin.com/in/derekroberts](https://www.linkedin.com/in/derekroberts/)

## Experience

### BC Ministry of Citizens' Services
**DevOps Specialist** | *Feb 2018 – Present*

Collaborative design, development and automation for Forestry Digital Services. Continuous integration and delivery (CI/CD) with GitHub Actions, backed by Red Hat OpenShift, an enterprise-level Kubernetes container platform.

**DevOps / Platform**

* Built and maintain the shared GitHub Actions platform used across the BC government: [bcgov/actions](https://github.com/bcgov/actions) and [bcgov/actions-openshift](https://github.com/bcgov/actions-openshift) — 20+ actions. The builder action alone is used by 220+ repositories ([current version](https://github.com/bcgov/actions/network/dependents?package_id=UGFja2FnZS03MTU0NjY5MTc5) and [legacy version](https://github.com/bcgov/action-builder-ghcr/network/dependents)), with 100+ repositories on Renovate via [bcgov/renovate-config](https://github.com/bcgov/renovate-config)
* The builder action generates SBOMs (Syft, CycloneDX and SPDX) for the images it builds
* Maintainer of the [QuickStart for OpenShift](https://github.com/bcgov/quickstart-openshift) starter template, the standard starting point for OpenShift applications
* Lead development of tools to deploy open source projects with pull request (PR)-based pipelines and sandboxed development environments, including code analysis/coverage, security, unit testing, image promotion and dependency updating
* Releases are canary-tested on a dedicated group of repositories before wide rollout
* Ran a ministry-leading pull request-based pipeline, used in many government-promotional talks

**Full-Stack Development**

* Sole primary developer on 11 forestry applications — [signature-verifier](https://github.com/bcgov/signature-verifier), [nr-epd-organics-info](https://github.com/bcgov/nr-epd-organics-info), [nr-fom](https://github.com/bcgov/nr-fom), [nr-forest-client-commons](https://github.com/bcgov/nr-forest-client-commons), [nr-hydrometric-rating-curve](https://github.com/bcgov/nr-hydrometric-rating-curve), [nr-metabase](https://github.com/bcgov/nr-metabase), [nr-mof-db](https://github.com/bcgov-c/nr-mof-db), [nr-old-growth](https://github.com/bcgov/nr-old-growth), [nr-oracle-service](https://github.com/bcgov/nr-oracle-service), [nr-seedtransfer-map](https://github.com/bcgov/nr-seedtransfer-map) and [pubcode](https://github.com/bcgov/pubcode) — handling nr-fom end-to-end
* Developed secure and extensible microsystem architectures: APIs, frontends, backends, databases
* Slashed initial application deployment time from several weeks to under an hour
* Greatly reduced frequency and scope of errors with automated, consistent and repeatable deployments
* Tightened security with penetration testing, static analysis, code coverage and dependency analysis
* Decreased vectors for attack by transitioning from internal to external services and system hardening
* Limited potential severity of breaches by employing service accounts, limiting scope by task
* Addressed the shortage of DevOps Specialists by creating tooling to administer multiple projects
* Recognized with November 2023 NRIDS Spotlight Award

**Automations and Tooling**

* Project lead for [GitHub Project Automator](https://github.com/bcgov/project-automator), [Renovate Config](https://github.com/bcgov/renovate-config) and [QuickStart for OpenShift](https://github.com/bcgov/quickstart-openshift)
* Provide an API-based, microservice architecture and support with custom GitHub Actions
* Built [action-repo-reporter](https://github.com/bcgov/action-repo-reporter), a central dashboard for automated security assessments across Forest Digital Services public repositories, running deterministic scanners and collecting GitHub security alerts


**GitHub Administration and AI-Assisted Development**

* Administer GitHub repositories and organization automation at scale (2018–present): repository governance, CODEOWNERS, branch protection and rulesets, required status checks, code-scanning gates, secret/dependency scanning policies, and reusable workflow standards across the shared platform and application repositories
* Built deterministic guardrails for AI-assisted development: strict lint/title validation, canary-soaked releases, adversarial review standards for gate/workflow/data-touching changes, and automated PR feedback handling — AI coding agents operate inside tested, reversible pipelines with human merge control
* Build and artifact management through GitHub Actions and GHCR: container image builds with SBOM generation, image promotion/retagging between environments, npm-based frontend/backend builds in sole-developer applications, and dependency automation via Renovate across 100+ repositories. Maven-based Java builds have been worked on with AI assistance; no Maven build administration, deep Maven expertise, or JFrog Artifactory experience is claimed
* Infrastructure is OpenShift/Kubernetes-based (2018–present), including deployment automation, PR environments, and hybrid internal/external service patterns. Terraform experience is certification-level (Terraform Associate, 2021) rather than production infrastructure provisioning; no production Azure, AKS, Azure API Management, OCI, or Ansible Tower/AWX experience is claimed, though Azure is an area of interest

**Documentation and Support**

* Subject matter expert for [The Equity Maturity Model](https://github.com/Equitizers/Equity-Model)

---

### BC General Employees' Union (BCGEU)
**Shop Steward** | *Dec 2025 – Present*

Represent and advise members on collective agreement rights, benefits, and workplace issues.

**Vexilon**

Independent community project: a Chainlit web app that helps BCGEU stewards find answers in collective agreements, statutes and steward resources, using retrieval-augmented generation (Qwen 3, FAISS) with privacy-by-design under BC PIPA, plus a Grievance Builder wizard. Sole developer. BCGEU is aware of the tool; it is not formally endorsed or adopted. Actively shared with other stewards.

* [MinionTech/vexilon](https://github.com/MinionTech/vexilon)
* [Live deployment](https://bcgeu-navigator.hf.space)

---

### MinionTech, Inc.
**Full Stack Contractor / Owner** | *Apr 2008 – Apr 2018*

#### Health Data Coalition / Physicians Data Collaborative
**DevOps / Systems Analyst** | *Oct 2014 – Apr 2018*

Designed and deployed a growing privacy-critical, multi-vendor, analytic network servicing 75 doctors and 225,000 patients. Led containerization, automation and recovery for server, endpoint and development stacks. Overhauled MapReduce API, introducing retroactive (point-in-time) querying. Author of the Analytic Bridge; completing parallel/in-place transition between legacy and next-gen data analytics tools.

* Cut MapReduce query authoring time by 90% and database calls by 75%
* Expanded the number of supported query types and quadrupled (4x) collected data over my time at HDC
* Built cloud and clinic-based solutions representing 35% of BC primary-care market
* Recovered all data and ensured minimal downtime in actual disaster recovery
* Reduced the cost of endpoint hardware 80% and distribution 90%

#### BC Ministry of Social Development and Poverty Reduction
**Technical Lead / Packager (via Quartech Systems, Ltd.)** | *Sep 2013 – Oct 2014*

* Took over behind-schedule Windows 7 refresh project to finish early and under budget
* Packaged and remediated 12 line-of-business applications; wrote user deployment guides and supplied software for 5 smaller deployments
* Discovered and reported a record-leaking flaw exposing 6-million+ documents in a multi-ministry system

#### Mitochondrion Group
**Systems Analyst / Webmaster** | *Apr 2011 – June 2011, May 2014 – Oct 2014*

Architected and deployed systems, website and infrastructure for a startup medical advertising agency.

#### BC Ministry of Children and Family Development
**Packager (via TP Systems)** | *Sep 2008 – Aug 2009*

* Packaged and remediated 24 line-of-business applications; saved $240,000 vs outsourcing.
* Packages distributed to over 30,000 workstations

#### Various
**Technical Support Analyst / Webmaster** | *Apr 2008 – Oct 2014*

---

### McCann Canada (formerly MacLaren McCann)
**Technical Support Specialist** | *July 2001 – Apr 2008*

* Led migration and rollout teams in multi-agency infrastructure consolidation, saving millions of dollars
* Introduced in-house onboarding and training, aiding over 500 staff (BlackBerry PDAs, printers, LANs)
* Ran two successful emergency virus containment teams; preventing significant office downtime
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

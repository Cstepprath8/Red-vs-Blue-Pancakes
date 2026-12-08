# Challenge brief: Bedrijfswiki

*English summary of the project plan "Kennisborging en AI-ondersteunde Bedrijfswiki voor
MKB Limburg" (Venlo, 4 June 2026). Authoritative source: the PDF in the project.*

## Objective
Develop and implement a secure, company-focused knowledge wiki at pilot companies, where
company-specific knowledge is retained; employees record and reuse knowledge; AI safely
uses validated knowledge; privacy and cybersecurity are designed in from the start; Gilde
Opleidingen develops teaching modules; the architecture is maintainable; and it can be
deployed at different companies. Knowledge is stored **locally (outside the cloud)**.

## Work packages
1. **Inventory**: interviews, inventory of existing docs, risk analysis of knowledge loss. Per company: knowledge map, process map, priority list.
2. **Wiki platform**: select and implement. Options: Confluence, MediaWiki, BookStack, SharePoint Knowledge Base, an AI-enabled option. Criteria: ease of use, cost, AI integration, AVG compliance, rights structure.
3. **Governance and data quality**: probably the most important part (wikis fail when everyone may post everything). Roles: knowledge owner, reviewer, wiki administrator, end user. Process: author, status "Concept", reviewer, owner approves, published, yearly review. Each page: author, owner, last review date, validity period, sources. KPIs: percent validated, percent older than 12 months, usage, search-result satisfaction.
4. **Cybersecurity and privacy**: classification (Public, Internal, Confidential, Highly confidential). Do not store personnel files, medical data, salary. Measures: MFA, SSO, rights management, logging, backup, encryption.
5. **AI application**: make the wiki a reliable AI source. Principle: AI may only answer from validated wiki information, a controlled RAG environment.
6. **Education**: modules on knowledge management, AI and company knowledge, cybersecurity and AVG, data governance, a practical project. Student assignments: inventory, process descriptions, data-quality checks, wiki content, security audits.

## Funding
SLIM scheme fits. Others: MIT, Province of Limburg / LIOF, EU Interreg, LLO-Katalysator, RIF.

## Planning (indicative)
Initiation 1 mo, Inventory 2 mo, Design wiki and governance 2 mo, Implementation 3 mo,
Pilot 3 mo, Education 2 mo, Evaluation 1 mo. About 12 months (phases overlap).

## Expected results
Operational company wikis; a standardised governance process; an AVG and cybersecurity
framework; an AI-ready knowledge environment; a lesson module; a handbook "Knowledge
management for SMEs"; a repeatable approach.

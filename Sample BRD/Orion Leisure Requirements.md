Business Requirement Document (BRD) – End-to-End Salesforce Sales Process Implementation
1. Document Overview
1.1 Client
Orion Leisure & Experiences Pvt. Ltd.
1.2 Implementation Partner
Aztec Automation LLC
1.3 Purpose of the Document
This Business Requirement Document (BRD) defines the end-to-end business requirements for implementing Salesforce Sales Cloud for Orion Leisure & Experiences Pvt. Ltd. The objective is to establish a standardized, scalable, and insight-driven sales process covering the complete Lead-to-Closure lifecycle.
This document serves as the primary source of truth for business needs and will be used as an input for downstream activities such as solution design, configuration, development, testing, and deployment.
________________________________________
2. Business Background & Objectives
2.1 Current Business Challenges
•	Sales processes are inconsistently followed across teams
•	Limited visibility into pipeline health and deal risks
•	Manual tracking of leads, opportunities, and follow-ups
•	Lack of standardized dashboards for sales leadership
•	Decision-making is dependent on individual experience rather than data
2.2 Business Objectives
•	Implement Salesforce Sales Cloud as the single system of record for sales
•	Standardize the Lead-to-Opportunity-to-Closure process
•	Improve pipeline visibility and forecasting accuracy
•	Enable data-driven decision-making for sales leadership
•	Enhance productivity of sales representatives and managers
________________________________________
3. Scope of Implementation
3.1 In-Scope Business Processes
•	Lead Management
•	Account & Contact Management
•	Opportunity Management
•	Sales Pipeline & Forecasting
•	Opportunity Insights & Risk Analysis
•	Reporting & Dashboards
•	Role-Based Access & Security
3.2 Out of Scope (Phase 1)
•	Marketing automation
•	CPQ & pricing automation
•	External data enrichment
•	Partner portal enablement
________________________________________
4. Stakeholders & User Personas
Role	Responsibility
Sales Representative	Lead & opportunity execution
Sales Manager	Deal review & pipeline governance
Sales Head	Forecasting & strategic oversight
Business Operations	Process governance & reporting
IT Admin	System configuration & access
________________________________________
5. High-Level Sales Process Overview
The proposed Salesforce Sales Cloud solution shall support the following end-to-end sales lifecycle:
1.	Lead Capture & Qualification
2.	Lead Conversion to Account, Contact & Opportunity
3.	Opportunity Progression through Sales Stages
4.	Opportunity Review, Risk Assessment & Decision Support
5.	Forecasting & Pipeline Reporting
6.	Opportunity Closure (Won / Lost)
________________________________________
6. High-Level Business Requirements
BR ID	Requirement Name	Priority
BR-01	Account Record Page – Opportunity Stage Graph	High
BR-02	Account & Contact Management	High
BR-03	Opportunity Management	High
BR-04	Opportunity Intelligence & Insights	High
BR-05	Sales Forecasting & Pipeline Reporting	Medium
________________________________________
7. Detailed Business Requirements
________________________________________
7.1 BR-01:Account Record Page – Opportunity Stage Graph
•	The system should display a graphical representation on the Account record page showing the distribution of Opportunities by Stage for the selected Account.
•	The graph type should be a Donut Chart representing: 
o	Each Opportunity Stage as a separate segment/bar
o	The count of Opportunities in each stage
•	The graph should include all Opportunities associated with the Account, regardless of owner or close date.
•	Opportunity stages to be represented include (but are not limited to): 
o	Prospecting
o	Qualification
o	Proposal
o	Negotiation
o	Closed Won
o	Closed Lost
•	The graph should automatically refresh when: 
o	A new Opportunity is created for the Account
o	An existing Opportunity changes its Stage
•	The component should be placed on the Account Lightning Record Page in a clearly visible section.
Note:- make only one detailed story for this epic Account Record Page – Opportunity Stage Graph

________________________________________
7.2 BR-02: Account & Contact Management
Description:
The system shall maintain a centralized repository of customer accounts and contacts with complete relationship history.
Key Capabilities:
•	Account hierarchy management
•	Contact role association
•	Activity tracking (calls, emails, meetings)
7.2.1 Functional Business Requirements
•	The system shall maintain a centralized repository of customer accounts.
•	The system shall support creation and management of multiple contacts per account.
•	The system shall allow association of contacts to opportunities with defined roles.
•	The system shall track activities (calls, emails, meetings) against accounts and contacts.
•	The system shall support account hierarchies for enterprise customers.
Business Rules
•	An account must exist before an opportunity can be created.
•	Contacts can be associated with multiple opportunities.

________________________________________
7.3 BR-03: Opportunity Management
Description:
The system shall support structured opportunity tracking from creation to closure using defined sales stages.
Key Capabilities:
•	Standardized opportunity stages
•	Stage-based validations
•	Close date and probability management
•	Discount and value tracking
7.3.1 Functional Business Requirements
•	The system shall allow creation and management of opportunities throughout the sales lifecycle.
•	The system shall support standardized opportunity stages aligned with the sales process.
•	The system shall enforce stage-based data validation rules.
•	The system shall track opportunity amount, close date, probability, and discounts.
•	The system shall allow opportunities to be marked as Closed Won or Closed Lost with mandatory reason capture.
Business Rules
•	Opportunity stage progression must follow the defined sales path.
•	Discounts beyond a defined threshold must be captured explicitly.

________________________________________
7.4 BR- 04 OPPORTUNITY INTELLIGENCE PANEL
7.4.1 Business Requirement ID
BR-04
7.4.2 Requirement Name
Opportunity Intelligence & Insights
7.4.3 Requirement Description
The system shall provide an Opportunity Intelligence Panel on the Salesforce Opportunity record page to deliver a consolidated, data-driven view of deal health, risks, and key indicators. This capability supports informed decision-making by sales managers and leadership during opportunity reviews.
________________________________________
7.4.4 Business Scenario
When a sales manager reviews an opportunity, they should be able to quickly assess:
•	Overall deal health
•	Key risk factors impacting closure
•	Data completeness and quality
•	Indicators requiring immediate attention
________________________________________
7.4.5 Functional Requirements
FR-04.1: Opportunity Intelligence Panel
•	A custom Lightning component shall be available on the Opportunity Record Page
•	The component shall be configurable via Lightning App Builder
FR-04.2: Deal Health Score
•	Display a Deal Health Score on a scale of 0–100
•	Score calculation shall consider:
o	Opportunity stage
o	Amount
o	Close date proximity
o	Probability
o	Mandatory field completeness
FR-04.3: Risk Indicators
•	Visual indicators shall highlight risks such as:
o	Close date in the past
o	Discount greater than defined threshold
o	Missing key decision maker
o	Opportunity stagnation in a stage
FR-04.4: Insight Messages
•	Contextual insight messages shall be displayed based on opportunity data
FR-04.5: Role-Based Visibility
•	Sales Representatives: View-only access
•	Sales Managers: View with detailed risk explanations
•	Sales Leadership: Summary-level insights
________________________________________
7.4.6 Data & Field Requirements
Field Name	Object	Type	Description
Deal_Health_Score__c	Opportunity	Number	Calculated score
Risk_Indicator__c	Opportunity	Text	Derived risk summary
Discount_Percentage__c	Opportunity	Percent	Discount value
Decision_Maker_Present__c	Opportunity	Checkbox	Key contact indicator
________________________________________
7.4.7 UI / UX Requirements
•	Responsive Lightning UI
•	Color-coded indicators (Red/Amber/Green)
•	Collapsible sections for risks and insights
________________________________________
7.4.8 Non-Functional Requirements
•	Page load impact < 2 seconds
•	Scalable to 500+ concurrent users
•	Salesforce governor limits compliant
________________________________________
7.4.9 Acceptance Criteria (Business-Level)
•	Opportunity Intelligence Panel is visible on Opportunity page
•	Deal Health Score is calculated and displayed accurately
•	Risks and insights reflect opportunity data
•	Visibility aligns with user role
________________________________________
7.5. BR-05: Sales Forecasting & Pipeline Reporting
Description:
The system shall provide real-time pipeline visibility and forecasting capabilities for sales leadership.
Functional Business Requirements
•	The system shall provide real-time visibility into the sales pipeline.
•	The system shall support forecasting based on opportunity stages and probability.
•	The system shall allow roll-up of forecasts by team, region, and time period.
•	The system shall provide standard pipeline and forecast reports for sales leadership.
•	The system shall support role-based dashboards for different sales roles.
Business Rules
•	Forecast values must be derived from active opportunities only.
•	Closed opportunities must not impact future forecasts.
________________________________________
12. Risks & Mitigation (Business-Level)
Risk	Impact	Mitigation
Low user adoption	Medium	Training & change management
Incomplete data	High	Mandatory fields & validations
Scope creep	Medium	Formal change management



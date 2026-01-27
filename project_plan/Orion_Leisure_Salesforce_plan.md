# SDLC Master Plan: Orion Leisure Salesforce Sales Cloud Implementation

## 1. Executive Summary

**Goal:** Implement Salesforce Sales Cloud as the single system of record for sales operations at Orion Leisure & Experiences Pvt. Ltd., establishing a standardized, scalable, and insight-driven sales process covering the complete Lead-to-Closure lifecycle.

**Key Deliverables:**
- Configured Salesforce Sales Cloud environment with custom Account and Opportunity enhancements
- Opportunity Intelligence Panel with Deal Health scoring and risk indicators
- Account Record Page with Opportunity Stage Distribution visualization
- Comprehensive Account & Contact Management with hierarchy support
- Structured Opportunity Management with stage-based validations
- Sales Forecasting & Pipeline Reporting dashboards
- Role-based access controls and security model
- User training materials and change management support

**Assumptions:**
- Salesforce Sales Cloud licenses are provisioned for all identified users
- Business stakeholders are available for requirements validation and UAT
- Data migration from existing systems (if applicable) will follow a separate migration plan
- Phase 1 implementation timeline is approximately 12-16 weeks
- Technical resources have Salesforce Lightning development experience
- Salesforce sandbox environments are available for development and testing

---

## 2. Business Requirements Analysis

| ID | Requirement Description | Priority | Source/Context |
| :--- | :--- | :--- | :--- |
| BR-01 | Account Record Page – Opportunity Stage Graph: Display graphical representation on Account record page showing distribution of Opportunities by Stage using Donut Chart | High | BRD Section 7.1 |
| BR-02 | Account & Contact Management: Centralized repository for customer accounts and contacts with relationship history, hierarchy management, and activity tracking | High | BRD Section 7.2 |
| BR-03 | Opportunity Management: Structured opportunity tracking from creation to closure using standardized sales stages with validations | High | BRD Section 7.3 |
| BR-04 | Opportunity Intelligence & Insights: Intelligence Panel on Opportunity record page with Deal Health Score (0-100), risk indicators, and contextual insights | High | BRD Section 7.4 |
| BR-05 | Sales Forecasting & Pipeline Reporting: Real-time pipeline visibility and forecasting capabilities with role-based dashboards | Medium | BRD Section 7.5 |

---

## 3. Jira Hierarchy & Epics

**Epic Naming Convention:** `Orion Salesforce - {Functional Area}`

| Epic Key | Epic Name | Description |
| :--- | :--- | :--- |
| EPIC-01 | Orion Salesforce - Account Opportunity Stage Visualization | Implement custom Lightning component on Account record page to display Donut Chart visualization of Opportunities grouped by Stage with automatic refresh capabilities |
| EPIC-02 | Orion Salesforce - Account & Contact Management | Configure centralized account and contact repository with support for hierarchies, contact role associations, activity tracking, and relationship management |
| EPIC-03 | Orion Salesforce - Opportunity Management | Implement structured opportunity lifecycle management with standardized stages, validation rules, discount tracking, and closure reason capture |
| EPIC-04 | Orion Salesforce - Opportunity Intelligence Panel | Develop custom Lightning component for Opportunity Intelligence Panel featuring Deal Health Score calculation, risk indicators, and role-based insights |
| EPIC-05 | Orion Salesforce - Sales Forecasting & Reporting | Configure forecasting functionality and role-based dashboards for real-time pipeline visibility and leadership reporting |

---

## 4. Detailed User Stories (Jira Export Format)

*This table represents the backlog structure. "Predecessors" indicates dependencies.*

| Issue Key | Issue Type | Summary | Description (User Story) | Acceptance Criteria | Priority | Epic Link | Predecessors (Blocked By) |
| :--- | :--- | :--- | :--- | :--- | :--- | :--- | :--- |
| **US-01-01** | Story | Account Page Opportunity Stage Donut Chart Component | **As a** Sales Manager, **I want** a visual Donut Chart on the Account record page showing the distribution of Opportunities by Stage, **So that** I can quickly assess the status and health of all deals associated with a customer account.<br><br>**Context:**<br>• The component must display all Opportunities linked to the Account regardless of owner or close date<br>• Chart segments represent: Prospecting, Qualification, Proposal, Negotiation, Closed Won, Closed Lost<br>• Each segment displays the count of Opportunities in that specific stage<br>• The chart automatically refreshes when a new Opportunity is created or an existing Opportunity changes Stage<br>• Component is placed on Account Lightning Record Page in a clearly visible section<br>• Donut Chart format provides at-a-glance visualization of stage distribution | 1. Verified that the Donut Chart component is visible on the Account Lightning Record Page<br>2. When viewing an Account with multiple Opportunities, each stage (Prospecting, Qualification, Proposal, Negotiation, Closed Won, Closed Lost) is represented as a separate segment in the chart<br>3. Each chart segment displays the correct count of Opportunities in that stage<br>4. When a new Opportunity is created for the Account, the chart automatically refreshes and updates the count<br>5. When an Opportunity's Stage field is modified, the chart automatically refreshes showing the updated distribution<br>6. The chart includes all Opportunities associated with the Account regardless of the Opportunity owner<br>7. The chart includes all Opportunities regardless of Close Date (past, present, or future)<br>8. Component is responsive and displays correctly on different screen sizes<br>9. Hovering over or clicking a chart segment displays the stage name and opportunity count | High | EPIC-01 | - |
| **US-02-01** | Story | Account Object Configuration and Fields | **As a** Sales Representative, **I want** a standardized Account object with all necessary fields and validations, **So that** I can maintain accurate and complete customer account information.<br><br>**Context:**<br>• Centralized repository for all customer accounts<br>• Support for standard Salesforce Account fields plus custom fields as needed<br>• Field-level validation rules to ensure data quality<br>• Page layout configuration for different user roles | 1. Verified that Account object is configured with all standard required fields (Account Name, Type, Industry, etc.)<br>2. Account record types are configured if required for different customer segments<br>3. Required field validations are enforced (Account Name is mandatory)<br>4. Page layouts are configured for Sales Representative and Sales Manager profiles<br>5. Account hierarchy field relationships are properly configured<br>6. Account owner can be assigned and reassigned following business rules | High | EPIC-02 | - |
| **US-02-02** | Story | Account Hierarchy Implementation | **As a** Sales Manager, **I want** to establish and view hierarchical relationships between parent and child accounts, **So that** I can manage enterprise customers with multiple subsidiaries or divisions.<br><br>**Context:**<br>• Support for parent-child Account relationships<br>• Ability to view account hierarchy on Account record page<br>• Roll-up capabilities for reporting at enterprise level | 1. Verified that Parent Account field is available and functional on Account object<br>2. When a Parent Account is selected, the hierarchical relationship is established<br>3. Account hierarchy visualization is visible on Account record page showing parent and child accounts<br>4. Users can navigate between parent and child accounts using the hierarchy view<br>5. Hierarchy depth supports at least 3 levels (Parent > Child > Grandchild)<br>6. Security and sharing rules are properly inherited in the hierarchy | High | EPIC-02 | US-02-01 |
| **US-02-03** | Story | Contact Object Configuration and Association | **As a** Sales Representative, **I want** to create and manage multiple contacts per account with defined roles, **So that** I can track all stakeholders involved in the sales process.<br><br>**Context:**<br>• Support for multiple contacts per Account<br>• Contact role definition (Decision Maker, Influencer, Technical Buyer, etc.)<br>• Direct association between Contacts and parent Account<br>• Contact information includes standard fields: Name, Title, Email, Phone, Role | 1. Verified that Contact object is properly configured with all required standard fields<br>2. Multiple Contacts can be created and associated with a single Account<br>3. Contact Role field is available with predefined picklist values (Decision Maker, Influencer, Technical Buyer, End User, etc.)<br>4. When viewing an Account record, all associated Contacts are displayed in the related list<br>5. Contact record page layout is configured appropriately for different user profiles<br>6. Required field validations are enforced (Last Name, Account association)<br>7. Contact ownership and sharing rules follow Account-based sharing model | High | EPIC-02 | US-02-01 |
| **US-02-04** | Story | Activity Tracking for Accounts and Contacts | **As a** Sales Representative, **I want** to log and track activities (calls, emails, meetings) against accounts and contacts, **So that** I can maintain a complete history of customer interactions.<br><br>**Context:**<br>• Leverage Salesforce standard Activity object (Tasks and Events)<br>• Activities can be related to both Account and Contact records<br>• Activity types include: Call, Email, Meeting, Task<br>• Activity history is visible on both Account and Contact record pages | 1. Verified that Tasks can be created and associated with Account records<br>2. Verified that Events (meetings) can be created and associated with Account records<br>3. Tasks and Events can be associated with Contact records<br>4. Activity History and Open Activities related lists are visible on Account record page<br>5. Activity History and Open Activities related lists are visible on Contact record page<br>6. Activity records capture: Subject, Due Date, Status, Priority, Description<br>7. Activity type picklist includes: Call, Email, Meeting, Follow-up Task<br>8. Completed activities appear in Activity History with timestamp and completion status<br>9. Users can filter and sort activities by type, date, and status | High | EPIC-02 | US-02-01, US-02-03 |
| **US-02-05** | Story | Contact Role Association with Opportunities | **As a** Sales Representative, **I want** to associate contacts to opportunities with defined roles, **So that** I can identify key stakeholders involved in each deal.<br><br>**Context:**<br>• Leverage Salesforce standard Opportunity Contact Role functionality<br>• Multiple contacts can be associated with a single Opportunity<br>• Contact roles are specific to each Opportunity (same contact may have different roles across opportunities)<br>• Roles include: Decision Maker, Economic Buyer, Technical Buyer, Influencer, End User | 1. Verified that Opportunity Contact Role functionality is enabled<br>2. Multiple Contacts can be added to an Opportunity with specific roles<br>3. Contact Role picklist values include: Decision Maker, Economic Buyer, Technical Buyer, Influencer, End User<br>4. A Contact can be marked as "Primary" for an Opportunity<br>5. Opportunity Contact Role related list is visible on Opportunity record page<br>6. When viewing a Contact record, all associated Opportunities and roles are displayed<br>7. Contact roles can be added, edited, and removed from Opportunities<br>8. The same Contact can have different roles across different Opportunities | High | EPIC-02 | US-02-03, US-03-01 |
| **US-03-01** | Story | Opportunity Object Configuration and Standard Fields | **As a** Sales Representative, **I want** a properly configured Opportunity object with standardized fields, **So that** I can track deals throughout the sales lifecycle.<br><br>**Context:**<br>• Opportunity object configured with all standard and custom fields<br>• Mandatory fields: Opportunity Name, Account, Close Date, Stage, Amount<br>• Additional fields: Probability, Discount Percentage, Lead Source, Next Steps<br>• Business rule: An Account must exist before an Opportunity can be created | 1. Verified that Opportunity object includes all required standard fields: Name, Account, Close Date, Stage, Amount, Probability<br>2. Opportunity record cannot be saved without mandatory fields: Name, Account, Close Date, Stage<br>3. Account lookup field on Opportunity is required and cannot be blank<br>4. Amount field accepts numerical values with proper currency formatting<br>5. Close Date field accepts date values and validates future dates as appropriate<br>6. Probability field is auto-populated based on Stage selection<br>7. Custom field Discount_Percentage__c is available and configured as Percent type<br>8. Page layouts are configured for Sales Representative and Sales Manager profiles<br>9. Opportunity ownership can be assigned and transferred following business rules | High | EPIC-03 | US-02-01 |
| **US-03-02** | Story | Standardized Opportunity Sales Stages | **As a** Sales Manager, **I want** standardized opportunity stages aligned with our sales process, **So that** all opportunities follow a consistent progression path.<br><br>**Context:**<br>• Sales stages defined in Stage picklist field<br>• Stages include: Prospecting, Qualification, Proposal, Negotiation, Closed Won, Closed Lost<br>• Each stage has associated default Probability value<br>• Stage progression follows a defined sales path<br>• Sales Path UI component enabled for visual stage progression | 1. Verified that Stage picklist field includes all required values: Prospecting, Qualification, Proposal, Negotiation, Closed Won, Closed Lost<br>2. Each stage has an appropriate default Probability value (Prospecting: 10%, Qualification: 25%, Proposal: 50%, Negotiation: 75%, Closed Won: 100%, Closed Lost: 0%)<br>3. Sales Path visual component is enabled and displayed on Opportunity record page<br>4. Sales Path shows current stage, previous stages, and next stages in the progression<br>5. Users can update stage by clicking on the stage in the Sales Path<br>6. Key Fields for each stage are defined and displayed in the Sales Path<br>7. Guidance for Success text is configured for each stage in the Sales Path<br>8. Stage history tracking is enabled to audit stage changes over time | High | EPIC-03 | US-03-01 |
| **US-03-03** | Story | Stage-Based Validation Rules | **As a** Sales Operations Manager, **I want** validation rules that enforce stage-based data requirements, **So that** opportunities contain complete and accurate information as they progress.<br><br>**Context:**<br>• Validation rules prevent stage progression without required data<br>• Different stages require different fields to be completed<br>• Validation messages provide clear guidance to users<br>• Business rule: Opportunity stage progression must follow the defined sales path | 1. Verified that validation rule prevents moving to "Qualification" stage without completing key qualification fields<br>2. Validation rule prevents moving to "Proposal" stage without specifying Amount and Close Date<br>3. Validation rule prevents moving to "Negotiation" stage without at least one Contact Role added<br>4. Validation rule prevents marking Opportunity as "Closed Won" without completing mandatory closure fields<br>5. Validation rule prevents marking Opportunity as "Closed Lost" without entering a Loss Reason<br>6. Validation error messages are clear, user-friendly, and specify which fields need completion<br>7. Validation rules do not prevent Administrators from overriding in exceptional circumstances<br>8. Stage cannot be moved backward from Closed Won or Closed Lost without proper permissions | High | EPIC-03 | US-03-02 |
| **US-03-04** | Story | Opportunity Amount Close Date and Probability Tracking | **As a** Sales Representative, **I want** to track opportunity amount, close date, and probability, **So that** I can provide accurate forecasts and deal projections.<br><br>**Context:**<br>• Amount field captures expected deal value<br>• Close Date indicates expected closure date<br>• Probability auto-populates based on Stage but can be manually adjusted<br>• These fields are critical for forecasting and pipeline reporting | 1. Verified that Amount field is displayed prominently on Opportunity record page<br>2. Amount field accepts positive numerical values with currency formatting<br>3. Close Date field is required and accepts date values<br>4. Close Date field displays a calendar picker for easy date selection<br>5. Probability field auto-populates when Stage is selected or changed<br>6. Probability field can be manually adjusted by users when business context requires it<br>7. Probability value is displayed as a percentage (0-100%)<br>8. Expected Revenue field is automatically calculated as Amount × Probability<br>9. Historical changes to Amount, Close Date, and Probability are tracked in field history<br>10. Validation prevents setting Close Date in the past for open opportunities (except with special permission) | High | EPIC-03 | US-03-01, US-03-02 |
| **US-03-05** | Story | Discount Tracking and Validation | **As a** Sales Manager, **I want** to track and validate discounts applied to opportunities, **So that** I can ensure discounts beyond defined thresholds are properly reviewed and approved.<br><br>**Context:**<br>• Custom field: Discount_Percentage__c (Percent type)<br>• Business rule: Discounts beyond a defined threshold must be captured explicitly<br>• Threshold is defined as 15% discount<br>• Discounts exceeding threshold trigger review workflow or validation | 1. Verified that Discount_Percentage__c field is available on Opportunity object<br>2. Field is configured as Percent data type with 2 decimal precision<br>3. Discount_Percentage__c field is displayed on Opportunity record page layout<br>4. Field accepts values from 0% to 100%<br>5. When discount exceeds 15%, a validation rule or workflow captures the discount reason<br>6. Discount reason field (Discount_Reason__c) is available as a text area field<br>7. Opportunities with discount > 15% are flagged for manager review<br>8. Discounted Amount field is calculated showing Amount - (Amount × Discount_Percentage__c)<br>9. Discount information is visible in Opportunity reporting and dashboards | High | EPIC-03 | US-03-01 |
| **US-03-06** | Story | Opportunity Closure with Mandatory Reason Capture | **As a** Sales Operations Manager, **I want** opportunities to capture mandatory closure reasons when marked as Closed Won or Closed Lost, **So that** I can analyze win/loss patterns and improve sales effectiveness.<br><br>**Context:**<br>• Win/Loss reason capture is mandatory for closed opportunities<br>• Separate picklist values for Closed Won reasons vs Closed Lost reasons<br>• Closure reason analysis drives sales process improvements<br>• Historical closure data informs future sales strategy | 1. Verified that custom picklist field "Closed_Won_Reason__c" is available with values: Competitive Pricing, Superior Product Features, Relationship, Strategic Partnership, Other<br>2. Verified that custom picklist field "Closed_Lost_Reason__c" is available with values: Lost to Competitor, Budget Constraints, No Decision, Timing Issues, Product Limitations, Other<br>3. Validation rule prevents saving Opportunity as "Closed Won" without selecting a Closed_Won_Reason__c<br>4. Validation rule prevents saving Opportunity as "Closed Lost" without selecting a Closed_Lost_Reason__c<br>5. If "Other" is selected, a text field captures additional details<br>6. Closed date is automatically populated when Stage is set to Closed Won or Closed Lost<br>7. Once closed, Opportunity is marked as read-only except for Administrator overrides<br>8. Win/Loss reports include closure reason analysis | High | EPIC-03 | US-03-02 |
| **US-04-01** | Story | Opportunity Intelligence Panel Lightning Component Structure | **As a** Developer, **I want** to create the foundational Lightning Web Component for the Opportunity Intelligence Panel, **So that** it can be added to the Opportunity record page and configured via Lightning App Builder.<br><br>**Context:**<br>• Custom Lightning Web Component (LWC) development<br>• Component must be configurable via Lightning App Builder<br>• Component is placed on Opportunity Lightning Record Page<br>• Responsive design for different screen sizes<br>• Component retrieves Opportunity data using Lightning Data Service or Apex | 1. Verified that a Lightning Web Component named "OpportunityIntelligencePanel" is created<br>2. Component is exposed for Lightning Record Pages via component metadata configuration<br>3. Component accepts recordId as input parameter (automatically provided when placed on record page)<br>4. Component can be added to Opportunity Lightning Record Page via Lightning App Builder<br>5. Component is visible in Lightning App Builder component palette<br>6. Component design resource includes configurable properties (if needed)<br>7. Component renders correctly on desktop and mobile views<br>8. Component has error handling for scenarios where recordId is unavailable<br>9. Component skeleton/structure displays with placeholder sections for Deal Health Score, Risk Indicators, and Insights | High | EPIC-04 | US-03-01 |
| **US-04-02** | Story | Custom Fields for Opportunity Intelligence | **As a** Salesforce Administrator, **I want** custom fields on the Opportunity object to support intelligence calculations, **So that** deal health score and risk indicators can be stored and calculated.<br><br>**Context:**<br>• Required custom fields as per BRD Section 7.4.6:<br>  - Deal_Health_Score__c (Number, scale 0-100)<br>  - Risk_Indicator__c (Text, 255 characters)<br>  - Discount_Percentage__c (Percent)<br>  - Decision_Maker_Present__c (Checkbox)<br>• These fields support intelligence panel calculations and risk assessment | 1. Verified that custom field "Deal_Health_Score__c" is created on Opportunity object as Number type with scale 0-100<br>2. Field "Risk_Indicator__c" is created as Text field (255 characters) to store derived risk summary<br>3. Field "Discount_Percentage__c" is created as Percent type (if not already created in US-03-05)<br>4. Field "Decision_Maker_Present__c" is created as Checkbox type to indicate key contact presence<br>5. All fields are added to appropriate page layouts for visibility<br>6. Field-level security is configured appropriately for different user profiles<br>7. Fields are accessible to the Lightning Web Component via proper security permissions<br>8. Field descriptions and help text are added to guide users on field purpose | High | EPIC-04 | US-03-01, US-03-05 |
| **US-04-03** | Story | Deal Health Score Calculation Logic | **As a** Sales Manager, **I want** an automated Deal Health Score calculated for each opportunity, **So that** I can quickly assess overall deal health on a scale of 0-100.<br><br>**Context:**<br>• Score calculation considers multiple factors as per BRD Section 7.4.5:<br>  - Opportunity Stage (weight: 30%)<br>  - Amount (weight: 20%)<br>  - Close Date Proximity (weight: 20%)<br>  - Probability (weight: 15%)<br>  - Mandatory Field Completeness (weight: 15%)<br>• Score is calculated via Apex logic and stored in Deal_Health_Score__c field<br>• Score calculation is triggered on Opportunity save or via Lightning component | 1. Verified that Apex class "DealHealthScoreCalculator" is created with scoring logic<br>2. Stage scoring: Closed Won = 100, Negotiation = 80, Proposal = 60, Qualification = 40, Prospecting = 20, Closed Lost = 0<br>3. Amount scoring: Normalized based on opportunity size relative to average deal size<br>4. Close Date scoring: Higher score for dates 30-60 days out, lower for past dates or dates >180 days out<br>5. Probability scoring: Direct correlation to probability percentage<br>6. Completeness scoring: Checks for presence of key fields (Account, Amount, Close Date, Contact Roles, Next Steps)<br>7. Weighted average of all factors produces final score (0-100)<br>8. Deal_Health_Score__c field is updated automatically when Opportunity is saved<br>9. Score calculation handles null values and edge cases gracefully<br>10. Score calculation logic is covered by Apex unit tests with >80% code coverage | High | EPIC-04 | US-04-02 |
| **US-04-04** | Story | Risk Indicators and Visual Alerts | **As a** Sales Manager, **I want** visual risk indicators displayed on the Intelligence Panel, **So that** I can immediately identify risks impacting opportunity closure.<br><br>**Context:**<br>• Risk indicators as per BRD Section 7.4.5:<br>  - Close Date in the past<br>  - Discount greater than defined threshold (15%)<br>  - Missing key decision maker<br>  - Opportunity stagnation in a stage (>30 days without stage change)<br>• Visual indicators use color coding: Red (High Risk), Amber (Medium Risk), Green (Healthy)<br>• Risk_Indicator__c field stores comma-separated risk flags | 1. Verified that Apex logic evaluates and identifies all defined risk conditions<br>2. Risk: "Close Date Overdue" is flagged when Close Date is in the past for open opportunities<br>3. Risk: "High Discount" is flagged when Discount_Percentage__c > 15%<br>4. Risk: "No Decision Maker" is flagged when Decision_Maker_Present__c = false<br>5. Risk: "Stagnant Deal" is flagged when opportunity has been in current stage for >30 days<br>6. Risk_Indicator__c field is populated with applicable risk flags (comma-separated)<br>7. Lightning component displays risk indicators with appropriate color coding (Red/Amber/Green)<br>8. Each risk indicator includes an icon and descriptive text<br>9. High priority risks (Red) are displayed prominently at the top<br>10. Component supports collapsible sections for detailed risk information | High | EPIC-04 | US-04-02, US-04-03 |
| **US-04-05** | Story | Contextual Insight Messages | **As a** Sales Representative, **I want** contextual insight messages displayed based on my opportunity data, **So that** I receive actionable guidance to move the deal forward.<br><br>**Context:**<br>• Insight messages are dynamically generated based on opportunity attributes<br>• Examples of insights:<br>  - "Close date is approaching in 15 days - prioritize this deal"<br>  - "No activity logged in 14 days - schedule a follow-up call"<br>  - "Deal value is above average - consider executive sponsorship"<br>  - "Missing key contact role - add a decision maker"<br>• Insights are displayed in the Intelligence Panel below risk indicators | 1. Verified that Apex logic generates contextual insight messages based on opportunity data<br>2. Insight generated when Close Date is within 15 days: "Close date approaching - prioritize this deal"<br>3. Insight generated when no activity in last 14 days: "No recent activity - schedule follow-up"<br>4. Insight generated when Amount > average deal size: "High value opportunity - consider executive involvement"<br>5. Insight generated when no Contact Role with "Decision Maker" exists: "Add decision maker contact"<br>6. Insight generated when Probability < 50% and Stage is Negotiation: "Low probability for this stage - review deal status"<br>7. Lightning component displays up to 5 most relevant insights in priority order<br>8. Each insight includes an icon and clear actionable message<br>9. Insights refresh when opportunity data changes<br>10. Insight messages are user-friendly and non-technical | High | EPIC-04 | US-04-02, US-04-03 |
| **US-04-06** | Story | Role-Based Visibility for Intelligence Panel | **As a** System Administrator, **I want** role-based visibility controls for the Intelligence Panel, **So that** different user roles see appropriate levels of detail.<br><br>**Context:**<br>• Role-based visibility as per BRD Section 7.4.5:<br>  - Sales Representatives: View-only access to basic health score and insights<br>  - Sales Managers: View with detailed risk explanations and diagnostic data<br>  - Sales Leadership: Summary-level insights and portfolio health<br>• Visibility controlled via user profile or permission sets<br>• Component adapts displayed information based on current user's role | 1. Verified that Lightning component includes logic to detect current user's profile or permission set<br>2. Sales Representatives can view: Deal Health Score, basic risk flags, actionable insights<br>3. Sales Representatives cannot view: detailed risk calculations, scoring methodology<br>4. Sales Managers can view: All information available to Sales Reps, plus detailed risk explanations, scoring breakdown, historical score trends<br>5. Sales Leadership can view: Summary health score, critical risks only, portfolio-level aggregations (if applicable)<br>6. Component dynamically shows/hides sections based on user role<br>7. Field-level security for custom fields is aligned with role-based visibility<br>8. Permission set "Opportunity_Intelligence_Advanced" is created for extended access<br>9. Component gracefully handles scenarios where user lacks necessary permissions<br>10. Role-based visibility is enforced both in UI and in Apex backend | High | EPIC-04 | US-04-01, US-04-02 |
| **US-04-07** | Story | UI/UX and Responsive Design for Intelligence Panel | **As a** Sales User, **I want** an intuitive and responsive Intelligence Panel with color-coded indicators, **So that** I can quickly understand opportunity health on any device.<br><br>**Context:**<br>• UI/UX requirements from BRD Section 7.4.7:<br>  - Responsive Lightning UI<br>  - Color-coded indicators (Red/Amber/Green)<br>  - Collapsible sections for risks and insights<br>• Design follows Salesforce Lightning Design System (SLDS)<br>• Page load impact must be < 2 seconds | 1. Verified that component uses Salesforce Lightning Design System (SLDS) components and styling<br>2. Deal Health Score displays prominently with visual gauge or progress bar<br>3. Color coding: Green (score 70-100), Amber (score 40-69), Red (score 0-39)<br>4. Risk indicators section uses color-coded badges: Red (High), Amber (Medium), Green (Low)<br>5. Component includes collapsible sections for Risks and Insights with expand/collapse icons<br>6. Component is responsive and displays correctly on desktop, tablet, and mobile devices<br>7. Component loads within 2 seconds on standard network conditions<br>8. Component uses Lightning Data Service or efficient Apex queries to minimize load time<br>9. Visual hierarchy clearly distinguishes between Deal Health Score, Risks, and Insights sections<br>10. Icons and visual elements enhance readability and comprehension<br>11. Component handles gracefully when no risks or insights are present (displays friendly message) | High | EPIC-04 | US-04-01, US-04-03, US-04-04, US-04-05 |
| **US-04-08** | Story | Non-Functional Requirements - Performance and Scalability | **As a** System Administrator, **I want** the Intelligence Panel to meet non-functional requirements for performance and scalability, **So that** it supports enterprise-level usage without degradation.<br><br>**Context:**<br>• Non-functional requirements from BRD Section 7.4.8:<br>  - Page load impact < 2 seconds<br>  - Scalable to 500+ concurrent users<br>  - Salesforce governor limits compliant<br>• Solution must be optimized for performance<br>• Apex code must follow best practices for bulk operations and efficient queries | 1. Verified that component load time is < 2 seconds through performance testing<br>2. Apex code uses efficient SOQL queries with selective filters and indexed fields<br>3. Apex code handles bulk operations (up to 200 records) without hitting governor limits<br>4. Lightning component uses wire adapters or imperative Apex calls efficiently<br>5. Component caching is implemented where appropriate to reduce server round-trips<br>6. Load testing validates that solution supports 500+ concurrent users<br>7. Apex code does not exceed SOQL query limits (100 queries per transaction)<br>8. Apex code does not exceed DML statement limits (150 DML statements per transaction)<br>9. Apex code does not exceed CPU time limits (10 seconds for synchronous, 60 seconds for async)<br>10. Error handling and logging mechanisms are in place for troubleshooting performance issues<br>11. Code review confirms adherence to Salesforce best practices and design patterns | High | EPIC-04 | US-04-03, US-04-04, US-04-05, US-04-07 |
| **US-05-01** | Story | Sales Pipeline Real-Time Visibility Configuration | **As a** Sales Manager, **I want** real-time visibility into the sales pipeline, **So that** I can monitor active opportunities and take timely action.<br><br>**Context:**<br>• Leverage standard Salesforce Opportunity List Views<br>• Custom list views for different pipeline segments<br>• Real-time data updates as opportunities change<br>• Filters for Stage, Close Date, Amount, Owner, etc. | 1. Verified that custom Opportunity List View "My Team's Pipeline" is created for Sales Managers<br>2. List View "All Open Opportunities" displays all opportunities with open stages<br>3. List View "Closing This Quarter" filters opportunities with Close Date in current quarter<br>4. List View "High Value Deals" filters opportunities with Amount > defined threshold<br>5. List Views include key columns: Opportunity Name, Account, Stage, Amount, Close Date, Probability, Owner<br>6. List Views support inline editing for quick updates<br>7. List Views can be filtered and sorted dynamically by users<br>8. List Views are accessible from Opportunities tab and related App pages<br>9. List View data updates in real-time as opportunity records change<br>10. Users can create personal list views based on their specific needs | Medium | EPIC-05 | US-03-01 |
| **US-05-02** | Story | Opportunity Forecasting Configuration | **As a** Sales Head, **I want** forecasting based on opportunity stages and probability, **So that** I can project revenue and plan resources accordingly.<br><br>**Context:**<br>• Enable Salesforce standard Forecasting functionality<br>• Forecast categories mapped to opportunity stages<br>• Forecast calculations based on Amount × Probability<br>• Forecast rollup by user, team, and hierarchy<br>• Business rule: Forecast values derived from active opportunities only | 1. Verified that Salesforce Forecasting is enabled in the org<br>2. Forecast Categories are mapped to Opportunity Stages: Pipeline (Prospecting, Qualification), Best Case (Proposal, Negotiation), Commit (Negotiation - high probability), Closed (Closed Won)<br>3. Forecast amounts are calculated as Amount × Probability / 100<br>4. Users can submit forecasts for their owned opportunities<br>5. Managers can view and adjust forecasts for their team members<br>6. Forecast hierarchy rolls up based on role hierarchy<br>7. Forecasts can be viewed by month, quarter, and year<br>8. Only opportunities with open stages (not Closed Won/Lost) are included in future forecasts<br>9. Closed Won opportunities contribute to "Closed" forecast category for historical tracking<br>10. Forecast adjustments and overrides are tracked with audit history | Medium | EPIC-05 | US-03-01, US-03-02, US-03-04 |
| **US-05-03** | Story | Forecast Roll-Up by Team Region and Time Period | **As a** Sales Head, **I want** to roll up forecasts by team, region, and time period, **So that** I can analyze pipeline and revenue projections across different dimensions.<br><br>**Context:**<br>• Forecast roll-up based on Salesforce role hierarchy<br>• Regional segmentation using custom field or territory management<br>• Time period views: Monthly, Quarterly, Annually<br>• Drill-down capability from aggregate to individual opportunities | 1. Verified that role hierarchy is properly configured to support forecast roll-ups<br>2. Forecast data rolls up from individual sales reps to their managers and up to sales leadership<br>3. Custom field "Region__c" (or Territory assignment) is used to segment forecasts geographically<br>4. Forecast reports can be filtered by Region to show regional pipeline<br>5. Forecast Kanban or List View displays data for current month, quarter, and year<br>6. Users can switch between Monthly, Quarterly, and Annual forecast views<br>7. Drill-down capability allows clicking on aggregate forecast to view underlying opportunities<br>8. Forecast comparisons show period-over-period changes (e.g., this quarter vs last quarter)<br>9. Export functionality allows extracting forecast data for external analysis<br>10. Forecast accuracy metrics track predicted vs actual closed amounts | Medium | EPIC-05 | US-05-02 |
| **US-05-04** | Story | Standard Pipeline and Forecast Reports | **As a** Sales Leadership, **I want** standard pipeline and forecast reports, **So that** I can monitor sales performance and make strategic decisions.<br><br>**Context:**<br>• Leverage Salesforce Reports and Dashboards<br>• Standard report templates for common pipeline and forecast analysis<br>• Reports include: Pipeline by Stage, Forecast vs Actual, Win Rate Analysis, Deal Velocity<br>• Reports are accessible to appropriate user roles | 1. Verified that report folder "Sales Pipeline Reports" is created with appropriate access<br>2. Report "Pipeline by Stage" shows opportunity count and amount grouped by stage<br>3. Report "Forecast vs Actual" compares forecasted amounts to actual closed won amounts<br>4. Report "Win Rate Analysis" calculates win rate as Closed Won / (Closed Won + Closed Lost)<br>5. Report "Deal Velocity" shows average days to close by stage and overall<br>6. Report "Opportunities Closing This Month" filters opportunities with close date in current month<br>7. Report "Stale Opportunities" identifies opportunities with no stage change in >30 days<br>8. Reports use appropriate chart visualizations (bar charts, line charts, pie charts)<br>9. Reports can be scheduled for automatic delivery to stakeholders<br>10. Reports are added to the Sales Dashboard for quick access | Medium | EPIC-05 | US-03-01, US-05-02 |
| **US-05-05** | Story | Role-Based Sales Dashboards | **As a** Sales User, **I want** role-specific dashboards showing relevant metrics, **So that** I can focus on the information most important to my role.<br><br>**Context:**<br>• Multiple dashboards tailored to different sales roles<br>• Sales Rep Dashboard: Personal pipeline, activities, quota attainment<br>• Sales Manager Dashboard: Team pipeline, forecast, win rates<br>• Sales Leadership Dashboard: Org-wide pipeline, forecast accuracy, trends<br>• Dashboards leverage reports created in US-05-04 | 1. Verified that dashboard "Sales Rep Dashboard" is created and assigned to Sales Representative profile<br>2. Sales Rep Dashboard includes components: My Pipeline by Stage, My Opportunities Closing This Quarter, My Activities This Week, My Quota Attainment<br>3. Verified that dashboard "Sales Manager Dashboard" is created and assigned to Sales Manager profile<br>4. Sales Manager Dashboard includes components: Team Pipeline by Stage, Team Forecast, Team Win Rate, Top Opportunities by Value, Stale Opportunities<br>5. Verified that dashboard "Sales Leadership Dashboard" is created and assigned to Sales Head profile<br>6. Sales Leadership Dashboard includes components: Organization Pipeline, Forecast vs Actual, Win Rate Trends, Average Deal Size, Pipeline Coverage Ratio<br>7. All dashboards are dynamic and filter data based on the logged-in user<br>8. Dashboard components use appropriate visualizations (gauges, bar charts, tables, metrics)<br>9. Dashboards load quickly with efficient underlying report queries<br>10. Users can drill down from dashboard components to underlying reports and records<br>11. Dashboards are accessible from the Sales App and home pages | Medium | EPIC-05 | US-05-04 |

---

## 5. Implementation Strategy

### Phase 1: Core Sales Foundation (High Priority - Weeks 1-10)
**Focus:** EPIC-01, EPIC-02, EPIC-03, EPIC-04

**Rationale:** All BR-01, BR-02, BR-03, and BR-04 requirements are marked as "High Priority" in the BRD. These form the foundational sales capabilities and must be delivered in Phase 1.

**Key Deliverables:**
- Account and Opportunity Stage Donut Chart visualization (US-01-01)
- Complete Account & Contact Management configuration (US-02-01 through US-02-05)
- Structured Opportunity Management with stages, validations, and closure tracking (US-03-01 through US-03-06)
- Opportunity Intelligence Panel with Deal Health Score and Risk Indicators (US-04-01 through US-04-08)

**Sprint Breakdown:**
- **Sprint 1-2 (Weeks 1-4):** Account & Contact Management foundation (US-02-01 to US-02-04)
- **Sprint 3-4 (Weeks 5-8):** Opportunity Management core + Account Stage Chart (US-03-01 to US-03-06, US-01-01)
- **Sprint 5-6 (Weeks 9-12):** Opportunity Intelligence Panel development and testing (US-04-01 to US-04-08)

### Phase 2: Advanced Analytics & Forecasting (Medium Priority - Weeks 11-16)
**Focus:** EPIC-05

**Rationale:** BR-05 (Sales Forecasting & Pipeline Reporting) is marked as "Medium Priority" in the BRD and builds upon the core opportunity management established in Phase 1.

**Key Deliverables:**
- Sales forecasting configuration with category mapping (US-05-01, US-05-02)
- Multi-dimensional forecast roll-ups (US-05-03)
- Standard pipeline and forecast reports (US-05-04)
- Role-based dashboards for all user personas (US-05-05)

**Sprint Breakdown:**
- **Sprint 7 (Weeks 13-14):** Forecasting configuration and pipeline views (US-05-01, US-05-02)
- **Sprint 8 (Weeks 15-16):** Reports, dashboards, and UAT (US-05-03, US-05-04, US-05-05)

### Deployment Approach
- **Sandbox Development → Sandbox UAT → Production Deployment**
- Weekly deployment cycles during Phase 1 for iterative feedback
- Final integrated UAT before production deployment
- Post-deployment hypercare support for 4 weeks

---

## 6. Technical Considerations

### Custom Development Components
1. **Lightning Web Component: OpportunityIntelligencePanel**
   - Apex Controller: DealHealthScoreCalculator
   - Apex Controller: OpportunityRiskAnalyzer
   - Apex Controller: OpportunityInsightGenerator

2. **Lightning Web Component: AccountOpportunityStageChart**
   - Apex Controller: AccountOpportunityStageDataProvider

### Custom Fields Required
| Object | Field API Name | Type | Purpose |
| :--- | :--- | :--- | :--- |
| Opportunity | Deal_Health_Score__c | Number(3,0) | Stores calculated health score (0-100) |
| Opportunity | Risk_Indicator__c | Text(255) | Comma-separated risk flags |
| Opportunity | Discount_Percentage__c | Percent(5,2) | Discount applied to deal |
| Opportunity | Decision_Maker_Present__c | Checkbox | Indicates if decision maker is involved |
| Opportunity | Closed_Won_Reason__c | Picklist | Reason for winning the deal |
| Opportunity | Closed_Lost_Reason__c | Picklist | Reason for losing the deal |
| Opportunity | Discount_Reason__c | Text Area | Justification for high discounts |
| Opportunity | Region__c | Picklist | Sales region for forecasting |

### Validation Rules
- Stage progression validation
- Required field validation for stage advancement
- Closure reason mandatory validation
- High discount approval validation

### Process Automation
- Auto-populate Probability based on Stage
- Calculate Deal Health Score on Opportunity save
- Update Risk Indicator flags
- Notification to manager when high-value deal enters Negotiation

---

## 7. Open Questions / Risk Log

### Open Questions
- [ ] **Q1:** What is the specific discount threshold percentage that requires manager approval? (Assuming 15% based on industry standard)
- [ ] **Q2:** Should the Account Opportunity Stage Chart component be filterable by date range or always show all opportunities?
- [ ] **Q3:** Are there specific regional definitions required for forecasting roll-ups, or should we use existing territory/region structure?
- [ ] **Q4:** What is the expected average deal size for Deal Health Score normalization calculations?
- [ ] **Q5:** Should opportunity stagnation threshold be configurable per stage or fixed at 30 days for all stages?

### Risk Log
| Risk ID | Risk Description | Impact | Probability | Mitigation Strategy | Owner |
| :--- | :--- | :--- | :--- | :--- | :--- |
| R-01 | Low user adoption of Intelligence Panel | High | Medium | Comprehensive training and change management; demonstrate value through pilot | Change Management Lead |
| R-02 | Incomplete or poor quality data impacting Deal Health Score accuracy | High | High | Data quality audit before go-live; mandatory field validations; data cleansing process | Data Governance Team |
| R-03 | Performance issues with Intelligence Panel on large data volumes | Medium | Low | Performance testing with production-like data volumes; code optimization; efficient SOQL queries | Technical Lead |
| R-04 | Scope creep during Phase 1 delaying core deliverables | Medium | Medium | Formal change control process; stakeholder alignment on MVP scope; defer enhancements to Phase 2 | Project Manager |
| R-05 | Integration requirements discovered during implementation | Medium | Low | Discovery workshops with IT to identify any upstream/downstream systems; API readiness assessment | Solution Architect |
| R-06 | Limited Salesforce Lightning development expertise | Medium | Medium | Secure certified Salesforce developers; knowledge transfer sessions; code review process | Technical Lead |

---

## 8. Success Criteria

### Business Success Metrics
- **Pipeline Visibility:** 100% of opportunities tracked in Salesforce within 4 weeks of go-live
- **Data Quality:** >95% of opportunities have all mandatory fields completed
- **User Adoption:** >90% of sales users logging activities in Salesforce daily
- **Forecast Accuracy:** Forecast accuracy improves by 20% within 6 months (baseline to be established)
- **Sales Productivity:** 15% reduction in time spent on manual reporting and data entry

### Technical Success Metrics
- Zero critical defects in production post-deployment
- Intelligence Panel load time < 2 seconds (95th percentile)
- System availability > 99.9% (Salesforce standard SLA)
- All Apex code with >80% test coverage

---

## 9. Assumptions & Dependencies

### Assumptions
1. Salesforce Sales Cloud licenses are available for all identified users (Sales Reps, Managers, Leadership)
2. Business stakeholders are available for requirements validation, design reviews, and UAT
3. Existing customer and opportunity data will be migrated or entered manually before go-live
4. Users have basic Salesforce navigation knowledge or will receive foundational training
5. Salesforce sandbox environments (Developer, UAT) are provisioned and accessible
6. No complex integrations with external systems are required in Phase 1

### Dependencies
1. **Data Migration:** If existing CRM data needs migration, a separate data migration plan and execution is required before go-live
2. **User Provisioning:** User accounts, profiles, and licenses must be set up before training sessions
3. **Training Schedule:** End-user training must be scheduled and completed before production deployment
4. **Infrastructure:** Network access and authentication (SSO if applicable) must be configured
5. **Change Management:** Executive sponsorship and change management support throughout implementation

---

## 10. Next Steps

### Immediate Actions
1. **Review and Approval:** Stakeholder review of this SDLC Master Plan (Target: Week 0)
2. **Kickoff Meeting:** Project kickoff with all stakeholders and technical team (Target: Week 1, Day 1)
3. **Environment Setup:** Provision and configure Salesforce sandbox environments (Target: Week 1)
4. **Sprint Planning:** Detailed sprint planning for Sprint 1-2 with story refinement (Target: Week 1)

### Transition to Implementation
Once this plan is **approved by the business stakeholders**, the implementation team will:
1. Translate User Stories into Jira tickets in the project management system
2. Begin Sprint 1 with Account & Contact Management configuration
3. Establish regular sprint ceremonies (Daily Standups, Sprint Reviews, Retrospectives)
4. Set up communication channels and status reporting cadence

---

**Document Status:** DRAFT - Awaiting Stakeholder Review and Approval

**Plan Owner:** Technical Product Manager / Agile Architect

**Last Updated:** January 22, 2026

---

## Appendix A: User Story Naming Convention

**Format:** `US-[Epic Number]-[Story Number]`

**Examples:**
- US-01-01: First story under Epic 01
- US-04-03: Third story under Epic 04

---

## Appendix B: Glossary

| Term | Definition |
| :--- | :--- |
| **Deal Health Score** | Calculated score (0-100) indicating overall opportunity health based on multiple factors |
| **Opportunity Intelligence Panel** | Custom Lightning component displaying deal health, risks, and insights |
| **Sales Path** | Visual representation of opportunity stages showing progression through the sales cycle |
| **Stage-Based Validation** | Rules that enforce data requirements before an opportunity can progress to the next stage |
| **Forecast Category** | Classification of opportunities for forecasting purposes (Pipeline, Best Case, Commit, Closed) |

---

**END OF SDLC MASTER PLAN**

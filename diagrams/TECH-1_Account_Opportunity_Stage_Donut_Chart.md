    ┌─────────────────────────────────────────────────────────────┐
    │         Salesforce Account Record Page (Lightning)          │
    │                                                             │
    │  ┌───────────────────────────────────────────────────────┐ │
    │  │  Account Details (Standard Layout)                    │ │
    │  │  - Name, Industry, Type, Owner                        │ │
    │  └───────────────────────────────────────────────────────┘ │
    │                                                             │
    │  ┌───────────────────────────────────────────────────────┐ │
    │  │  Custom Component: Opportunity Stage Donut Chart      │ │
    │  │                                                       │ │
    │  │      ┌─────────────────────────────────┐             │ │
    │  │      │  Donut Chart Visualization      │             │ │
    │  │      │                                 │             │ │
    │  │      │    [Prospecting]  [Qualification]│            │ │
    │  │      │         ◖◗                      │             │ │
    │  │      │    [Proposal]   [Negotiation]   │             │ │
    │  │      │    [Closed Won] [Closed Lost]   │             │ │
    │  │      │                                 │             │ │
    │  │      └─────────────────────────────────┘             │ │
    │  │                                                       │ │
    │  └───────────────────────────────────────────────────────┘ │
    └─────────────────────────────────────────────────────────────┘
                              │
                              │ (Component Load Event)
                              ▼
    ┌─────────────────────────────────────────────────────────────┐
    │    Lightning Web Component (LWC)                            │
    │    accountOpportunityStageChart.js                          │
    │                                                             │
    │  - @api recordId  (Account ID from context)                │
    │  - @wire getOpportunityStageData                           │
    │  - chartData (reactive property)                           │
    │  - chartOptions (chart configuration)                      │
    │                                                             │
    │  Lifecycle Hooks:                                          │
    │  ┌──────────────────────────────────────────────┐          │
    │  │ connectedCallback()                          │          │
    │  │  - Initialize chart library                  │          │
    │  │  - Set up refresh subscription               │          │
    │  └──────────────────────────────────────────────┘          │
    │                                                             │
    │  ┌──────────────────────────────────────────────┐          │
    │  │ renderedCallback()                           │          │
    │  │  - Render donut chart with data              │          │
    │  │  - Apply SLDS styling                        │          │
    │  └──────────────────────────────────────────────┘          │
    │                                                             │
    │  ┌──────────────────────────────────────────────┐          │
    │  │ handleRefresh()                              │          │
    │  │  - Refresh chart on data change              │          │
    │  └──────────────────────────────────────────────┘          │
    └─────────────────────────────────────────────────────────────┘
                              │
                              │ (Wire Adapter Call)
                              ▼
    ┌─────────────────────────────────────────────────────────────┐
    │    Apex Controller Class                                    │
    │    AccountOpportunityStageController.cls                    │
    │                                                             │
    │  ┌──────────────────────────────────────────────┐          │
    │  │ @AuraEnabled(cacheable=true)                 │          │
    │  │ getOpportunityStageData(String accountId)    │          │
    │  │                                              │          │
    │  │ Input: Account ID (String)                   │          │
    │  │ Output: List<StageDataWrapper>               │          │
    │  │                                              │          │
    │  │ Logic:                                       │          │
    │  │ 1. Validate accountId parameter              │          │
    │  │ 2. Query all Opportunities for Account       │          │
    │  │ 3. Group by Stage field                      │          │
    │  │ 4. Count Opportunities per Stage             │          │
    │  │ 5. Build StageDataWrapper list               │          │
    │  │ 6. Return data to LWC                        │          │
    │  └──────────────────────────────────────────────┘          │
    │                                                             │
    │  ┌──────────────────────────────────────────────┐          │
    │  │ Inner Class: StageDataWrapper                │          │
    │  │                                              │          │
    │  │ @AuraEnabled String stageName                │          │
    │  │ @AuraEnabled Integer opportunityCount        │          │
    │  │ @AuraEnabled String stageColor               │          │
    │  └──────────────────────────────────────────────┘          │
    └─────────────────────────────────────────────────────────────┘
                              │
                              │ (SOQL Query)
                              ▼
    ┌─────────────────────────────────────────────────────────────┐
    │    Salesforce Database                                      │
    │                                                             │
    │  ┌──────────────────────────────────────────────┐          │
    │  │ Query:                                       │          │
    │  │                                              │          │
    │  │ SELECT StageName, COUNT(Id) oppCount         │          │
    │  │ FROM Opportunity                             │          │
    │  │ WHERE AccountId = :accountId                 │          │
    │  │ GROUP BY StageName                           │          │
    │  │                                              │          │
    │  └──────────────────────────────────────────────┘          │
    │                                                             │
    │  Indexed Fields:                                           │
    │  - AccountId (Standard Index)                              │
    │  - StageName (Standard Index)                              │
    │                                                             │
    │  Returns:                                                  │
    │  ┌────────────────────────┬──────────┐                     │
    │  │ StageName              │ oppCount │                     │
    │  ├────────────────────────┼──────────┤                     │
    │  │ Prospecting            │    5     │                     │
    │  │ Qualification          │    3     │                     │
    │  │ Proposal               │    2     │                     │
    │  │ Negotiation            │    4     │                     │
    │  │ Closed Won             │    8     │                     │
    │  │ Closed Lost            │    2     │                     │
    │  └────────────────────────┴──────────┘                     │
    └─────────────────────────────────────────────────────────────┘
                              │
                              │ (Query Result)
                              ▼
    ┌─────────────────────────────────────────────────────────────┐
    │    Data Transformation Layer                                │
    │    (Apex Controller Processing)                             │
    │                                                             │
    │  Transform AggregateResult to StageDataWrapper:            │
    │                                                             │
    │  For each AggregateResult:                                 │
    │  ┌──────────────────────────────────────────────┐          │
    │  │ stageWrapper.stageName = result.StageName    │          │
    │  │ stageWrapper.opportunityCount = result.count │          │
    │  │ stageWrapper.stageColor = getStageColor()    │          │
    │  └──────────────────────────────────────────────┘          │
    │                                                             │
    │  Color Mapping:                                            │
    │  - Prospecting:    #4CAF50 (Green)                         │
    │  - Qualification:  #2196F3 (Blue)                          │
    │  - Proposal:       #FF9800 (Orange)                        │
    │  - Negotiation:    #9C27B0 (Purple)                        │
    │  - Closed Won:     #00C853 (Dark Green)                    │
    │  - Closed Lost:    #F44336 (Red)                           │
    └─────────────────────────────────────────────────────────────┘
                              │
                              │ (Wrapped Data)
                              ▼
    ┌─────────────────────────────────────────────────────────────┐
    │    Chart Rendering (LWC Frontend)                           │
    │                                                             │
    │  Chart Library: Lightning Chart.js or D3.js                │
    │                                                             │
    │  ┌──────────────────────────────────────────────┐          │
    │  │ Process chartData:                           │          │
    │  │                                              │          │
    │  │ labels = data.map(d => d.stageName)          │          │
    │  │ values = data.map(d => d.opportunityCount)   │          │
    │  │ colors = data.map(d => d.stageColor)         │          │
    │  │                                              │          │
    │  │ chartConfig = {                              │          │
    │  │   type: 'doughnut',                          │          │
    │  │   data: { labels, datasets: [values] },      │          │
    │  │   options: {                                 │          │
    │  │     responsive: true,                        │          │
    │  │     maintainAspectRatio: false,              │          │
    │  │     plugins: {                               │          │
    │  │       legend: { position: 'right' },         │          │
    │  │       tooltip: { enabled: true }             │          │
    │  │     }                                        │          │
    │  │   }                                          │          │
    │  │ }                                            │          │
    │  └──────────────────────────────────────────────┘          │
    │                                                             │
    │  Interactivity:                                            │
    │  - Hover: Show stage name + count tooltip                  │
    │  - Click: (Optional) Navigate to filtered Opp list view    │
    └─────────────────────────────────────────────────────────────┘
                              │
                              │ (Platform Event / Refresh)
                              ▼
    ┌─────────────────────────────────────────────────────────────┐
    │    Auto-Refresh Mechanism                                   │
    │                                                             │
    │  Option 1: Lightning Data Service (LDS)                    │
    │  ┌──────────────────────────────────────────────┐          │
    │  │ Subscribe to Opportunity object changes      │          │
    │  │ via @wire getRecord or refreshApex()         │          │
    │  └──────────────────────────────────────────────┘          │
    │                                                             │
    │  Option 2: Platform Event Subscription                     │
    │  ┌──────────────────────────────────────────────┐          │
    │  │ Trigger: OpportunityTrigger                  │          │
    │  │ Event: Opportunity_Stage_Change__e           │          │
    │  │ Subscribe: LWC empApi module                 │          │
    │  └──────────────────────────────────────────────┘          │
    │                                                             │
    │  Option 3: Manual Refresh Button                           │
    │  ┌──────────────────────────────────────────────┐          │
    │  │ User clicks refresh icon                     │          │
    │  │ Calls refreshApex(wiredResult)               │          │
    │  └──────────────────────────────────────────────┘          │
    │                                                             │
    │  Recommended: Use refreshApex() on LWC focus              │
    │               + Manual refresh button                      │
    └─────────────────────────────────────────────────────────────┘


    ┌─────────────────────────────────────────────────────────────┐
    │    Deployment & Configuration Steps                         │
    │                                                             │
    │  1. Deploy Apex Class:                                     │
    │     AccountOpportunityStageController.cls                  │
    │     AccountOpportunityStageController_Test.cls             │
    │                                                             │
    │  2. Deploy LWC Bundle:                                     │
    │     accountOpportunityStageChart/                          │
    │     ├── accountOpportunityStageChart.js                    │
    │     ├── accountOpportunityStageChart.html                  │
    │     ├── accountOpportunityStageChart.js-meta.xml           │
    │     └── accountOpportunityStageChart.css                   │
    │                                                             │
    │  3. Deploy Static Resources:                               │
    │     Chart.js library (if using Chart.js)                   │
    │                                                             │
    │  4. Configure Lightning Record Page:                       │
    │     - Edit Account Record Page in App Builder              │
    │     - Drag custom component to layout                      │
    │     - Save and Activate page                               │
    │                                                             │
    │  5. Assign Permissions:                                    │
    │     - Grant users access to Apex class                     │
    │     - Verify CRUD permissions on Opportunity               │
    │                                                             │
    │  6. Testing:                                               │
    │     - Unit Tests (>80% coverage)                           │
    │     - Integration Testing on sandbox                       │
    │     - UAT with actual Account records                      │
    └─────────────────────────────────────────────────────────────┘


    ┌─────────────────────────────────────────────────────────────┐
    │    Technical Specifications                                 │
    │                                                             │
    │  Component Metadata (js-meta.xml):                         │
    │  ┌──────────────────────────────────────────────┐          │
    │  │ <targets>                                    │          │
    │  │   <target>lightning__RecordPage</target>     │          │
    │  │ </targets>                                   │          │
    │  │ <targetConfigs>                              │          │
    │  │   <targetConfig targets="lightning__         │          │
    │  │                 RecordPage">                 │          │
    │  │     <objects>                                │          │
    │  │       <object>Account</object>               │          │
    │  │     </objects>                               │          │
    │  │   </targetConfig>                            │          │
    │  │ </targetConfigs>                             │          │
    │  └──────────────────────────────────────────────┘          │
    │                                                             │
    │  Performance Considerations:                               │
    │  - Cacheable Apex method (client-side caching)             │
    │  - SOQL with GROUP BY (server-side aggregation)            │
    │  - Indexed fields (AccountId, StageName)                   │
    │  - Governor Limits: Max 1 SOQL query per load              │
    │  - Expected Load Time: < 500ms                             │
    │                                                             │
    │  Security & Sharing:                                       │
    │  - Respect Account sharing rules                           │
    │  - WITH SECURITY_ENFORCED in SOQL                          │
    │  - Field-level security enforced                           │
    │  - Users see only Opportunities they can access            │
    └─────────────────────────────────────────────────────────────┘

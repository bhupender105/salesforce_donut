# These are the instruction Only for creating jira epics and stories from the project plan.

## This workflow defines the lifecycle for AI assistant in SDLC Jira Epics and Stories for the project.
 
1. A BRD or PRD document is created by the BA. [human BA]  
2. That BRD document is uploaded into the SDLC agent. The SDLC plan agent will create the plan for the BRD or PRD document and transform the BRD requirement into specific Jira stories. [SDLC_Plan]  

3. Jira epics are created. [jira admin]  
4. In the epic, the appropriate Jira stories are created. [jira admin]  
5. The AI agent analyzes the requirement, creates user stories, and moves the story to Ready for BA Review. [jira admin]  
6. After the Business Analyst reviews the stories, makes relevant changes, and requirement clarification is completed, the story status is updated to Requirement Clarification Done. [human BA]  
7. The Technical Architect provides development estimation and moves the story to Ready for Development. [human Technical Architect]  
8. The system/AI updates the Jira story with: [low level design]  
   - Low-level design (text/diagram)  
9. The Technical Architect reviews the low-level design, story points, and dependent/related stories. [Low_Level_Design]  
10. Once technical design is completed and reviewed, the story remains in Ready for Development until sprint planning. [human]  
11. During Sprint Planning, stories are selected, assigned, and added to a sprint based on capacity. [human PM]  
12. Development begins, and the story moves to Development In Progress. [human]  
13. Then the implementation agent writes the code into the feature branch. [Implementation]  
14. Push the story/push the code into the GitHub repository. [Implementation]  
15. After development is completed, the story moves to Pending for QA, and relevant test cases are then attached to the story. [QA_Agent]  
16. The story is now deployed to the QA environment. [human QA]  
17. The story is then QA tested. [human QA]  
18. Once QA is approved, the story moves to Ready for Deployment. [human PM]  
19. The story is now deployed to the UAT environment and marked as Ready for UAT. [human dev]  
20. The Business stakeholders now complete the UAT and mark the story as Ready for Production deployment. [human]  
21. The story is deployed to production on the deployment day. [human]  
22. After deployment to production, the story is marked as Production Deployment Done. [human]


**Allowed JIRA Statuses:**
Created → New
Ready for BA Analysis Review → BA Review
Requirement Clarification Done → req Clarif Done
Ready for Dev → Dev Ready
Dev in Progress → In Dev
Pending for QA → QA Pending
Ready for Deployment → Deploy Ready
Production Deployment Done → Deployed

**Workflow & Rules:**
*   **Analysis:** After creation, the Business Analyst (BA) analyzes requirements and updates the status to **Requirement Clarification Done**.
*   **Design & Estimation:** The Technical Architect provides time estimates and sets the status to **Ready for Dev**. During this phase, the AI must update the story with Low Level Design (LLD) text/diagrams, story points, and dependencies.
*   **Planning:** Once design is complete, the Planning Agent assigns the story to a sprint based on the Scope of Work (SOW).
*   **Development:** The Coding Agent reads requirements, writes the code, and deploys to the Sandbox environment. The status moves to **Dev in Progress**, then **Pending for QA** upon completion.
*   **Release:** The workflow concludes by moving through **Ready for Deployment** to **Production Deployment Done**.

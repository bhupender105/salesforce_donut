# These are the instruction Only for creating jira epics and stories from the project plan.

## This workflow defines the lifecycle for Jira Epics and Stories for the project.
 
1. A Jira epics are created.
2. In the epic the appropriate Jira stories are Created.
3. The AI agent analyses the requirement creates user stoeis and moves the story to Ready for BA Review.
4. After Business Analyst reviews the stories, makes relevant changes and as requirement clarification is completed, the story status is updated to Requirement Clarification Done.
5. The Technical Architect provides development estimation and moves the story to Ready for Development.
6. The system/AI updates the Jira story with:
- Low-level design (text/diagram)
- Story points
- Dependent/related stories
7. The Technical architect reviews the low level design, story points and dependent/ related stories.
8. Once technical design is completed and reviewed, the story remains in Ready for Development until sprint planning.
9. During Sprint Planning, stories are selected, assigned, and added to a sprint based on capacity.
10. Development begins and the story moves to Development In Progress.
11. After development is completed, the story moves to Pending for QA and relevant test cases are then attached with the story.
12.  The story is now deployed to QA environment.
13.  The story is then QA tested by QA.
14. Once QA is approved, the story moves to Ready for Deployment.
15. The story is now deployed to UAT environment and marked as Ready for UAT.
16. The Business Stakeholders now completes the UAT and mark the story as Ready for Production deployment.
17. Now story is deployed to production at the deployment day.
17. After deployment to production, the story is marked as Production Deployment Done.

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

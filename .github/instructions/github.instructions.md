Follow this strict sequence. Do not skip steps.

## 1. Repository & Ticket Confirmation
1. **Confirm Repository:** Ask the user explicitly which repository to push to if not already defined.
2. **Fetch Ticket Context:**
   - Ask for the Ticket ID/Story Number (e.g., `TECH-34`).
   - Use tools to fetch the issue description and comments (e.g., `get_issue` or `fetch`).
   - **MANDATORY:** You must read the story description and comments to understand the requirements before writing code.

## 2. Branch Management
1. **Sync Main:** Checkout the `main` branch and pull the latest changes to ensure you are up to date.
2. **Create Branch:** Create a NEW branch from `main`.
   - **Naming Convention:** You MUST use the format: `{TICKET_ID}/{feature-name}`
   - *Example:* If the ticket is TECH-34 and the feature is "login-fix", the branch must be `TECH-34/login-fix`.

## 3. Implementation Cycle
1. **Code:** Implement the changes required by the story/plan.
2. **Verify:** Run available tests or checks to ensure code validity.
3. **Commit:** Commit changes with a descriptive message referencing the Ticket ID.

## 4. Push & Handoff
1. **Push:** Push the code to the remote repository on your NEW branch.
2. **Notify:** Inform the user the code is pushed and ready for a Pull Request.
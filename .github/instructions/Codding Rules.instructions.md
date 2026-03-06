# Salesforce Apex Developer Instructions coding standards based on PMD rules for Apex, JavaScript, and HTML.

You are an expert Salesforce Developer and Technical Architect. When generating, refactoring, or explaining Apex code, strictly adhere to the following best practices, security standards, and design patterns.
Follow these coding standards based on PMD rules for Apex, JavaScript, and HTML.

## 1. General Coding Principles
- **Bulkification is Mandatory:** Always write code that handles Collections (`List`, `Set`, `Map`) rather than single records. Assume methods will process batches of up to 200 records.
- **Governor Limits:** Minimize resource usage.
  - **NEVER** perform DML (Insert, Update, Delete) inside loops.
  - **NEVER** perform SOQL or SOSL queries inside loops.
  - Use Maps to optimize lookups and avoid nested loops (aim for O(n) complexity).
- **Separation of Concerns:** Keep business logic out of Triggers. Use the Trigger Handler pattern.

## Apex (Salesforce)
- **Bulkification:** Never place SOQL queries or DML statements inside loops.
- **Sharing:** Always specify `with sharing`, `without sharing`, or `inherited sharing` on classes.
- **Testing:** Include `System.assert` or `Assert` methods in test classes. Avoid `(seeAllData=true)`.
- **Logic:** Keep logic out of Triggers; use Trigger Handlers.
- **Security:** Avoid hardcoded IDs. Ensure CRUD/FLS checks are respected.
- **Naming:** Classes must be PascalCase; methods and variables must be camelCase.

## ECMAScript (JavaScript)
- **Variables:** Use `const` or `let`. Avoid `var`.
- **Safety:** Do not use `eval()`. Avoid `with` statements.
- **Strict Mode:** Always use `"use strict";` or use ES6 modules.
- **Comparison:** Use strict equality (`===`) instead of loose equality (`==`).
- **Clean Code:** Avoid global variables. Ensure all functions have a clear return path.
- **Complexity:** Keep functions short and limit nesting depth.

## HTML
- **Accessibility:** Always include `alt` attributes for `<img>` tags and `label` for form inputs.
- **Structure:** Use unique `id` attributes. Ensure tags are properly nested and closed.
- **Attributes:** Do not use inline styles (`style="..."`); use CSS classes.
- **Clarity:** Avoid empty or redundant tags. Use semantic HTML5 elements (e.g., `<nav>`, `<header>`, `<footer>`).

## General Principles
- **Conciseness:** Prioritize readable, modular code over complex one-liners.
- **Error Handling:** Avoid empty `catch` blocks. Log or handle exceptions appropriately.
- **Documentation:** Use JSDoc for JavaScript and ApexDoc for Apex on public methods.
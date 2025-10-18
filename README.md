This is a C# test automation framework built using Selenium WebDriver, structured with the Page Object Model (POM) and integrated with Reqnroll (SpecFlow fork) for BDD-style testing. The framework is modular, scalable, and supports scenario-driven development for UI automation.”.
I’ve structured the automation framework using BDD with Reqnroll, separating concerns with a layered architecture — feature files for test logic, step definitions for glue code, and page objects for UI interactions. WebDriver setup is centralized, and hooks manage test lifecycle efficiently.”
________________________________________

Folder	Purpose
BaseHooks/	Contains reusable setup/teardown logic using hooks (like [BeforeScenario], [AfterScenario]) to manage browser lifecycle, navigation, or test context.
Data/	Stores test data, configuration files, or static inputs. Useful for parameterizing tests.
Drivers/	Initializes and manages WebDriver instances. Might include browser-specific driver setup.
Features/	Contains .feature files written in Gherkin syntax for BDD scenarios. These define test behavior in a human-readable format.
Pages/	Implements the Page Object Model. Each class here represents a page (or part of a page) and encapsulates UI interactions.
StepDefinitions/	Maps Gherkin steps to C# methods. These use page objects to drive browser interactions based on the feature steps.
Support/	Contains helper utilities or shared logic, e.g., wait utilities, element helpers, constants.
________________________________________
Project Workflow:
1.	User Story is written as a .feature file in Features/.
2.	Steps are mapped in StepDefinitions/ using [Given], [When], [Then].
3.	Steps use page classes from Pages/ to interact with the UI via Selenium.
4.	Hooks in BaseHooks/ manage test setup and teardown across all scenarios.
5.	Drivers/ handles WebDriver lifecycle (Chrome, Edge, etc.).
6.	Data/ is used to parameterize tests when needed (e.g., login credentials, product names).


*** Settings ***  
Resource    ../Common/Common.robot
Resource    ../Common/CleanUp.robot
Resource    ../Pages/CreateProjectPage.robot
Resource    ../Pages/CreateTestPlan.robot
Resource    ../Pages/TestExecutions.robot

Suite Setup           Suite Setup for Admin
Suite Teardown        Suite Teardown

Metadata            nta_tcid    tcms-34

Test Tags           siv 

Documentation    @Author: QD E2E team
...    Externalid: SIV-TP-1
...    Test Objective: 
...    import and clone a test plan
...    Test Steps:
...    Step 1. Switch to nta-runner3 and import project from xml, add nta-runner as test manager
...    Expected result: OK
...    Step 2. Switch to nta-runner, open the created project and import test cases from xml.
...    Expected result: OK
...    Step 3: import test plan from xml, verify the warning.
...    Expected result: OK
...    Step 4. Check all test case are imported from XML.
...    Expected result: OK
...    Step 5. Clone this test plan. verify case in test plan kept.
...    Expected result: OK
...    Step 6. Switch to nta-runner3, delete project.
...    Expected result: OK

*** Test Cases ***
Import Test Project
    Click Import New Project Button
    Import New Project With Details    ${pj_name}    ${pj_visibility}    ${pj_domain}    ${pj_summary}    ${pj_import_file}
    HomePageFunctions-Search-And-Open-Project    ${pj_name}
    Add New User to Project    ${username_runner}    ${user_email_runner}    ${user_role_manager}

Switch To nta-runner And Import Test Cases
    Switch To User    ${username_runner}    ${password_runner}
    HomePageFunctions-Search-And-Open-Project    ${pj_name}
    Select And Click Tab By Name        ${tc_tab_name}
    Import Test Case From A File    xmlFileName=${tc_import_file}

Import Test Plan
    Select And Click Tab By Name    ${tp_tab_name}
    Click Import Test Plan Button
    Import Test Plan With Details    ${tp_summary}    ${tp_import_file}
    Verify Test Case Version Warning    

Verify Test Cases Are Imported 
    Log    select test plan
    Click Element By Locator    createTestPlan     testPlanList
    Select Target Test Plan    Test Plan TL 1
    Click Element By Locator     createTestPlan    expandAllBtn
    Verify Test Cases Imported In TP    @{tc_list}

Clone Test Plan
    Open Test Plan Burger Menu
    Log    Click on Clone Test Plan
    Click Element By Locator    createTestPlan    testPlanCloneButton
    Select Target Test Plan    Test Plan TL 1_1
    Click Element By Locator     createTestPlan    expandAllBtn
    Verify Test Cases Imported In TP    @{tc_list}

Switch To nta-runner3 And Delete Project
    Switch To User    ${username_runner3}    ${password_runner3}
    DELETE PROJECT    ${pj_name}





*** Settings ***  
Resource    ../Common/Common.robot
Resource    ../Common/CleanUp.robot
Resource    ../Pages/CreateProjectPage.robot
Resource    ../Pages/CreateTestPlan.robot
Resource    ../Pages/CreateTestSession.robot

Suite Setup    Suite Setup for Admin
Suite Teardown    Suite Teardown

Test Tags    siv TP

Documentation    @Author: QD E2E team
...    Externalid: PORTAL-TP-6
...    Test Objective: 
...    Add test suite, copy test case, delete test case and test suite
...    Test Steps:
...    Step 1. Login to QA environment with nta-runner credentials
...    Expected result: Login to QA successfully
...    Step 2. Switch to nta-runner3, import project from xml, add nta-runner as test manager
...    Expected result: Project imported successfully
...    Step 3. Switch to nta-runner, import test case from xml
...    Expected result: Test case added successfully
...    Step 4. Import test plan from other project option
...    Expected result: Test plan imported successfully
...    Step 5. Clone test plan in the same project
...    Expected result: Clone test plan successfully
...    Step 6. Switch to nta-runner3, delete project.
...    Expected result: Project deleted successfully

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


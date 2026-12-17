*** Settings ***  
Resource    ../Common/Common.robot
Resource    ../Common/CleanUp.robot
Resource    ../Pages/CreateProjectPage.robot
Resource    ../Pages/CreateTestPlan.robot
Resource    ../Pages/TestExecutions.robot
Resource    ../Pages/AllProjectPage.robot

Suite Setup    Suite Setup for Admin
Suite Teardown    Suite Teardown

Test Tags           siv TP

Documentation    @Author: QD E2E team
...    Externalid: SIV-TP-8
...    Test Objective: 
...    Verify system behavior when creating a milestone, canceling, and recreating
...    Test Steps:
...    Step 1. Login to QA environment with nta-runner credentials
...    Expected result: Login to QA successfully
...    Step 2. Switch to nta-runner3, import project from xml, add nta-runner as test manager
...    Expected result: Project imported successfully
...    Step 3. Switch to nta-runner, import test case from xml
...    Expected result: Test case added successfully
...    Step 4. Create test plan
...    Expected result: Test plan created successfully
...    Step 5. Create Milestone and click "Cancel" button	 
...    Expected result: Milestone can be cancelled successfully
...    Step 6. Create Milestone again
...    Expected result: Milestone can be cretaed successfully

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

Cancel Milestone In Test Plans
    Cancel Milestone in test plans    ${tp_tab_name}    ${milestone_name}

Add Milestone in Test Plans
    Add Milestone in Test Plans    ${tp_tab_name}    ${milestone_name}

Switch To nta-runner3 And Delete Project
    Switch To User    ${username_runner3}    ${password_runner3}
    DELETE PROJECT    ${pj_name}
*** Settings ***  
Resource    ../Common/Common.robot
Resource    ../Common/CleanUp.robot
Resource    ../Pages/CreateProjectPage.robot
Resource    ../Pages/CreateTestPlan.robot

Suite Setup           Suite Setup
Suite Teardown        Run Keywords    DELETE PROJECT    ${pj_name}
...                   AND    Suite Teardown

Test Tags           siv    TP

Documentation    @Author: QD E2E team
...    Externalid: SIV-TP-11
...    Test Objective: 
...    Verify the  JPC response data
...    Test Steps:
...    Step 1. Requesta customer project with RDP ID 4444 and name _project and prefix _pro
...    Expected result: OK
...    Step 2. Switch to admin user and approve the request
...    Expected result: OK
...    Step 3. Login with nta-runner, import test case from xml file 
...    Expected result: OK
...    Step 4. Open test plan tab, select Add test plan - Import test plan from xml file
...    Expected result: OK
...    Step 5: Select scope package id or input scope package id then click Check
...    Expected result: OK
...    Step 6: Verify the  JPC response data is mapped correctly
...    Expected result: OK

*** Test Cases ***
Request A Project
    Click Request A Project Button
    Request A Project With RDP
    ...    ${pj_prefix}
    ...    ${pj_name}
    ...    ${pj_template}
    ...    ${pj_visibility_private}
    ...    ${pj_domain}
    ...    ${pj_summary}
    ...    ${pj_jpc_id}
    ...    ${pj_jpc_name}

Switch To Admin And Approve The Request
    Switch To User    ${username_runner3}    ${password_runner3}
    Approve Project Request    ${pj_name}
    Check Project Request Approved    ${pj_name}

Switch To nta-runner And Import Test Cases
    Switch To User    ${username_runner}    ${password_runner}
    HomePageFunctions-Search-And-Open-Project    ${pj_name}
    Select And Click Tab By Name        ${tc_tab_name}
    Import Test Case From A File    xmlFileName=${tc_import_file}

Import Test Plan
    Select And Click Tab By Name    ${tp_tab_name}
    Click Import Test Plan Button
    Import Test Plan With Details    ${tp_summary}    ${tp_import_file}
    Click Element By Locator    createTestPlan    importTestPlanWarnBtn

Edit Test Plan And Update Scope Package ID
    Edit Test Plan And Update Service Deliverable ID    RDP 1
    Wait Until Page Contains   SD_18.HR.813193_0001    timeout=10s
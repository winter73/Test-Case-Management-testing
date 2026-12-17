*** Settings ***  
Resource    ../Common/Common.robot
Resource    ../Common/CleanUp.robot
Resource    ../Pages/CreateProjectPage.robot
Resource    ../Pages/CreateTestPlan.robot
Resource    ../Pages/CreateTestSession.robot
Resource    ../Pages/TestExecutions.robot

Suite Setup           Suite Setup
Suite Teardown        Run Keywords    DELETE PROJECT    ${pj_name}
...                   AND    Suite Teardown

Metadata            nta_tcid    tcms-63

Test Tags           siv

Documentation    @Author: QD E2E team
...    Externalid: SIV-PROJ-5
...    Test Objective: 
...    dashboard- ad/remove/update user
...    Test Steps:
...    Step 1. Requesta customer project with RDP ID 4444 and name _project and prefix _pro
...    Expected result: OK
...    Step 2. Switch to admin user and approve the request
...    Expected result: OK
...    Step 3. Login with nta-runner, add user nta-runner2 as guest.
...    Expected result: OK
...    Step 4. import test case from xml, create 3 test cases (SATS-1, SATS98, SATS-495)
...    Expected result: OK
...    Step 5. Create test plan
...    Expected result: OK
...    Step 6. Create a Test session and then a Test Run.
...    Expected result: OK
...    Step 7. switch to project SATS_remote, check tab is in execution then go to dashboard.
...    Expected result: OK
...    Step 8. switch to project just created, check tab is in dashboard, then go to test case, open one test case detail page.
...    Expected result: OK
...    Step 9. switch to project SATS_remote, check tab is in test case, then go to test plan.
...    Expected result: OK
...    Step 10. switch to project just created, check tab is in test plan. 
...    Expected result: OK

*** Test Cases ***
Request A Project
    Click Request A Project Button
    Request A Project With RDP
    ...    ${pj_prefix}
    ...    ${pj_name}
    ...    ${pj_template}
    ...    ${pj_visibility}
    ...    ${pj_domain}
    ...    ${pj_summary}
    ...    ${pj_jpc_id}
    ...    ${pj_jpc_name}

Switch To Admin And Approve The Request
    Switch To User    ${username_admin}    ${password_admin}
    Approve Project Request    ${pj_name}
    Check Project Request Approved     ${pj_name}

Switch To nta-runner And Add User
    Switch To User    ${username_runner}    ${password_runner}
    HomePageFunctions-Search-And-Open-Project    ${pj_name}  
    Add New User to Project    ${username_runner2}    ${user_email_runner2}    ${user_role_guest}

Add Test Case 
    Select And Click Tab By Name        ${tc_tab_name}
    Import Test Case From A File    xmlFileName=${xml_file_name_3case}

Add Test Plan
    Select And Click Tab By Name        ${tp_tab_name}
    Create Test Plan Button
    Fill Test Plan Details    ${tp_name}    ${tp_summary}    RDP_ID=${tp_sdp_id}

Add Test Session
    Select And Click Tab By Name    ${te_tab_name}
    Open And Create Test Session    ${test_session_name}    ${tp_name}    ${ts_type}    ${ts_reason}    ${ts_purpose}    ${ts_rdp_id}  
    Verify Test Session Created    ${test_session_name}

Add Test Run
    Create Test Run    ${test_session_name}

Switch To Project SATS_remote and Verify TE tab
    Log    Switch to project "SATS_remote - SATS_remote" and check tab is in execution. 
    Select Dropdown Option    dashboard    projectSwitchDropDown    SATS_remote - SATS_remote
    ${createSessionButton}    GET IDENTIFIERS    createTestSession    createSessionButton  
    Wait Until Element Is Visible    ${createSessionButton}    timeout=30s
    Log    go to dashboard
    Select And Click Tab By Name    ${dashboard_tab_name}

Switch Project Back And Verify Dashboard
    Log    switch to project just created, check tab is in dashboard 
    Select Dropdown Option    dashboard    projectSwitchDropDown    ${pj_prefix} - ${pj_name}
    Wait Until Page Contains    text=Project Summary    timeout=30s
    Log    go to test case, open one test case detail page.
    Select And Click Tab By Name    ${tc_tab_name}
    Click Element By Locator    createTestCase    arrowExpand
    ${arrowCollapse}    GET IDENTIFIERS    createTestCase    arrowCollapse
    Wait Until Page Contains Element    ${arrowCollapse}
    
    Click Element By Locator    createTestCase    testCase1
    ${editTestCase}    GET IDENTIFIERS    createTestCase    editTestCase
    Wait Until Element Is Visible    ${editTestCase}    timeout=30s

Switch To Project SATS_remote And Verify TC tab    
    Log    Switch to project "SATS_remote - SATS_remote" and check tab is in test case. 
    Select Dropdown Option    dashboard    projectSwitchDropDown    SATS_remote - SATS_remote
    ${createTestCaseButton}    GET IDENTIFIERS    testCasesPage    addButton  
    Wait Until Element Is Visible    ${createTestCaseButton}    timeout=30s
    Select And Click Tab By Name        ${tp_tab_name}

Switch Project Back And Verify TP Tab
    Log    switch to project just created, check tab is in test plan
    Select Dropdown Option    dashboard    projectSwitchDropDown    ${pj_prefix} - ${pj_name}
    ${createTestPlanButton}     GET IDENTIFIERS     createTestPlan    createTestPlanButton
    Wait Until Element Is Visible    ${createTestPlanButton}    timeout=30s



    


    
    








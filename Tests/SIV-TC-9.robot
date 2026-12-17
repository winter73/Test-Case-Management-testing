*** Settings ***  
Resource    ../Common/Common.robot
Resource    ../Common/CleanUp.robot
Resource    ../Pages/CreateProjectPage.robot
Resource    ../Pages/CreateTestPlan.robot
Resource    ../Pages/CreateTestSession.robot

Suite Setup    Suite Setup
Suite Teardown        Run Keywords    DELETE PROJECT    ${pj_name}
...                   AND    Suite Teardown

Metadata            nta_tcid    tcms-35

Test Tags    siv

Documentation    @Author: QD E2E team
...    Externalid: SIV-TC-9
...    Test Objective: 
...    Create case from origin
...    Test Steps:
...    Step 1. Request a customer project with RDP ID 4444 and name _project and prefix _pro
...    Expected result: OK
...    Step 2. Switch to admin user and approve the request
...    Expected result: OK
...    Step 3. Login with nta-runner, create test case, Origin=SATS_remote-2, select version, sync, create
...    Expected result: OK
...    Step 4. Create 2 other cases from origin = SATS_remote-3, SATS_remote-4
...    Expected result: OK
...    Step 5. Create test plan
...    Expected result: OK
...    Step 6. NTA pull package and run test
...    Expected result: OK
...    Step 7. Create a report for the last run from runner
...    Expected result: OK
...    Step 8.  Check the report has correct format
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
    Check Project Request Approved    ${pj_name}

Switch To nta-runner And Add Test Case
    Switch To User    ${username_runner}    ${password_runner}
    HomePageFunctions-Search-And-Open-Project    ${pj_name}
    Select And Click Tab By Name    ${tc_tab_name}
    Create Test Case From Sync    SATS_remote-2
    Create Test Case From Sync    SATS_remote-3
    Create Test Case From Sync    SATS_remote-4

Add Test Plan
    Select And Click Tab By Name    ${tp_tab_name}
    Create Test Plan Button
    Fill Test Plan Details    ${tp_name}    ${tp_summary}    RDP_ID=${tp_sdp_id}

Download Test Plan Package On VM
    ${plan_id}    Get Plan ID
    NTA Download TP_pkg on VM    ${plan_id}    ${ts_session_name}    ${ts_rdp_id}    ${pj_name}
    NTA run TC on VM    ${pj_name}    report=True

Create Report From Nta Runner
    NTA Create Report On VM    ${pj_name}
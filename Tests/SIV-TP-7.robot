*** Settings ***  
Resource    ../Common/Common.robot
Resource    ../Common/CleanUp.robot
Resource    ../Pages/CreateProjectPage.robot
Resource    ../Pages/CreateTestPlan.robot
Resource    ../Pages/CreateTestSession.robot

Suite Setup           Suite Setup
Suite Teardown        Run Keywords    DELETE PROJECT    ${pj_name}
...                   AND    Suite Teardown

Test Tags           siv    TP    testset

Documentation    @Author: QD E2E team
...    Externalid: SIV-TP-7
...    Test Objective: 
...    Sort test set list by TCID in Test Plan
...    Test Steps:
...    Step 1. Requesta customer project with RDP ID 4444 and name _project and prefix _pro
...    Expected result: OK
...    Step 2. Switch to admin user and approve the request
...    Expected result: OK
...    Step 3. Login with nta-runner, import 3 test cases from other project(SATS remote ATC)
...    Expected result: OK
...    Step 4. Create test plan and create 2nd testset with 2 test cases
...    Expected result: OK
...    Step 5: Edit test plan and sort test cases in testset2 by TCID descending.
...    Expected result: OK
...    Step 6: Create a test session with testset2 and verify the order of testset2.
...    Expected result: OK

*** Variables ***
${src_project}    SATS_Remote_ATC
${testset_name}    NewTestSet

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
    Import Test Case From Another Project    ${src_project}

Add Test Plan
    Select And Click Tab By Name    ${tp_tab_name}
    @{testcase_list}    Create List    ${pj_prefix}-1    ${pj_prefix}-2
    Create Test Plan Button
    Fill Test Plan Details With Test Set    ${tp_name}    ${tp_summary}    ${tp_sdp_id}    ${testset_name}    @{testcase_list}

Sort Test Case By TC ID Descending
    Edit Test Plan And Sort Test Case In Test Set    ${testset_name}    TC ID    Descending

Add Test Session With Test Set And Verify The Order
    Select And Click Tab By Name    ${te_tab_name}
    Create Test Session With Test Set
    ...    ${test_session_name}    
    ...    ${tp_name}    
    ...    ${ts_type}    
    ...    ${ts_reason}    
    ...    ${ts_purpose}
    ...    ${testset_name}
    ...    input_ts_rdp_id=3943
    Capture Page Screenshot
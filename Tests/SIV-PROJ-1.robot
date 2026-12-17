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

Metadata            nta_tcid    tcms-28

Test Tags           siv

Documentation    @Author: QD E2E team
...    Externalid: SIV-PROJ-1
...    Test Objective: 
...    dashboard- add/remove/update user
...    Test Steps:
...    Step 1. Requesta customer project with RDP ID 4444 and name _project and prefix _pro
...    Expected result: OK
...    Step 2. Switch to admin user and approve the request
...    Expected result: OK
...    Step 3. Login with nta-runner, add user nta-runner2 as engineer, add user nta-test as guest
...    Expected result: OK
...    Step 4. import test case from xml, create 3 test cases (SATS-1, SATS98, SATS-495)
...    Expected result: OK
...    Step 5. Create test plan
...    Expected result: OK
...    Step 6. Create a Test session and then a Test Run.
...    Expected result: OK
...    Step 7. switch to nta-test and check user can not update project/create test case.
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
    Add New User to Project    ${username_runner2}    ${user_email_runner2}    ${user_role_engineer}
    Add New User to Project    ${username_ntatest}    ${user_email_ntatest}    ${user_role_guest}

Add Test Case 
    Select And Click Tab By Name        ${tc_tab_name}
    Import Test Case From A File    xmlFileName=${xml_file_name_3case}

Add Test Plan
    Select And Click Tab By Name        ${tp_tab_name}
    Create Test Plan Button
    Fill Test Plan Details    ${tp_name}    ${tp_summary}    RDP_ID=${tp_sdp_id}

Add Test Session
    Select And Click Tab By Name        ${te_tab_name}
    Open And Create Test Session    ${test_session_name}    ${tp_name}    ${ts_type}    ${ts_reason}    ${ts_purpose}    ${ts_rdp_id}  
    Verify Test Session Created         ${test_session_name}

Add Test Run
    Create Test Run    ${test_session_name}

Switch To nta-test And Check User Can Not Update Project Or Create Test Case
    Switch To User    ${username_ntatest}    ${password_ntatest}
    HomePageFunctions-Search-And-Open-Project    ${pj_name}
    Log    Verify user nta-test can not update Test Plan
    Select And Click Tab By Name    ${tp_tab_name}
    Verify No Rights To Edit Test Plan
    Log    Verify user nta-test can not create test cases
    Select And Click Tab By Name        ${tc_tab_name}
    Verify No Rights To Create TC

    Log    swich to nta-runner in order to delete the project
    Switch To User    ${username_runner}    ${password_runner}





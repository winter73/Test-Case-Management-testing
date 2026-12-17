*** Settings ***
Resource            ../Common/Common.robot
Resource            ../Common/CleanUp.robot
Resource            ../Pages/CreateProjectPage.robot
Resource            ../Pages/CreateTestPlan.robot
Resource            ../Pages/CreateTestSession.robot
Resource            ../Pages/TestExecutions.robot

Suite Setup         Suite Setup
Suite Teardown      Run Keywords    DELETE PROJECT    ${pj_name}
...                     AND    Suite Teardown


Test Tags           siv    remote_execution

Documentation       @Author: QD E2E team
...                 Externalid: PORTAL-RBAC-7
...                 Test Objective:
...                 Remote Execution as Engineer
...                 Test Steps:
...                 Step 1. Requesta customer project with RDP ID 4444 and name _project and prefix _pro
...                 Expected result: OK
...                 Step 2. Switch to admin user and approve the request
...                 Expected result: OK
...                 Step 3. Login with nta-runner, import 3 test from other project with url
...                 Expected result: OK
...                 Step 4. Set the test case odder to decending.
...                 Expected result: OK
...                 Step 5. Create test plan
...                 Expected result: OK
...                 Step 6. Create a Test session and then a Test Run
...                 Expected result: OK
...                 Step 7. Create a remote session use docker env,execution order=tcid
...                 Expected result: OK
...                 Step 8. Run the test cases from Remote execution
...                 Expected result: OK
...                 Step 9. check the execution time in test summary page.
...                 Expected result: OK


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
    ${srcProject}    Set Variable    SATS_TC
    HomePageFunctions-Search-And-Open-Project    ${pj_name}
    Select And Click Tab By Name    ${tc_tab_name}
    Import Test Case From Another Project    ${srcProject}
    Sort Test Case    TC ID    Descending

Add Test Plan
    Select And Click Tab By Name    ${tp_tab_name}
    Create Test Plan Button
    Fill Test Plan Details    ${tp_name}    ${tp_summary}    RDP_ID=${tp_sdp_id}

Add Test Session
    Select And Click Tab By Name    ${te_tab_name}
    Open And Create Test Session    ${test_session_name}    ${tp_name}    ${ts_type}    ${ts_reason}    ${ts_purpose}    ${ts_rdp_id}
    Verify Test Session Created    ${test_session_name}

Add Remote Session
    Log    create remote seesion with docker env
    Open Remote Session    ${test_session_name}
    Create Remote Session    ${remote_session_name}    ${execute_env_option}    ${env_license}    Sequential    By tcid
    Verify Remote Session Created    ${remote_session_name}

Run Remote Session
    # Start to run the remote session
    Run Remote Session    ${remote_session_name}

Verify Test Result Pass
    # HomePageFunctions-Search-And-Open-Project    _project_2026-01-21_13-26-46-153374
    Select And Click Tab By Name    ${te_tab_name}
    Log    Verify test result PASS
    View Test Session    ${test_session_name}
    Verify Test Session Result As Expected    ${test_session_name}    sats_1_cpu_utilization

Verify Test execution time
    Verify Test Session ExecutionTime As Expected    ${test_session_name}    sats_1_cpu_utilization    :

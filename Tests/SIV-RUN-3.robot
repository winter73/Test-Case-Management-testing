*** Settings ***
Resource    ../Common/Common.robot
Resource    ../Common/CleanUp.robot
Resource    ../Pages/CreateProjectPage.robot
Resource    ../Pages/CreateTestPlan.robot
Resource    ../Pages/CreateTestSession.robot
Resource    ../Pages/TestExecutions.robot

Suite Setup         Suite Setup
Suite Teardown      Run Keywords    DELETE PROJECT    ${pj_name}
...                 AND    Suite Teardown

Metadata    nta_tcid    tcms-50

Test Tags    siv

Documentation       @Author: QD E2E team
...                 Externalid: SIV-RUN-3
...                 Test Objective:
...                 Variable map
...                 Test Steps:
...                 Step 1. Request a customer project with RDP ID 4444 and name _project and prefix _pro
...                 Expected result: OK
...                 Step 2. Switch to admin user and approve the request
...                 Expected result: OK
...                 Step 3. Login with nta-runner, create 1 test case and add robot script to the test case
...                 Expected result: OK
...                 Step 4. in test case page, create variable map for test case 1,with below info:
...                 {
...                     "test_var_1": "Hello, Robot Framework?",
...                     "expected_var_1": "Hello, Robot Framework!",
...                     "expected_var_2": "Hello, Robot Framework!!"
...                 }
...                 Expected result: OK
...                 Step 5. Create test plan
...                 Expected result: OK
...                 Step 6. Create a Test session and then a Test Run.
...                 Expected result: OK
...                 Step 7. create a remote session, select variable map.
...                 Expected result: OK
...                 Step 8. Run the test cases from Remote execution, verify test case failed
...                 Expected result: OK
...                 Step 9. Take a report in docx format for this test session.
...                 Expected result: OK

*** Variables ***
${var_key}    test_var_1
${var_value}    Hello, Robot Framework?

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
    Add A Test Case and Attach A File
    ...    ${tc_title}
    ...    ${tc_summary}
    ...    ${tc_estimatedtime}
    ...    ${tc_estimatedtime_auto}
    ...    ${tc_priority}
    ...    ${tc_complexity}
    ...    ${tc_template}
    ...    ${tc_mode}
    ...    ${tc_status}
    ...    ${tc_auto_file_name}

Create A New Variable Map
    Create Variable Map    ${tc_var_map}   ${pj_prefix}    ${pj_prefix}-1    1    ${tc_auto_file_name}    ${var_key}    ${var_value}

Add Test Plan
    Select And Click Tab By Name        ${tp_tab_name}
    Create Test Plan Button
    Fill Test Plan Details    ${tp_name}    ${tp_summary}    RDP_ID=${tp_sdp_id}

Add Test Session
    Select And Click Tab By Name        ${te_tab_name}
    Open And Create Test Session    ${test_session_name}    ${tp_name}    ${ts_type}    ${ts_reason}    ${ts_purpose}    ${ts_rdp_id}    ts_var=${tc_var_map}
    Verify Test Session Created         ${test_session_name}

Add Remote Session
    Log    create remote seesion with docker env
    Open Remote Session    ${test_session_name}    ${tc_var_map}
    Create Remote Session    ${remote_session_name}    Shared docker    ${env_license}
    Verify Remote Session Created    ${remote_session_name}

Run Remote Session
    Run Remote Session    ${remote_session_name}

Verify Test Result
    Select And Click Tab By Name    ${te_tab_name}
    Log    Verify test result FAIL
    Verify Test Session Result As Expected    ${test_session_name}    ${tc_title}    FAIL

Generate A Report
    Select And Click Tab By Name    ${te_tab_name}
    Generate A DOCX Report    ${tp_name}    ${test_session_name}    111    222    ${tp_name}    @{test_exec_results}
 
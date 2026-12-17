*** Settings ***
Resource            ../Common/Common.robot
Resource            ../Common/CleanUp.robot
Resource            ../Pages/CreateProjectPage.robot
Resource            ../Pages/CreateTestPlan.robot
Resource            ../Pages/CreateTestSession.robot

Suite Setup         Suite Setup
Suite Teardown      Run Keywords    DELETE PROJECT    ${pj_name}
...                 AND    Suite Teardown

Metadata    nta_tcid    tcms-55

Test Tags    siv

Documentation       @Author: QD E2E team
...                 Externalid: SIV-RUN-2
...                 Test Objective:
...                 Variable map
...                 Test Steps:
...                 Step 1. Request a customer project with RDP ID 4444 and name _project and prefix _pro
...                 Expected result: OK
...                 Step 2. Switch to admin user and approve the request
...                 Expected result: OK
...                 Step 3. Login with nta-runner, create 2 test cases and add robot scripts to the test cases
...                 Expected result: OK
...                 Step 4. in test case page, create variable map for test case 1,with below info:
...                 {
...                     "test_var_1": "Hello, Robot Framework?",
...                     "expected_var_1": "Hello, Robot Framework!",
...                     "expected_var_2": "Hello, Robot Framework!!"
...                 }
...                 Expected result: OK
...                 Step 5. click variable map list, edit this map. add another test case.
...                 {
...                     "test_var_1": "Hello, Robot Framework?",
...                     "expected_var_1": "Hello, Robot Framework!",
...                     "expected_var_2": "Hello, Robot Framework!!"
...                 }
...                 Expected result: OK
...                 Step 6. Delete this variable map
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
    ...    ${tc_title}-1
    ...    ${tc_summary}
    ...    ${tc_estimatedtime}
    ...    ${tc_estimatedtime_auto}
    ...    ${tc_priority}
    ...    ${tc_complexity}
    ...    ${tc_template}
    ...    ${tc_mode}
    ...    ${tc_status}
    ...    ${tc_auto_file_name}
    Select And Click Tab By Name    ${tc_tab_name}
    Add A Test Case and Attach A File
    ...    ${tc_title}-2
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

Edit Variable Map Add One More Test Case
    Edit Variable Map    ${tc_var_map}   ${pj_prefix}-2    1    ${tc_auto_file_name}    ${var_key}    ${var_value}

Delete This Variable Map
    Delete Variable Map    ${tc_var_map}

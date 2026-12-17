*** Settings ***
Resource            ../Common/Common.robot
Resource            ../Common/CleanUp.robot
Resource            ../Pages/CreateProjectPage.robot
Resource            ../Pages/CreateTestPlan.robot
Resource            ../Pages/CreateTestSession.robot
Resource            ../Pages/TestExecutions.robot

Suite Setup         Suite Setup
Suite Teardown      Run Keywords    DELETE PROJECT    ${pj_name}
...                 AND    Suite Teardown


Test Tags           siv    runner

Documentation       @Author: QD E2E team
...                 Externalid: SIV-RUNNER-4
...                 Test Objective:
...                 Remote Execution As Owner
...                 Test Steps:
...                 Step 1. Requesta customer project with RDP ID 4444 and name _project and prefix _pro
...                 Expected result: OK
...                 Step 2. Switch to admin user and approve the request
...                 Expected result: OK
...                 Step 3. Login with nta-runner, create 1 test cases with log2print keyword
...                 Expected result: OK
...                 Step 4. Create test plan
...                 Expected result: OK
...                 Step 5. Create a test session and then a test run
...                 Expected result: OK
...                 Step 6. Create a remote session with docker env license
...                 Expected result: OK
...                 Step 7. Run the test cases from Remote execution
...                 Expected result: OK
...                 Step 8. Check test result is PASS
...                 Expected result: OK
...    ...          Step 8. Check image in test result page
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

Switch To nta-runner And Add User
    Switch To User    ${username_runner}    ${password_runner}
    HomePageFunctions-Search-And-Open-Project    ${pj_name}
    Add New User to Project    ${username_runner2}    ${user_email_runner2}    ${user_role_manager}

Create Test Cases
    # HomePageFunctions-Search-And-Open-Project    _project_2026-01-28_15-47-54-291682  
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
    ...    ${tc_auto_file_log2print_image}
    ...    ${tc_attachment_image}

# Update Test Case And Attach Image
    # Edit Test Case And Update Attchment    ${tc_attachment_image}

Add Test Plan
    Select And Click Tab By Name    ${tp_tab_name}
    Create Test Plan Button
    Fill Test Plan Details    ${tp_name}    ${tp_summary}    RDP_ID=${tp_sdp_id}

Add Test Session
    Select And Click Tab By Name    ${te_tab_name}
    Open And Create Test Session    ${test_session_name}    ${tp_name}    ${ts_type}    ${ts_reason}    ${ts_purpose}    ${ts_rdp_id}
    Verify Test Session Created    ${test_session_name}

Add Remote Session
    Select And Click Tab By Name    ${te_tab_name}
    Log    create remote seesion with docker env
    Open Remote Session    ${test_session_name}
    Create Remote Session    ${remote_session_name}    ${execute_env_option_k8s}    ${env_license}
    Verify Remote Session Created    ${remote_session_name}

Run Remote Session
    # Start to run the remote session
    Run Remote Session    ${remote_session_name}

Verify Test Result Pass
    # HomePageFunctions-Search-And-Open-Project    	_project_2026-01-27_16-20-14-790054
    Log    Verify test result PASS
    Select And Click Tab By Name    ${te_tab_name}
    Verify Test Session Result As Expected    ${test_session_name}    ${tc_title}

Verify log2print message in Test result
    Switch To User    ${username_runner}    ${password_runner}
    HomePageFunctions-Search-And-Open-Project    ${pj_name}
    Select And Click Tab By Name    ${tp_tab_name}
    Log    Verify test result has images
    Select And Click Tab By Name    ${te_tab_name}
    Verify Test Step Image in Test Result   ${test_session_name}    ${tc_title}    react.png
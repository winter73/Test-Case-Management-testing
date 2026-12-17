*** Settings ***
Resource            ../Common/Common.robot
Resource            ../Common/CleanUp.robot
Resource            ../Pages/CreateProjectPage.robot
Resource            ../Pages/CreateTestPlan.robot
Resource            ../Pages/CreateTestSession.robot

Suite Setup         Suite Setup
Suite Teardown      Run Keywords    DELETE PROJECT    ${pj_name}
...                 AND    Suite Teardown

Metadata            nta_tcid    tcms

Test Tags           test session

Documentation       @Author: QD E2E team
...                 Externalid: SIV-TE-15
...                 Test Objective:
...                 Verify the creation of test sesson with not exist/invalid RDP id
...                 Test Steps:
...                 Step 1. Requesta customer project with RDP ID 4444 and name _project and prefix _pro
...                 Expected result: OK
...                 Step 2. Switch to admin user and approve the request
...                 Expected result: OK
...                 Step 3. Login with nta-runner, create 3 test cases and add robot scripts to the test cases
...                 Expected result: OK
...                 Step 4. Create test plan
...                 Expected result: OK
...                 Step 5. Create a Test Session using an RDP ID that is not existed in the menu.
...                 Expected result: check the error message is as expected
...                 Step 6. Create a Test Session using an invalid RDP ID.
...                 Expected result: check the error messages is as expected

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
    ...    ${sats1_title}
    ...    ${tc_summary}
    ...    ${tc_estimatedtime}
    ...    ${tc_estimatedtime_auto}
    ...    ${tc_priority}
    ...    ${tc_complexity}
    ...    ${tc_template}
    ...    ${tc_mode}
    ...    ${tc_status}
    ...    ${sats1_robot_file}
    Select And Click Tab By Name    ${tc_tab_name}
    Add A Test Case and Attach A File
    ...    ${sats98_title}
    ...    ${tc_summary}
    ...    ${tc_estimatedtime}
    ...    ${tc_estimatedtime_auto}
    ...    ${tc_priority}
    ...    ${tc_complexity}
    ...    ${tc_template}
    ...    ${tc_mode}
    ...    ${tc_status}
    ...    ${sats98_robot_file}
    Select And Click Tab By Name    ${tc_tab_name}
    Add A Test Case and Attach A File
    ...    ${sats495_title}
    ...    ${tc_summary}
    ...    ${tc_estimatedtime}
    ...    ${tc_estimatedtime_auto}
    ...    ${tc_priority}
    ...    ${tc_complexity}
    ...    ${tc_template}
    ...    ${tc_mode}
    ...    ${tc_status}
    ...    ${sats495_robot_file}

Add Test Plan
    Select And Click Tab By Name    ${tp_tab_name}
    Create Test Plan Button
    Fill Test Plan Details    ${tp_name}    ${tp_summary}    RDP_ID=${tp_sdp_id}

Add Test Session
    Select And Click Tab By Name    ${te_tab_name}
    Open And Create Test Session    
    ...    ${test_session_name}    
    ...    ${tp_name}    
    ...    ${ts_type}    
    ...    ${ts_reason}    
    ...    ${ts_purpose}
    ...    input_ts_rdp_id=3943
    Verify Test Session Created    ${test_session_name}

Verify RDP ID Is Not Exist
    Open And Verify Test Session RDP ID Not Exist
    ...    ${test_session_name}    
    ...    ${tp_name}    
    ...    input_ts_rdp_id=5000
    ...    err_msg=The RPD ID does not belongs to the Service Deliverable

Verify RDP ID Is Not Valid
    Open And Verify Test Session RDP ID Invalid
    ...    ${test_session_name}    
    ...    ${tp_name}    
    ...    input_ts_rdp_id=abcd
    ...    err_msg=JPC data with id abcd not found, please try with different artifact ID
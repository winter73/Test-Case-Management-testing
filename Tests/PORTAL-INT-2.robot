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

Metadata            nta_tcid    tcms-5

Test Tags           integration

Documentation       @Author: QD E2E team
...                 Externalid: PORTAL-INT-2
...                 Test Objective:
...                 Manual Run and Report as Owner Wsl - Remove Test Case from test plan
...                 Test Steps:
...                 Step 1. Requesta customer project with RDP ID 4444 and name _project and prefix _pro
...                 Expected result: OK
...                 Step 2. Switch to admin user and approve the request
...                 Expected result: OK
...                 Step 3. Login with nta-runner, create 3 test cases and add robot scripts to the test cases
...                 Expected result: OK
...                 Step 4. Create test plan
...                 Expected result: OK
...                 Step 5. Create test session and test run
...                 Expected result: OK
...                 Step 6. Manually Update Test Result In TCMS
...                 Expected result: OK
...                 Step 7. Take a report in docx format for this test session from TCMS.
...                 Expected result: OK
...                 Step 8. Remove Test Case from test plan, check that automatically removed the test case from test session.
...                 Expected result: OK
...                 Step 9. Test execution related to that test case should be deleted.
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
    # please keep below two lines, otherwise, sometimes it fails to create test result
    Select And Click Tab By Name    ${myprojects_tab_name}
    HomePageFunctions-Search-And-Open-Project    ${pj_name}
    Select And Click Tab By Name    ${tp_tab_name}
    Create Test Plan Button
    Fill Test Plan Details    ${tp_name}    ${tp_summary}    RDP_ID=${tp_sdp_id}
    Sleep    5s

Add Test Session
    Select And Click Tab By Name    ${te_tab_name}
    Open And Create Test Session    ${test_session_name}    ${tp_name}    ${ts_type}    ${ts_reason}    ${ts_purpose}    ${ts_rdp_id}
    Verify Test Session Created    ${test_session_name}

Add Test Run
    Create Test Run    ${test_session_name}
    Wait Until Element Is Visible    xpath=//div[@data-rbd-draggable-id]    10s

Manually Update Test Result In TCMS
    # ${case_id}=    Extract Test Case IDs
    log To Console    project_prefix: ${pj_prefix}  
    ${case_id}    Create List    ${pj_prefix}-1    ${pj_prefix}-2    ${pj_prefix}-3

    ${result_mapping}=    Create Dictionary
    ...    ${case_id}[0]=FAIL
    ...    ${case_id}[1]=PASS
    ...    ${case_id}[2]=FAIL

    Log    ${result_mapping}

    # Set Results For Test Cases Items    ${result_mapping}
    Set Results For Test Cases Items    ${result_mapping}    ${case_id}

Generate Report
    Select And Click Tab By Name    ${te_tab_name}
    Log To Console    Take a report in docx format for this test session from TCMS.
    Generate A DOCX Report    ${tp_name}    ${test_session_name}    111    222    ${tp_name}    @{test_exec_results}

Remove Test Case In Test Plan
    Log    Swith to Test Plan Tab
    Select And Click Tab By Name    ${tp_tab_name}
    Log To Console    Remove Test Case
    Remove All Test Cases In Test Plan
    Log To Console    Verify no Test Session Found
    Verify no Test Session Found

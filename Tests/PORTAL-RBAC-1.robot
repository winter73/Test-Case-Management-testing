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

Metadata            nta_tcid    tcms-13

Test Tags           integration

Documentation       @Author: QD E2E team
...                 Externalid: PORTAL-RBAC-1
...                 Test Objective:
...                 Manual Run and Report as Engineer
...                 Test Steps:
...                 Step 1. Requesta customer project with RDP ID 4444 and name _project and prefix _pro
...                 Expected result: OK
...                 Step 2. Switch to admin user and approve the request
...                 Expected result: OK
...                 Step 3. Add user nta-runner2 as engineer
...                 Expected result: OK
...                 Step 4. Login with nta-runner, create 3 test cases and add robot scripts to the test cases
...                 Expected result: OK
...                 Step 5. Create test plan
...                 Expected result: OK
...                 Step 6. Download test plan in TCMS
...                 Expected result: OK
...                 Step 7. Manually run of the tests
...                 Expected result: OK
...                 Step 8. Manually Update Test Result In TCMS
...                 Expected result: OK
...                 Step 9. Take a report in html format for this test session from TCMS.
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
    Add New User to Project    ${username_runner2}    ${user_email_runner2}    ${user_role_engineer}

Create Test Cases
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
    Select And Click Tab By Name    ${myprojects_tab_name}
    HomePageFunctions-Search-And-Open-Project    ${pj_name}
    Select And Click Tab By Name    ${tp_tab_name}
    Create Test Plan Button
    Fill Test Plan Details    ${tp_name}    ${tp_summary}    RDP_ID=${tp_sdp_id}

Download Test Plan Package
    Download Test Plan

Add Test Session
    Select And Click Tab By Name    ${te_tab_name}
    Open And Create Test Session    ${test_session_name}    ${tp_name}    ${ts_type}    ${ts_reason}    ${ts_purpose}    ${ts_rdp_id}
    Verify Test Session Created    ${test_session_name}

Add Test Run
    Create Test Run    ${test_session_name}

Manually Update Test Result In TCMS
    # ${case_id}=    Extract Test Case IDs
    ${case_id}    Create List
    FOR    ${i}    IN RANGE    1    4
        ${item}    Set Variable    ${pj_prefix}-${i}
        Append To List    ${case_id}    ${item}
    END
    Log To Console    ${case_id}

    ${result_mapping}=    Create Dictionary
    ...    ${case_id}[0]=FAIL
    ...    ${case_id}[1]=PASS
    ...    ${case_id}[2]=FAIL

    Log    ${result_mapping}

    Set Results For Test Cases Items    ${result_mapping}    ${case_id}

Generate A Report In Html Format
    Select And Click Tab By Name    ${te_tab_name}
    Generate A HTML Report    ${tp_name}    ${test_session_name}    111    222    ${tp_name}    @{test_exec_results}

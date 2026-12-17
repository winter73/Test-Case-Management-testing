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

Test Tags           siv    TE

Documentation       @Author: QD E2E team
...                 Externalid: PORTAL-TE-Filter-2
...                 Test Objective:
...                 Filter for column "Test Run" in test execution page
...                 Test Steps:
...                 Step 1. Requesta customer project with RDP ID 4444 and name _project and prefix _pro
...                 Expected result: OK
...                 Step 2. Switch to admin user and approve the request
...                 Expected result: OK
...                 Step 3. Login with nta-runner, create 3 test cases and add robot scripts to the test cases
...                 Expected result: OK
...                 Step 4. Create test plan
...                 Expected result: OK
...                 Step 5. Create test session and 2 test runs
...                 Expected result: OK
...                 Step 6. Manually Update Test Result In TCMS
...                 Expected result: OK
...                 Step 7. Filter the Test Runs on Test session page.
...                 Expected result: OK

*** Variables ***
${test_run_name_1}    autorun1
${test_run_name_2}    autorun2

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
    Select And Click Tab By Name    ${myprojects_tab_name}
    HomePageFunctions-Search-And-Open-Project    ${pj_name}
    Select And Click Tab By Name    ${tp_tab_name}
    Create Test Plan Button
    Fill Test Plan Details    ${tp_name}    ${tp_summary}    RDP_ID=${tp_sdp_id}

Add Test Session
    Select And Click Tab By Name    ${te_tab_name}
    Open And Create Test Session    ${test_session_name}    ${tp_name}    ${ts_type}    ${ts_reason}    ${ts_purpose}    ${ts_rdp_id}
    Verify Test Session Created    ${test_session_name}

Add Test Runs And Manually Update Test Results
    Select And Click Tab By Name    ${te_tab_name}
    Create Test Run    ${test_session_name}    ${test_run_name_1}

    Log    Manually update test results for 1st run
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

    Log    Create 2nd test run and Manually update test results
    View Test Session    ${test_session_name}
    Create Test Run    ${test_session_name}    ${test_run_name_2}

    ${case_id}    Create List
    FOR    ${i}    IN RANGE    1    3    
        ${item}    Set Variable    ${pj_prefix}-${i}
        Append To List    ${case_id}    ${item}
    END
    Log To Console    ${case_id}

    ${result_mapping}=    Create Dictionary
    ...    ${case_id}[0]=PASS
    ...    ${case_id}[1]=FAIL

    Log    ${result_mapping}
    Set Results For Test Cases Items    ${result_mapping}    ${case_id}

Filter Test Result in Test Session  
    View Test Session    ${test_session_name}
    ${filtertable}    Filter Test Run And Get Table    ${test_run_name_1}
    Should Contain    ${filtertable}    ${pj_prefix}-3
    Should Not Contain   ${filtertable}    ${pj_prefix}-1
    Should Not Contain    ${filtertable}    ${pj_prefix}-2
    ${filtertable}    Filter Test Run And Get Table    ${test_run_name_2}
    Should Not Contain    ${filtertable}    ${pj_prefix}-3
    Should Contain   ${filtertable}    ${pj_prefix}-1
    Should Contain    ${filtertable}    ${pj_prefix}-2





     
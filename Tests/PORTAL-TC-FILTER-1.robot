*** Settings ***
Resource            ../Common/Common.robot
Resource            ../Common/CleanUp.robot
Resource            ../Pages/CreateProjectPage.robot
Resource            ../Pages/CreateTestCase.robot

Suite Setup         Suite Setup
Suite Teardown      Run Keywords    DELETE PROJECT    ${pj_name}
...                 AND    Suite Teardown

Test Tags           portal    filter

Documentation       @Author: QD E2E team
...                 Externalid: PORTAL-TC-FILTER-1
...                 Test Objective:
...                 Test Case Filter functionality - Filter and Reset
...                 Test Steps:
...                 Step 1. Login to TCMS with nta-runner credentials and request a private project with RDP ID
...                 Expected result: OK
...                 Step 2. Login with admin and approve project
...                 Expected result: OK
...                 Step 3. Login with nta-runner, open project, create 2 test cases
...                 Expected result: OK
...                 Step 4. Create another suite, copy 1 test case to that suite
...                 Expected result: OK
...                 Step 5. Open filter test case, select all conditions that only match 1 of test cases then apply and verify the result
...                 Expected result: OK
...                 Step 6. Click reset button, then apply, verify test case tree returns to non-filter
...                 Expected result: OK

*** Variables ***
${FILTER_TEST_SUITE}    FilterTestSuite
${TC_TITLE_1}           FilterTestCase1
${TC_TITLE_2}           FilterTestCase2

*** Test Cases ***
Request A Private Project With RDP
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
    Switch To User    ${username_admin}    ${password_admin}
    Approve Project Request    ${pj_name}
    Check Project Request Approved    ${pj_name}

Switch To nta-runner And Create Test Cases
    Switch To User    ${username_runner}    ${password_runner}
    HomePageFunctions-Search-And-Open-Project    ${pj_name}
    Select And Click Tab By Name    ${tc_tab_name}
    # Create first test case - Manual, Low complexity
    Add A Test Case and Attach A File
    ...    ${TC_TITLE_1}
    ...    ${tc_summary}
    ...    ${tc_estimatedtime}
    ...    ${tc_estimatedtime_auto}
    ...    High
    ...    Low
    ...    ${tc_template}
    ...    Manual
    ...    ${tc_status}
    ...    ${sats1_robot_file}
    # Create second test case - Automated, High complexity
    Select And Click Tab By Name    ${tc_tab_name}
    Add A Test Case and Attach A File
    ...    ${TC_TITLE_2}
    ...    ${tc_summary}
    ...    ${tc_estimatedtime}
    ...    ${tc_estimatedtime_auto}
    ...    Low
    ...    High
    ...    ${tc_template}
    ...    Automated
    ...    ${tc_status}
    ...    ${sats98_robot_file}

Create Test Suite And Copy Test Case To Suite
    Select And Click Tab By Name    ${tc_tab_name}
    Create New Test Suite    ${pj_name}    ${FILTER_TEST_SUITE}
    Copy Test Case From Suite    ${pj_name}    ${FILTER_TEST_SUITE}    ${TC_TITLE_1}

Open Filter And Apply Conditions To Match One Test Case
    [Documentation]    Filter to show only TC_TITLE_2 (Automated, High complexity)
    Select And Click Tab By Name    ${tc_tab_name}
    Filter Test Case By Multiple Conditions    Automated    High
    # Verify only TC_TITLE_2 is visible, TC_TITLE_1 and Suite are hidden
    Verify Test Case Visible    ${TC_TITLE_2}
    Verify Test Case Not Visible    ${TC_TITLE_1}
    Verify Test Case Not Visible    ${FILTER_TEST_SUITE}

Click Reset And Verify Test Case Tree Returns To Normal
    [Documentation]    Reset filter and verify all test cases are visible again
    Reset Test Case Filter
    # Verify both test cases are visible
    Verify Test Case Visible    ${TC_TITLE_1}
    Verify Test Case Visible    ${TC_TITLE_2}

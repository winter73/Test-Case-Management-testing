*** Settings ***
Resource            ../Common/Common.robot
Resource            ../Common/CleanUp.robot
Resource            ../Pages/CreateProjectPage.robot
Resource            ../Pages/CreateTestPlan.robot
Resource            ../Pages/CreateTestSession.robot
Resource            ../Pages/TestExecutions.robot
Resource            ../Pages/AllProjectPage.robot

Suite Setup         Suite Setup
Suite Teardown      Run Keywords    DELETE PROJECT    ${pj_name}
 ...                AND    Suite Teardown

Metadata            nta_tcid    tcms-14

Test Tags           integration

Documentation       @Author: QD E2E team
...                 Externalid: PORTAL-COMP-5
...                 Test Objective:
...                 Run Tests on Windows (wsl) - create and check milestone
...                 Test Steps:
...                 Step 1. Request a private project and name _project 1 and prefix _pro1
...                 Expected result: Request a project successfully
...                 Step 2. Switch to admin user and approve the request
...                 Expected result: The project is approved successfully
...                 Step 3. Import 1 test from xml file with url for robot file
...                 Expected result: OK
...                 Step 4. Create test plan
...                 Expected result: OK
...                 Step 5. Add Milestone/Users with 1 case pass
...                 Expected result: OK
...                 Step 6. Download Test Plan Package
...                 Expected result: OK
...                 Step 7. NTA run test case on wsl
...                 Expected result: OK
...                 Step 8. NTA upload test results
...                 Expected result: OK
...                 Step 9. Generate A Report
...                 Expected result: OK
...                 Step 10. Check the milestone state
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

Add Test Case
    Switch To User    ${username_runner}    ${password_runner}
    HomePageFunctions-Search-And-Open-Project    ${pj_name}
    Select And Click Tab By Name    ${tc_tab_name}
    Import Test Case From A File    xmlFileName=${xml_file_name_1case}

Add Test Plan
    Select And Click Tab By Name    ${myprojects_tab_name}
    HomePageFunctions-Search-And-Open-Project    ${pj_name}
    Select And Click Tab By Name    ${tp_tab_name}
    Create Test Plan Button
    Fill Test Plan Details    ${tp_name}    ${tp_summary}    RDP_ID=${tp_sdp_id}

Add Milestone in Test Plans
    Add Milestone in Test Plans    ${tp_tab_name}    ${milestone_name}

Download Test Plan Package
    ${plan_id}    Get Plan ID
    NTA Download TP_pkg on VM    ${plan_id}    ${ts_session_name}    ${ts_rdp_id}    ${pj_name}

NTA Run Test Cases On VM And Upload Test Results
    NTA Run TC On VM    ${pj_name}

Verify Test Result Pass
    Select And Click Tab By Name    ${te_tab_name}
    Log    Verify test result PASS
    # View Test Session    ${ts_session_name}
    Verify Test Session Result As Expected    ${ts_session_name}    Test case TL 8

Generate A Report
    Select And Click Tab By Name    ${te_tab_name}
    @{test_exec_results}    Create List    PASS    FAIL    SKIP    NOT RUN
    Generate A DOCX Report    ${tp_name}    ${ts_session_name}    111    222    ${tp_name}    @{test_exec_results}

Switch To User tcms_admin And Refresh Milestone
    Switch To User    ${username_admin}    ${password_admin}
    Select And Click Tab By Name        ${allproject_tab_name}
    Search All Projects And Open Project by Prefix    ${pj_prefix}
    Select And Click Tab By Name    ${dashboard_tab_name}
    Refresh Milestone Schedule

Check The Milestone State In Testplan Is Green
    Verify Testplan Milestone Element Colour Green   ${tp_tab_name}    ${ms_green_color}    ${ms_red_color}

Switch To nta-runner Create Milestone With type=testcase And percentage=110%
    Switch To User    ${username_runner}    ${password_runner}
    HomePageFunctions-Search-And-Open-Project    ${pj_name}
    Create Milestone in Dashboard with Error    ${milestone_name}    Percentage    110
    ${error_message}    GET IDENTIFIERS    createProject    milestoneErrorMessage
    ${error_is_visible}    Run Keyword And Return Status    
    ...    Wait Until Element Is Visible   ${error_message}    timeout=5s
    Run Keyword If    ${error_is_visible} == ${False}    
    ...    Fail    Expected error message "Percentage must be between 0 and 100" was not displayed
    Log    Test Passed: Error message is displayed correctly.
    Execute JavaScript    document.evaluate('//button[contains(@class,"cancel-btn")]', document, null, XPathResult.FIRST_ORDERED_NODE_TYPE, null).singleNodeValue.click()

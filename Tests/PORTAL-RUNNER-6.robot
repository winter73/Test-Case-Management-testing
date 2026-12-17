*** Settings ***  
Resource    ../Common/Common.robot
Resource    ../Common/CleanUp.robot
Resource    ../Pages/CreateProjectPage.robot
Resource    ../Pages/CreateTestPlan.robot
Resource    ../Pages/TestExecutions.robot

Suite Setup           Suite Setup
Suite Teardown        Run Keywords    DELETE PROJECT    ${pj_name}
...                   AND    Suite Teardown

Test Tags           integration runner

Documentation    @Author: QD E2E team
...    Externalid: PORTAL-RUNNER-6
...    Test Objective: 
...    Run Tests on VM
...    Test Steps:
...    Step 1. Request a customer project with RDP ID 4444 and name _project and prefix _pro
...    Expected result: Request a project successfully
...    Step 2. Switch to admin user and approve the request
...    Expected result: The project is approved successfully
...    Step 3. Login with nta-runner, add 3 test cases from another project
...    Expected result: Test suite added successfully
...    Step 4. Create test plan
...    Expected result: Test plan created successfully
...    Step 5. Create test session
...    Expected result: Test session created successfully
...    Step 6. Download Test Plan Package with specify test session ID
...    Expected result: Test Plan Package downloaded with specify test session ID
...    Step 7. Execute test suites 
...    Expected result: Test suites executed successfully
...    Step 8. Take a report in html format for this test session from TCMS
...    Expected result: Html report created successfully
...    Step 9. Create DOCX report using nta runner
...    Expected result: DOCX report created successfully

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

Import Test Cases
    Switch To User    ${username_runner}    ${password_runner}
    HomePageFunctions-Search-And-Open-Project    ${pj_name}
    Select And Click Tab By Name        ${tc_tab_name}
    Import Test Case From A File    xmlFileName=${xml_file_name_3case}

Add Test Plan
    Select And Click Tab By Name    ${tp_tab_name}
    Create Test Plan Button
    Fill Test Plan Details    ${tp_name}    ${tp_summary}    RDP_ID=${tp_sdp_id}

Add Test Session
    Select And Click Tab By Name        ${te_tab_name}
    Open And Create Test Session    ${test_session_name}    ${tp_name}    ${ts_type}    ${ts_reason}    ${ts_purpose}    ${ts_rdp_id}  
    Verify Test Session Created         ${test_session_name}

Download test plan package
    Select And Click Tab By Name        ${tp_tab_name}
    Click Element By Locator    createTestPlan     testPlanList
    Select Target Test Plan    ${tp_name}
    ${plan_id}    Get Plan ID
    Select And Click Tab By Name        ${te_tab_name}
    NTA Download TP_pkg on VM With Specify Test Session ID    ${plan_id}    ${test_session_name}    ${pj_name}

Run Test Cases On VM And Upload Test Results
    Log To Console    Execute test case command
    NTA Run TC On VM    ${pj_name}    report=True

Create Html Report Using Nta Runner
    NTA Create Report On VM    ${pj_name}    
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
...    Externalid: PORTAL-RUNNER-5
...    Test Objective: 
...    Run Tests on VM
...    Test Steps:
...    Step 1. Request a customer project with RDP ID 4444 and name _project and prefix _pro
...    Expected result: Request a project successfully
...    Step 2. Switch to admin user and approve the request
...    Expected result: The project is approved successfully
...    Step 3. Login with nta-runner, add 3 test cases from another project
...    Expected result: Test suite added successfully
...    Step 4. Set environment variables for nta runner
...    Expected result: Environment variables added successfully
...    Step 5. Create test plan
...    Expected result: Test plan created successfully
...    Step 6. Download Test Plan Package with testplan ID
...    Expected result: Test Plan Package downloaded with testplan ID
...    Step 7. Execute test suites 
...    Expected result: Test suites executed successfully
...    Step 8. Create Html report using nta runner
...    Expected result: Html report created successfully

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

Download test plan package
    ${plan_id}    Get Plan ID
    NTA Download TP_pkg on VM with prefix    ${tp_name}    ${ts_session_name}    ${ts_rdp_id}    ${pj_name}    ${pj_prefix}

Run Test Cases On VM And Upload Test Results
    Log To Console    Execute test case command
    NTA Run TC On VM    ${pj_name}    report=True

Create Html Report Using Nta Runner
    NTA Create Report On VM    ${pj_name}    
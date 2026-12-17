*** Settings ***  
Resource    ../Common/Common.robot
Resource    ../Common/CleanUp.robot
Resource    ../Pages/CreateProjectPage.robot
Resource    ../Pages/CreateTestPlan.robot
Resource    ../Pages/TestExecutions.robot

Suite Setup           Suite Setup
Suite Teardown        Run Keywords    DELETE PROJECT    ${pj_name}
...                   AND    Suite Teardown

Metadata            nta_tcid    tcms-6

Test Tags           integration

Documentation    @Author: QD E2E team
...    Externalid: PORTAL-COMP-1
...    Test Objective: 
...    Run Tests on VM
...    Test Steps:
...    Step 1. Requesta customer project with RDP ID 4444 and name _project and prefix _pro
...    Expected result: OK
...    Step 2. Switch to admin user and approve the request
...    Expected result: OK
...    Step 3. Login with nta-runner, add 3 test cases from another project
...    Expected result: OK
...    Step 4. Create test plan
...    Expected result: OK
...    Step 5. Download Test Plan Package from NTA runner
...    Expected result: OK
...    Step 6. NTA run test case on VM
...    Expected result: OK
...    Step 7. NTA upload test results
...    Expected result: OK
...    Step 8. Generate A Report
...    Expected result: OK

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
    ${srcProject}    Set Variable    SATS_Remote_ATC
    HomePageFunctions-Search-And-Open-Project    ${pj_name}
    Select And Click Tab By Name    ${tc_tab_name}
    Import Test Case From Another Project    ${srcProject}

Add Test Plan
    Select And Click Tab By Name    ${tp_tab_name}
    Create Test Plan Button
    Fill Test Plan Details    ${tp_name}    ${tp_summary}    RDP_ID=${tp_sdp_id}

Download test plan package
    ${plan_id}    Get Plan ID
    NTA Download TP_pkg on VM    ${plan_id}    ${ts_session_name}    ${ts_rdp_id}    ${pj_name}

NTA Run Test Cases On VM And Upload Test Results And Upload Test Result
    NTA Run TC On VM    ${pj_name}

Verify Test Result Pass
    Select And Click Tab By Name    ${te_tab_name}
    View Test Case Run Order    ${ts_session_name}

Generate a report
    Select And Click Tab By Name    ${te_tab_name}
    Generate A DOCX Report    ${tp_name}    ${ts_session_name}    111    222    ${tp_name}    @{test_exec_results}

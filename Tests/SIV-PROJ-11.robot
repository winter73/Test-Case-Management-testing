*** Settings ***  
Resource    ../Common/Common.robot
Resource    ../Common/CleanUp.robot
Resource    ../Pages/CreateProjectPage.robot
Resource    ../Pages/CreateTestPlan.robot
Resource    ../Pages/TestExecutions.robot

Suite Setup           Suite Setup
Suite Teardown        Run Keywords    DELETE PROJECT    ${pj_name}
...                   AND    Suite Teardown

Metadata            nta_tcid    tcms-27

Test Tags           siv  

Documentation    @Author: QD E2E team
...    Externalid: SIV-PROJ-11
...    Test Objective: 
...    onboarding BATS e2e test case to tcms
...    Test Steps:
...    Step 1. Request a customer project with RDP ID 4444 and name _project and prefix _pro
...    Expected result: OK
...    Step 2. Switch to admin user and approve the request
...    Expected result: OK
...    Step 3. Switch to nta-runner, import BATS test from xml.
...    Expected result: OK
...    Step 4. Create test plan
...    Expected result: OK
...    Step 5: nta pkg pull plan package from TCMS
...    Expected result: OK
...    Step 6. NTA run test case with paramter=group
...    Expected result: OK
...    Step 7. NTA upload test results and verify test case run order
...    Expected result: OK
...    Step 8. Create a report for the last run from runner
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
    Check Project Request Approved     ${pj_name}

Add Test Case
    Switch To User    ${username_runner}    ${password_runner}
    HomePageFunctions-Search-And-Open-Project    ${pj_name}  
    Select And Click Tab By Name        ${tc_tab_name}
    Import Test Case From A File    xmlFileName=${xml_file_name_grouptest}

Add Test Plan
    Select And Click Tab By Name    ${tp_tab_name}
    Create Test Plan Button
    Fill Test Plan Details    ${tp_name}    ${tp_summary}    RDP_ID=${tp_sdp_id}

Download Test Plan Package
    ${plan_id}    Get Plan ID
    NTA Download TP_pkg on VM    ${plan_id}    ${ts_session_name}    ${ts_rdp_id}    ${pj_name}

NTA Run Test Cases On VM And Upload Test Results
    Log    Execute only one test case to verify if setup and teardown would be executed.
    NTA Run TCid On VM
    ...    pj_name=${pj_name}
    ...    tcid=${pj_prefix}-3    
    ...    queue_mode=grouped

Verify Test Result Pass And Verify Test Case Run Order
    Select And Click Tab By Name    ${te_tab_name}
    View Test Case Run Order For Queue Grouped    ${ts_session_name}

Generate A Report
    Select And Click Tab By Name    ${te_tab_name}
    Generate A HTML Report    ${tp_name}    ${ts_session_name}    111    222    ${tp_name}    @{test_exec_results}

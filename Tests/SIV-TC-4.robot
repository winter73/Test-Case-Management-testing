*** Settings ***  
Resource    ../Common/Common.robot
Resource    ../Common/CleanUp.robot
Resource    ../Pages/CreateProjectPage.robot
Resource    ../Pages/CreateTestPlan.robot
Resource    ../Pages/CreateTestSession.robot
Resource    ../Pages/TestExecutions.robot

Suite Setup           Suite Setup
Suite Teardown        Run Keywords    DELETE PROJECT    ${pj_name}
 ...                   AND    Suite Teardown

Metadata    nta_tcid    tcms-64

Test Tags    siv    

Documentation    @Author: QD E2E team
...    Externalid: SIV-TC-4
...    Test Objective: 
...    Add image, table, headings in test case summary
...    Test Steps:
...    Step 1. login with admin to QA environment
...    Expected result: OK
...    Step 2. Request a customer project with RDP ID 4444 and name _project and prefix _pro
...    Expected result: OK
...    Step 3. Import test case from xml, create 3 test cases.
...    Expected result: OK
...    Step 4. Import 1 test case with table, image, bullet
...    Expected result: OK
...    Step 5. Create test plan
...    Expected result: OK
...    Step 6. Nta pull package and run test
...    Expected result: OK
...    Step 7. Create a report for the last run from runner
...    Expected result: OK
...    Step 8. Check the report has correct format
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
    Select And Click Tab By Name    ${tc_tab_name}
    Import Test Case From A File    xmlFileName=${xml_file_name_grouptest}

Import Test Case
    ${src_project}    Set Variable    SATS_TC
    Import Test Case From Another Project    ${src_project}

Add Test Plan
    Select And Click Tab By Name    ${tp_tab_name}
    Create Test Plan Button
    Fill Test Plan Details    ${tp_name}    ${tp_summary}    RDP_ID=${tp_sdp_id}

Download Test Plan Package On VM
    ${plan_id}    Get Plan ID
    NTA Download TP_pkg on VM    ${plan_id}    ${ts_session_name}    ${ts_rdp_id}    ${pj_name}
    NTA run TC on VM    ${pj_name}    report=True

Create Report From Nta Runner
    NTA Create Report On VM    ${pj_name}    
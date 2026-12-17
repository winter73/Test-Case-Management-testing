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

Metadata            nta_tcid    tcms-59

Test Tags           siv

Documentation    @Author: QD E2E team
...    Externalid: SIV-PROJ-10
...    Test Objective: 
...    add RDP in private project, add RDP in test plan, then change it to other RDP.
...    Test Steps:
...    Step 1. Requesta customer project with RDP ID 4444 and name _project and prefix _pro
...    Expected result: OK
...    Step 2. Switch to admin user and approve the request
...    Expected result: OK
...    Step 3. Login with nta-runner, import test case from xml, create 3 test cases (SATS-1, SATS98, SATS-495)
...    Expected result: OK
...    Step 4. Create test plan, add service deliverabel ID = RDP1
...    Expected result: OK
...    Step 5. Update Service Deliverable ID And Check Error
...    Expected result: Error poped up "JPC data not found, please try with different artifact ID"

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

Switch To nta-runner And Add Test Cases
    Switch To User    ${username_runner}    ${password_runner}
    HomePageFunctions-Search-And-Open-Project    ${pj_name}  
    Select And Click Tab By Name        ${tc_tab_name}
    Import Test Case From A File    xmlFileName=${xml_file_name_3case}

Add Test Plan
    Select And Click Tab By Name        ${tp_tab_name}
    Create Test Plan Button
    Fill Test Plan Details    ${tp_name}    ${tp_summary}    ${pj_rdp_id}

Update Service Deliverable ID And Check Error
    Log    JPC data not found, please try with different artifact ID
    Update SDid In Test Plan And Check Error    SDid=SD_18.HR.813193_0002

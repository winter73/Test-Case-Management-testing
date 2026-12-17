*** Settings ***  
Resource    ../Common/Common.robot
Resource    ../Common/CleanUp.robot
Resource    ../Pages/CreateProjectPage.robot
Resource    ../Pages/CreateTestPlan.robot
Resource    ../Pages/CreateTestSession.robot

Suite Setup    Suite Setup
Suite Teardown        Run Keywords    DELETE PROJECT    ${pj_name}
...                   AND    Suite Teardown

Metadata    nta_tcid    tcms-47

Test Tags    siv

Documentation    @Author: QD E2E team
...    Externalid: SIV-PROJ-8
...    Test Objective: 
...    Change project state=block, archieve project
...    Test Steps:
...    Step 1. Request a customer project with RDP ID 4444 and name _project and prefix _pro
...    Expected result: OK
...    Step 2. Switch to admin user and approve the request
...    Expected result: OK
...    Step 3. Login with nta-runner, create milestone with type=execution and number=1
...    Expected result: OK
...    Step 4. Import test case from xml, create 3 test cases (SATS-1, SATS98, SATS-495)
...    Expected result: OK
...    Step 5.  Create test plan
...    Expected result: OK
...    Step 6. Change project state to blocked, check color
...    Expected result: OK
...    Step 7. Archieve project, check project appear in archieve project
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

Switch To nta-runner And Create Milestone
    Switch To User    ${username_runner}    ${password_runner}
    HomePageFunctions-Search-And-Open-Project    ${pj_name}  
    Create Milestone In Dashboard With Execution Type    ${milestone_name}    1

Add Test Case
    Select And Click Tab By Name        ${TC_tabName}
    Import Test Case From A File    xmlFileName=${xmlFileName_3case}  

Add Test Plan
    Select And Click Tab By Name        ${TP_tabName}
    Create Test Plan Button
    Fill Test Plan Details    ${tp_name}    ${tp_summary}    RDP_ID=${tp_sdp_id}

Change Project Status To Block and Check Color
    Select And Click Tab By Name    ${myprojects_tab_name}
    Update Project Status    ${pj_name}    Blocked
    ${element_color}    Get Project State Color    ${pj_name}
    Should Be Equal As Strings    ${element_color}    ${ms_red_color}

Archive Project
    Archive Project    ${pj_name}
    Check Archived Project    ${pj_name}
    Set Achived Project Active    ${pj_name}


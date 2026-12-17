*** Settings ***  
Resource    ../Common/Common.robot
Resource    ../Common/CleanUp.robot
Resource    ../Pages/CreateProjectPage.robot
Resource    ../Pages/CreateTestPlan.robot

Suite Setup           Suite Setup
Suite Teardown        Run Keywords    DELETE PROJECT    ${pj_name}
...                   AND    Suite Teardown

Test Tags           siv    precondition

Documentation    @Author: QD E2E team
...    Externalid: PORTAL-TC-PRE-3
...    Test Objective: 
...    No Precondition Error if Update Test Case via Origin
...    Test Steps:
...    Step 1. Request a customer project with RDP ID 4444 and name _project and prefix _pro
...    Expected result: OK
...    Step 2. Switch to admin user and approve the request
...    Expected result: OK
...    Step 3. Login with nta-runner, import 1 test case from another project which has preconditions
...    Expected result: OK
...    Step 4. Update precondition of Test Case via Origin
...    Expected result: Verify the imported test case will get notification for origin case updating. If confirm the update, precondition will get updated accordingly, same content as origin case
...    Step 5. Create test plan
...    Expected result: OK
...    Step 6. Generate report, no issue with precondition.
...    Expected result: OK

*** Variables ***
${src_prerfix}    PRECONDITION
${src_project}    precondition_project
${precondition_name}    Precondition1
${precondition_origin}    The first precondition
${precondition_update}    The updated precondition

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
    Import Test Case From Another Project    ${src_prerfix} - ${src_project}

Update Precondition Of Test Case Via Origin
    Select And Click Tab By Name        ${myprojects_tab_name}
    HomePageFunctions-Search-And-Open-Project    ${src_project}
    Select And Click Tab By Name    ${tc_tab_name}
    Click Test Case    ${src_prerfix}-1
    Edit Test Case And Update Precondition    ${precondition_name}    ${precondition_update}

Check Notification Of The Imported Test Case
    Select And Click Tab By Name        ${myprojects_tab_name}
    HomePageFunctions-Search-And-Open-Project    ${pj_name}
    Select And Click Tab By Name    ${tc_tab_name}
    Click Test Case    ${pj_prefix}-1
    Wait Until Page Contains    Test case origin has changed, would you like to update it?    timeout=10s
    Click Element By Locator    ModalDialog    okayButton
    Wait Until Page Contains    Test case synced successfully    timeout=10s
    Wait Until Page Does Not Contain    Test case synced successfully    timeout=10s
    Page Should Contain    ${precondition_update}

Create Test Plan And Generate Report
    Select And Click Tab By Name        ${tp_tab_name}
    Create Test Plan Button
    Fill Test Plan Details    ${tp_name}    ${tp_summary}    RDP_ID=${tp_sdp_id}
    Generate Test Plan Report    ${tp_name} 

Update The Precondition Again
    Select And Click Tab By Name    ${tc_tab_name}
    Click Test Case    ${pj_prefix}-1
    Edit Test Case And Update Precondition    ${precondition_name}    ${precondition_update} again

Update The Origin Test Case Precondition 
    Select And Click Tab By Name        ${myprojects_tab_name}
    HomePageFunctions-Search-And-Open-Project    ${src_project}
    Select And Click Tab By Name    ${tc_tab_name}
    Click Test Case    ${src_prerfix}-1
    Edit Test Case And Update Precondition    ${precondition_name}    ${precondition_origin}
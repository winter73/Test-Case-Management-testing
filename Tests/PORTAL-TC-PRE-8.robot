*** Settings ***  
Resource    ../Common/Common.robot
Resource    ../Common/CleanUp.robot
Resource    ../Pages/CreateProjectPage.robot

Suite Setup           Suite Setup
Suite Teardown        Run Keywords    DELETE PROJECT    ${pj_name}
...                   AND    Suite Teardown

Test Tags           siv    precondition

Documentation    @Author: QD E2E team
...    Externalid: PORTAL-TC-PRE-8
...    Test Objective: 
...    Precondition no lost if clicking Cancel button then Update
...    Test Steps:
...    Step 1. Request a customer project with RDP ID 4444 and name _project and prefix _pro
...    Expected result: OK
...    Step 2. Switch to admin user and approve the request
...    Expected result: OK
...    Step 3. Login with nta-runner, create 1 test case with precondition
...    Expected result: OK
...    Step 4. Edit test case precondition, click CANCEL button
...    Expected result: OK
...    Step 5. click x fog the Pop up "Save Changes" message
...    Expected result: OK
...    Step 6.  Click "UPDATE" button, then click OK for pop up warning message. 
...    Expected result: OK
...    Step 7. Save the precondition and update case. 
...    Expected result: Verify no precondition lost


*** Variables ***
${src_prerfix}    PRECONDITION
${precondition_name}    Precondition1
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

Switch To nta-runner And Add Test Case
    Switch To User    ${username_runner}    ${password_runner}
    HomePageFunctions-Search-And-Open-Project    ${pj_name}
    Select And Click Tab By Name    ${tc_tab_name}
    Create Test Case From Sync    ${src_prerfix}-1

Edit Precondition
    Click Test Case    ${pj_prefix}-1
    Edit Test Case Precondition Check Popup    ${precondition_name}    ${precondition_update}
    Wait Until Page Contains    ${precondition_update}    timeout=10s
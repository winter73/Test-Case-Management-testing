*** Settings ***  
Resource    ../Common/Common.robot
Resource    ../Common/CleanUp.robot
Resource    ../Pages/CreateProjectPage.robot

Suite Setup           Suite Setup
Suite Teardown        Run Keywords    DELETE PROJECT    ${pj_name}
...                   AND    Suite Teardown

Test Tags           siv    precondition

Documentation    @Author: QD E2E team
...    Externalid: PORTAL-TC-PRE-10
...    Test Objective: 
...    The sequence of the precondition
...    Test Steps:
...    Step 1. Request a customer project with RDP ID 4444 and name _project and prefix _pro
...    Expected result: OK
...    Step 2. Switch to admin user and approve the request
...    Expected result: OK
...    Step 3. Login with nta-runner, create 1 test case from SYNC
...    Expected result: OK
...    Step 4. Choose Precondition1 Then Click Remove
...    Expected result: Verify only Precondition1 was removed.

*** Variables ***
${src_prerfix}    PRECONDITION
${precondition_name1}    1Precondition
${precondition_desc1}    The first Precondition
${precondition_name2}    2Precondition
${precondition_desc2}    The second Precondition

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

Switch To nta-runner And Add Test Case With 2 Preconditions
    Switch To User    ${username_runner}    ${password_runner}
    HomePageFunctions-Search-And-Open-Project    ${pj_name}
    Select And Click Tab By Name    ${tc_tab_name}
    Create Test Case From Sync    ${src_prerfix}-2

Choose Precondition1 Then Click Remove
    Click Test Case    ${pj_prefix}-1
    Edit Test Case And Select Preconditions    ${precondition_desc1}
    Wait Until Page Does Not Contain    ${precondition_desc1}    timeout=10s
    Wait Until Page Contains    ${precondition_desc2}    timeout=10s

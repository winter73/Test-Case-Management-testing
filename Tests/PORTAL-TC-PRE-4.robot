*** Settings ***  
Resource    ../Common/Common.robot
Resource    ../Common/CleanUp.robot
Resource    ../Pages/CreateProjectPage.robot

Suite Setup           Suite Setup
Suite Teardown        Run Keywords    DELETE PROJECT    ${pj_name}
...                   AND    Suite Teardown

Test Tags           siv    precondition

Documentation    @Author: QD E2E team
...    Externalid: PORTAL-TC-PRE-4
...    Test Objective: 
...    No Precondition impact/upated for Origin case if modification on the copied cases
...    Test Steps:
...    Step 1. Request a customer project with RDP ID 4444 and name _project and prefix _pro
...    Expected result: OK
...    Step 2. Switch to admin user and approve the request
...    Expected result: OK
...    Step 3. Login with nta-runner, create 1 test case with precondition, then copy the test case
...    Expected result: OK
...    Step 4. Edit the copied test case precondition
...    Expected result: Verify the origin test case doesn't impact

*** Variables ***
${src_prerfix}    PRECONDITION
${precondition_name}    Precondition1
${precondition_origin}    The first precondition
${precondition_update}    The updated precondition
${TEST_SUITE}    NEW_SUITE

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

Copy Test Case And Edit Precondition
    Create New Test Suite    ${pj_name}    ${TEST_SUITE}
    Copy Test Case From Suite    ${pj_name}    ${TEST_SUITE}    ${pj_prefix}-1
    Click Test Suite    ${TEST_SUITE}
    Click Test Case    ${pj_prefix}-2
    Edit Test Case And Update Precondition    ${precondition_name}    ${precondition_update}

Verify The Origin Test Case Precondition Doesn't Change
    Click Test Case    ${pj_prefix}-1
    Wait Until Page Contains    ${precondition_origin}    timeout=10s
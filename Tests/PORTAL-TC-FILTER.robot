*** Settings ***  
Resource    ../Common/Common.robot
Resource    ../Common/CleanUp.robot
Resource    ../Pages/CreateProjectPage.robot

Suite Setup           Suite Setup
Suite Teardown        Run Keywords    DELETE PROJECT    ${pj_name}
...                   AND    Suite Teardown

Test Tags           siv

Documentation    @Author: QD E2E team
...    Externalid: PORTAL-TC-FILTER
...    Test Objective: 
...    Test Case Filtering on Test Case page
...    Test Steps:
...    Step 1. Request a customer project with RDP ID 4444 and name _project and prefix _pro
...    Expected result: OK
...    Step 2. Switch to admin user and approve the request
...    Expected result: OK
...    Step 3. Login with nta-runner, add 3 test cases from another project
...    Expected result: OK
...    Step 4. Update the test cases with different tags, execution type and complexity.
...    Expected result: Verify the filter works as expected.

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

Update Test Case
    Click Test Case    ${pj_prefix}-1
    Edit Test Case And Update Execution Type    Manual
    Click Test Case    ${pj_prefix}-2
    Edit Test Case And Update Complexity    High
    Click Test Case    ${pj_prefix}-3
    Edit Test Case And Update Tag    7750 sr-12

Filter Test Case With Tags Execution Type And Complexity
    Filter Test Case By Execution Type    Manual
    Wait Until Page Contains    ${pj_prefix}-1    timeout=10s
    Sleep    2s
    Verify Test Case Number Is As Expected    expected test number=1
    Click Element By Locator    createTestCase    clearFilterBtn
    Filter Test Case By Complexity    High
    Wait Until Page Contains    ${pj_prefix}-2    timeout=10s
    Sleep    2s
    Verify Test Case Number Is As Expected    expected test number=1
    Click Element By Locator    createTestCase    clearFilterBtn
    Filter Test Case By Tag    7750 sr-12
    Wait Until Page Contains    ${pj_prefix}-3    timeout=10s
    Sleep    2s
    Verify Test Case Number Is As Expected    expected test number=1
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

Test Tags           FILTER

Documentation    @Author: QD E2E team
...    Externalid: PORTAL-TC-FILTER-4
...    Test Objective: 
...    check html report with customer project report with table, image, and attchment
...    Test Steps:
...    Step 1. Request a customer project with RDP ID 4444 and name _project and prefix _pro
...    Expected result: Request a project successfully
...    Step 2. Switch to admin user and approve the request
...    Expected result: The project is approved successfully
...    Step 3. Login with nta-runner, add 3 test cases from another project
...    Expected result: Test suite added successfully
...    Step 4. Create test plan
...    Expected result: Test plan created successfully
...    Step 5. Create test session
...    Expected result: Test session created successfully
...    Step 6. Create test run
...    Expected result: Test run created successfully
...    Step 7. Go to test execution page
...    Expected result: Go to test execution successfully
...    Step 8. Select test plan, test session and click test run
...    Expected result: Click test run successfully
...    Step 9. Filter Test Cases by test case name
...    Expected result: Filter Test Cases by test case name successfully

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

Import Test Cases
    Switch To User    ${username_runner}    ${password_runner}
    HomePageFunctions-Search-And-Open-Project    ${pj_name}
    Select And Click Tab By Name        ${tc_tab_name}
    Import Test Case From A File    xmlFileName=${xml_file_name_3case}

Add Test Plan
    Select And Click Tab By Name    ${tp_tab_name}
    Create Test Plan Button
    Fill Test Plan Details    ${tp_name}    ${tp_summary}    RDP_ID=${tp_sdp_id}

Add Test Session
    Select And Click Tab By Name        ${te_tab_name}
    Open And Create Test Session    ${test_session_name}    ${tp_name}    ${ts_type}    ${ts_reason}    ${ts_purpose}    ${ts_rdp_id}  
    Verify Test Session Created         ${test_session_name}

Add Test Run
    Create Test Run    ${test_session_name}

Check List Of Test Runs By Test Case Name
    Select And Click Tab By Name    ${tp_tab_name}
    Select And Click Tab By Name        ${te_tab_name}
    Select Dropdown Option    createTestSession    testSessionDropDown    ${test_session_name}
    Sleep    2s
    Click Element By Locator    createTestSession    listRunsButton

    ${testRunGrid}    GET IDENTIFIERS    createTestSession    testRunGrid
    Wait Until Element Is Visible    ${testRunGrid}    timeout=10s
    
    Click Element    xpath=//div[@role='gridcell' and @col-id='name']//span[contains(@style,'cursor: pointer')]

    ${testRunSearchTestCase}    GET IDENTIFIERS    createTestSession    testRunSearchTestCase
    Wait Until Element Is Visible    ${testRunSearchTestCase}    timeout=10s
    Input Text    ${testRunSearchTestCase}     sats_1_cpu_utilization

    Click Element By Locator    createTestSession    testRunApply

    ${collapSiblePanel}    GET IDENTIFIERS    createTestSession    collapSiblePanel
    Wait Until Element Is Visible    ${collapSiblePanel}    timeout=10s

    ${collapSibleText}    GET IDENTIFIERS    createTestSession    collapSibleText
    
    Wait Until Element Is Visible    ${collapSibleText}    timeout=10s
    ${title_attr}=    Get Element Attribute    ${collapSibleText}    title
    Should Contain    ${title_attr}    sats_1_cpu_utilization

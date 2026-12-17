*** Settings ***  
Resource    ../Common/Common.robot
Resource    ../Common/CleanUp.robot
Resource    ../Pages/CreateProjectPage.robot
Resource    ../Pages/CreateTestPlan.robot
Resource    ../Pages/TestExecutions.robot

Suite Setup           Suite Setup
Suite Teardown        Run Keywords    DELETE PROJECT    ${pj_name}
...                   AND    Suite Teardown    

Test Tags           integration

Documentation    @Author: QD E2E team
...    Externalid: SIV-TP-9
...    Test Objective: 
...    Run Tests on VM
...    Test Steps:
...    Step 1. Requesta customer project with RDP ID 4444 and name _project and prefix _pro
...    Expected result: OK
...    Step 2. Switch to admin user and approve the request
...    Expected result: OK
...    Step 3. Login with nta-runner, add 3 test cases from another project
...    Expected result: OK
...    Step 4. Create test plan
...    Expected result: OK
...    Step 5. Download Test Plan Package from NTA runner
...    Expected result: OK
...    Step 6. NTA run test case on VM
...    Expected result: OK
...    Step 7. NTA upload test results
...    Expected result: OK
...    Step 8. Generate A Report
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

Add Test Case
    Switch To User    ${username_runner}    ${password_runner}
    ${srcProject}    Set Variable    SATS_Remote_ATC
    HomePageFunctions-Search-And-Open-Project    ${pj_name}
    Select And Click Tab By Name    ${tc_tab_name}
    Import Test Case From Another Project    ${srcProject}

Update Test Case
    Click Test Case    ${pj_prefix}-1
    Edit Test Case And Update Candidate for Standardization    SATS
    Click Test Case    ${pj_prefix}-2
    Edit Test Case And Update Candidate for Standardization    SATS
    Click Test Case    ${pj_prefix}-3
    Edit Test Case And Update Candidate for Standardization    No

Add Test Plan
    Select And Click Tab By Name    ${tp_tab_name}
    Create Test Plan Button
    Fill Test Plan Details    ${tp_name}    ${tp_summary}    RDP_ID=${tp_sdp_id}

Add Test Session
    Select And Click Tab By Name    ${te_tab_name}
    Open And Create Test Session    ${test_session_name}    ${tp_name}    ${ts_type}    ${ts_reason}    ${ts_purpose}    ${ts_rdp_id}
    Verify Test Session Created    ${test_session_name}

Edit test plan and filter test cases with Candidate For Standardization Field "SATS"
    Select And Click Tab By Name    ${tp_tab_name}
    Click Element By Locator    createTestPlan     testPlanList
    Select Target Test Plan    ${tp_name}
    Open Test Plan Burger Menu
    Click On Edit Test Plan
    Open Add Test Case Dialog
    Log    Unchecked all existing test cases 
    Click On Test Case TreeCheck
    Filter Test Case In Dialog By Multiple Conditions    Candidate=SATS
    Log    checked all the filter cases
    Click On Test Case TreeCheck
    Confirm Delete Used Test Case
    Verify Test Case Visible    ${pj_prefix}-1
    Verify Test Case Visible    ${pj_prefix}-2
    Verify Test Case Not Visible    ${pj_prefix}-3

Verify Test Cases List Updated in Test Session
    Select And Click Tab By Name    ${te_tab_name}
    Select Dropdown Option    createTestSession    testSessionDropDown    ${test_session_name}
    Verify Test Case Visible    ${pj_prefix}-1
    Verify Test Case Visible    ${pj_prefix}-2
    Verify Test Case Not Visible    ${pj_prefix}-3

Download test plan package
    Select And Click Tab By Name        ${tp_tab_name}
    Click Element By Locator    createTestPlan     testPlanList
    Select Target Test Plan    ${tp_name}
    ${plan_id}    Get Plan ID
    Select And Click Tab By Name        ${te_tab_name}
    NTA Download TP_pkg on VM With Specify Test Session ID    ${plan_id}    ${test_session_name}    ${pj_name}

NTA Run Test Cases On VM And Upload Test Results And Upload Test Result
    NTA Run TC On VM    ${pj_name}

Verify Test Result Pass
    Select And Click Tab By Name    ${te_tab_name}
    Verify Test Session Result As Expected    ${ts_session_name}    ${sats1_title}
    Verify Test Session Result As Expected    ${ts_session_name}    ${sats98_title}

Generate a report
    Select And Click Tab By Name    ${te_tab_name}
    Generate A DOCX Report    ${tp_name}    ${ts_session_name}    111    222    ${tp_name}    @{test_exec_results}

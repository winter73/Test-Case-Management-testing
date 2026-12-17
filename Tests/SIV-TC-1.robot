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

Metadata            nta_tcid    tcms-54

Test Tags           siv    

Documentation    @Author: QD E2E team
...    Externalid: SIV-TC-1
...    Test Objective: 
...    Search Test case, check result and counter
...    Test Steps:
...    Step 1. login to QA environment
...    Expected result: OK
...    Step 2. Create a project
...    Expected result: OK
...    Step 3. Import test suite from other project SATS_Remote_ATC
...    Expected result: OK
...    Step 4. Verify all test Suite imported successfully
...    Expected result: OK
...    Step 5. Search "Policy", check result=1
...    Expected result: OK
...    Step 6. Clear the search, check reult=3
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
Add Test Suite
    Switch To User    ${username_runner}    ${password_runner}
    ${src_project}    Set Variable    SATS_Remote_ATC
    HomePageFunctions-Search-And-Open-Project    ${pj_name}
    Select And Click Tab By Name        ${tc_tab_name}
    Import Test Suite From Another Project    ${src_project}

Verify All Test Suite Imported Successfully
    Verify Test Case Number Is As Expected    expected test number=3

Search Policy And Check Test Case Number Is As Expected
    ${search_tc}    GET IDENTIFIERS    createTestCase    testcaseNumberSerch
    Wait Until Page Contains Element    ${search_tc}    timeout=5s
    Input Text    ${search_tc}    ${search_value} 
    Press Keys    ${search_tc}    ENTER
    sleep    3s
    Verify Test Case Number Is As Expected    expected test number=1

Clear The Search And Check Test Case Number Is As Expected
    ${search_tc}    GET IDENTIFIERS    createTestCase    testcaseNumberSerch
    Wait Until Page Contains Element    ${search_tc}    timeout=5s
    Clear Element Text    ${search_tc}
    Click Element By Locator    createTestCase    CancelSerchButton
    sleep    5s
    Verify Test Case Number Is As Expected    expected test number=3


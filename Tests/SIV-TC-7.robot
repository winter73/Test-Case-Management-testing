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

Metadata            nta_tcid    tcms-49

Test Tags           siv    

Documentation    @Author: QD E2E team
...    Externalid: SIV-TC-7
...    Test Objective: 
...    Import test case from other project with over 500 test cases
...    Test Steps:
...    Step 1. Login to QA environment
...    Expected result: OK
...    Step 2. Create a customer project with RDP ID 4444 and name _projectxxx
...    Expected result: OK
...    Step 3. Import test case from xml, with over 500 test cases.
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

Add Test Case
    Switch To User    ${username_runner}    ${password_runner}
    ${srcProject}    Set Variable    BARCLAY3
    HomePageFunctions-Search-And-Open-Project    ${pj_name}  
    Select And Click Tab By Name        ${tc_tab_name}
    Import Test Case From Another Project    ${srcProject}

Verify all test Suite imported successfully
    Sleep    3s
    Compare Test Cases Numbers    expected test number=500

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

Metadata            nta_tcid    tcms-32

Test Tags           siv

Documentation    @Author: QD E2E team
...    Externalid: SIV-TC-3
...    Test Objective: 
...    Copy/move test case with right click
...    Test Steps:
...    Step 1. Login to QA environment with nta-runner credentials
...    Expected result: OK
...    Step 2. Request a customer project with RDP ID 4444 and name _project_xxx
...    Expected result: OK
...    Step 3. Switch to admin user , approve this request
...    Expected result: OK
...    Step 4. Switch to nta-runner, create milestone with type=execution and number=1
...    Expected result: OK
...    Step 5. Import test case from xml, create 3 test cases (SATS-1, SATS98, SATS-495)
...    Expected result: OK
...    Step 6. Add New Test Suite
...    Expected result: OK
...    Step 7. Move one test case to suite, by drag and drop
...    Expected result: OK
...    Step 8. Move one test case to root node, by drag and drop
...    Expected result: OK
...    Step 9. Move Test Case to the new suite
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

Switch To nta-runner, Create milestone With type=execution And number=1
    Switch To User    ${username_runner}    ${password_runner}
    HomePageFunctions-Search-And-Open-Project    ${pj_name}  
    Create Milestone In Dashboard With Execution Type    ${milestone_name1}    1 

Add Test Case
    # remove sidebar action
    Select And Click Tab By Name        ${tc_tab_name}
    Import Test Case From A File    xmlFileName=${xml_file_name_3case}  
    Import Test Case From A File    xmlFileName=${xml_file_name_1case}
    Import Test Case From A File    xmlFileName=${xml_file_name_suite}

Add New Test Suite
    Create New Test Suite    ${pj_name}    ${test_suite_name} 

Copy One Test Case To Suite By Drag And Drop
    Click Test Suite    ${test_move_suite} 
    Test Case Move To Suite   ${test_move_case1}    ${test_move_suite}

Copy Test Case To Root Node By Drag And Drop
    Click Test Suite    ${test_move_suite}
    Test Case Move To Root Node    ${pj_name}    ${test_move_case1}

Move Test Case To The New Suite
    Click Test Suite    ${test_move_suite} 
    Perform drag and drop action in test sutie     ${test_move_case1}
*** Settings ***  
Resource    ../Common/Common.robot
Resource    ../Common/CleanUp.robot
Resource    ../Pages/CreateProjectPage.robot
Resource    ../Pages/CreateTestPlan.robot
Resource    ../Pages/CreateTestSession.robot

Suite Setup    Suite Setup
Suite Teardown        Run Keywords    DELETE PROJECT    ${pj_name}
...                   AND    Suite Teardown

Metadata    nta_tcid    tcms-30

Test Tags    siv

Documentation    @Author: QD E2E team
...    Externalid: SIV-TC-5
...    Test Objective: 
...    Add test suite, copy test case, delete test case and test suite
...    Test Steps:
...    Step 1. Request a customer project with RDP ID 4444 and name _project and prefix _pro
...    Expected result: OK
...    Step 2. Switch to admin user and approve the request
...    Expected result: OK
...    Step 3. Login with nta-runner, create milestone with type=execution and number=1
...    Expected result: OK
...    Step 4. Import test case from xml, create 3 test cases (SATS-1, SATS98, SATS-495)
...    Expected result: OK
...    Step 5. Add New Test Suite
...    Expected result: OK
...    Step 6. Copy one test case to this new suite, by right click and select copy test case within project
...    Expected result: OK
...    Step 7. Report Step 6 to copy two more test cases
...    Expected result: OK
...    Step 8. Delete one test case by right click this case
...    Expected result: OK
...    Step 9. Delete multiple test case by right click the root node.
...    Expected result: OK
...    Step 10. Delete one suite.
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

Switch to nta-runner and Create Milestone
    Switch To User    ${username_runner}    ${password_runner}
    HomePageFunctions-Search-And-Open-Project    ${pj_name}  
    Create Milestone In Dashboard With Execution Type    ${milestone_name1}    1

Add Test Case
    Select And Click Tab By Name    ${tc_tab_name}
    Import Test Case From A File    xmlFileName=${xml_file_name_3case}  

Add New Test Suite
    Create New Test Suite    ${pj_name}    ${new_suite}
    # SATS is the test suite name in xml file ${xml_file_name_3case}
    Copy Test Case From Suite    SATS    ${new_suite}    ${pj_prefix}-1
    Copy Test Case From Suite    SATS    ${new_suite}    ${pj_prefix}-2
    Copy Test Case From Suite    SATS    ${new_suite}    ${pj_prefix}-3
    Copy Test Suite    ${test_move_suite}    ${new_suite}

Delete One Test Case by Right Click This Case
    # sats_98_software_version_check is one test case name in xml file ${xml_file_name_3case}
    Delete Test Case From Test Suite    ${new_suite}    sats_98_software_version_check
    
Delete Multiple Test Cases by Right Click The Root Node
    Delete Multiple Test Cases    ${pj_prefix}-4    ${pj_prefix}-5

Delete Suite
    Delete Test Suite    ${new_suite}
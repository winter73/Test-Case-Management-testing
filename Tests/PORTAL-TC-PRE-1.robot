*** Settings ***  
Resource    ../Common/Common.robot
Resource    ../Common/CleanUp.robot
Resource    ../Pages/CreateProjectPage.robot
Resource    ../Pages/CreateTestPlan.robot
Resource    ../Pages/CreateTestSession.robot

Suite Setup    Suite Setup
# Suite Teardown        Run Keywords    DELETE PROJECT    ${pj_name}
# ...                   AND    Suite Teardown

Metadata    nta_tcid    tcms-30

Test Tags    siv

Documentation    @Author: QD E2E team
...    Externalid: PORTAL-TP-5
...    Test Objective: 
...    Add test suite, copy test case, delete test case and test suite
...    Test Steps:
...    Step 1. Login to QA environment with nta-runner credentials
...    Expected result: Request a project successfully
...    Step 2. Switch to nta-runner3, import project from xml, add nta-runner as test manager
...    Expected result: Project imported successfully
...    Step 3. Switch to nta-runner, import test case from xml
...    Expected result: Test case added successfully
...    Step 4. Import test plan from other project option
...    Expected result: Test plan imported successfully
...    Step 5. Check test plan information are imported
...    Expected result: Test plan information imported successfully
...    Step 6. Switch to nta-runner3, delete project.
...    Expected result: Project deleted successfully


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
    HomePageFunctions-Search-And-Open-Project    ${pj_name}
    Select And Click Tab By Name    ${tc_tab_name}
    Import Test Case From A File    xmlFileName=${xml_file_name_3case}  
    Import Test Case From A File    xmlFileName=${xml_file_name_1case}
    Import Test Case From A File    xmlFileName=${xml_file_name_suite}

Add New Test Suite
    Create New Test Suite    ${pj_name}    ${new_suite}
    Copy Test Suite    ${test_move_suite}    ${new_suite}

Copy Test Case To Root Node By Drag And Drop
    Click Test Suite    ${test_move_suite}
    Test Case Move To Root Node    ${pj_name}    ${test_move_case1}

Move Test Case To The New Suite
    Click Test Suite    ${test_move_suite} 
    Perform drag and drop action in test sutie     ${test_move_case1}

Change Source Test Case Preconditions
    ${srcProject}    Set Variable    _project_2026-01-14_10-41-26-938832
    HomePageFunctions-Search-And-Open-Project    ${srcProject}
    Select And Click Tab By Name        ${tc_tab_name}
    Delete Test Case From Test Suite    ${test_move_suite}    sats_98_software_version_check
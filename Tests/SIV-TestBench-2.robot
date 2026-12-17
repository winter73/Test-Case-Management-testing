*** Settings ***
Resource            ../Common/Common.robot
Resource            ../Common/CleanUp.robot
Resource            ../Pages/CreateProjectPage.robot
Resource            ../Pages/CreateTestBench.robot
Resource            ../Pages/CreateTestPlan.robot
Resource            ../Pages/CreateTestSession.robot
Resource            ../Pages/TestExecutions.robot

Suite Setup         Suite Setup
Suite Teardown      Run Keywords    DELETE PROJECT    ${pj_name}
...                 AND    Suite Teardown

Metadata            nta_tcid    tcms-43

Test Tags           siv

Documentation       @Author: QD E2E team
...                 Externalid: SIV-TestBench-2
...                 Test Objective:
...                 Add test bench in test plan
...                 Test Steps:
...                 Step 1. Request a provate project with RDP ID 4444 and name _project and prefix _pro
...                 Expected result: OK
...                 Step 2. Switch to admin user and approve the request
...                 Expected result: OK
...                 Step 3. Login with nta-runner, add user nta-runner2 as test manager
...                 Expected result: OK
...                 Step 4. Create 3 test cases (SATS-1, SATS98, SATS-495),  add the URL of the robot scripts to the test cases.
...                 Expected result: OK
...                 Step 5. Create a test bench with an element.
...                 Expected result: OK
...                 Step 6. Add Test Plan
...                 Expected result: OK
...                 Step 7. Add test bench into test plan
...                 Expected result: OK
...                 Step 8. Make changes on this test bench as Test manager (nta-runner2)
...                 Expected result: OK
...                 Step 9. Delete the test bench
...                 Expected result: OK

*** Test Cases ***
Request A Project
    Click Request A Project Button
    Request A Project With RDP
    ...    ${pj_prefix}
    ...    ${pj_name}
    ...    ${pj_template}
    ...    ${pj_visibility_private}
    ...    ${pj_domain}
    ...    ${pj_summary}
    ...    ${pj_jpc_id}
    ...    ${pj_jpc_name}

Switch To Admin And Approve The Request
    Switch To User    ${username_runner3}    ${password_runner3}
    Approve Project Request    ${pj_name}
    Check Project Request Approved    ${pj_name}

Add User nta-runner2 As Test Manager
    Switch To User    ${username_runner}    ${password_runner}
    HomePageFunctions-Search-And-Open-Project    ${pj_name}
    Add New User to Project    ${username_runner2}    ${user_email_runner2}    ${user_role_manager}

Add Test Case
    Select And Click Tab By Name    ${tc_tab_name}
    Add A Test Case with File URL
    ...    ${sats1_title}
    ...    ${tc_summary}
    ...    ${tc_estimatedtime}
    ...    ${tc_estimatedtime_auto}
    ...    ${tc_priority}
    ...    ${tc_complexity}
    ...    ${tc_template}
    ...    ${tc_mode}
    ...    ${tc_status}
    ...    ${sats1_file_url}
    Select And Click Tab By Name    ${tc_tab_name}
    Add A Test Case with File URL
    ...    ${sats98_title}
    ...    ${tc_summary}
    ...    ${tc_estimatedtime}
    ...    ${tc_estimatedtime_auto}
    ...    ${tc_priority}
    ...    ${tc_complexity}
    ...    ${tc_template}
    ...    ${tc_mode}
    ...    ${tc_status}
    ...    ${sats98_file_url}
    Select And Click Tab By Name    ${tc_tab_name}
    Add A Test Case with File URL
    ...    ${sats495_title}
    ...    ${tc_summary}
    ...    ${tc_estimatedtime}
    ...    ${tc_estimatedtime_auto}
    ...    ${tc_priority}
    ...    ${tc_complexity}
    ...    ${tc_template}
    ...    ${tc_mode}
    ...    ${tc_status}
    ...    ${sats495_file_url}

Create Test Bench With An Element
    Select And Click Tab By Name    ${tb_tab_name}
    Click Create Test Bench Button
    Fill Test Bench Details    ${tb_name}
    ${master_key}    Generate Master Key
    Add Test Bench Element    ${tb_element_name}    ${tb_element_product}    ${tb_element_release}    ${tb_element_build}
    Save And Verify Test Bench Created

Add Test Plan
    Select And Click Tab By Name    ${tp_tab_name}
    Create Test Plan Button
    Fill Test Plan Details    ${tp_name}    ${tp_summary}    RDP_ID=${tp_sdp_id}

Add Test Bench Into Test Plan
    Log    Update Test Plan
    Click Element By Locator    createTestPlan    testPlanBurgerMenu    
    Click Element By Locator    createTestPlan    testPlanEditButton
    Add Test Bench By Name    ${tb_name}
    Log    Save And Verify Test Plan updated
    Click Next Button    createTestPlan    testPlanNextButton
    Wait Until Page Contains    ${tb_name}    timeout=10s

Edit Eest Bench
    Switch To User    ${username_runner2}    ${password_runner2}
    HomePageFunctions-Search-And-Open-Project    ${pj_name}
    Select And Click Tab By Name    ${tb_tab_name}
    Edit Test Bench By Name    ${tb_name}
    Add Test Bench Element    ${tb_element_name}_2    1830 PSI-L    4.0    1.0
    Log    Verify test bench updated with 2 test session elements.
    Save And Verify Test Bench Updated
    Wait Until Page Contains    ${tb_element_name}
    Wait Until Page Contains    ${tb_element_name}_2

Delete The Test Bench Shall Fail
    Click Element By Locator    homePage    sidebarToggle
    Fail To Delete Test Bench   ${tb_name}

Switch To nta-runner To Delete Project
    Switch To User    ${username_runner}    ${password_runner}











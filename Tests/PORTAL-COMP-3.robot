*** Settings ***
Resource            ../Common/Common.robot
Resource            ../Common/CleanUp.robot
Resource            ../Pages/CreateProjectPage.robot
Resource            ../Pages/CreateTestPlan.robot
Resource            ../Pages/TestExecutions.robot

Suite Setup         Suite Setup for Admin
Suite Teardown      Run Keywords    DELETE PROJECT    ${pj_name}
...                 AND    Suite Teardown

Metadata            nta_tcid    tcms-10

Test Tags           integration    wsl

Documentation       @Author: QD E2E team
...                 Externalid: PORTAL-COMP-3
...                 Test Objective:
...                 Run Tests on Windows (wsl) as Admin
...                 Test Steps:
...                 Step 1. Login with admin user and create a project
...                 Expected result: OK
...                 Step 2. Import 1 test from xml file with url for robot file
...                 Expected result: OK
...                 Step 3. Create test plan
...                 Expected result: OK
...                 Step 4. Download Test Plan Package
...                 Expected result: OK
...                 Step 5. NTA run test case on wsl
...                 Expected result: OK
...                 Step 6. NTA upload test results
...                 Expected result: OK
...                 Step 7. Generate A Report
...                 Expected result: OK

*** Test Cases ***
Create Project
    Click Create New Project Button
    Create New Project With RDP
    ...    ${pj_prefix}
    ...    ${pj_name}
    ...    ${pj_template}
    ...    ${pj_domain}
    ...    ${pj_summary}
    ...    ${pj_jpc_id}
    ...    ${pj_jpc_name}

Add test case
    HomePageFunctions-Search-And-Open-Project    ${pj_name}
    Select And Click Tab By Name    ${tc_tab_name}
    Import Test Case From A File    ${xml_file_name_1case}

Add Test Plan
    Select And Click Tab By Name    ${tp_tab_name}
    Create Test Plan Button
    Fill Test Plan Details    ${tp_name}    ${tp_summary}    RDP_ID=${tp_sdp_id}

Download Test Plan Package On WSL
    ${plan_id}    Get Plan ID
    NTA Download TP_pkg On Wsl    ${plan_id}    ${ts_session_name}    ${pj_name}

Run Test Cases On WSL And Upload Test Results
    Log To Console    Execute test case command
    NTA Run TC On Wsl
    Sleep    10

Verify Test Result Pass
    Select And Click Tab By Name    ${te_tab_name}
    Log    Verify test result PASS
    # View Test Session    ${ts_session_name}
    Verify Test Session Result As Expected    ${ts_session_name}    Test case TL 8

Generate a report
    Select And Click Tab By Name    ${te_tab_name}
    Generate A DOCX Report    ${tp_name}    ${ts_session_name}    111    222    ${tp_name}    @{test_exec_results}

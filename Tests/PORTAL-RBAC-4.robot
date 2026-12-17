*** Settings ***
Documentation       @Author: QD E2E team
...                 Externalid: PORTAL-RBAC-4
...                 Test Objective:
...                 Import test cases from other project
...                 Test Steps:
...                 Step 1. Requesta customer project with RDP ID 4444 and name _project and prefix _pro
...                 Expected result: OK
...                 Step 2. Switch to admin user and approve the request
...                 Expected result: OK
...                 Step 3. Login with nta-runner, import test cases from other project Vz-ICM
...                 Expected result: OK
...                 Step 4. Verify all test case imported successfully
...                 Expected result: OK
Metadata            nta_tcid    tcms-16

Resource            ../Common/Common.robot
Resource            ../Common/CleanUp.robot
Resource            ../Pages/CreateProjectPage.robot
Resource            ../Pages/CreateTestPlan.robot
Resource            ../Pages/CreateTestSession.robot
Resource            ../Pages/TestExecutions.robot

Suite Setup         Suite Setup
Suite Teardown      Run Keywords    DELETE PROJECT    ${pj_name}
...                     AND    Suite Teardown

Test Tags           integration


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

Switch To nta-runner And Add Test Case
    Switch To User    ${username_runner}    ${password_runner}
    ${srcProject}    Set Variable    Vz-ICM
    HomePageFunctions-Search-And-Open-Project    ${pj_name}
    Select And Click Tab By Name    ${tc_tab_name}
    ${originTcData}    Import Test Case From Another Project    ${srcProject}
    Log    Get original test cases number
    ${originTcNum}    Get TC numbers    ${originTcData}
    Set Suite Variable    ${originTcNum}
    Log    Wait for import finished
    ${createTestCaseButon}    GET IDENTIFIERS    testCasesPage    addButton
    Wait Until Page Contains Element    ${createTestCaseButon}    timeout=600s

Verify all cases imported
    Select And Click Tab By Name    ${tc_tab_name}
    Log    Get imported cases number
    ${importTc}    GET IDENTIFIERS    createTestCase    importTcNum
    ${importTcData}    Get Text    ${importTc}
    ${importTcNum}    Get TC numbers    ${importTcData}
    Should Be Equal As Numbers    ${originTcNum}    ${importTcNum}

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

Metadata            nta_tcid    tcms-

Test Tags           siv

Documentation       @Author: QD E2E team
...                 Externalid: SIV-PORTAL-HIST-3
...                 Test Objective:
...                 Create Test Suite with the same suite name  in uppercase and lowercase
...                 Test Steps:
...                 Step 1. Request a private project and name _project 1 and prefix _pro1
...                 Expected result: Request a project successfully
...                 Step 2. Switch to admin user and approve the request
...                 Expected result: The project is approved successfully
...                 Step 3. Create a test suite with name 'abc' (in lowercase)
...                 Expected result: Test suite 'abc' added successfully
...                 Step 4. Create a test suite with  name 'ABC' in uppercase
...                 Expected result: Test suite 'ABC' added successfully
...                 Step 5. Create a test suite with same name 'abc' in lowercase
...                 Expected result: Test suite with name 'abc' already existed and failed to be added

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

Create A Test Suite With Name 'abc' In Lowercase
    Switch To User    ${username_runner}    ${password_runner}
    HomePageFunctions-Search-And-Open-Project    ${pj_name}
    Select And Click Tab By Name    ${tc_tab_name}
    Create New Test Suite    ${pj_name}    abc
Create A Test Suite With Name 'ABC' In Uppercase
    Create New Test Suite    ${pj_name}    edf

Create A Test Suite With Same Name 'abc' In Lowercase
    Create New Test Suite Without Result    ${pj_name}    abc
    Verify Error When Duplicate Test Suite Name Exists

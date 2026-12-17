*** Settings ***
Resource            ../Common/Common.robot
Resource            ../Common/CleanUp.robot
Resource            ../Pages/CreateProjectPage.robot
Resource            ../Pages/CreateTestPlan.robot
Resource            ../Pages/CreateTestSession.robot
Resource            ../Pages/TestExecutions.robot

Suite Setup         Suite Setup
Suite Teardown      Suite Teardown

Metadata            nta_tcid    tcms-

Test Tags           integration

Documentation       @Author: QD E2E team
...                 Externalid: PORTAL-RBAC-11
...                 Test Objective:
...                 Project request - with the same prefix from 2 different users
...                 Test Steps:
...                 Step 1. Request a private project with JPC ID and name _project and prefix _TEST_PREFIX
...                 Expected result: Request a project successfully
...                 Step 2. Switch to admin user and check the request received.
...                 Expected result: The project request is received.
...                 Step 3. Login with nta-runner2, Request a private project with JPC ID and same prefix _TEST_PREFIX
...                 Expected result: Project request already existed by prefix.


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

Switch To Admin And Check Request Received
    Switch To User    ${username_admin}    ${password_admin}
    Check Project Request Received    ${pj_name}

Switch To nta-runner2 And Request Project With Same Prefix
    Switch To User    ${username_runner2}    ${password_runner2}
    Click Request A Project Button
    Request A Project And Expect Error
    ...    ${pj_prefix}
    ...    ${pj_name}-2
    ...    ${pj_template}
    ...    ${pj_visibility}
    ...    ${pj_domain}
    ...    ${pj_summary}
    ...    ${pj_jpc_id}
    ...    ${pj_jpc_name}
    ...    error_msg=Project request already existed by prefix


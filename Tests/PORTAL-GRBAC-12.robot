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
...                 Externalid: PORTAL-RBAC-12
...                 Test Objective:
...                 Project Request - Project request already existed by name
...                 Test Steps:
...                 Step 1. Request a private project with JPC ID and name _project and prefix _prefix.
...                 Expected result: Request a project successfully.
...                 Step 2. Check the request received.
...                 Expected result: The project request is received.
...                 Step 3. Request a project, then clicking X icon on "Request a Project" page.
...                 Expected result: there should be no more dialog showed.
...                 Step 4. Request a private project with JPC ID and same project name _project.
...                 Expected result: Project request already existed by name.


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

Request A Project Then Clicking X Icon On Request a Project Page
    Switch To User    ${username_runner}    ${password_runner}
    Click Request A Project Button
    Click X Icon On Request A Project    

Request Project With Same Project Name
    Switch To User    ${username_runner}    ${password_runner}
    Click Request A Project Button
    Request A Project And Expect Error
    ...    ${pj_prefix}-2
    ...    ${pj_name}
    ...    ${pj_template}
    ...    ${pj_visibility}
    ...    ${pj_domain}
    ...    ${pj_summary}
    ...    ${pj_jpc_id}
    ...    ${pj_jpc_name}
    ...    error_msg=Project request already existed by name

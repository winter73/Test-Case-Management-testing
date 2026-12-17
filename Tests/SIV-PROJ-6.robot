*** Settings ***  
Resource    ../Common/Common.robot
Resource    ../Common/CleanUp.robot
Resource    ../Pages/CreateProjectPage.robot
Resource    ../Pages/CreateTestPlan.robot
Resource    ../Pages/CreateTestSession.robot

Suite Setup           Suite Setup
Suite Teardown        Run Keywords    DELETE PROJECT    ${newProjectName}
...                   AND    Suite Teardown

Metadata            nta_tcid    tcms-18

Test Tags           siv

Documentation    @Author: QD E2E team
...    Externalid: SIV-PROJ-6
...    Test Objective: 
...    Request project with user role, approve or reject the project request
...    Test Steps:
...    Step 1. Request a customer project with RDP ID 4444 and name _project and prefix _pro
...    Expected result: OK
...    Step 2. Switch to admin user and reject the request
...    Expected result: OK
...    Step 3. Login with nta-runner, check the project request is rejected
...    Expected result: OK
...    Step 4. Request a new project
...    Expected result: OK
...    Step 5. Switch to admin user and approve the request
...    Expected result: OK
...    Step 6. Login with nta-runner, check the new project is created
...    Expected result: OK

*** Variables ***
${newProjectPrefix}    _pro_new
${newProjectName}    _project_new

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

Switch To Admin and Reject The Request
    Switch To User    ${username_admin}    ${password_admin}
    Reject Project Request    ${pj_name}

Switch To nta-runner And Check Project Is Rejected
    Switch To User    ${username_runner}    ${password_runner}
    Check Project Request Rejected    ${pj_name}

Request A New Project
    ${date}    Evaluate    datetime.datetime.now().strftime("%Y-%m-%d_%H-%M-%S")    modules=datetime
    ${newProjectPrefix}    Set Variable    ${newProjectPrefix}_${date}
    ${newProjectName}    Set Variable    ${newProjectName}_${date}
    Set Suite Variable    ${newProjectPrefix}
    Set Suite Variable    ${newProjectName}
    Click Request A Project Button
    Request A Project With RDP
    ...    ${newProjectPrefix}
    ...    ${newProjectName}
    ...    ${pj_template}
    ...    ${pj_visibility}
    ...    ${pj_domain}
    ...    ${pj_summary}
    ...    ${pj_jpc_id}
    ...    ${pj_jpc_name}

Switch To Admin And Approve The Request
    Switch To User    ${username_admin}    ${password_admin}
    Approve Project Request    ${newProjectName}
    Check Project Request Approved     ${newProjectName}

Switch To nta-runner And Check Project Is Created
    Switch To User    ${username_runner}    ${password_runner}
    HomePageFunctions-Search-And-Open-Project    ${newProjectName} 

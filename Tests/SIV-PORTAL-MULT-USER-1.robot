*** Settings ***  
Resource    ../Common/Common.robot
Resource    ../Common/CleanUp.robot
Resource    ../Pages/CreateProjectPage.robot
Resource    ../Pages/CreateTestPlan.robot
Resource    ../Pages/CreateTestSession.robot

Suite Setup    Suite Setup
Suite Teardown        Run Keywords    DELETE PROJECT    ${pj_name}
...                   AND    Suite Teardown

Metadata    nta_tcid    tcms-

Test Tags    siv

Documentation    @Author: QD E2E team
...    Externalid: SIV-PORTAL-MULT-USER-1
...    Test Objective: 
...    Edit project
...    Test Steps:
...    Step 1. Request a customer project with RDP ID 4444 and name _project and prefix _pro
...    Expected result: Request a project successfully
...    Step 2. Switch to admin user and approve the request
...    Expected result: The project is approved successfully
...    Step 3. Add user nta-runner2 as guest and nta-runner3 as test manager
...    Expected result: New users are added successfully
...    Step 4. Edit project, add tag, add domain, add picture in summary
...    Expected result: Project is edited successfully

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

Switch To nta-runner And Add nta-runner2 As Guest
    Switch To User    ${username_runner}    ${password_runner}
    HomePageFunctions-Search-And-Open-Project    ${pj_name}  
    Add New User to Project    ${username_runner2}    ${user_email_runner2}    ${user_role_guest}
    Add New User to Project    ${username_runner3}    ${user_email_runner3}    ${user_role_manager}
    
Edit project
    Edit Project With Domain And Tag    Other    nsp
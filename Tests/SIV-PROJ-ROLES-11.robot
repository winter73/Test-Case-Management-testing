*** Settings ***  
Resource    ../Common/Common.robot
Resource    ../Common/CleanUp.robot
Resource    ../Pages/CreateProjectPage.robot
Resource    ../Pages/Dashboard.robot
Resource    ../Pages/AllProjectPage.robot

Suite Setup           Suite Setup
Suite Teardown        Run Keywords    DELETE PROJECT    ${pj_name}
...                   AND    Suite Teardown

Metadata            nta_tcid    tcms

Test Tags           siv

Documentation       @Author: QD E2E team
...                 Externalid: SIV-PROJ-ROLES-11
...                 Test Objective:
...                 Edit Project
...                 Test Steps:
...                 Step 1. Request a private project with RDP ID 4444 and name _project and prefix _pro
...                 Expected result: Request a project successfully
...                 Step 2. Switch to admin user and approve the request
...                 Expected result: The project is approved successfully
...                 Step 3.  login with nta-runner, transfer ownership to user nta-runner-2, and select new role for current user nta-runner.
...                 Expected result: Ownership transferred successfully, nta-runner changed to guest.
...                 Step 4. Check that nta-runner-2 has access to this project and is the owner.
...                 Expected result: nta-runner-2 has access to this project and is the owner.
...                 Step 5. Check that the nta-runner cannot edit project as guest.
...                 Expected result: nta-runner cannot edit this project. 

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

Verify The User And The Owner Of The Project
    Switch To User    ${username_runner}    ${password_runner}
    HomePageFunctions-Search-And-Open-Project    ${pj_name}  
    Verify The Only User And The Owner Of The Project    user=runner nta

Transfer Ownership To User nta-runner-2
    Switch To User    ${username_runner}    ${password_runner}
    HomePageFunctions-Search-And-Open-Project    ${pj_name}
    Add New User to Project    ${username_runner2}    ${user_email_runner2}    ${user_role_manager}
    Transfer Ownership To User    ${username_runner2}    test manager

Check Nta-runner2 Has Access To This Project And Is Owner
    Switch To User    ${username_runner2}    ${password_runner2}
    HomePageFunctions-Search-And-Open-Project    ${pj_name}
    Verify User Ownership

Switch To Owner For Project Deletion
    Switch To User    ${username_runner2}    ${password_runner2}


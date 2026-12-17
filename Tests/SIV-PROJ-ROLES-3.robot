*** Settings ***  
Resource    ../Common/Common.robot
Resource    ../Common/CleanUp.robot
Resource    ../Pages/CreateProjectPage.robot
Resource    ../Pages/Dashboard.robot
Resource    ../Pages/AllProjectPage.robot

Suite Setup           Suite Setup for Admin
Suite Teardown        Run Keywords    DELETE PROJECT    ${pj_name}
...                   AND    Suite Teardown

Metadata            nta_tcid    tcms

Test Tags           siv

Documentation       @Author: QD E2E team
...                 Externalid: SIV-PROJ-ROLES-3
...                 Test Objective:
...                 Edit Project
...                 Test Steps:
...                 Step 1. Create private project with RDP ID 4444 and name _project and prefix _pro using Superuser account.
...                 Expected result: Create a project successfully
...                 Step 2. Add user nta-runner as test engineer.
...                 Expected result: Users added successfully
...                 Step 3. Switch to nta-runner account, Check that nta-runner has access to this project.
...                 Expected result: nta-runner has access to this project.
...                 Step 4. Switch to superuser account, remove nta-runner from this project.
...                 Expected result: User nta-runner removed successfully
...                 Step 5. Check that the nta-runner cannot access to this project.
...                 Expected result: nta-runner cannot access to this project. 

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

Add User In Project
    HomePageFunctions-Search-And-Open-Project    ${pj_name}
    Add New User to Project    ${username_runner}    ${user_email_runner}    ${user_role_engineer}

Check Nta-runner Has Access To This Project
    Switch To User    ${username_runner}    ${password_runner}
    HomePageFunctions-Search-And-Open-Project    ${pj_name}

Remove nta-runner From This Project
    Switch To User    ${username_runner3}    ${password_runner3}
    HomePageFunctions-Search-And-Open-Project    ${pj_name}
    Remove User From Project    ${username_runner}

Check Nta-runner Hasnot Access To This Project
    Switch To User    ${username_runner}    ${password_runner}
    Select And Click Tab By Name        ${allproject_tab_name}
    Search All Projects And Open Project by Prefix    ${pj_prefix}
    Log to Report    Verify Restricted Access to this Project 
    Wait Until Page Contains    Restricted Access to this Project    timeout=30s
    Click Element By Locator    allProjectsPage    allProjectsCancelBtn   

Switch To Owner For Project Deletion
    Switch To User    ${username_runner3}    ${password_runner3}


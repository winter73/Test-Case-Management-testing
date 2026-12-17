*** Settings ***  
Resource    ../Common/Common.robot
Resource    ../Common/CleanUp.robot
Resource    ../Pages/CreateProjectPage.robot
Resource    ../Pages/CreateTestPlan.robot
Resource    ../Pages/TestExecutions.robot
Resource    ../Pages/Dashboard.robot
Resource    ../Pages/Settings.robot

Suite Setup           Suite Setup
Suite Teardown        Run Keywords    DELETE PROJECT    ${pj_name}
...                   AND    Suite Teardown

Metadata            nta_tcid    tcms

Test Tags           siv

Documentation       @Author: QD E2E team
...                 Externalid: SIV-PORTAL-TAG-PROJ-3
...                 Test Objective:
...                 Create Existing Tag and Add to Project (on Edit project screen) 
...                 Test Steps:
...                 Step 1. Request a private project with RDP ID 4444 and name _project and prefix _pro
...                 Expected result: Request a project successfully
...                 Step 2. Switch to admin user and approve the request
...                 Expected result: The project is approved successfully
...                 Step 3. Edit Project and Create Tag (it should be existing tag name) and SAVE.
...                 Expected result: You should face “Tag already exist” error message.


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

Edit Project and Create Existing Tag
    Switch To User    ${username_runner}    ${password_runner}
    HomePageFunctions-Search-And-Open-Project    ${pj_name}
    Click On Edit Project In Dashboard
    Create Tags    nsp
    Verify Tag Already Exist Error
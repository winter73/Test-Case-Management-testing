*** Settings ***  
Resource    ../Common/Common.robot
Resource    ../Common/CleanUp.robot
Resource    ../Pages/CreateProjectPage.robot
Resource    ../Pages/CreateTestPlan.robot
Resource    ../Pages/TestExecutions.robot
Resource    ../Pages/Dashboard.robot
Resource    ../Pages/Settings.robot

Suite Setup           Suite Setup for Admin
Suite Teardown        Suite Teardown

Metadata            nta_tcid    tcms

Test Tags           siv

Documentation       @Author: QD E2E team
...                 Externalid: SIV-PORTAL-TAG-PROJ-1
...                 Test Objective:
...                 Create Tag and Add to Project (on Create project screen)
...                 Test Steps:
...                 Step 1. Create a project and Create Tag (it should not be existed) and SAVE, Add Newly Created Tag to Project
...                 Expected result: Project should be created, and Tag should be created and added successfully.
...                 Step 2. Delete project and tag
...                 Expected result: Project and tag should be deleted.

*** Test Cases ***
Create New Project With Tag Creation
    Click Create New Project Button
    Create New Project With Tag Creation
    ...    ${pj_prefix}
    ...    ${pj_name}
    ...    ${pj_template}
    ...    ${pj_domain}
    ...    ${pj_summary}
    ...    ${pj_jpc_id}
    ...    ${pj_jpc_name}
    ...    ${tag_name3}

Delete Tags And Project
    DELETE PROJECT    ${pj_name}
    Go To Settings Page
    Select And Click Tab By Name in Setting Page    ${tags_tab}
    Search And Delete Tag   ${tag_name3}
    Verify Tag Deleted      ${tag_name3}





 

*** Settings ***  
Resource    ../Common/Common.robot
Resource    ../Common/CleanUp.robot
Resource    ../Pages/CreateProjectPage.robot
Resource    ../Pages/CreateTestPlan.robot
Resource    ../Pages/TestExecutions.robot
Resource    ../Pages/Dashboard.robot
Resource    ../Pages/Settings.robot

Suite Setup           Suite Setup
Suite Teardown        Suite Teardown

Test Tags           siv    tags

Documentation       @Author: QD E2E team
...                 Externalid: SIV-PORTAL-TAG-PROJ-2
...                 Test Objective:
...                 Create Tag and Add to Project (on Edit project)
...                 Test Steps:
...                 Step 1. Request a private project with RDP ID 4444 and name _project and prefix _pro
...                 Expected result: Request a project successfully
...                 Step 2. Switch to admin user and approve the request
...                 Expected result: The project is approved successfully
...                 Step 3. Login with nta-runner, add user nta-runner2 as test engineer and user nta-test as guest
...                 Expected result: Users added successfully
...                 Step 4. Edit Project and Create Tag (it should not be existed) and SAVE, then add Newly Created Tag to Project 
...                 Expected result: Project should be updated, and Tag should be created and added successfully. (Owner and Test Manager). 
...                 Step 5. Test engineer and guest should not be able to edit project.
...                 Expected result: Test engineer and guest should not be able to edit project.
...                 Step 6. Switch To Admin User to Delete Tags And Project
...                 Expected result: Project and tags deleted.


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

Add More Users In Project
    Switch To User    ${username_runner}    ${password_runner}
    HomePageFunctions-Search-And-Open-Project    ${pj_name}
    Add New User to Project    ${username_runner2}    ${user_email_runner2}    ${user_role_engineer}
    Add New User to Project    ${username_runner3}    ${user_email_runner3}    ${user_role_manager}
    Add New User to Project    ${username_ntatest}    ${user_email_ntatest}    ${user_role_guest}

Edit Project and Create Tag Then Add The New Tag As Owner
    Edit Project With Tag Creation    ${tag_name1}

Verify Tag Added Successfully In Project As Owner
    Select And Click Tab By Name    ${myprojects_tab_name}
    HomePageFunctions-Search-For-A-Project    ${pj_name}
    Wait Until Page Contains    ${tag_name1}    timeout=20s

Edit Project and Create Tag Then Add The New Tag As Test Manager
    Switch To User    ${username_runner3}    ${password_runner3}
    HomePageFunctions-Search-And-Open-Project    ${pj_name}
    Edit Project With Tag Creation    ${tag_name2}

Verify Tag Added Successfully In Project As Test Manager
    Select And Click Tab By Name    ${myprojects_tab_name}
    HomePageFunctions-Search-For-A-Project    ${pj_name}
    Wait Until Page Contains   ${tag_name2}    timeout=20s

Unable To Edit Project As Test Engineer
    Switch To User    ${username_runner2}    ${password_runner2}
    Verify Not Allowed To Edit Project    ${pj_name}

Unable To Edit Project As Guest
    Switch To User    ${username_ntatest}    ${password_ntatest}
    Verify Not Allowed To Edit Project    ${pj_name}    

Switch To Admin User To Delete Tags And Project
    Switch To User    ${username_runner3}    ${password_runner3}
    DELETE PROJECT    ${pj_name}
    Go To Settings Page
    # Select And Click Tab By Name     ${tags_tab}
    Select And Click Tab By Name in Setting Page    ${tags_tab}
    Search And Delete Tag   ${tag_name1}
    Verify Tag Deleted      ${tag_name1}
    Search And Delete Tag   ${tag_name2}
    Verify Tag Deleted      ${tag_name2}






 

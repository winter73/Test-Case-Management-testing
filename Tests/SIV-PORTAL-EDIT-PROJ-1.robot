*** Settings ***  
Resource    ../Common/Common.robot
Resource    ../Common/CleanUp.robot
Resource    ../Pages/CreateProjectPage.robot
Resource    ../Pages/CreateTestPlan.robot
Resource    ../Pages/TestExecutions.robot
Resource    ../Pages/Dashboard.robot

Suite Setup           Suite Setup
Suite Teardown        Run Keywords    DELETE PROJECT    ${pj_name}
...                   AND    Suite Teardown

Metadata            nta_tcid    tcms

Test Tags           siv

Documentation       @Author: QD E2E team
...                 Externalid: SIV-PORTAL-EDIT-PROJ-1
...                 Test Objective:
...                 Edit Project
...                 Test Steps:
...                 Step 1. Request a private project with RDP ID 4444 and name _project and prefix _pro
...                 Expected result: Request a project successfully
...                 Step 2. Switch to admin user and approve the request
...                 Expected result: The project is approved successfully
...                 Step 3. Login with nta-runner, add user nta-runner2 as test engineer, user nta-runner-3 as test manager and user nta-test as guest
...                 Expected result: Users added successfully
...                 Step 4. Create 3 test cases (SATS-1, SATS98, SATS-495),  add the URL of the robot scripts to the test cases.
...                 Expected result: Test cases are created successfully
...                 Step 5. Edit Project name as owner and test manager.
...                 Expected result: Owner and test manager should be able to edit project name. 
...                 Step 6. Test engineer and guest should not be able to edit project.
...                 Expected result: Test engineer and guest should not be able to edit project.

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

Add Test Cases
    Select And Click Tab By Name    ${tc_tab_name}
    Add A Test Case with File URL
    ...    ${sats1_title}
    ...    ${tc_summary}
    ...    ${tc_estimatedtime}
    ...    ${tc_estimatedtime_auto}
    ...    ${tc_priority}
    ...    ${tc_complexity}
    ...    ${tc_template}
    ...    ${tc_mode}
    ...    ${tc_status}
    ...    ${sats1_file_url}
    Select And Click Tab By Name    ${tc_tab_name}
    Add A Test Case with File URL
    ...    ${sats98_title}
    ...    ${tc_summary}
    ...    ${tc_estimatedtime}
    ...    ${tc_estimatedtime_auto}
    ...    ${tc_priority}
    ...    ${tc_complexity}
    ...    ${tc_template}
    ...    ${tc_mode}
    ...    ${tc_status}
    ...    ${sats98_file_url}
    Select And Click Tab By Name    ${tc_tab_name}
    Add A Test Case with File URL
    ...    ${sats495_title}
    ...    ${tc_summary}
    ...    ${tc_estimatedtime}
    ...    ${tc_estimatedtime_auto}
    ...    ${tc_priority}
    ...    ${tc_complexity}
    ...    ${tc_template}
    ...    ${tc_mode}
    ...    ${tc_status}
    ...    ${sats495_file_url}

Edit Project Name As Owner
    Select And Click Tab By Name    ${dashboard_tab_name}
    Edit Project Name    ${pj_name_owner}

Edit Project Name As Test Manager
    Switch To User    ${username_runner3}    ${password_runner3}
    HomePageFunctions-Search-And-Open-Project    ${pj_name_owner}
    Edit Project Name    ${pj_name_manager}

Unable To Edit Project As Test Engineer
    Switch To User    ${username_runner2}    ${password_runner2}
    Verify Not Allowed To Edit Project    ${pj_name_manager}

Unable To Edit Project As Guest
    Switch To User    ${username_ntatest}    ${password_ntatest}
    Verify Not Allowed To Edit Project    ${pj_name_manager}    

Switch To Owner For Project Deletion
    Switch To User    ${username_runner}    ${password_runner}
    HomePageFunctions-Search-And-Open-Project    ${pj_name_manager}
    Edit Project Name    ${pj_name}

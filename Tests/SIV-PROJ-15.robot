*** Settings ***  
Resource    ../Common/Common.robot
Resource    ../Common/CleanUp.robot
Resource    ../Pages/CreateProjectPage.robot
Resource    ../Pages/AllProjectPage.robot
Resource    ../Pages/CreateTestPlan.robot
Resource    ../Pages/TestExecutions.robot
Resource    ../Pages/Dashboard.robot

Suite Setup           Suite Setup
Suite Teardown        Run Keywords    DELETE PROJECT    ${pj_name}
...                   AND    Suite Teardown

# Metadata            nta_tcid    tcms-

Test Tags           siv    project

Documentation       @Author: QD E2E team
...                 Externalid: SIV-PROJ-14
...                 Test Objective:
...                 testplan is created - not allowed to change JPC anymore
...                 Test Steps:
...                 Step 1. Request new project ，template=internal, visiblity=secret
...                 Expected result: Request a project successfully
...                 Step 2. Switch to admin user and approve the request, and can filter out this project in all project.
...                 Expected result: The project is approved successfully
...                 Step 3. Login with nta-runner, create 3 test cases and add robot scripts to the test cases
...                 Expected result: Test case imported successfully
...                 Step 4.  switch to user runner-2.
...                 Expected result:  switch to user runner-2 successfully
...                 Step 5.  search project prefix, it will have not result.
...                 Expected result:  search project prefix, not result.t.
...                 Step 6.  switch to user runner.
...                 Expected result:  switch to user runner successfully

*** Test Cases ***
Request A Project
    Click Request A Project Button
    Request A Project With RDP
    ...    ${pj_prefix}
    ...    ${pj_name}
    ...    ${pj_template_internal}
    ...    ${pj_visibility_secret}
    ...    ${pj_domain}
    ...    ${pj_summary}
    ...    ${pj_jpc_id}
    ...    ${pj_jpc_name}

Switch To Admin And Approve The Request And Check Visibility
    Switch To User    ${username_admin}    ${password_admin}
    Approve Project Request    ${pj_name}
    Check Project Request Approved    ${pj_name}
    Select And Click Tab By Name        ${allproject_tab_name}
    ${is_visible}=    Search All Projects And Check Result by Prefix    ${pj_prefix}
    IF    ${is_visible}==False
        Fail    Project '${pj_name}' is not visible but should be
    END

Import Test Cases
    Switch To User    ${username_runner}    ${password_runner}
    HomePageFunctions-Search-And-Open-Project    ${pj_name}
    Select And Click Tab By Name        ${tc_tab_name}
    Import Test Case From A File    xmlFileName=${xml_file_name_3case}

Swich To User nta-runner2 And Check project not visible
    Switch To User    ${username_runner2}    ${password_runner}
    Select And Click Tab By Name        ${allproject_tab_name}
    ${is_visible}=    Search All Projects And Check Result by Prefix    ${pj_prefix}
    IF    ${is_visible}
        Fail    Project '${pj_name}' is visible but should NOT be
    END
Swich To User nta-runner
    Switch To User    ${username_runner}    ${password_runner}


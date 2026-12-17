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

Metadata            nta_tcid    tcms-

Test Tags           siv

Documentation       @Author: QD E2E team
...                 Externalid: SIV-PROJ-14
...                 Test Objective:
...                 testplan is created - not allowed to change JPC anymore
...                 Test Steps:
...                 Step 1. Request a private project and name _project 1 and prefix _pro1
...                 Expected result: Request a project successfully
...                 Step 2. Switch to admin user and approve the request
...                 Expected result: The project is approved successfully
...                 Step 3. Login with nta-runner, create 3 test cases and add robot scripts to the test cases
...                 Expected result: Test case imported successfully
...                 Step 4. Create a Test Plan
...                 Expected result: Test plan added successfully
...                 Step 5. Edit project JPC ID
...                 Expected result: JPC ID field is greyed out, not allowed to edit.
...                 Step 6. Delete test plan
...                 Expected result: Test plan deleted successfully. 
...                 Step 7. Edit Project With Valid JPC Successfully.
...                 Expected result: Update Project With Valid JPC successfully. 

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
    Check Project Request Approved    ${pj_name}

Import Test Cases
    Switch To User    ${username_runner}    ${password_runner}
    HomePageFunctions-Search-And-Open-Project    ${pj_name}
    Select And Click Tab By Name        ${tc_tab_name}
    Import Test Case From A File    xmlFileName=${xml_file_name_3case}

Add Test Plan
    Select And Click Tab By Name    ${tp_tab_name}
    Create Test Plan Button
    Fill Test Plan Details    ${tp_name}    ${tp_summary}    RDP_ID=${tp_sdp_id}

Edit JPC ID With Test PLAN Existed
    Select And Click Tab By Name    ${dashboard_tab_name}
    Click On Edit Project In Dashboard
    Verify JPC ID Greyout In Edit Project

Delete Test Plan
    Select And Click Tab By Name    ${tp_tab_name}
    Delete Test Plan

Edit Project With Valid JPC Successfully
    Select And Click Tab By Name    ${dashboard_tab_name}
    Edit Project JPC Artifact ID
    ...    jpc_artifact_id=SP_20.TN.902066_0001
    ...    jpc_pro_name=DWDM 2020 Ooredoo
    Verify Valid JPC Update Successfully



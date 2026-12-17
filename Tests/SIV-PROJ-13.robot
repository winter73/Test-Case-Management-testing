*** Settings ***  
Resource    ../Common/Common.robot
Resource    ../Common/CleanUp.robot
Resource    ../Pages/Settings.robot
Resource    ../Pages/CreateProjectPage.robot
Resource    ../Pages/CreateTestBench.robot


Suite Setup           Suite Setup for Admin
Suite Teardown        Suite Teardown

Metadata            nta_tcid    tcms-

Test Tags           siv

Documentation    @Author: QD E2E team
...    Externalid: SIV-PROJ-13
...    Test Objective: 
...    Create Project Template - Use Valid JPC ID
...    Test Steps:
...    Step 1. Login to QA environment as tcms-admin
...    Expected result: OK
...    Step 2. Go to settings
...    Expected result: OK
...    Step 3. Create project template and check the "Enable JPC integration" 
...    Expected result: project template created successfully.
...    Step 4. Login as user, Request project using this template with valid JPC ID.
...    Expected result: Request project successfully.

*** Test Cases ***
Go To Settings
    Go To Settings Page

Create Project Template Using Custom Fields
    Select And Click Tab By Name in Setting Page      ${templates_tab}
    @{custom_fields}    Create List    cfield_input_demo    sample1
    Create Project Template    ${template_name}    @{custom_fields}    enable_JPC_integration=True

Request Project Using This Template
    Switch To User    ${username_runner}    ${password_runner}
    Click Request A Project Button
    Request A Project With RDP
    ...    ${pj_prefix}
    ...    ${pj_name}
    ...    ${template_name}
    ...    ${pj_visibility}
    ...    ${pj_domain}
    ...    ${pj_summary}
    ...    ${pj_jpc_id}
    ...    ${pj_jpc_name}

Switch To Admin And Approve The Request
    Switch To User    ${username_admin}    ${password_admin}
    Approve Project Request    ${pj_name}
    Check Project Request Approved    ${pj_name}

Delete Project
    Switch To User    ${username_runner}    ${password_runner}
    DELETE PROJECT    ${pj_name}

Delete Template
    Switch To User    ${username_admin}    ${password_admin}
    Go To Settings Page
    Select And Click Tab By Name in Setting Page      ${templates_tab}
    Delete Project Template    ${template_name}

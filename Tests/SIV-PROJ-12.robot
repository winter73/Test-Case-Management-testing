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
...    Externalid: SIV-PROJ-12
...    Test Objective: 
...    Create - Delete Project Templates
...    Test Steps:
...    Step 1. Login to QA environment as tcms-admin
...    Expected result: OK
...    Step 2. Go to settings
...    Expected result: OK
...    Step 3. Create project template and check the "Enable JPC integration" 
...    Expected result: project template created successfully.
...    Step 4. Create project using this template with invalid JPC ID.
...    Expected result: Request project successfully.

*** Test Cases ***
Go To Settings
    Go To Settings Page

Create Project Template Using Custom Fields
    Select And Click Tab By Name     ${templates_tab}
    @{custom_fields}    Create List    cfield_input_demo    sample1
    Create Project Template    ${template_name}    @{custom_fields}    enable_JPC_integration=True

Create Project Using This Template
    Click Element By Locator    settingsPage    BackButton
    Click Create New Project Button
    Create New Project With RDP
    ...    ${pj_prefix}
    ...    ${pj_name}
    ...    ${template_name}
    ...    ${pj_domain}
    ...    ${pj_summary}
    ...    ${pj_jpc_id}
    ...    ${pj_jpc_name}

Delete Project and Template
    DELETE PROJECT    ${pj_name}
    Go To Settings Page
    Select And Click Tab By Name     ${templates_tab}
    Delete Project Template    ${template_name}

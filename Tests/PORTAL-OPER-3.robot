*** Settings ***  
Resource    ../Common/Common.robot
Resource    ../Common/CleanUp.robot
Resource    ../Pages/Settings.robot
Resource    ../Pages/CreateProjectPage.robot
Resource    ../Pages/CreateTestBench.robot


Suite Setup           Suite Setup for Admin
Suite Teardown        Suite Teardown

Metadata            nta_tcid    tcms-24

Test Tags           siv

Documentation    @Author: QD E2E team
...    Externalid: PORTAL-OPER-3
...    Test Objective: 
...    Create - Delete Project Templates
...    Test Steps:
...    Step 1. Login to QA environment as tcms-admin
...    Expected result: OK
...    Step 2. Go to settings
...    Expected result: OK
...    Step 3. Create project template using custom fields
...    Expected result: OK
...    Step 4. Create project using this template
...    Expected result: OK
...    Step 5. Check that fields are added successully to the new project
...    Expected result: OK
...    Step 6. Delete the project and then the template
...    Expected result: OK

*** Test Cases ***
Go To Settings
    Go To Settings Page

Create Project Template Using Custom Fields
    Select And Click Tab By Name in Setting Page      ${templates_tab}
    @{custom_fields}    Create List    cfield_input_demo    sample1
    Create Project Template    ${template_name}    @{custom_fields}

Create Project Using This Template
    &{fields}    Create Dictionary    cfield_input_demo=demo value for field   sample1=sample value
    Click Element By Locator    settingsPage    backButton
    Click Create New Project Button
    Create New Project With Custom Fields    ${pj_prefix}    ${pj_name}    ${template_name}    ${pj_visibility_private}    ${pj_domain}    ${pj_summary}    &{fields}

Delete Project and Template
    DELETE PROJECT    ${pj_name}
    Go To Settings Page
    Select And Click Tab By Name in Setting Page      ${templates_tab}
    Delete Project Template    ${template_name}

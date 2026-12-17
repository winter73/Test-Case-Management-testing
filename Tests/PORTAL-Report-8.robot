*** Settings ***  
Resource    ../Common/Common.robot
Resource    ../Common/CleanUp.robot
Resource    ../Pages/Settings.robot
Resource    ../Pages/CreateProjectPage.robot
Resource    ../Pages/CreateTestPlan.robot


Suite Setup         Suite Setup for Admin
Suite Teardown      Run Keywords    DELETE PROJECT    ${pj_name}
...                 AND    Suite Teardown

Test Tags           Report

Documentation    @Author: QD E2E team
...    Externalid: PORTAL-Report-8
...    Test Objective: 
...    Create - Delete Test Case Templates
...    Test Steps:
...    Step 1. Login to QA environment as tcms-admin
...    Expected result: login to QA environment successully
...    Step 2. Go to settings
...    Expected result: Go to setting successully
...    Step 3. create Test Plan template using custom fields 
...    Expected result: Test Plan template created successully using custom fields 
...    Step 4.  create Test Plan using this template 
...    Expected result: Test Plan created successully using this template 
...    Step 5.  check that these fields are added successully to the new Test Plan
...    Expected result: Custom fields added in the new Test Plan
...    Step 6.  Download test plan report
...    Expected result: Test plan downloaded successully
...    Step 7.  Delete the Test Plan and then the template. 
...    Expected result: Test plan and template deleted successully

*** Test Cases ***
Go To Settings
    Go To Settings Page

Create Test Plan Template Using Custom Fields
    Select And Click Tab By Name in Setting Page    ${tp_templates_tab}
    @{custom_fields}    Create List    cfield_input_demo     sample1
    Create New Test Plan Template    ${tp_temp_name}    @{custom_fields}

Create Test Plan Using This Template
    Click Element By Locator    settingsPage    backButton
    Log To Console    Create new project
    Click Create New Project Button
    Create New Project With RDP
    ...    ${pj_prefix}
    ...    ${pj_name}
    ...    ${pj_template}
    ...    ${pj_domain}
    ...    ${pj_summary}
    ...    ${pj_jpc_id}
    ...    ${pj_jpc_name}
    HomePageFunctions-Search-And-Open-Project    ${pj_name}    
    Select And Click Tab By Name    ${tp_tab_name}
    Create Test Plan Button
    Create Test Plan With Template    ${tp_name}    ${tp_summary}    ${tp_temp_name}    RDP_ID=${ts_rdp_id}
    Verify Template Used In Test Plan    @{custom_field}

Download test plan report
    Generate Test Plan Report    ${tp_name} 

Delete The Test Case And The Template
    Delete Test Plan
    Go To Settings Page
    Select And Click Tab By Name in Setting Page      ${tp_templates_tab}
    Delete Template    ${tp_temp_name}

    Log    Go back to Dashboard to delete the project
    Click Element By Locator    settingsPage    backButton



        











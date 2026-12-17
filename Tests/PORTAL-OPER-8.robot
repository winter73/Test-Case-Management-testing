*** Settings ***  
Resource    ../Common/Common.robot
Resource    ../Common/CleanUp.robot
Resource    ../Pages/Settings.robot
Resource    ../Pages/CreateProjectPage.robot


Suite Setup           Suite Setup for Admin
Suite Teardown        Suite Teardown

Metadata            nta_tcid    tcms-23

Test Tags           siv

Documentation    @Author: QD E2E team
...    Externalid: PORTAL-OPER-8
...    Test Objective: 
...    Create  - Edit - Delete Execution Environment
...    Test Steps:
...    Step 1. Login to QA environment as tcms-admin
...    Expected result: OK
...    Step 2. Go to settings
...    Expected result: OK
...    Step 3. Create an Execution Environment
...    Expected result: OK
...    Step 4. Edit this Execution Environment 
...    Expected result: OK
...    Step 5.  Delete this Execution Environment
...    Expected result: OK

*** Test Cases ***
Go To Settings
    Go To Settings Page

Create An Artifactory Entry With Provided Details
    Select And Click Tab By Name in Setting Page     ${exe_env_button}
    # Click Create Button     settingsPage      createEnvBtn
    Click Create New ExecuteEnv Button
    Enter Execution Env Details   ${audience_item}    ${kind_value}    ${Artifactory _value}      
    Save Form Changes               saveEnv
    Verify Execution Environment Created    ${temp_name_env}

Updates An Existing Execution Environment With New Details
    Search And Edit Execution Environment    ${temp_name_env}
    Update Execution Environment Details
    Save Form Changes   saveEnv
    Sleep   5s
    Verify Execution Environment Updated    ${updated_name_env}

Deletes The Execution Environment Entry Based On Name
    Search And Delete Execution Environment     ${updated_name_env}
    Verify Execution Environment Deleted        ${updated_name_env}
    Sleep   2s






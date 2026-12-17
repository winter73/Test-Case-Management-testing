*** Settings ***  
Resource    ../Common/Common.robot
Resource    ../Common/CleanUp.robot
Resource    ../Pages/Settings.robot


Suite Setup         Suite Setup for Admin
Suite Teardown      Suite Teardown

Metadata            nta_tcid    tcms-36

Test Tags           siv

Documentation    @Author: QD E2E team
...    Externalid: PORTAL-OPER-2
...    Test Objective: 
...    Create - Delete Custom Fields
...    Test Steps:
...    Step 1. login to QA environment as tcms-admin
...    Expected result: OK
...    Step 2. go to settings
...    Expected result: OK
...    Step 3. create custom fields
...    Expected result: OK
...    Step 4. delete custom fields
...    Expected result: OK

*** Test Cases ***
Go To Settings
    Go To Settings Page

Create New Custom Field
    Select And Click Tab By Name in Setting Page      ${custom_field_tab}
    Create Custom Field Details    ${temp_name}    ${type_dropdown_value}

Deletes The Custom Field Entry Based On Name.
    Search And Delete Custom Field  ${temp_name}
    Verify Custom Field Deleted     ${temp_name}







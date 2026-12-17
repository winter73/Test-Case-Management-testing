*** Settings ***  
Resource    ../Common/Common.robot
Resource    ../Common/CleanUp.robot
Resource    ../Pages/Settings.robot


Suite Setup         Suite Setup for Admin
Suite Teardown      Suite Teardown

Metadata            nta_tcid    tcms-46

Test Tags           siv

Documentation    @Author: QD E2E team
...    Externalid: PORTAL-OPER-1
...    Test Objective: 
...    Create/Edit/Delete TAGS
...    Test Steps:
...    Step 1. login to QA environment as tcms-admin
...    Expected result: OK
...    Step 2. go to settings
...    Expected result: OK
...    Step 3. CRUD the objects under test
...    Expected result: OK

*** Test Cases ***
Go To Settings
    Go To Settings Page

Creates A Tag Entry With Provided Details
    Select And Click Tab By Name in Setting Page      ${tags_tab}
    Create Tags Details    ${temp_name}

Edit The Tag
    Search And Edit Tab    ${temp_name}

Delete The Tab Entry Based On Name
    Search And Delete Tag   ${temp_name}
    Verify Tag Deleted      ${temp_name}







*** Settings ***  
Resource    ../Common/Common.robot
Resource    ../Common/CleanUp.robot
Resource    ../Pages/Settings.robot
Resource    ../Pages/CreateProjectPage.robot


Suite Setup         Suite Setup for Admin
Suite Teardown      Suite Teardown

Metadata            nta_tcid    tcms-40

Test Tags           siv

Documentation    @Author: QD E2E team
...    Externalid: PORTAL-OPER-7
...    Test Objective: 
...    Create - Edit - Delete Artifactory
...    Test Steps:
...    Step 1. login to QA environment as tcms-admin
...    Expected result: OK
...    Step 2. go to settings
...    Expected result: OK
...    Step 3. create an Artifactory
...    Expected result: OK
...    Step 4. Edit this Artifactory 
...    Expected result: OK
...    Step 5. Use this artifactory on a remote execition
...    Expected result: OK
...    Step 6.  Delete this Artifactory
...    Expected result: OK

*** Test Cases ***
Go To Settings
    Go To Settings Page

Create An Artifactory Entry With Provided Details
    Select And Click Tab By Name in Setting Page     ${artifacts_tab}
    Create New Artifactory Details    ${temp_name_artifact}    ${helm_repos}    ${artifactory_address}    ${helm_username}    ${helm_token}    ${images}

Update An Existing Artifactory Entry And Verify The Updates
    # Select And Click Tab By Name in Setting Page     ${artifacts_tab}
    Search And Edit Artifactory    ${temp_name_artifact}    ${updatedname}    ${updated_repos}    ${updatedaddress}    ${updated_images}

Delete The Artifactory Entry Based On Name
    Search And Delete Artifactory       ${updatedname}
    Verify Artifactory Deleted          ${updatedname}
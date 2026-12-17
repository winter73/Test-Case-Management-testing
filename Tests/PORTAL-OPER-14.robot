*** Settings ***  
Resource    ../Common/Common.robot
Resource    ../Common/CleanUp.robot
Resource    ../Pages/Settings.robot
Resource    ../Pages/CreateProjectPage.robot


Suite Setup         Suite Setup for Admin
Suite Teardown      Suite Teardown

# Metadata            nta_tcid    tcms-57

Test Tags           siv

Documentation    @Author: QD E2E team
...    Externalid: PORTAL-OPER-14
...    Test Objective: 
...    Review Approve/reject access request
...    Test Steps:
...    Step 1. login to QA environment as tcms-admin
...    Expected result: OK
...    Step 2. go to settings
...    Expected result: OK
...    Step 3. Create User Notification for nta-runner
...    Expected result: User Notification created successfully
...    Step 4. Switch To User Check that user notification is displayed, click dismiss.
...    Expected result: Access Request rejected.
...    Step 5.  switch to user admin. disable and delete this notification.
...    Expected result: notification deleted successfully
...    Step 6.  switch to user runner. Check that user notification not displayed.
...    Expected result: notification not displayed.

*** Test Cases ***
Go To Settings
    Go To Settings Page

Create User Notification
    Select And Click Tab By Name in Setting Page     ${users_notification_tab}
    Create User Notification     ${notification_title}    ${notification_message}

Switch To User nta-runner And Check Notification
    Switch To User    ${username_runner}    ${password_runner}
    Check User Notification    ${notification_title}

Switch To User tcms_admin And Delete Notification
    Switch To User    ${username_admin}    ${password_admin}
    ${notificationDismissBtn}    GET IDENTIFIERS    settingsPage    notificationDismissBtn
    Wait Until Element Is Visible    ${notificationDismissBtn}    timeout=10s
    Click Element By Locator    settingsPage    notificationDismissBtn
    Go To Settings Page
    Select And Click Tab By Name in Setting Page     ${users_notification_tab}
    Deactive User Notification    ${notification_title}
    Log    Deactive User Notification.
    Delete User Notification    ${notification_title}
    #verfiy nodification not exists
    Wait Until Page Does Not Contain    ${notification_title}    timeout=10s
    Log    Delete User Notification.

Switch To User nta-runner And Check No Notification
    Switch To User    ${username_runner}    ${password_runner}
    ${newProjectButton}    GET IDENTIFIERS    myProjectsPage    newProjectButton
    Wait Until Element Is Visible    ${newProjectButton}    timeout=10s














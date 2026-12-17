*** Settings ***  
Resource    ../Common/Common.robot
Resource    ../Common/CleanUp.robot
Resource    ../Pages/CreateProjectPage.robot
Resource    ../Pages/Settings.robot
Resource    ../Pages/AllProjectPage.robot
Resource    ../Pages/Dashboard.robot
Resource    ../Pages/PrivateProjectAccess.robot


Suite Setup           Suite Setup
Suite Teardown        Run Keywords    DELETE PROJECT    ${pj_name}
...                   AND    Suite Teardown

Test Tags           siv    PrivatePjAccess

Documentation    @Author: QD E2E team
...    Externalid: PORTAL-PrivatePjAccess-2
...    Test Objective: 
...    Approve Private Project Access Request as project owner
...    Test Steps:
...    Step 1. Requesta customer project with RDP ID 4444 and name _project and prefix _pro
...    Expected result: OK
...    Step 2. Switch to admin user and approve the request
...    Expected result: OK
...    Step 3. Switch to Runner2 and Request Access To Private Project
...    Expected result: OK
...    Step 4. Switch to Runner3 and Approve Request in Setting Page
...    Expected result: OK
...    Step 5. Verify nta-runner-2 added as guest
...    Expected result: OK
...    Step 6. Switch to nta-runner-2 then verify request access record can be viewed in project page But no right to approve
...    Expected result: OK

*** Variables ***
${accessType}    Private_project
${username_runner-2}    runner-2

*** Test Cases ***
Request A Project
    Click Request A Project Button
    Request A Project With RDP
    ...    ${pj_prefix}
    ...    ${pj_name}
    ...    ${pj_template}
    ...    ${pj_visibility_private}
    ...    ${pj_domain}
    ...    ${pj_summary}
    ...    ${pj_jpc_id}
    ...    ${pj_jpc_name}

Switch To Admin And Approve The Request
    Switch To User    ${username_admin}    ${password_admin}
    Approve Project Request    ${pj_name}
    Check Project Request Approved    ${pj_name}

Switch to Runner2 and Request Access To Private Project
    Switch To User    ${username_runner2}    ${password_runner2}
    Select And Click Tab By Name        ${allproject_tab_name}
    Search All Projects And Open Project by Prefix    ${pj_prefix}
    Log to Report    Verify Restricted Access to this Project 
    Wait Until Page Contains    Restricted Access to this Project    timeout=30s
    Click Element By Locator    allProjectsPage    requestPrivatePjAccess
    Input Field    allProjectsPage    reasonForAccessText    I'd like to access please.
    Click Element By Locator    allProjectsPage    requestAccessbtn
    Wait Until Page Contains    The access request was sent successfully.

Switch to admin and Approve Request
    Switch To User    ${username_admin}    ${password_admin}
    Go To Settings Page
    Select And Click Tab By Name in Setting Page     ${access_requests_tab}
    Click On Toggle Button For Access Request    ${accessType}
    Approve Private Project Access Request    New    Guest    ${pj_prefix}    ${user_email_runner2}   
    
Verify nta-runner-2 added as Guest
    Switch To User    ${username_runner2}    ${password_runner2}
    HomePageFunctions-Search-And-Open-Project    ${pj_name}
    Verify Users Role In Dashboard    ${username_runner-2}    Guest

Verify request access record can be viewed But no right to approve
    Select And Click Tab By Name        ${Private_access_tab_name}
    Verify Private Project Access Request    ${user_email_runner2}    Approved
    Verify No Rights to Approve

Switch Runner to delete the project
    Switch To User    ${username_runner}    ${password_runner}


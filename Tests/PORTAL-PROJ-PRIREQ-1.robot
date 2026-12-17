*** Settings ***
Resource    ../Common/Common.robot
Resource    ../Common/CleanUp.robot
Resource    ../Pages/CreateProjectPage.robot
Resource    ../Pages/AllProjectPage.robot
Resource    ../Pages/PrivateProjectAccess.robot

Suite Setup           Suite Setup
Suite Teardown        Run Keywords    DELETE PROJECT    ${pj_name}
...                   AND    Suite Teardown

Test Tags           proj-private-access

Documentation    @Author: TMA team
...    Externalid: PORTAL-PROJ_PRIREQ-1
...    Test Objective:
...    Approve private project access request
...    Test Steps:
...    Step 1. Request a customer project with RDP ID 4444 and name _project and prefix _pro
...    Expected result: OK
...    Step 2. Switch to admin user and approve the request
...    Expected result: OK
...    Step 3. login to TCMS with nta-runner-2 credentials, open All projects page, search for project, click on that project
...    Expected result: OK
...    Step 4. send the private access request
...    Expected result: OK
...    Step 5. login to TCMS with nta-runner credentials
...    Expected result: OK
...    Step 6. select Private project access request tab, search the request with Requestor is nta-runner-2, select test engineer role and approve
...    Expected result: OK
...    Step 7. login to TCMS with nta-runner-2 credentials, search and open project, verify nta-runner-2 can access
...    Expected result: OK
...    Step 8. login to TCMS with nta-runner credentials
...    Expected result: OK

*** Test Cases ***
Request A Project
    Click Request A Project Button
    Request A Project With RDP
    ...    ${pj_prefix}
    ...    ${pj_name}
    ...    ${pj_template}
    ...    ${pj_visibility}
    ...    ${pj_domain}
    ...    ${pj_summary}
    ...    ${pj_jpc_id}
    ...    ${pj_jpc_name}

Switch To Admin And Approve The Request
    Switch To User    ${username_admin}    ${password_admin}
    Approve Project Request    ${pj_name}
    Check Project Request Approved    ${pj_name}

Switch To nta-runner-2
    Switch To User    ${username_runner_2}    ${password_runner_2}
    # Click Element By Locator    homePage    sidebarToggle
    Select And Click Tab By Name        ${allproject_tab_name}
    Search All Projects And Open Project by Prefix    ${pj_prefix}
    Wait Until Page Contains    Restricted Access to this Project

Send Private Project Access Request
   Send Private Project Access Request    Auto_testing_access_request

Switch To nta-runner And Open Project
    Switch To User    ${username_runner}    ${password_runner}
    HomePageFunctions-Search-And-Open-Project    ${pj_name}

Approve Access Request
#    Click Element By Locator    homePage    sidebarToggle
    Select And Click Tab By Name    ${private_access_request_tab}
    Search Private Project Access Request And Open    ${username_runner_2}
    # Approve Private Project Access Request    Test Engineer
    Approve Private Project Access Request    New    Test Engineer

Switch To nta-runner-2 And Open Project
    Switch To User    ${username_runner_2}    ${password_runner_2}
#    Click Element By Locator    homePage    sidebarToggle
    Select And Click Tab By Name        ${allproject_tab_name}
    Search All Projects And Open Project by Prefix    ${pj_prefix}
    Sleep    1s
    Page Should Not Contain    Restricted Access to this Project
    Wait Until Page Contains    text=Project summary    timeout=30s

Switch To nta-runner
    Switch To User    ${username_runner}    ${password_runner}
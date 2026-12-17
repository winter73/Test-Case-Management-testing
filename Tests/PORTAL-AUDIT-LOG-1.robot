*** Settings ***
Resource            ../Common/Common.robot
Resource            ../Common/CleanUp.robot
Resource            ../Pages/CreateProjectPage.robot
Resource            ../Pages/Settings.robot

Suite Setup         Suite Setup
Suite Teardown      Run Keywords    DELETE PROJECT    ${pj_name}_1
...                 AND    Suite Teardown

Test Tags           portal    audit-log

Documentation       @Author: QD E2E team
...                 Externalid: PORTAL-AUDIT-LOG-1
...                 Test Objective:
...                 Audit Log functionality - Verify project update changes are logged correctly
...                 Test Steps:
...                 Step 1. Login to TCMS with nta-runner credentials and request a private project with RDP ID
...                 Expected result: OK
...                 Step 2. Login with admin and approve project
...                 Expected result: OK
...                 Step 3. Login with nta-runner, open project edit page and change project name, summary, domain, 
...                        tags, start/end date, state, attachments then save
...                 Expected result: OK
...                 Step 4. Open Audit log page then search for the update log of that project, open the audit log 
...                        detail and verify all the changes are displayed correctly
...                 Expected result: OK

*** Variables ***
${updated_summary}           Updated project summary for audit log testing
${updated_domain}            Cloud Networks
${updated_state}             Inactive
${attachment_file}           test.txt

*** Test Cases ***
Request A Private Project With RDP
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

Switch To nta-runner And Edit Project Details
    [Documentation]    Login with nta-runner and edit project name, summary, domain, tags, start/end date, state, attachment
    Switch To User    ${username_runner}    ${password_runner}
    HomePageFunctions-Search-And-Open-Project    ${pj_name}

    # Edit all project fields in one dialog including state
    Edit Project Multiple Fields
    ...    ${pj_name}_1
    ...    ${updated_summary}
    ...    ${updated_domain}
    ...    auto_tag
    ...    ${updated_state}
    ...    ${attachment_file}

Open Audit Log And Verify Changes
    [Documentation]    Open Audit log page, search for the update log and verify all changes are displayed correctly
    Verify All Project Update Changes In Audit Log
    ...    ${pj_prefix}
    ...    ${pj_name}
    ...    ${pj_name}_1
    ...    ${pj_summary}
    ...    ${updated_summary}
    ...    auto_tag
    ...    ${updated_domain}
    ...    ${updated_state}
    ...    ${attachment_file}

    # Close the audit log detail modal
    Close Audit Modal
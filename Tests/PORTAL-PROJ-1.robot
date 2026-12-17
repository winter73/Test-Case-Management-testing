*** Settings ***  
Resource    ../Common/Common.robot
Resource    ../Common/CleanUp.robot
Resource    ../Pages/CreateProjectPage.robot

Suite Setup           Suite Setup
Suite Teardown        Suite Teardown

Test Tags           siv    prefix

Documentation    @Author: QD E2E team
...    Externalid: PORTAL-PROJ-1
...    Test Objective: 
...    Project prefix cannot exceed 50 characters
...    Test Steps:
...    Step 1. Request a customer project with the prefix exceeds 50 characters
...    Expected result: The system will block submission and display:"Project prefix cannot exceed 50 characters"


*** Variables ***
${prerfix_51}    AAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAA

*** Test Cases ***
Request A Project
    Click Request A Project Button
    Input Field    createProject    projectPrefixInput    ${prerfix_51}
    Input Field    createProject    projectNameInput    ${pj_name}
    Wait Until Page Contains    Prefix cannot exceed 50 characters    timeout=10s
    ${projectSubmitButton}    GET IDENTIFIERS    createProject    projectSubmitButton
    Element Should Be Disabled    ${projectSubmitButton}
    Click Element By Locator    createProject    projectCancelButton
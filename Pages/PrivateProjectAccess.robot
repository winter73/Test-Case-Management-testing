*** Settings ***
Library    SeleniumLibrary
Library    DateTime
Library    OperatingSystem
Library    ../Common/functions.py
Resource    ../Common/Common.robot
Resource    ../Common/CommonKeywords.robot

*** Keywords ***
Approve Private Project Access Request
    [Arguments]    ${status}    ${userRole}    ${project}=None    ${requestor}=None
    Select Dropdown Option    PrivateProjectAccessRequest    Status    ${status}
    IF    '${requestor}' != 'None'
        Input Field    PrivateProjectAccessRequest    Requestor    ${requestor}
    END
    IF    '${project}' != 'None'
        Input Field    PrivateProjectAccessRequest    Project    ${project}       
    END
    Click Element By Locator    PrivateProjectAccessRequest    approveBtn
    Select Dropdown Option    PrivateProjectAccessRequest    SelectUserRole    ${userRole}
    Click Element By Locator    PrivateProjectAccessRequest    GrantAccessOK
    Wait Until Page Contains    Approved access request successfully.
    Wait Until Page Does Not Contain    Approved access request successfully.

Reject Private Project Access Request
    [Arguments]    ${status}    ${project}=None    ${requestor}=None
    Select Dropdown Option    PrivateProjectAccessRequest    Status    ${status}
    IF    '${requestor}' != 'None'
        Input Field    PrivateProjectAccessRequest    Requestor    ${requestor}
    END
    IF    '${project}' != 'None'
        Input Field    PrivateProjectAccessRequest    Project    ${project}       
    END
    Click Element By Locator    PrivateProjectAccessRequest    rejectBtn
    Input Field    PrivateProjectAccessRequest    rejectionReason    notAllowed    
    Click Element By Locator    PrivateProjectAccessRequest    GrantAccessOK
    Wait Until Page Contains    Rejected access request successfully.
    Wait Until Page Does Not Contain    Rejected access request successfully.

Verify Private Project Access Request
    [Arguments]    ${requestor}    ${status}    ${project}=None    
    Select Dropdown Option    PrivateProjectAccessRequest    Status    ${status}
    Wait Until Page Contains    ${requestor}
    IF    '${project}' != 'None'
        Wait Until Page Contains    ${project}       
    END
    Log To Console    Private Project Access Request can be viewed on Project

Verify No Rights to Approve
    ${approveBtn}    GET IDENTIFIERS    PrivateProjectAccessRequest    approveBtn
    Element Should Not Be Visible    ${approveBtn}





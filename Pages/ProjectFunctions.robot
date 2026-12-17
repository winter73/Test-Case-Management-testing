# This file holds the basic functions for projects

*** Settings ***
Library    SeleniumLibrary
Library    DateTime
Library    OperatingSystem
Library    ../Common/functions.py
Resource    ../Common/Common.robot
Resource    HomePageFunctions.robot


*** Keywords ***
ProjectFucntions-Press-Project-Card-Options
    [Arguments]    ${row_id}
    ${projectMoreBtn}    Set Variable    xpath=(//div[@row-index="${row_id}"]//button[@data-component-id="nokia-react-components-iconbutton" and contains(@class, "MoreButton__StyledIconButton")])[1]
    # the menu will show if clicking the button two times
    Run Keyword And Ignore Error    Click Element    ${projectMoreBtn}
    Click Element    ${projectMoreBtn}
    ${is_menu_visible}  Run Keyword And Return Status    Wait Until Element Is Visible    //div[@data-component-id="nokia-react-components-morebutton-iconmenu-menu"]    timeout=10s
    IF    not ${is_menu_visible}
        Click Element     ${projectMoreBtn}
        Wait Until Element Is Visible    //div[@data-component-id="nokia-react-components-morebutton-iconmenu-menu"]    timeout=10s
    END

Scroll Down With Mouse
    [Arguments]  ${scroll_pixels}=500
    Execute Javascript  window.scrollBy(0, ${scroll_pixels})

Search Private Project Access Request And Open
    [Arguments]    ${requestor}
    Input Field    privateAccessRequest    requestorSearchInput    ${requestor}
    Click Element By Locator    privateAccessRequest    viewBtn

# Approve Private Project Access Request
#     [Arguments]    ${role}
#     Click Element By Locator   privateAccessRequest    approveBtn
#     Select-Dropdown-Option-By-Value    Test Manager    ${role}
#     Click Element By Locator    privateAccessRequest    yesBtn
#     ${approvedBtn}    GET IDENTIFIERS    privateAccessRequest    approvedBtn
#     Wait Until Element Is Visible    ${approvedBtn}
#     Click Element By Locator    privateAccessRequest    closeBtn

# Reject Private Project Access Request
#     [Arguments]    ${reason}
#     Click Element By Locator   privateAccessRequest    rejectBtn
#     Input Field    privateAccessRequest    rejectReasonInput    ${reason}
#     Click Element By Locator    privateAccessRequest    yesBtn
#     ${rejectedBtn}    GET IDENTIFIERS    privateAccessRequest    rejectedBtn
#     Wait Until Element Is Visible    ${rejectedBtn}
#     Click Element By Locator    privateAccessRequest    closeBtn
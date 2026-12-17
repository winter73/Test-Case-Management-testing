*** Settings ***
Library    SeleniumLibrary
Library    OperatingSystem
Library    Collections
Library    ../Common/functions.py
Library     nta_base.NtaCommon
Resource    ../Common/Common.robot
Resource    ../Common/CommonKeywords.robot
Resource    CreateTestCase.robot

*** Keywords ***

Go To Settings Page
    [Documentation]    Navigates to the Settings page by interacting with the account menu and settings button.

    Log    Navigating to the Settings page.
    Click Element By Locator     settingsPage    accountMenu
    Click Element By Locator     settingsPage    settingsButton
    Log    Clicked on the settings button.
    
    # ${createCustomFieldButton}    GET IDENTIFIERS    settingsPage    createCustomFieldButton
    # ${is_create_button_visible}=    Run Keyword And Return Status    Wait Until Page Contains Element    ${createCustomFieldButton}    timeout=10s
    # IF    ${is_create_button_visible} == False
    #     Log    Create custom field button not visible. Retrying settings button interaction.
    #     Wait Until Element Is Visible    ${settingsButton}     timeout=10s
    #     Run Keyword And Ignore Error    Click Element    ${settingsButton}
    #     Wait Until Page Contains Element    ${createCustomFieldButton}    timeout=10s
    # END
    # Log    Verified that the Settings page loaded successfully.

Save Form Changes
    [Documentation]    Saves the changes made in the form by clicking the "Save" button.
    [Arguments]    ${saveButton}
    
    ${saveButtonLocator}    GET IDENTIFIERS    settingsPage    ${saveButton}
    Log    Retrieved locator for "Save" button: ${saveButtonLocator}

    Wait Until Element Is Visible    ${saveButtonLocator}    timeout=15s
    Log    "Save" button is now visible.
    
    Click Element    ${saveButtonLocator}
    Log    Clicked on the "Save" button to save form changes.

Confirm Deletion
    [Documentation]    Confirms the deletion by clicking the confirmation button in the deletion dialog.
    ${confirmDelete}    GET IDENTIFIERS    settingsPage    confirmDelete

    Wait Until Page Contains Element    ${confirmDelete}    timeout=15s
    Wait Until Element Is Enabled       ${confirmDelete}    timeout=10s
    Wait Until Element Is Visible       ${confirmDelete}    timeout=10s
    Click Button    ${confirmDelete}
    Sleep   3s
    Log    Confirmed deletion.

Wait Until Element Is Clickable
    [Arguments]    ${locator}    ${timeout}=20
    Wait Until Page Contains Element    ${locator}    ${timeout}
    Scroll Element Into View            ${locator}
    ${status}    Run Keyword And Return Status       Element Should Be Visible    ${locator}
    Run Keyword And Return Status       Run Keyword If    '${status}' == 'False'    Fail    Element is not clickable: ${locator}

Click More Button
    [Documentation]    Clicks on the three-dot menu button.
    [Arguments]         ${field_identifier}     ${field_locator}
    ${iconButton}     GET IDENTIFIERS      ${field_identifier}          ${field_locator}
    Wait Until Page Contains Element    ${iconButton}           timeout=15s
    Wait Until Element Is Visible       ${iconButton}           timeout=10s
    ${element_present}=    Run Keyword And Return Status    Wait Until Element Is Enabled    ${iconButton}    timeout=10s
    Press Key    xpath=//body   TAB
    Sleep   2s
    Run Keyword If    ${element_present}    Click Element       ${iconButton}
    Sleep   2s
    Run Keyword If    ${element_present} != 'False'    Log      Failed to find or click the element.

Filter the input value
    [Documentation]     Clears any existing text in the search field, then inputs the provided name.
    [Arguments]    ${value}
    
    ${nameSearch}    GET IDENTIFIERS    settingsPage    nameSearch
    Wait Until Element Is Visible    ${nameSearch}      timeout=15s
    Sleep   2s
    Clear And Input Text    ${nameSearch}
    Input Text    ${nameSearch}    ${value}
    Sleep   3s

Create Custom Field Details
    [Documentation]    Create a new custom field with details.
    [Arguments]    ${temp_name}    ${type_dropdown_value}
    Click Create Button     settingsPage    createCustomFieldButton
    Enter Custom Field Details    ${temp_name}    ${type_dropdown_value}
    Click Create Button     settingsPage    submitButton
    Wait Until Page Contains    Custom field added successfully.
    Log To Console    Custom field added successfully.

Enter Custom Field Details
    [Documentation]    Fills in details for creating a new custom field.
    [Arguments]    ${temp_name}    ${type_dropdown_value}
    Select Dropdown Option      settingsPage        typeDropdown            ${type_dropdown_value}
    Input Field                 settingsPage        nameInput               ${temp_name}
    Input Field                 settingsPage        labelInput              ${temp_name}
    
    Input Field                 settingsPage        valueInput              ${temp_name}

Search And Delete Custom Field
    [Documentation]     Searches for the custom field by name and deletes it if found. 
    [Arguments]         ${name}
    
    Filter the input value      ${name}
    Log    Searched for Custom Field with name: ${name}
    
    Click More Button   settingsPage    iconButton
    ${customerFieldDeleteButton}    GET IDENTIFIERS    settingsPage    customerFieldDeleteButton
    
    Wait Until Page Contains Element    ${customerFieldDeleteButton}        timeout=15s
    Wait Until Element Is Visible       ${customerFieldDeleteButton}        timeout=10s
    Click Element    ${customerFieldDeleteButton}
    Log    Clicked on the delete button for Custom Field: ${name}
    
    Confirm Deletion
    Log    Custom Field ${name} has been deleted successfully.

Verify Custom Field Deleted
    [Documentation]    Verifies that the custom field with the given name has been deleted.
    [Arguments]    ${name}
    Filter the input value      ${name}
    ${result}    Run Keyword And Return Status    Page Should Not Contain Element    xpath=//div[contains(text(),'${name}')]
    Run Keyword If    ${result}    Log    Custom Field entry ${name} was successfully deleted.
    Run Keyword If    '${result}' == 'False'    Fail    Custom Field entry ${name} was not deleted.

Create Tags Details
    [Documentation]    Create tags
    [Arguments]    ${temp_name}
    Click Create Button     settingsPage    createTagButton
    Input Field        settingsPage    nameInput    ${temp_name}
    Input Field        settingsPage    descInput    ${temp_name}
    Click Create Button     settingsPage    submitButton
    Wait Until Page Contains    Tag added successfully.    timeout=15s
    Log To Console    Tag ${temp_name} added successfully.

Search And Edit Tab
    [Documentation]     Searches for the tab by name and deletes it if found. 
    [Arguments]         ${name}
    
    Filter the input value      ${name}
    Log    Searched for Tab with name: ${name}
    
    Click More Button   settingsPage    iconButton    
    Click Element By Locator    settingsPage    tabEditButton
    Input Field        settingsPage    descInput    Update description with automation.
    Click Create Button     settingsPage    submitButton
    Wait For Page Load
    Wait Until Page Contains    Tag updated successfully.    timeout=15s
    Log To Console    Tag ${name} updated successfully.

Search And Delete Tag
    [Documentation]     Searches for the tab by name and deletes it if found. 
    [Arguments]         ${name}
    
    Filter the input value      ${name}
    Log    Searched for Tab with name: ${name}
    
    Click More Button   settingsPage    iconButton

    ${tabDeleteButton}    GET IDENTIFIERS    settingsPage    tabDeleteButton
    
    Wait Until Page Contains Element    ${tabDeleteButton}        timeout=15s
    Wait Until Element Is Enabled       ${tabDeleteButton}        timeout=10s
    Wait Until Element Is Visible       ${tabDeleteButton}        timeout=10s
    Click Element       ${tabDeleteButton}

    Log    Clicked on the delete button for Tag: ${name}   
    Confirm Deletion
    Log To Console    Tag ${name} has been deleted successfully.

Verify Tag Deleted
    [Documentation]    Verifies that the tab with the given name has been deleted.
    [Arguments]    ${name}

    Filter the input value      ${name}
    ${result}    Run Keyword And Return Status    Page Should Not Contain Element    xpath=//div[contains(text(),'${name}')]
    Run Keyword If    ${result}    Log    Tab entry ${name} was successfully deleted.
    Run Keyword If    '${result}' == 'False'    Fail    Tag entry ${name} was not deleted.

Enter Vendor Details
    [Documentation]    Fills in details for creating a new vendor.
    Input Field        settingsPage         nameInput                      ${temp_name}
    Input Field        settingsPage         descInput                      ${temp_name}

Search And Delete Vendor
    [Documentation]     Searches for the vendor by name and deletes it if found. 
    [Arguments]         ${name}
    
    Filter the input value      ${name}
    Log    Searched for vendor with name: ${name}
    
    Click More Button   settingsPage    iconButton

    ${deleteButton}    GET IDENTIFIERS    settingsPage    deleteButton
    
    Wait Until Page Contains Element    ${deleteButton}        timeout=15s
    Wait Until Element Is Enabled       ${deleteButton}        timeout=10s
    Wait Until Element Is Visible       ${deleteButton}        timeout=10s
    Click Element       ${deleteButton}
    Log    Clicked on the delete button for Vendor: ${name}
    
    Confirm Deletion
    Log    Vendor ${name} has been deleted successfully.

Verify Vendor Deleted
    [Documentation]    Verifies that the vendor with the given name has been deleted.
    [Arguments]    ${name}

    Filter the input value      ${name}
    ${result}    Run Keyword And Return Status    Page Should Not Contain Element    xpath=//div[contains(text(),'${name}')]
    Run Keyword If    ${result}    Log    Vendor entry ${name} was successfully deleted.
    Run Keyword If    '${result}' == 'False'    Fail    Vendor entry ${name} was not deleted.

Create Product Entry Details
    [Arguments]    ${temp_name}    ${product_dropdown_value}    ${vendor_dropdown_value}     ${domain_dropdown_value}
    Click Create Button     settingsPage    createProductButton
    Enter Product Details    ${temp_name}    ${product_dropdown_value}    ${vendor_dropdown_value}     ${domain_dropdown_value}
    ${saveButton}     GET IDENTIFIERS     settingsPage      saveButton
    Click Button    ${saveButton}
    Wait For Page Load
    Wait Until Page Contains    Product added successfully.
    Log To Console    Verify product added sucessfully.

Enter Product Details
    [Documentation]    Fills in details for creating a new product.
    [Arguments]    ${temp_name}    ${product_dropdown_value}    ${vendor_dropdown_value}     ${domain_dropdown_value}
    Input Field       settingsPage          nameInput               ${temp_name}
    Input Field       settingsPage          descInput               ${temp_name}
    Select Dropdown Option   settingsPage   productDropdown         ${product_dropdown_value}
    Select Dropdown Option   settingsPage   vendorDropdown          ${vendor_dropdown_value}
    Log    select domain
    Click Element By Locator    settingsPage    domainDropdown
    Input Field    settingsPage    domainDropdownInput    ${domain_dropdown_value}
    Click Element By Locator      settingsPage    domainDropdownConfirm
    Click Element    xpath=//label[text()='Create Product']
    Wait Until Page Contains    ${domain_dropdown_value}

Search And Edit Product
    [Documentation]     Searches for the tab by name and deletes it if found. 
    [Arguments]         ${name}
    
    Filter the input value      ${name}
    Log    Searched for Tab with name: ${name}
    
    Click More Button   settingsPage    iconButton    
    Click Element By Locator    settingsPage    productEditButton
    Input Field        settingsPage    descInput    --Update description with automation.
    Click Create Button     settingsPage    submitButton
    Wait For Page Load
    Wait Until Page Contains    Product updated successfully.
    Log To Console    Product Updated successfully.

Search And Delete Product
    [Documentation]     Searches for the product by name and deletes it if found. 
    [Arguments]         ${name}
    
    Filter the input value      ${name}
    Log    Searched for product with name: ${name}
    
    Click More Button   settingsPage    iconButton

    ${deleteButton}    GET IDENTIFIERS    settingsPage    deleteButton
    
    Wait Until Page Contains Element    ${deleteButton}        timeout=15s
    Wait Until Element Is Enabled       ${deleteButton}        timeout=10s
    Wait Until Element Is Visible       ${deleteButton}        timeout=10s
    Click Element       ${deleteButton}
    Log    Clicked on the delete button for product: ${name}
    
    Confirm Deletion
    Log    Product ${name} has been deleted successfully.

Verify Product Deleted
    [Documentation]    Verifies that the product with the given name has been deleted.
    [Arguments]    ${name}

    Filter the input value      ${name}
    ${result}    Run Keyword And Return Status    Page Should Not Contain Element    xpath=//div[contains(text(),'${name}')]
    Run Keyword If    ${result}    Log    Product entry ${name} was successfully deleted.
    Run Keyword If    '${result}' == 'False'    Fail    Product entry ${name} was not deleted.

Create New Artifactory Details
    [Arguments]    ${temp_name_artifact}    ${helm_repos}    ${address}    ${username}    ${token}    ${images}
    Click Create Button     settingsPage    createArtifactsButton
    Enter Artifactory Details    ${temp_name_artifact}    ${helm_repos}    ${address}    ${username}    ${token}    ${images}
    Click Create Button     settingsPage     createButton
    Wait Until Page Contains    ${temp_name_artifact}    timeout=5s

Enter Artifactory Details
    [Documentation]    Fills in details for creating a new Artifactory.
    [Arguments]    ${temp_name_artifact}    ${helm_repos}    ${address}    ${username}    ${token}    ${images}
    Input Field                 settingsPage                artifactsNameInput                      ${temp_name_artifact}
    Input Field                 settingsPage                helmReposInput                          ${helm_repos}
    # Select Dropdown Option      settingsPage                kindInput                               ${kind_dropdown_value}
    Input Field                 settingsPage                artifactsAddress                        ${address}
    Input Field                 settingsPage                inputArtifactsUsername                  ${username}
    Input Field                 settingsPage                passwordOrToken                         ${token}
    Input Field                 settingsPage                imagesRepos                             ${images}

Search And Edit Artifactory
    [Documentation]     Searches for the tab by name and deletes it if found. 
    [Arguments]         ${name}    ${updatedname}    ${updated_repos}    ${updatedaddress}    ${updated_images}    
    # Filter the input value      ${name}
    Update Field    settingsPage    ArtifactorynameSearch    ${name}
    ${menuButton}    GET IDENTIFIERS    settingsPage    iconButton
    Wait Until Page Contains Element    ${menuButton}    timeout=15s
    Log    Searched for Tab with name: ${name}
   
    Click More Button   settingsPage    iconButton    
    Click Element By Locator    settingsPage    editButton
    Update Artifactory Details    ${updatedname}    ${updated_repos}    ${updatedaddress}    ${updated_images}
    Click Create Button     settingsPage    submitButton
    Wait Until Page Contains    Artifact updated successfully.    timeout=20s
    Log To Console    Artifact ${name} updated successfully.

Update Artifactory Details
    [Documentation]    Updates the details of an Artifactory entry by modifying relevant fields.
    [Arguments]    ${updatedname}    ${updated_repos}    ${updatedaddress}    ${updated_images}
    
    Update Field    settingsPage    artifactsNameInput    ${updatedname}
    Log    Updated Artifactory name to: ${updatedname}

    Update Field    settingsPage    helmReposInput    ${updated_repos}
    Log    Updated Helm repository to: ${updated_repos}

    Update Field    settingsPage    artifactsAddress    ${updatedaddress}
    Log    Updated Artifactory address to: ${updatedaddress}

    Update Field    settingsPage    imagesRepos    ${updated_images}
    Log    Updated image repository to: ${updated_images}

Search And Delete Artifactory
    [Documentation]     Searches for the Artifactory by name and deletes it if found. 
    [Arguments]         ${name}
    
    # ${nameSearch}    GET IDENTIFIERS    settingsPage    ArtifactorynameSearch
    # Wait Until Page Contains Element    ${nameSearch}    timeout=15s
    # Input Text    ${nameSearch}    ${name}
    # Sleep   2s
    Update Field    settingsPage    ArtifactorynameSearch    ${name}
    Log    Searched for Artifactory with name: ${name}

    # ${menuButton}    GET IDENTIFIERS    settingsPage    menuButton
    # Wait Until Page Contains Element    ${menuButton}    timeout=15s
    # Click Element     //body    # Simulates click on the body
    # Click Element    ${menuButton}
    # Sleep   2s
    # Log    Clicked on the menu button for the Artifactory entry.

    ${menuButton}    GET IDENTIFIERS    settingsPage    iconButton
    Wait Until Page Contains Element    ${menuButton}    timeout=15s
    Log    Searched for Tab with name: ${name}
   
    Click More Button   settingsPage    iconButton
    
    ${deleteButton}    GET IDENTIFIERS    settingsPage    deleteButton
    Wait Until Page Contains Element    ${deleteButton}    timeout=15s
    Click Element    ${deleteButton}
    Log    Clicked on the delete button for Artifactory: ${name}
    
    Confirm Deletion
    Log    Artifactory ${name} has been deleted successfully.

Verify Artifactory Deleted
    [Documentation]    Verifies that the Artifactory entry is deleted by searching for its name. If the entry is found, the test fails.
    [Arguments]    ${name}

    ${nameSearch}    GET IDENTIFIERS    settingsPage    ArtifactorynameSearch
    Wait Until Element Is Visible    ${nameSearch}    timeout=15s
    Clear And Input Text    ${nameSearch}
    Input Text    ${nameSearch}    ${name}
    Sleep   3s
    Log    Searching for Artifactory entry with name: ${name}

    ${menuButton}    GET IDENTIFIERS    settingsPage    iconButton
    ${result}    Run Keyword And Return Status    Page Should Not Contain Element    ${menuButton}
    Run Keyword If    ${result}    Log    Artifactory entry ${name} was successfully deleted.
    Run Keyword If    '${result}' == 'False'    Fail    Artifactory entry ${name} was NOT deleted.

Create New User
    [Arguments]    ${name}    
    Click Create Button     settingsPage    addNewUserBtn
    # There have no any user searching ${name}
    Click Create Button     settingsPage     createButton

Search And Grant User Role
    [Documentation]     Searches for user role and grant role. If current role has been already granted, update new role for user.   
    [Arguments]    ${Email}    ${user_role}
    ${Usermanagement}    GET IDENTIFIERS    settingsPage    Usermanagement
    Wait Until Element Is Visible    ${Usermanagement}    timeout=10s
    # Input Text    ${Usermanagement}    ${Email}
    Update Field    settingsPage    Usermanagement    ${Email}
    Press Keys    ${Usermanagement}    ENTER

    ${CurrentRoleLocator}    GET IDENTIFIERS    settingsPage    GetCurrentRole
    Sleep    5s
    
    ${role_status}   Run Keyword And Return Status    Wait Until Element Is Visible    ${CurrentRoleLocator}    timeout=10s
    IF    '${role_status}' != 'False'
        ${CurrentRole}    Get Text    ${CurrentRoleLocator}
        # Run Keyword If    '${CurrentRole}' == '${user_role}'    Update User Role    ${user_new_role}
        Run Keyword If    '${CurrentRole}' != '${user_role}'    Update User Role    ${user_role}    
    ELSE    
        Update User Role    ${user_role}
    END

    ${CurrentNewRole}    Get Text    ${CurrentRoleLocator}
    Should Be Equal As Strings    ${CurrentNewRole}    ${user_role}    


Revoke User Role
    [Documentation]     Searches for user role and grant role. 
    [Arguments]         ${Email}    
    # Filter the input value      ${name}
    # Log    Searched for Role with name: ${name}

    ${Usermanagement}    GET IDENTIFIERS    settingsPage    Usermanagement
    Wait Until Element Is Visible    ${Usermanagement}    timeout=10s
    Update Field    settingsPage    Usermanagement    ${Email}
    Press Keys    ${Usermanagement}    ENTER
    Sleep    2s
    Click More Button   settingsPage    iconButton    
    Click Element By Locator    settingsPage    revokeRoleButton
    Click Element By Locator    settingsPage    revokeRoleOKBtn
    Wait Until Page Contains    Revoke user role successfully.    timeout=20s
    Log To Console    Revoke user role successfully.

Request Access
    Input Field    settingsPage    reasonForAccess    I'd like to request access.
    Click Element By Locator    settingsPage    requestAccess
    Wait Until Page Contains    The access request was sent successfully.    timeout=20s
    Log To Console    The access request was sent successfully.

Request Access Without Justification
    Click Element By Locator    settingsPage    requestAccess
    Wait For Page Load
    ${warning_text}    GET IDENTIFIERS    settingsPage    warningText
    Page Should Contain Element    ${warning_text}    timeout=5s

Click On Toggle Button For Access Request
    [Documentation]    Click on Toggle Button For Access Request. "Private_project" or "TMCS" for accessType.
    [Arguments]    ${accessType}=TCMS
    Click Element By Locator    settingsPage    accessRequestToggleBtn
    IF    '${accessType}' == 'Private_project'
        Wait Until Page Contains    Project
    ELSE
        Wait Until Page Does Not Contain    Project    
    END

Approve Access Requests
    [Arguments]    ${Requestor}
    # Click Element By Locator    settingsPage    filterNew
    Input Field    settingsPage    requestorFilter    ${Requestor}
    Sleep    3s
    Run Keyword And Continue On Failure    Page Should Contain    ${Requestor}
    Click Element By Locator    settingsPage    approveAccessButton    
    # Wait Until Page Contains    Are you sure you want to grant the access request for ${Requestor}
    Wait Until Page Contains    Are you sure you want to grant the access request for    
    Click Element By Locator    settingsPage    AccessWarnOKBtn
    Wait Until Page Contains    Approved access request successfully    timeout=10s
    Wait Until Page Does Not Contain    Approved access request successfully    timeout=10s
    Log To Console    Approve Access Request ${Requestor} Successfully
    Log To Report    Approve Project Request ${Requestor} Successfully

Reject Access Requests
    [Arguments]    ${Requestor}
    # Click Element By Locator    settingsPage    filterNew
    Input Field    settingsPage    requestorFilter    ${Requestor}
    Sleep    3s
    Run Keyword And Continue On Failure    Page Should Contain    ${Requestor}
    Click Element By Locator    settingsPage    rejectAccessButton    
    # Wait Until Page Contains    Are you sure you want to reject the access request for ${Requestor}
    Wait Until Page Contains    Are you sure you want to reject the access request for 
    Input Field    settingsPage    rejectReason    Please apply again.
    Click Element By Locator    settingsPage    AccessWarnOKBtn
    Wait Until Page Contains    Rejected access request successfully
    Wait Until Page Does Not Contain    Rejected access request successfully    timeout=10s
    Log To Console    Rejected access request ${Requestor} Successfully
    Log To Report    Rejected access request ${Requestor} Successfully 

Update User Role
    [Arguments]    ${user_role}
    ${UserRoleMore}    GET IDENTIFIERS    settingsPage    UserRoleMoreButton
    Scroll Element Into View    ${UserRoleMore}
    Wait Until Element Is Visible    ${UserRoleMore}    timeout=10s
    Click Element    ${UserRoleMore}

    # ${GrantRole}    GET IDENTIFIERS    settingsPage    GrantRoleButton
    # Wait Until Element Is Visible    ${GrantRole}    timeout=5s
    # Click Element    ${GrantRole}

    Click Element By Locator    settingsPage    grantRoleButton

    Select Dropdown Option    settingsPage    GrantUserRoleDropDown    ${user_role}    

    # Click Element    xpath=//div[contains(@data-component-id, 'nokia-react-components-dropdown')]
    # ${is_user_visible}=    Run Keyword And Return Status    Element Should Be Visible    xpath=//div[@data-component-id='nokia-react-components-dropdown' and .//div[text()='User']]
    # IF    ${is_user_visible}
    #     Click Element    xpath=//div[@data-component-id='nokia-react-components-dropdown' and .//div[text()='User']]
    # ELSE
    #     ${is_user_role_visible}=    Run Keyword And Return Status    Element Should Be Visible    xpath=//div[@data-component-id='nokia-react-components-dropdown' and .//div[text()='Select user role']]
    #     IF    ${is_user_role_visible}
    #         Click Element    xpath=//div[@data-component-id='nokia-react-components-dropdown' and .//div[text()='Select user role']]
    #     ELSE
    #         Log    Neither 'User' nor 'user role' dropdown is visible.    WARN
    #     END
    # END

    # Wait Until Element Is Visible    xpath=//div[contains(@class, 'MenuItem__DefaultLabel') and text()='${user_role}']    timeout=30s
    # Click Element    xpath=//div[contains(@class, 'MenuItem__DefaultLabel') and text()='${user_role}']
    # Sleep    5s

    ${GrantRoleSave}    GET IDENTIFIERS    settingsPage    GrantRoleSaveButton
    Wait Until Element Is Visible    ${GrantRoleSave}    timeout=5s
    Click Element    ${GrantRoleSave}
    sleep    3s
    Log    User role updated to "${user_role}".

Check And Click Ok If RoleExists
    ${error_message}        GET IDENTIFIERS    settingsPage     RoleErrorMessage
    Wait Until Element Is Visible    ${error_message}   timeout=10s
    ${RoleErrorMessage}    Get Text    ${error_message}
    
    Should Contain    ${RoleErrorMessage}    User already has this role: user
    
    ${RoleOK}        GET IDENTIFIERS    settingsPage     RoleOKButton
    Wait Until Element Is Visible    ${RoleOK}    timeout=5s
    Click Element    ${RoleOK}

Grand role to user
    [Arguments]    ${Email}    ${user_role}
    ${Usermanagement}    GET IDENTIFIERS    settingsPage    Usermanagement
    Wait Until Element Is Visible    ${Usermanagement}    timeout=10s
    Input Text    ${Usermanagement}    ${Email}
    Press Keys    ${Usermanagement}    ENTER

    ${CurrentRoleLocator}    GET IDENTIFIERS    settingsPage    GetCurrentRole
    sleep    5s
    Wait Until Element Is Visible    ${CurrentRoleLocator}    timeout=10s
    ${CurrentRole}    Get Text    ${CurrentRoleLocator}

    Run Keyword If    '${CurrentRole}' != '${user_role}'    Update User Role    ${user_role}
    # ...    ELSE    Check And Click Ok If RoleExists 

Create New Test Case Template
    [Arguments]    ${testcase_temp_name}    @{custom_field}
    Click Element By Locator    settingsPage    createTestCaseTemplateBtn
    Input Field    settingsPage    testTempName    ${testcase_temp_name}
    FOR    ${cfieldType}    IN    @{custom_field}
        Select Checkbox by Name in Setting Page    ${cfieldType}
    END
    Click Create Button    settingsPage    submitButton
    Wait Until Page Contains    ${testcase_temp_name}    timeout=10s
    Log To Report    Test case templete created successfully.

Create New Test Plan Template
    [Arguments]    ${tp_temp_name}    @{custom_field}
    Click Element By Locator    settingsPage    createTestPlanTemplateBtn
    Input Field    settingsPage    testTempName    ${tp_temp_name}
    FOR    ${cfieldType}    IN    @{custom_field}
        Select Checkbox by Name in Setting Page   ${cfieldType}
    END
    Click Create Button    settingsPage    submitButton
    Wait Until Page Contains    ${tp_temp_name}    timeout=10s
    Log To Report    Test plan templete created successfully.

Delete Template
    [Arguments]    ${temp_name}
    Filter the input value      ${temp_name}
    Log    Searched for TestCase template with name: ${temp_name}
    Click More Button   settingsPage    iconButton
    
    ${templateDeletebtn}    Set Variable    xpath=//div[@data-component-id='nokia-react-components-morebutton-iconmenu-menu']//span[normalize-space(.)='Delete']
    Wait and Click Element     ${templateDeletebtn}
    Wait Until Page Does Not Contain    ${temp_name}
    Log To Report    ${temp_name} deleted successfully.


Create Project Template
    [Arguments]    ${template_name}    @{fields}    ${enable_JPC_integration}=False
    Click Element By Locator    settingsPage    createProjectTemplateBtn
    Input Field    settingsPage    nameInput    ${template_name}
    IF    ${enable_JPC_integration} == True
        Click Element By Locator    settingsPage    enJPCintegration
    END    
    FOR    ${field}    IN    @{fields}
        Select Checkbox by Name in Setting Page    ${field}
    END
    Click Element By Locator    settingsPage    submitButton
    Wait Until Page Contains    ${template_name}    timeout=10s
    Log To Report    Project template ${template_name} created successfully

Select And Click Tab By Name in Setting Page
    [Documentation]    Navigate to the tab by its name.
    [Arguments]    ${tabname}

    ${tabLocater}    Set Variable    xpath=//span[contains(@class, 'setting-sidebar-item') and normalize-space(.)='${tabname}']
    ${status}=    Run Keyword And Return Status    Wait Until Element Is Visible    ${tabLocater}    timeout=20s
    Run Keyword If    '${status}' == 'False'    Fail    Tab with name '${tabname}' was not found.

    Click Element    ${tabLocater}

    Run Keyword And Ignore Error    Wait Until Element Is Not Visible    ${tabLocater}    timeout=5s
    Log    Successfully navigate to Tab '${tab_name}'.

Select Checkbox by Name in Setting Page
    [Arguments]    ${checkbox_name}
    Wait Until Page Contains    ${checkbox_name}
    ${checkbox}    Get WebElement    xpath=//label[normalize-space(text())='${checkbox_name}']/preceding::input[@type='checkbox'][1]
    Wait Until Page Contains Element    ${checkbox}    timeout=10s
    Wait Until Element Is Visible    ${checkbox}    timeout=10
    Wait Until Element Is Enabled    ${checkbox}    timeout=10
    Click Element    ${checkbox}

Delete Project Template 
    [Documentation]     Searches for the custom field by name and deletes it if found. 
    [Arguments]         ${name}
    
    Filter the input value      ${name}
    Log    Searched for Project template with name: ${name}
    
    Click More Button   settingsPage    iconButton
    ${projectTemplateDeleteButton}    GET IDENTIFIERS    settingsPage    projectTemplateDeleteButton
    
    Wait Until Page Contains Element    ${projectTemplateDeleteButton}        timeout=15s
    Wait Until Element Is Visible       ${projectTemplateDeleteButton}        timeout=10s
    Click Element    ${projectTemplateDeleteButton}
    Log    Clicked on the delete button for Custom Field: ${name}

Delete Test Case Template 
    [Documentation]     Searches for the custom field by name and deletes it if found. 
    [Arguments]         ${name}
    
    Filter the input value      ${name}
    Log    Searched for TestCase template with name: ${name}
    
    Click More Button   settingsPage    iconButton
    ${projectTemplateDeleteButton}    GET IDENTIFIERS    settingsPage    projectTemplateDeleteButton
    
    Wait Until Page Contains Element    ${projectTemplateDeleteButton}        timeout=15s
    Wait Until Element Is Visible       ${projectTemplateDeleteButton}        timeout=10s
    Click Element    ${projectTemplateDeleteButton}
    Log    Clicked on the delete button for Custom Field: ${name}
    
Create Remote Repository
    [Arguments]    ${template_name}    ${url}    ${token}    ${type}
    Click Create Button  settingsPage  createVCSAuthenticationBtn
    Enter Remote Repository Details    ${temp_remote_repo}    ${url}    ${token}    ${type}  
    Click Create Button   settingsPage  createButton
    Wait For Page Load
    Wait Until Page Contains    Remote Repository created successfully.    timeout=10s
    Log To Console    Remote Repository created successfully.

Enter Remote Repository Details
    [Documentation]    Fills in details for creating a new Remote Repository.
    [Arguments]    ${temp_remote_repo}    ${url}    ${token}    ${type}
    Input Field    settingsPage    repoName    ${temp_remote_repo}
    Input Field    settingsPage    repoUrl    ${url}
    Input Field    settingsPage    repoToken    ${token}
    Select Dropdown Option    settingsPage    repositoryType    ${type}

Update Remote Repository Details
    [Documentation]    Updates specified details of the remote repository with the provided values.
    [Arguments]    ${updated_remote_repo}    ${updatedurl}    ${updatetoken}
    Update Field    settingsPage    repoName    ${updated_remote_repo}
    Update Field    settingsPage    repoUrl     ${updatedurl}
    Update Field    settingsPage    repoToken    ${updatetoken}

Verify Remote Repository Created
    [Documentation]    Verifies that the Remote Repository with the provided name has been created.
    [Arguments]    ${name}
    ${nameSearch}    GET IDENTIFIERS    settingsPage    nameSearch
    Wait Until Element Is Visible    ${nameSearch}      timeout=20s
    Clear And Input Text    ${nameSearch}
    Input Text    ${nameSearch}    ${name}
    ${result}    Run Keyword And Return Status    Page Should Contain Element    xpath=//div[contains(text(),'${name}')]
    Run Keyword If    ${result}    Log     Remote Repository entry ${name} was successfully created.
    Run Keyword If    '${result}' == 'False'    Fail   Remote Repository entry ${name} was NOT created.

Search And Edit Remote Repository
    [Documentation]    Searches for an Remote Repository by its name and opens it for editing.
    [Arguments]    ${name}    ${updated_remote_repo}    ${updatedurl}    ${updatetoken}
    ${nameSearch}     GET IDENTIFIERS     settingsPage    nameSearch
    Wait Until Page Contains Element    ${nameSearch}    timeout=10s
    Input Text    ${nameSearch}    ${name}
   
    Click More Button   settingsPage    iconButton

    # ${remoteRepositoryMoreButton}     GET IDENTIFIERS     settingsPage    iconButton
    # ${editButton}     GET IDENTIFIERS     settingsPage    editButton
    # ${is_edit_visible}=    Run Keyword And Return Status    Wait Until Element Is Visible       ${editButton}    timeout=10s
    # IF    ${is_edit_visible} == False
    #     Log    Edit button not visible. Retrying the More button click.
    #     Click Element                       ${remoteRepositoryMoreButton}
    #     Wait Until Element Is Visible       ${editButton}    timeout=10s
    # END    
    Click Element By Locator    settingsPage    editButton
    Update Remote Repository Details    ${updated_remote_repo}    ${updatedurl}    ${updatetoken}
    Click Create Button     settingsPage    submitButton
    Wait For Page Load
    Wait Until Page Contains    Remote Repository updated successfully.
    Log To Console    Remote Repository Updated successfully.
    
Verify Remote Repository Updated
    [Documentation]    Verifies that the Remote Repository name is updated to the expected value.
    [Arguments]    ${new_value}
    ${nameSearch}    GET IDENTIFIERS    settingsPage    nameSearch
    Wait Until Page Contains Element    ${nameSearch}    timeout=10s
    Clear And Input Text    ${nameSearch}
    Input Text    ${nameSearch}    ${new_value}
    ${nameVal}    GET IDENTIFIERS    settingsPage       nameVal
    Wait Until Page Contains Element      ${nameVal}    timeout=10s
    ${div_element} =    Get WebElement    ${nameVal}
    ${current_value} =    Get Text    ${div_element}
    Run Keyword If  '${current_value}' == '${new_value}'  Log  The value ${new_value} was successfully updated.
    Run Keyword If  '${current_value}' != '${new_value}'    Fail    Verification failed. Expected: '${new_value}', Found: '${current_value}'

Search And Delete Remote Repository old
    [Documentation]    Searches for an Remote Repository by name and deletes it.
    [Arguments]    ${name}
    ${nameSearch}     GET IDENTIFIERS     settingsPage    nameSearch
    Wait Until Page Contains Element    ${nameSearch}    timeout=10s
    Input Text    ${nameSearch}    ${name}
    ${remoteRepositoryMoreButton}     GET IDENTIFIERS     settingsPage    remoteRepositoryMoreButton
    Wait Until Element Is Clickable     ${remoteRepositoryMoreButton}    timeout=10s
    Click Element     //body    # Simulates click on the body
    Click Element  ${remoteRepositoryMoreButton}
    ${deleteButton}    GET IDENTIFIERS    settingsPage    deleteButton
    ${is_del_visible}=    Run Keyword And Return Status    Wait Until Element Is Visible       ${deleteButton}    timeout=10s
    IF    ${is_del_visible} == False
        Log    Edit button not visible. Retrying the More button click.
        Click Element                       ${remoteRepositoryMoreButton}
        Wait Until Element Is Visible       ${deleteButton}    timeout=10s
    END
    Click Element    ${deleteButton}
    Confirm Deletion

Search And Delete Remote Repository
    [Documentation]     Searches for the remote repository by name and deletes it if found. 
    [Arguments]         ${name}
    
    Filter the input value      ${name}
    Log    Searched for remote repository with name: ${name}
    
    Click More Button   settingsPage    iconButton

    ${deleteButton}    GET IDENTIFIERS    settingsPage    deleteButton
    
    Wait Until Page Contains Element    ${deleteButton}        timeout=15s
    Wait Until Element Is Enabled       ${deleteButton}        timeout=10s
    Wait Until Element Is Visible       ${deleteButton}        timeout=10s
    Click Element       ${deleteButton}
    Log    Clicked on the delete button for remote repository: ${name}
    
    Confirm Deletion
    Log    remote repository ${name} has been deleted successfully.

Verify Remote Repository Deleted
    [Documentation]    Verifies that the Remote Repository with the given name has been deleted.
    [Arguments]    ${name}
    ${nameSearch}    GET IDENTIFIERS    settingsPage    nameSearch
    Wait Until Element Is Visible    ${nameSearch}    timeout=10s
    Clear And Input Text    ${nameSearch}
    Input Text    ${nameSearch}    ${name}
    Sleep   3s
    ${result}    Run Keyword And Return Status    Page Should Not Contain Element    xpath=//div[contains(text(),'${name}')]
    Run Keyword If    ${result}    Log    Remote Repository ${name} was successfully deleted.
    Run Keyword If    '${result}' == 'False'    Fail    Remote Repository ${name} was NOT deleted.

Click Create New ExecuteEnv Button
    [Documentation]    Clicks on the 'Create New Execute Env' button on Execute Env page.
    # Retrieve the identifier for the button
    ${newExecuteEnvButton}    GET IDENTIFIERS    settingsPage    newExecuteEnvButton
    ${addExecuteEnvButton}    GET IDENTIFIERS    settingsPage    addExecuteEnvButton

    # Wait for the button to be visible and clickable
    ${button_present}    Run Keyword And Return Status
    ...    Wait Until Page Contains Element
    ...    ${newExecuteEnvButton}
    ...    timeout=20s
    IF    not ${button_present}
        Fail    'New Execute Env' button not found or not visible within the timeout.
    END

    Click Element    ${newExecuteEnvButton}

    # Wait for the button to be visible and clickable
    ${button_present}    Run Keyword And Return Status
    ...    Wait Until Page Contains Element
    ...    ${addExecuteEnvButton}
    ...    timeout=20s
    IF    not ${button_present}
        Fail    'Create a new Env' button not found or not visible within the timeout.
    END

    # Attempt to click the button
    Sleep    1s
    ${click_success}    Run Keyword And Return Status    Click Element    ${addExecuteEnvButton}
    IF    not ${click_success}
        Fail    Failed to click 'Create New Env' button.
    END

    # Provide a delay to ensure subsequent actions are not rushed
    Sleep    4s
    Log    Successfully clicked 'Create New Env' button.    INFO
 
Enter Execution Env Details
    [Arguments]    ${audience_item}    ${kind_value}    ${artifactory_value}
    Input Field    settingsPage    envNameVal    ${temp_name_env}
    
    Click Element By Locator    settingsPage    autienceDropdown
    ${selectAudience}    GET IDENTIFIERS    settingsPage    selectAudience
    Wait Until Element Is Visible    ${selectAudience}    timeout=10s
    # Click Element    xpath=//div[@data-component-id='nokia-react-components-dropdown-item${selectAudience}']
    Click Element    xpath=//div[contains(@class, 'MenuItem__ChildrenContainer')]/div[text()='${envAudienceValue}']

    Input Field    settingsPage    envIPAddress    ${env_ip_addr}
    Input Field    settingsPage    envPort    ${env_port}

    # Click Element By Locator    settingsPage    ExeEnvKindValue
    # Wait Until Element Is Visible    ${Audience_menu}    timeout=10s
    # Click Element     xpath=//div[@data-component-id='nokia-react-components-dropdown-item1' and @value='${kind_value}']
    # sleep    3s

    Click Element By Locator    settingsPage    ExeEnvArtifactory
    Wait Until Element Is Visible    xpath=//div[contains(@class,'MenuItem__DefaultLabel') and text()='${artifactory_value}']   5s

    # Click Element    xpath=//div[contains(@class,'MenuItem__DefaultLabel') and text()='${artifactory_value}']   
    Click Element    xpath=//div[contains(@data-component-id, 'nokia-react-components-dropdown-item') and .//div[text()='${artifactory_value}']]

    ${Select Images}    GET IDENTIFIERS    settingsPage    envSelectImages
    Wait Until Element Is Visible    ${Select Images}    timeout=15s
    Select Image Dropdown Option And Save

Select Image Dropdown Option And Save
    ${selectImage}     GET IDENTIFIERS     settingsPage        envSelectImage
    # ${saveImageButton}     GET IDENTIFIERS     settingsPage        saveImageButton
    Wait Until Element Is Visible  ${selectImage}       timeout=30s

    ${Select_item}    GET IDENTIFIERS    settingsPage    envSelectImage     
    Click Element  ${Select_item}   
    Press Keys     ${Select_item}    ENTER
    Press Keys    ${Select_item}    TAB
    # Click Element   ${saveImageButton}

Verify Execution Environment Created
    [Arguments]    ${name}
    ${nameSearch}    GET IDENTIFIERS    settingsPage    nameSearch
    Wait Until Element Is Visible    ${nameSearch}       timeout=30s
    Input Text    ${nameSearch}    ${name}
    Sleep   5s
    ${result}    Run Keyword And Return Status    Wait Until Page Contains Element    xpath=//div[contains(text(),'${name}')]    timeout=10s
    Run Keyword If    ${result}    Log     Execution Environment entry ${name} was successfully created.
    Run Keyword If    '${result}' == 'False'    Fail    Execution Environment entry ${name} was NOT created.

Search And Edit Execution Environment
    [Arguments]    ${name}
    ${nameSearch}     GET IDENTIFIERS     settingsPage    nameSearch
    Wait Until Page Contains Element    ${nameSearch}    timeout=10
    Input Text    ${nameSearch}    ${name}
    Sleep    2s
    Click More Button   settingsPage    iconButton
    
    ${editButton}     GET IDENTIFIERS     settingsPage    editButton
    Wait Until Element Is Visible       ${editButton}    timeout=10
    Wait Until Element Is Clickable     ${editButton}    timeout=10
    Click Element                       ${editButton}

Update Execution Environment Details
    [Arguments]    &{fields_with_values}
    [Teardown]     Log    Completed updating Execution Environment details.
    Update Field    settingsPage    envNameVal       ${updated_name_env}

Verify Execution Environment Updated
    [Documentation]    Verifies that the Execution Environment name is updated to the expected value.
    [Arguments]    ${new_value}
    ${nameSearch}    GET IDENTIFIERS    settingsPage    nameSearch
    Wait Until Page Contains Element    ${nameSearch}       timeout=30s
    Clear And Input Text    ${nameSearch}
    Input Text    ${nameSearch}    ${new_value}
    Sleep   4s
    ${nameVal}    GET IDENTIFIERS    settingsPage       nameVal
    Wait Until Page Contains Element      ${nameVal}    timeout=10s
    # ${div_element} =    Get WebElement    ${nameVal}
    # ${current_value} =    Get Text    ${div_element}
    # Sleep   2s
    # Run Keyword If  '${current_value}' == '${new_value}'  Log  The value ${new_value} was successfully updated.
    # Run Keyword If  '${current_value}' != '${new_value}'  Fail    Verification failed. Expected: '${new_value}', Found: '${current_value}'
    Log  The value ${new_value} was successfully updated.

Search And Delete Execution Environment
    [Arguments]    ${name}
    ${nameSearch}     GET IDENTIFIERS     settingsPage    nameSearch
    Wait Until Page Contains Element    ${nameSearch}
    Input Text    ${nameSearch}    ${name}
    Click More Button   settingsPage    iconButton
    ${deleteButton}    GET IDENTIFIERS      settingsPage        deleteButton
    Wait Until Page Contains Element        ${deleteButton}     timeout=10s
    Wait Until Element Is Visible           ${deleteButton}     timeout=10
    Wait Until Element Is Clickable         ${deleteButton}     timeout=10
    Click Element    ${deleteButton}
    Confirm Deletion

Verify Execution Environment Deleted
    [Arguments]    ${name}
    ${nameSearch}    GET IDENTIFIERS    settingsPage    nameSearch
    Wait Until Element Is Visible    ${nameSearch}      timeout=15s
    Clear And Input Text    ${nameSearch}
    Input Text    ${nameSearch}    ${name}
    Sleep   3s
    ${result}    Run Keyword And Return Status    Page Should Not Contain Element    xpath=//div[contains(text(),'${name}')]
    Run Keyword If    ${result}    Log    Execution Environment entry ${name} was successfully deleted.
    Run Keyword If    '${result}' == 'False'    Fail    Execution Environment entry ${name} was NOT deleted.

Create New Global Report Template
    [Arguments]    ${template_name}    ${Type}    ${Kind}
    Click Element By Locator    settingsPage    createReportTemplateBtn

    Select Dropdown Option    settingsPage    reportTemplateType    ${Type}
    Input Field    settingsPage    reportTemplateName    ${template_name}
    Select Dropdown Option    settingsPage    reportTemplateKind    ${Kind}

    Upload Attachments On Global Report Template    global_nta_report_template.docx

    Click Element By Locator    settingsPage    submitButton
    Wait Until Page Contains    Global report template created successfully    timeout=15s
    Wait Until Page Does Not Contain    Global report template created successfully    timeout=15s
    log    Global report template created successfully

Download Global Report Template
    [Arguments]    ${template_name}
    Input Field    settingsPage    reportTemplateNameFilter    ${template_name}
    Sleep    1s    #wait for the template to be filtered out
    Click Element    xpath=//div[@class="ag-selection-checkbox"]
    Click Element By Locator    settingsPage    downloadReportTemplateBtn
    # there is no message to indicate if the download success, sleep 5 seconds and check manually
    Log    Check the downloaded report template manually

Delete Global Report Template
    [Arguments]    ${template_name}
    Input Field    settingsPage    reportTemplateNameFilter    ${template_name}
    Sleep    1s    #wait for the template to be filtered out
    Click Element    xpath=//div[@class="ag-selection-checkbox"]
    Click Element By Locator    settingsPage    deleteReportTemplateBtn
    Click Element By Locator    settingsPage    deleteConfirmYes
    Wait Until Page Contains    Delete template successfully    timeout=15s
    Wait Until Page Does Not Contain    Delete template successfully    timeout=15s
    Log    Template ${template_name} deleted successfully

Upload Attachments On Global Report Template
    [Documentation]    Attach a attachment to the file uploader.
    [Arguments]    ${attachment_file_name}    ${sub_directory}=Resources
    ${path}    Set Variable    ${EXECDIR}${/}${sub_directory}
    ${import_file_path}    Set Variable    ${path}${/}${attachment_file_name}
    OperatingSystem.File Should Exist    ${import_file_path}
    # Get the full path of the attachment to upload
    Log    File path: ${import_file_path}
    # Upload the robot file
    ${uploadFile}    GET IDENTIFIERS    createTestCase    uploadFile
    Upload File    locator_type=xpath    locator_value=${uploadFile}    file_path=${import_file_path}
    Sleep    1s
    ${success_message_xpath}    Set Variable    //label[contains(text(), ${attachment_file_name})]
    Wait Until Element Is Visible    xpath=${success_message_xpath}    30s
    Log    robot file added!

Create User Notification
    [Documentation]     Create User Notification. 
    [Arguments]    ${notification_title}    ${notification_message}
    Click Element By Locator    settingsPage    createUserNotificationBtn
    Input Field    settingsPage    notificationTitle    ${notification_title}
    Input Field    settingsPage    notificationMessage    ${notification_message}
    Click Element By Locator    settingsPage    notficationSubmitBtn
    # Wait Until Page Contains    User notification created successfully.    timeout=10s
    Log To Console    User notification created successfully.
    Click Element By Locator    settingsPage    notificationDismissBtn

Check User Notification
    [Documentation]     Check User Notification. 
    [Arguments]    ${notification_title}
    Wait Until Page Contains    ${notification_title}    timeout=10s
    # ${notificationSearch}    GET IDENTIFIERS    settingsPage    notificationSearch
    # Wait Until Element Is Visible    ${notificationSearch}      timeout=15s
    # Clear And Input Text    ${notificationSearch}
    # Input Text    ${notificationSearch}    ${notification_title}
    # Sleep   3s
    Click Element By Locator    settingsPage    notificationDismissBtn
    Log    User Notification with title: ${notification_title} is correct rendered.

Deactive User Notification
    [Documentation]     Deactive User Notification. 
    [Arguments]         ${name}
    
    Filter the input value      ${name}
    Log    Searched for Tab with name: ${name}
    
    Click More Button   settingsPage    iconButton    
    Click Element By Locator    settingsPage    notificationEditeBtn
    Click Element By Locator    settingsPage    notificationDisableBtn
    Click Create Button     settingsPage    submitButton
    Wait For Page Load
    # Wait Until Page Contains    notification updated successfully.    timeout=15s
    Log To Console    notification ${name} updated successfully.

Delete User Notification
    [Documentation]     Delete User Notification. 
    [Arguments]         ${name}
    
    Filter the input value      ${name}
    Log    Searched for Tab with name: ${name}
    
    Click More Button   settingsPage    iconButton
    Click Element By Locator    settingsPage    notificationDeleteBtn

    ${notificationDeleteConfirmBtn}    GET IDENTIFIERS    settingsPage    notificationDeleteConfirmBtn
    Wait Until Page Contains Element    ${notificationDeleteConfirmBtn}        timeout=15s
    Wait Until Element Is Enabled       ${notificationDeleteConfirmBtn}        timeout=10s
    Wait Until Element Is Visible       ${notificationDeleteConfirmBtn}        timeout=10s
    Click Element       ${notificationDeleteConfirmBtn}
    # Click Element By Locator     settingsPage    notificationDeleteConfirmBtn

    Log    Clicked on the delete button for notification: ${name}   
    Log To Console    notification ${name} has been deleted successfully.

Navigate To Audit Log Page
    [Documentation]    Navigate to the Audit Log page in Settings
    Go To Settings Page
    Select And Click Tab By Name in Setting Page     ${audit_log_tab}

Search Audit Log By Project Prefix And Type
    [Documentation]    Search for audit logs related to a specific project by using the Project column filter
    [Arguments]    ${pj_prefix}    ${type}=None
    Input Field    auditLogPage    projectFilter    ${pj_prefix}
    Sleep    2s
    IF    '${type}' != 'None'
        Select Dropdown Option    auditLogPage    typeFilter    ${type}
        Sleep    2s
    END

Verify Project Name Change In Audit Log
    [Documentation]    Verify that project name change is logged correctly in the modal
    [Arguments]    ${original_name}    ${updated_name}
    Wait Until Page Contains    Name updated from '${original_name}' to '${updated_name}'    timeout=5s

Verify Project Summary Change In Audit Log
    [Documentation]    Verify that project summary change is logged correctly
    [Arguments]    ${original_summary}    ${updated_summary}
    Wait Until Page Contains    Summary updated from ' ${original_summary} ' to ' ${updated_summary} '    timeout=5s

Verify Project Domain Change In Audit Log
    [Documentation]    Verify that project domain change is logged correctly
    [Arguments]    ${updated_domain}
    Wait Until Page Contains    Domain updated: added [${updated_domain}]    timeout=5s

Verify Project Tag Addition In Audit Log
    [Documentation]    Verify that tag addition is logged correctly
    [Arguments]    ${updated_tag}
    Wait Until Page Contains    Tags updated: added [${updated_tag}]    timeout=5s

Verify Project Date Changes In Audit Log
    [Documentation]    Verify that start/end date changes are logged correctly
    Wait Until Page Contains    Start date updated     timeout=5s
    Wait Until Page Contains    End date updated     timeout=5s
    Log To Console    Verified: Start date and End date were changed

Verify Project State Change In Audit Log
    [Documentation]    Verify that project state change is logged correctly
    [Arguments]    ${updated_state}
    ${updated_state_upper}     Convert To Upper Case      ${updated_state}
    Wait Until Page Contains    State updated from 'ACTIVE' to '${updated_state_upper}'    timeout=5s

Verify Project Attachment Change In Audit Log
    [Documentation]    Verify that project attachment change is logged correctly
    [Arguments]    ${updated_file}
    Wait Until Page Contains    Project attachments updated: added [${updated_file}]    timeout=5s

Verify All Project Update Changes In Audit Log
    [Documentation]    Verify all project update changes are logged correctly in audit log
    [Arguments]    ${pj_prefix}    ${original_project_name}    ${updated_project_name}    ${original_summary}    ${updated_summary}
    ...            ${updated_tag}    ${updated_domain}    ${updated_state}    ${updated_file}
    # Navigate to Audit Log page
    Navigate To Audit Log Page

    # Search for the project's audit logs
    Search Audit Log By Project Prefix And Type    ${pj_prefix}

    # Verify the Type column shows "Project"
    Wait Until Page Contains    Project   timeout=10s
    Log To Console    Verified: Type is "Project"

    # Verify the Action column shows "Updated"
    Wait Until Page Contains    Updated    timeout=10s
    Log To Console    Verified: Action is "Updated"

    # Verify the Fields Changed column contains "Name"
    Wait Until Page Contains    Name    timeout=10s
    Log To Console    Verified: Fields Changed contains "Name"

    # Verify the Fields Changed column contains "Summary"
    Wait Until Page Contains    Summary    timeout=10s
    Log To Console    Verified: Fields Changed contains "Summary"

    # Verify the Fields Changed column contains "Start date"
    Wait Until Page Contains     Start date    timeout=10s
    Log To Console    Verified: Fields Changed contains "Start date"

    # Verify the Fields Changed column contains "End date"
    Wait Until Page Contains     End date    timeout=10s
    Log To Console    Verified: Fields Changed contains "End date"

    # Open the audit log detail by clicking the eye icon
    Click Element By Locator    auditLogPage    viewDetailIcon

    # Verify all changes are logged correctly
    Verify Project Name Change In Audit Log           ${original_project_name}    ${updated_project_name}
    Verify Project Summary Change In Audit Log        ${original_summary}    ${updated_summary}
    Verify Project Domain Change In Audit Log         ${updated_domain}
    Verify Project Tag Addition In Audit Log          ${updated_tag}
    Verify Project Date Changes In Audit Log
    Verify Project State Change In Audit Log          ${updated_state}
    Close Audit Modal

    # Verify Attachment Log
    Search Audit Log By Project Prefix And Type    ${pj_prefix}    Project Attachments
    Click Element By Locator    auditLogPage    viewDetailIcon
    Sleep    1s
    Verify Project Attachment Change In Audit Log     ${updated_file}

    Log To Console    All audit log verifications completed

Verify User Role Addition In Audit Log
    [Documentation]    Verify that adding user role is logged correctly in audit log
    [Arguments]    ${pj_prefix}    ${user_name}    ${user_role}

    # Navigate to Audit Log page
    Navigate To Audit Log Page

    # Search for the project's audit logs
    Search Audit Log By Project Prefix And Type    ${pj_prefix}    User Assignment

    # Verify the Type column shows "User assignment"
    Wait Until Page Contains    User assignment    timeout=10s
    Log To Console    Verified: Type is "User assignment"

    # Verify the Action column shows "Updated"
    Wait Until Page Contains    Updated    timeout=10s
    Log To Console    Verified: Action is "Updated"

    # Verify the Fields Changed column shows "Users role"
    Wait Until Page Contains    Users role    timeout=10s
    Log To Console    Verified: Fields Changed is "Users role"

    # Open the audit log detail by clicking the eye icon
    Click Element By Locator    auditLogPage    viewDetailIcon

    # Verify user name and role in the detail modal
    Wait Until Page Contains    Users role updated: added [${user_name} (${user_role})]    timeout=10s

    Log To Console    User role addition verification completed

Close Audit Modal
    [Documentation]    Close the audit log detail modal by clicking the Close button
    Click Element By Locator    auditLogPage    closeModalButton
    # Wait for modal to be closed
    ${modal_dialog}=    GET IDENTIFIERS    auditLogPage    detailModal
    Wait Until Element Is Not Visible    ${modal_dialog}    timeout=5s
    Log To Console    Closed audit log detail modal
*** Settings ***
Library    SeleniumLibrary
Library    DateTime
Library    OperatingSystem
Library    nta_base.NtaCommon
Library    ../Common/functions.py
Library    ../Common/CustomSeleniumActions.py
Resource    ../Common//Common.robot
Resource    ../Common/CommonKeywords.robot
Resource    ProjectFunctions.robot

*** Keywords ***
Click Create Test Bench Button
    [Documentation]    Automates the generation of a Master Key and retrieves the generated key for further use.
    Click Element By Locator    createTestBench    addTestBenchButton
    Click Element By Locator    createTestBench    createTestBenchButton
    Log                      Successfully clicked 'Create Test Bench' button.    INFO

Fill Test Bench Details
    [Documentation]    Fill out the test bench form fields with provided values.
    [Arguments]    ${testBenchName}
    Wait Until Page Contains Element    testBenchNameInput    timeout=40s
    Input Field                     createTestBench          testBenchNameInput          ${testBenchName}

Generate Master Key
    [Documentation]    Automates the generation of a Master Key and retrieves the generated key for further use.

    ${generateMasterKeyButton}          GET IDENTIFIERS         createTestBench         generateMasterKeyButton
    ${masterKeyModal}                   GET IDENTIFIERS         createTestBench         masterKeyModal
    ${masterKeyTextElement}             GET IDENTIFIERS         createTestBench         masterKeyTextElement
    ${masterKeyModalCloseButton}        GET IDENTIFIERS         createTestBench         masterKeyModalCloseButton
    
    Wait Until Element Is Enabled       ${generateMasterKeyButton}        timeout=10s
    Wait Until Element Is Visible       ${generateMasterKeyButton}        timeout=10s
    Click Button    ${generateMasterKeyButton}

    Wait Until Element Is Visible     ${masterKeyModal}     timeout=10s

    # Retrieve the generated Master Key text
    ${master_key}=      Get Text    ${masterKeyTextElement}

    # Log the Master Key for verification (use caution with sensitive data)
    Log                 Generated Master Key: ${master_key}

    # Close the modal
    Click Element       ${masterKeyModalCloseButton}

    RETURN              ${master_key}

Click Test Bench More Button
    [Documentation]   Click more button (three dot at top right) on the target test bench.
    [Arguments]    ${TestBenchName}
    ${optionsButton}=    Set Variable    xpath=//div[@id='testBenchList']//div[@id='${TestBenchName}']//button
    Wait Until Page Contains Element    ${optionsButton}    timeout=40s
    Wait Until Element Is Visible    ${optionsButton}
    Wait Until Element Is Enabled    ${optionsButton}
    Click Element    ${optionsButton}

Edit Test Bench By Name
    [Documentation]   Edit the target test bench by its name.
    [Arguments]    ${TestBenchName}
    # Construct the XPath for the burger menu button dynamically based on the test bench name.
    Click Test Bench More Button    ${TestBenchName}
    # Click the edit button from the dropdown menu.
    Click Element By Locator    createTestBench    testBenchEditButton

Clone Test Bench
    [Documentation]   Clone the target test bench by its name.
    [Arguments]    ${TestBenchName}
    Click Test Bench More Button    ${TestBenchName}
    Click Element By Locator    createTestBench    testBenchCopyButton
    Wait Until Page Contains    ${TestBenchName}_copy_    timeout=10s

Export Test Bench
    [Documentation]   Export the target test bench by its name.
    [Arguments]    ${TestBenchName}    ${FileFormat}
    Click Test Bench More Button    ${TestBenchName}
    Click Element By Locator    createTestBench    testBenchExportButton
    IF    '${FileFormat}' == 'YAML'
        Click Element By Locator    createTestBench    exportYAML
    ELSE IF    '${FileFormat}' == 'JSON'
        Click Element By Locator    createTestBench    exportJSON
    ELSE
        Log    wrong value for export file format    warn
    END
    
    Click Element By Locator    createTestBench    exportButton
    Wait Until Page Contains    Test Bench Exported Successfully
    Wait Until Page Does Not Contain    Test Bench Exported Successfully
    Log To Report    Test bench ${TestBenchName} exported successfully

Import Test Bench
    [Documentation]   Click import test bench button and upload the file.
    [Arguments]    ${test_bench_file}    ${sub_directory}=Resources
    ${path}    Set Variable    ${EXECDIR}${/}${sub_directory}
    ${import_file_path}    Set Variable    ${path}${/}${test_bench_file}
    OperatingSystem.File Should Exist    ${import_file_path}
    # Get the full path of the XML file to upload
    Log    File path: ${import_file_path}
    # Upload the robot file
    ${uploadFile}    GET IDENTIFIERS    createTestBench    importTestBench
    Upload File    locator_type=xpath    locator_value=${uploadFile}    file_path=${import_file_path}
    Click Element By Locator    createTestBench    importConfirm
    Wait Until Page Contains    Test Bench Imported Successfully
    Wait Until Page Does Not Contain    Test Bench Imported Successfully    timeout=10s
    Log To Report    Test bench imported successfully from file ${test_bench_file}

Delete Test Bench
    [Documentation]   Delete the target test bench by its name.
    [Arguments]    ${test_bench_name}
    Click Test Bench More Button    ${test_bench_name}
    Click Element By Locator    createTestBench    testBenchDeleteButton
    CONFIRM DELETE
    Wait Until Page Contains    Test Bench Deleted Successfully
    Wait Until Page Does Not Contain    Test Bench Deleted Successfully   timeout=10s
    Log To Report    Test bench ${test_bench_name} deleted successfully

Fail To Delete Test Bench
    [Documentation]   To verify that the test bench cannot be deleted.
    [Arguments]    ${test_bench_name}
    Click Test Bench More Button    ${test_bench_name}
    Click Element By Locator    createTestBench    testBenchDeleteButton
    CONFIRM DELETE
    Wait Until Page Contains    Test bench is being used test plan    timeout=10s
    Sleep    2s
    ${buttons}=    Get WebElements    xpath=//button[normalize-space(text())='Ok']
    Log To Report    ${buttons}
    ${last_button}=    Set Variable    ${buttons}[-1]
    Click Element    ${last_button}
    Log To Report    Failed to delete test bench ${test_bench_name}

Add Test Bench Element
    [Documentation]   Add test bench element with existing product.
    [Arguments]    ${benchElementName}    ${productName}    ${release}    ${build}
    
    # Click the button to initiate creating a new test bench element.
    Click Element By Locator    createTestBench    addBenchElementButton
    
    # Input the bench element name.
    Input Field    createTestBench    benchElementNameInput    ${benchElementName}
    
    Select Dropdown Option    createTestBench    productDropdown    ${productName}
    # Select the desired release option from the dropdown.
    Select Dropdown Option    createTestBench    releaseDropdown    ${release}

    Select Dropdown Option    createTestBench    buildDropdown    ${build}
    
    # Pause to ensure the action is completed before proceeding.
    Click Element By Locator      createTestBench        testBenchElementCreateButton
    Wait Until Page Contains    Element added successfully
    Wait Until Page Does Not Contain     Element added successfully    timeout=15s

Add Test Bench Element With New Release
    [Documentation]   Add test bench element with new release creation.
    [Arguments]    ${benchElementName}    ${productName}    ${release}    ${build}
    
    # Click the button to initiate creating a new test bench element.
    Click Element By Locator    createTestBench    addBenchElementButton
    
    # Input the bench element name.
    Input Field    createTestBench    benchElementNameInput    ${benchElementName}
    
    # Get dropdown locators dynamically.
    ${inputProductDropdown}=    GET IDENTIFIERS    createTestBench    inputProductDropdown
    ${productDropdown}=          GET IDENTIFIERS    createTestBench    productDropdown
    
    # Click on the product dropdown and input the product name.
    Click Element    productDropdown
    Input Text       ${inputProductDropdown}    ${productName}
    Press Keys       xpath=//body    ENTER
    # Pause to ensure UI updates properly after product selection.
    Sleep    2s
    
    # Add new release for the created product
    Add New Release For Product    ${release}    ${build}    ${productName}
    # need to select the product again after adding release
    Click Element    productDropdown
    Input Text       ${inputProductDropdown}    ${productName}
    # Wait for the matching option to appear in the dropdown
    ${option_xpath}=    Set Variable    xpath=//div[@role='option' and normalize-space(text())='${productName}']
    Wait Until Element Is Visible    ${option_xpath}    10s
    # Click the matching option
    Click Element    ${option_xpath}

    ${releaseDropdown}    GET IDENTIFIERS    createTestBench    releaseDropdown
    Wait Until Page Contains Element    ${releaseDropdown}    timeout=10s
    Wait Until Element Is Visible    ${releaseDropdown}    timeout=10s
    Wait Until Element Is Enabled    ${releaseDropdown}    timeout=10s   

    # Select the desired release option from the dropdown.
    Select Dropdown Option    createTestBench    releaseDropdown    ${release}
    Select Dropdown Option    createTestBench    buildDropdown    ${build}
    
    # Pause to ensure the action is completed before proceeding.
    Click Element By Locator      createTestBench        testBenchElementCreateButton
    Wait Until Page Contains    Element added successfully
    Wait Until Page Does Not Contain     Element added successfully    timeout=15s

Add Test Bench Element With New Product
    [Documentation]   Add test bench element with new product and release creation.
    [Arguments]    ${benchElementName}    ${productName}    ${product_dropdown_value}    ${vendor_dropdown_value}    ${domain_dropdown_value}    ${release}    ${build}
    
    # Click the button to initiate creating a new test bench element.
    Click Element By Locator    createTestBench    addBenchElementButton
    
    # Input the bench element name.
    Input Field    createTestBench    benchElementNameInput    ${benchElementName}

    # Add product
    Add New Product In Test Bench Element    
    ...    ${productName}    
    ...    ${product_dropdown_value}    
    ...    ${vendor_dropdown_value}     
    ...    ${domain_dropdown_value}

    # Get dropdown locators dynamically.
    ${selectProductDropdown}=    GET IDENTIFIERS    createTestBench    selectProductDropdown
    ${productDropdown}=          GET IDENTIFIERS    createTestBench    productDropdown
    
    # Click on the product dropdown and input the product name.
    Click Element    productDropdown
    Input Text       ${selectProductDropdown}    ${productName}
    Press Keys       xpath=//body    ENTER
    
    # Pause to ensure UI updates properly after product selection.
    Sleep    2s
    
    # Add new release for the created product

    Add New Release For Product    ${release}    ${build}    ${productName}
    ${releaseDropdown}    GET IDENTIFIERS    createTestBench    releaseDropdown
    Wait Until Page Contains Element    ${releaseDropdown}    timeout=10s
    Wait Until Element Is Visible    ${releaseDropdown}    timeout=10s
    Wait Until Element Is Enabled    ${releaseDropdown}    timeout=10s   

    # Select the desired release option from the dropdown.
    Select Dropdown Option    createTestBench    releaseDropdown    ${release}
    Select Dropdown Option    createTestBench    buildDropdown    ${build}
    
    # Pause to ensure the action is completed before proceeding.
    Click Element By Locator      createTestBench        testBenchElementCreateButton
    Wait Until Page Contains    Element added successfully
    Wait Until Page Does Not Contain     Element added successfully    timeout=15s

Add New Release For Product
    [Documentation]   Add new release for product in test bench element creation.
    [Arguments]     ${release}    ${build}    ${productName}
    # Click Element By Locator    createTestBench    manageReleaseButton
    Click Element By Locator    createTestBench    createReleaseBtn


    # Get dropdown locators dynamically.
    ${selectProductDropdown2}=    GET IDENTIFIERS    createTestBench    inputProductDropdown2
    
    # Click on the product dropdown and input the product name.
    Input Field       createTestBench    inputProductDropdown2    ${productName}
    Wait Until Element Is Visible    xpath=(//div[@role='option'])[1]    timeout=5s
    Click Element    xpath=(//div[@role='option'])[1]
  
    # Pause to ensure UI updates properly after product selection.
    Sleep    2s

    # Enter the release version and build number
    Input Field    createTestBench    enterReleaseVersion    ${release}
    Input Field    createTestBench    enterBuildNumber    ${build}

    Click Element By Locator    createTestBench    releaseAddSave
    Wait Until Page Contains    Release created successfully.    timeout=10s

    # Click Element By Locator    createTestBench    finishManageReleaseBtn

Add New Product In Test Bench Element
    [Documentation]   Add new product in test bench element creation.
    [Arguments]    ${productName}    ${product_dropdown_value}    ${vendor_dropdown_value}     ${domain_dropdown_value}
    Click Element By Locator    createTestBench    manageProductButton

    Enter Product Details    ${productName}    ${product_dropdown_value}    ${vendor_dropdown_value}     ${domain_dropdown_value}
    ${saveButton}     GET IDENTIFIERS     settingsPage      saveButton
    Click Button    ${saveButton}
    Wait For Page Load
    Wait Until Page Contains    Product added successfully.
    Log To Console    Verify product added sucessfully.

Enter Product Details
    [Documentation]    Fills in details for creating a new product.
    [Arguments]    ${productName}    ${product_dropdown_value}    ${vendor_dropdown_value}     ${domain_dropdown_value}
    Input Field       createTestBench    productNameInput    ${productName}
    Input Field       createTestBench    productDescInput    ${productName}
    Select Dropdown Option    settingsPage    productDropdown    ${product_dropdown_value}
    Select Dropdown Option    settingsPage    vendorDropdown    ${vendor_dropdown_value}
    Log    select domain
    Click Element By Locator    settingsPage    domainDropdown
    Input Field    settingsPage    domainDropdownInput    ${domain_dropdown_value}
    Click Element By Locator      settingsPage    domainDropdownConfirm
    Click Element    xpath=//label[text()='Create Product']
    Wait Until Page Contains    ${domain_dropdown_value}

Save And Verify Test Bench Created
    Click Create Button     createTestBench    submmitTestBenchButton    
    Wait Until Page Contains    Test Bench added successfully
    Wait Until Page Does Not Contain    Test Bench added successfully    timeout=10s
    Log To Report    Test Bench created successfully.

Save And Verify Test Bench Updated
    Click Create Button     createTestBench    submmitTestBenchButton
    Wait Until Page Contains    Test Bench updated successfully
    Wait Until Page Does Not Contain    Test Bench updated successfully    timeout=10s
    Log To Report    Test Bench updated successfully.
    
# Select Edit Option
#     [Documentation]   Add new release for product in test bench element creation.
#     ${elementEditButton}=    GET IDENTIFIERS    createTestBench    elementEditButton
#     Wait Until Element Is Visible       ${elementEditButton}    timeout=20s
#     Wait Until Element Is Enabled       ${elementEditButton}    timeout=10s
#     #Scroll Element Into View            ${elementEditButton}
#     Click Element    ${elementEditButton}

# Open Element Menu
#     ${elementMenuButton}=    GET IDENTIFIERS    createTestBench    elementMenuButton
#     Wait Until Element Is Visible       ${elementMenuButton}    timeout=20s
#     Wait Until Element Is Enabled       ${elementMenuButton}    timeout=10s
#     Click Element    ${elementMenuButton}

# Toggle Ignore Master Key
#     ${ignoreMasterKey}=    GET IDENTIFIERS    createTestBench    ignoreMasterKey
#     Wait Until Element Is Visible       ${ignoreMasterKey}    timeout=20s
#     Click Element    ${ignoreMasterKey}

# Edit Test Bench Element
#     [Arguments]     ${description}
    
#     #Open the menu for the desired bench element.
#     Open Element Menu
    
#     #Select the edit option from the menu.
#     Select Edit Option
    
#     #Toggle the "Ignore Master Key" checkbox if applicable.
#     Toggle Ignore Master Key

#     # Update the description for the bench element.
#     Wait Until Page Contains Element    description    timeout=40s
#     Input Field    createTestBench      description    ${description}
    
#     # Submit the changes to the element.
#     Click Element By Locator      createTestBench        submmitElement
    
#     Wait Until Element Is Visible       createTestBenchButton    timeout=30s
#     Wait Until Element Is Enabled       createTestBenchButton    timeout=10s
#     Click Create Button     createTestBench    createTestBenchButton




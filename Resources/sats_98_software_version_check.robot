#############################################################################################################
#   © 2020-2023 Nokia. Nokia confidential and proprietary.                                                  #
#   Licensed materials restricted solely to Nokia authorized users for legitimate business purposes only.   #
#   The actual or attempted unauthorized use or modification of this code is strictly prohibited by Nokia.  #
#   Use pursuant to Company instructions.                                                                   #
#############################################################################################################

*** Settings ***
Documentation        This test case has been designed to verify that proper software version has been deployed on the device

Resource             sats.robot
Suite Setup          Initialization
Suite Teardown       Finalization

*** Variables ***

${R1_hostname}                                  10.56.28.12      #DUT IP Address
${R1_username}                                  admin            #DUT Username
${R1_password}                                  Ans+1501qde2e       #DUT Password

${software_release}                             24.3.R2           # DUT Expected Release Information 19.7.R1

*** Test Cases ***
Software Version Check 

  ${release_information}=                       Get Software Release

  Send SROS Command And Log            
  ...                                           show version
    
  Should Be Equal                               ${release_information.strip()}   ${software_release.strip()}     #.strip() will handle whitespaces



*** Keywords ***
Initialization
    SROS Connect    sros_address=${R1_hostname}    username=${R1_username}    password=${R1_password}

Finalization
    SROS Disconnect All

Get Software Release

    ${out}=                                     Send SROS Command
    ...                                         show system information \| match "System Version" ignore-case
    ${groups}=                                  Get Regexp Matches  ${out}    ^System Version([ ]+):([ ]+)(([A-Z])-([0-9]{1,})\.([0-9]{1,})).(.*)  4  5  6  7    #Regex for matching release information
    ${list}=                                    Convert To List    ${groups[0]}
    ${major}=                                   Evaluate   int(${list[1]})
    ${minor}=                                   Evaluate   int(${list[2]})
    ${release}=                                 Create Dictionary     value=${list[1]}.${list[2]}.${list[3]}            #This entry append all values as release for example 19.0.R1
    RETURN                                      ${release}[value]                                                       #Get dictionary variable named value
*** Settings ***
Resource        ../../../Resources/BrowserCommon.resource
Resource        ../../../c-finding-elements/l-strict-mode/selectors.resource

Suite Setup     Browser Init
Test Setup      Session Init    ${URL}


*** Variables ***
${URL}      https://robotframework.org


*** Test Cases ***
Click The First Link
    # Strict mode is off until the end of this test (default scope).
    # Use scope=Suite or scope=Global for a longer period.
    Set Strict Mode    False
    Click    ${SEL_ALL_LINKS}

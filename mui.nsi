;NSIS Modern User Interface
;Multilingual Example Script
;Modified for Test Application

!pragma warning error all

;--------------------------------
;Include Modern UI

  !include "MUI2.nsh"

;--------------------------------
;General

  Unicode true

  Name "Test"
  OutFile "Test-Setup.exe"

  InstallDir "$LOCALAPPDATA\Test"
  InstallDirRegKey HKCU "Software\Test" ""

  RequestExecutionLevel user

;--------------------------------
;Interface Settings

  !define MUI_ABORTWARNING

  ;Show all languages, despite user's codepage
  !define MUI_LANGDLL_ALLLANGUAGES

  ;Configure the Run Test checkbox on the finish page
  !define MUI_FINISHPAGE_RUN "$INSTDIR\test.txt"
  !define MUI_FINISHPAGE_RUN_TEXT "Run Test"

;--------------------------------
;Language Selection Dialog Settings

  ;Remember the installer language
  !define MUI_LANGDLL_REGISTRY_ROOT "HKCU" 
  !define MUI_LANGDLL_REGISTRY_KEY "Software\Test" 
  !define MUI_LANGDLL_REGISTRY_VALUENAME "Installer Language"

;--------------------------------
;Pages

  !insertmacro MUI_PAGE_WELCOME
  !insertmacro MUI_PAGE_DIRECTORY
  !insertmacro MUI_PAGE_INSTFILES
  !insertmacro MUI_PAGE_FINISH
  
  !insertmacro MUI_UNPAGE_WELCOME
  !insertmacro MUI_UNPAGE_CONFIRM
  !insertmacro MUI_UNPAGE_INSTFILES
  !insertmacro MUI_UNPAGE_FINISH

;--------------------------------
;Languages

  !insertmacro MUI_LANGUAGE "English"
  !insertmacro MUI_LANGUAGE "Polish"

;--------------------------------
;Reserve Files
  
  !insertmacro MUI_RESERVEFILE_LANGDLL

;--------------------------------
;Installer Sections

Section "MainSection" SecMain

  SetOutPath "$INSTDIR"
  
  File "test.txt"
  
  WriteRegStr HKCU "Software\Test" "" $INSTDIR
  WriteUninstaller "$INSTDIR\uninstall.exe"

  ;Create Start Menu Shortcuts
  CreateDirectory "$SMPROGRAMS\Test"
  CreateShortcut "$SMPROGRAMS\Test\Test.lnk" "$INSTDIR\test.txt"
  CreateShortcut "$SMPROGRAMS\Test\Uninstall.lnk" "$INSTDIR\uninstall.exe"

SectionEnd

;--------------------------------
;Installer Functions

Function .onInit

  !insertmacro MUI_LANGDLL_DISPLAY

FunctionEnd

;--------------------------------
;Uninstaller Section

Section "Uninstall"

  Delete "$INSTDIR\test.txt"
  Delete "$INSTDIR\uninstall.exe"

  ;Remove Start Menu Shortcuts
  Delete "$SMPROGRAMS\Test\Test.lnk"
  Delete "$SMPROGRAMS\Test\Uninstall.lnk"
  RMDir "$SMPROGRAMS\Test"

  RMDir "$INSTDIR"

  DeleteRegKey /ifempty HKCU "Software\Test"

SectionEnd

;--------------------------------
;Uninstaller Functions

Function un.onInit

  !insertmacro MUI_UNGETLANGUAGE
  
FunctionEnd

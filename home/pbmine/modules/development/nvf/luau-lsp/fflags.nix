{
  enable_by_default = true;

  enable_new_solver = true;

  sync = true;

  override = {
    LuauExperimentalIfLocalSyntax = true;
    LuauExperimentalIfLocalAnalysis = true;

    LuauExperimentalWhileLocalSyntax = true;
    LuauExperimentalWhileLocalAnalysis = true;

    LuauExportValueSyntax = true;
    LuauExportValueTypecheck = true;
    LuauExportAnnotationBinding = true;
    LuauExportTypecheckTypepacks = true;
    LuauCyclicRequireTypeInference = true;
    LuauCyclicRequireTopLevelAccessError = true;
    LuauExportedTypesParticipateInScc = true;
    LuauOptimizeExportTable = true;

    LuauCoroutineFinally = true;
    LuauCoroutineFinallyAnalysis = true;

    DebugLuauUserDefinedClassesRuntime = true;
    DebugLuauUserDefinedClasses = true;
    LuauAllowGlobalDeclarationToBeCalledClass = true;

    LuauUseExplicitTypeArgsInGenerics = true;
    LuauAutocompleteIfSlurpsCond = true;
    LuauAutocompleteDotMethodConversion = true;
    LuauRefactorAutocompleteAncestry = true;
    LuauFindFullAncestryLooksIntoTypePacks = true;
  };
}

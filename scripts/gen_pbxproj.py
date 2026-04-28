import uuid
from pathlib import Path

FILES = """VanityApp.swift
ContentView.swift
Core/Theme/VanityColors.swift
Core/Theme/VanityTheme.swift
Core/DI/DependencyContainer.swift
Core/Networking/NetworkClient.swift
Core/Utilities/AppLogger.swift
Models/UserRole.swift
Models/Proposal.swift
Models/TokenModels.swift
Models/InitiativeModels.swift
Services/Protocols/ServiceProtocols.swift
Services/AuthService.swift
Services/CardanoService.swift
Services/DropboxService.swift
Services/MondayService.swift
Services/ExpensifyService.swift
Resources/SampleData.swift
Features/Auth/AuthenticationView.swift
Features/Root/MainTabView.swift
Features/Dashboard/DashboardView.swift
Features/Dashboard/DashboardViewModel.swift
Features/Governance/GovernanceHubView.swift
Features/Governance/GovernanceViewModel.swift
Features/Governance/ProposalRowView.swift
Features/Governance/ProposalDetailView.swift
Features/Initiatives/InitiativesView.swift
Features/Workspace/WorkspaceView.swift
Features/Profile/ProfileView.swift
UI/Components/ScreenBackground.swift
UI/Components/CardSurface.swift
UI/Components/PrimaryButtonStyle.swift""".strip().splitlines()


def uid() -> str:
    return uuid.uuid4().hex[:24].upper()


def main() -> None:
    proj = uid()
    root = uid()
    products = uid()
    vanity = uid()
    target = uid()
    confproj = uid()
    conftgt = uid()
    dbg = uid()
    rel = uid()
    dbg_t = uid()
    rel_t = uid()
    sources = uid()
    res = uid()
    fw = uid()
    appref = uid()
    assets_uid = uid()
    assets_build = uid()

    file_uids = {f: uid() for f in FILES}
    build_uids = {f: uid() for f in FILES}

    out: list[str] = []
    o = out.append
    o("// !$*UTF8*$!")
    o("{")
    o("\tarchiveVersion = 1;")
    o("\tclasses = {};")
    o("\tobjectVersion = 60;")
    o("\tobjects = {")

    o("/* Begin PBXBuildFile section */")
    for f in FILES:
        name = f.split("/")[-1]
        o(f"\t\t{build_uids[f]} /* {name} in Sources */ = {{isa = PBXBuildFile; fileRef = {file_uids[f]} /* {name} */; }};")
    o(f"\t\t{assets_build} /* Assets.xcassets in Resources */ = {{isa = PBXBuildFile; fileRef = {assets_uid} /* Assets.xcassets */; }};")
    o("/* End PBXBuildFile section */")

    o("/* Begin PBXFileReference section */")
    o(f"\t\t{appref} /* Vanity.app */ = {{isa = PBXFileReference; explicitFileType = wrapper.application; includeInIndex = 0; path = Vanity.app; sourceTree = BUILT_PRODUCTS_DIR; }};")
    for f in FILES:
        name = f.split("/")[-1]
        o(f'\t\t{file_uids[f]} /* {name} */ = {{isa = PBXFileReference; lastKnownFileType = sourcecode.swift; path = "{f}"; sourceTree = "<group>"; }};')
    o(f'\t\t{assets_uid} /* Assets.xcassets */ = {{isa = PBXFileReference; lastKnownFileType = folder.assetcatalog; path = Assets.xcassets; sourceTree = "<group>"; }};')
    o("/* End PBXFileReference section */")

    o("/* Begin PBXFrameworksBuildPhase section */")
    o(f"\t\t{fw} /* Frameworks */ = {{isa = PBXFrameworksBuildPhase; buildActionMask = 2147483647; files = (); runOnlyForDeploymentPostprocessing = 0; }};")
    o("/* End PBXFrameworksBuildPhase section */")

    o("/* Begin PBXGroup section */")
    o(f"\t\t{vanity} = {{isa = PBXGroup; children = (")
    for f in FILES:
        name = f.split("/")[-1]
        o(f"\t\t\t{file_uids[f]} /* {name} */,")
    o(f"\t\t\t{assets_uid} /* Assets.xcassets */,")
    o('\t\t); path = Vanity; sourceTree = "<group>"; };')
    o(f'\t\t{products} = {{isa = PBXGroup; children = ({appref} /* Vanity.app */); name = Products; sourceTree = "<group>"; }};')
    o(f'\t\t{root} = {{isa = PBXGroup; children = ({vanity}, {products}); sourceTree = "<group>"; }};')
    o("/* End PBXGroup section */")

    o("/* Begin PBXNativeTarget section */")
    o(f'\t\t{target} /* Vanity */ = {{isa = PBXNativeTarget; buildConfigurationList = {conftgt} /* Build configuration list for PBXNativeTarget "Vanity" */; buildPhases = ({sources} /* Sources */, {fw} /* Frameworks */, {res} /* Resources */); buildRules = (); dependencies = (); name = Vanity; productName = Vanity; productReference = {appref} /* Vanity.app */; productType = "com.apple.product-type.application"; }};')
    o("/* End PBXNativeTarget section */")

    o("/* Begin PBXProject section */")
    o(f"\t\t{proj} /* Project object */ = {{isa = PBXProject; attributes = {{BuildIndependentTargetsInParallel = 1; LastSwiftUpdateCheck = 1600; LastUpgradeCheck = 1600; TargetAttributes = {{{target} = {{CreatedOnToolsVersion = 16.0;}};}};}}; buildConfigurationList = {confproj} /* Build configuration list for PBXProject \"Vanity\" */; compatibilityVersion = \"Xcode 15.0\"; developmentRegion = en; hasScannedForEncodings = 0; knownRegions = (en, Base); mainGroup = {root}; productRefGroup = {products} /* Products */; projectDirPath = \"\"; projectRoot = \"\"; targets = ({target} /* Vanity */);}};")
    o("/* End PBXProject section */")

    o("/* Begin PBXResourcesBuildPhase section */")
    o(f"\t\t{res} /* Resources */ = {{isa = PBXResourcesBuildPhase; buildActionMask = 2147483647; files = ({assets_build} /* Assets.xcassets in Resources */); runOnlyForDeploymentPostprocessing = 0; }};")
    o("/* End PBXResourcesBuildPhase section */")

    o("/* Begin PBXSourcesBuildPhase section */")
    o(f"\t\t{sources} /* Sources */ = {{isa = PBXSourcesBuildPhase; buildActionMask = 2147483647; files = (")
    for f in FILES:
        name = f.split("/")[-1]
        o(f"\t\t\t{build_uids[f]} /* {name} in Sources */,")
    o("\t\t); runOnlyForDeploymentPostprocessing = 0; };")
    o("/* End PBXSourcesBuildPhase section */")

    tgt_settings = (
        "ASSETCATALOG_COMPILER_APPICON_NAME = AppIcon; "
        "ASSETCATALOG_COMPILER_GLOBAL_ACCENT_COLOR_NAME = AccentColor; "
        "CODE_SIGN_STYLE = Automatic; CURRENT_PROJECT_VERSION = 1; DEVELOPMENT_TEAM = \"\"; "
        "GENERATE_INFOPLIST_FILE = YES; INFOPLIST_KEY_CFBundleDisplayName = Vanity; "
        "INFOPLIST_KEY_UIApplicationSceneManifest_Generation = YES; "
        "INFOPLIST_KEY_UIApplicationSupportsIndirectInputEvents = YES; "
        "INFOPLIST_KEY_UILaunchScreen_Generation = YES; "
        'INFOPLIST_KEY_UISupportedInterfaceOrientations_iPad = "UIInterfaceOrientationPortrait UIInterfaceOrientationPortraitUpsideDown UIInterfaceOrientationLandscapeLeft UIInterfaceOrientationLandscapeRight"; '
        'INFOPLIST_KEY_UISupportedInterfaceOrientations_iPhone = "UIInterfaceOrientationPortrait UIInterfaceOrientationLandscapeLeft UIInterfaceOrientationLandscapeRight"; '
        'IPHONEOS_DEPLOYMENT_TARGET = 17.0; LD_RUNPATH_SEARCH_PATHS = ("$(inherited)", "@executable_path/Frameworks"); '
        'MARKETING_VERSION = 1.0; PRODUCT_BUNDLE_IDENTIFIER = company.vanity.Vanity; PRODUCT_NAME = "$(TARGET_NAME)"; '
        "SWIFT_EMIT_LOC_STRINGS = YES; SWIFT_VERSION = 6.0; TARGETED_DEVICE_FAMILY = \"1,2\";"
    )

    o("/* Begin XCBuildConfiguration section */")
    o(
        f"\t\t{dbg} /* Debug */ = {{isa = XCBuildConfiguration; buildSettings = {{ALWAYS_SEARCH_USER_PATHS = NO; "
        f"ASSETCATALOG_COMPILER_GENERATE_SWIFT_ASSET_SYMBOL_EXTENSIONS = YES; CLANG_ANALYZER_NONNULL = YES; "
        f"CLANG_ANALYZER_NUMBER_OBJECT_CONVERSION = YES_AGGRESSIVE; CLANG_CXX_LANGUAGE_STANDARD = \"gnu++20\"; "
        f"CLANG_ENABLE_MODULES = YES; CLANG_ENABLE_OBJC_ARC = YES; CLANG_ENABLE_OBJC_WEAK = YES; "
        f"CLANG_WARN_BLOCK_CAPTURE_AUTORELEASING = YES; CLANG_WARN_BOOL_CONVERSION = YES; CLANG_WARN_COMMA = YES; "
        f"CLANG_WARN_CONSTANT_CONVERSION = YES; CLANG_WARN_DEPRECATED_OBJC_IMPLEMENTATIONS = YES; "
        f"CLANG_WARN_DIRECT_OBJC_ISA_USAGE = YES_ERROR; CLANG_WARN_DOCUMENTATION_COMMENTS = YES; "
        f"CLANG_WARN_EMPTY_BODY = YES; CLANG_WARN_ENUM_CONVERSION = YES; CLANG_WARN_INFINITE_RECURSION = YES; "
        f"CLANG_WARN_INT_CONVERSION = YES; CLANG_WARN_NON_LITERAL_NULL_CONVERSION = YES; "
        f"CLANG_WARN_OBJC_IMPLICIT_RETAIN_SELF = YES; CLANG_WARN_OBJC_LITERAL_CONVERSION = YES; "
        f"CLANG_WARN_OBJC_ROOT_CLASS = YES_ERROR; CLANG_WARN_QUOTED_INCLUDE_IN_FRAMEWORK_HEADER = YES; "
        f"CLANG_WARN_RANGE_LOOP_ANALYSIS = YES; CLANG_WARN_STRICT_PROTOTYPES = YES; CLANG_WARN_SUSPICIOUS_MOVE = YES; "
        f"CLANG_WARN_UNGUARDED_AVAILABILITY = YES_AGGRESSIVE; CLANG_WARN_UNREACHABLE_CODE = YES; "
        f"CLANG_WARN__DUPLICATE_METHOD_MATCH = YES; COPY_PHASE_STRIP = NO; DEBUG_INFORMATION_FORMAT = dwarf; "
        f"ENABLE_STRICT_OBJC_MSGSEND = YES; ENABLE_TESTABILITY = YES; ENABLE_USER_SCRIPT_SANDBOXING = YES; "
        f"GCC_C_LANGUAGE_STANDARD = gnu17; GCC_DYNAMIC_NO_PIC = NO; GCC_NO_COMMON_BLOCKS = YES; "
        f"GCC_OPTIMIZATION_LEVEL = 0; GCC_PREPROCESSOR_DEFINITIONS = (\"DEBUG=1\",); GCC_WARN_64_TO_32_BIT_CONVERSION = YES; "
        f"GCC_WARN_ABOUT_RETURN_TYPE = YES_ERROR; GCC_WARN_UNDECLARED_SELECTOR = YES; "
        f"GCC_WARN_UNINITIALIZED_AUTOS = YES_AGGRESSIVE; GCC_WARN_UNUSED_FUNCTION = YES; GCC_WARN_UNUSED_VARIABLE = YES; "
        f"IPHONEOS_DEPLOYMENT_TARGET = 17.0; LOCALIZATION_PREFERS_STRING_CATALOGS = YES; MTL_ENABLE_DEBUG_INFO = INCLUDE_SOURCE; "
        f"MTL_FAST_MATH = YES; ONLY_ACTIVE_ARCH = YES; SDKROOT = iphoneos; SWIFT_ACTIVE_COMPILATION_CONDITIONS = \"DEBUG $(inherited)\"; "
        f"SWIFT_OPTIMIZATION_LEVEL = \"-Onone\"; }}; name = Debug; }};"
    )
    o(
        f"\t\t{rel} /* Release */ = {{isa = XCBuildConfiguration; buildSettings = {{ALWAYS_SEARCH_USER_PATHS = NO; "
        f"ASSETCATALOG_COMPILER_GENERATE_SWIFT_ASSET_SYMBOL_EXTENSIONS = YES; CLANG_ANALYZER_NONNULL = YES; "
        f"CLANG_ANALYZER_NUMBER_OBJECT_CONVERSION = YES_AGGRESSIVE; CLANG_CXX_LANGUAGE_STANDARD = \"gnu++20\"; "
        f"CLANG_ENABLE_MODULES = YES; CLANG_ENABLE_OBJC_ARC = YES; CLANG_ENABLE_OBJC_WEAK = YES; "
        f"CLANG_WARN_BLOCK_CAPTURE_AUTORELEASING = YES; CLANG_WARN_BOOL_CONVERSION = YES; CLANG_WARN_COMMA = YES; "
        f"CLANG_WARN_CONSTANT_CONVERSION = YES; CLANG_WARN_DEPRECATED_OBJC_IMPLEMENTATIONS = YES; "
        f"CLANG_WARN_DIRECT_OBJC_ISA_USAGE = YES_ERROR; CLANG_WARN_DOCUMENTATION_COMMENTS = YES; "
        f"CLANG_WARN_EMPTY_BODY = YES; CLANG_WARN_ENUM_CONVERSION = YES; CLANG_WARN_INFINITE_RECURSION = YES; "
        f"CLANG_WARN_INT_CONVERSION = YES; CLANG_WARN_NON_LITERAL_NULL_CONVERSION = YES; "
        f"CLANG_WARN_OBJC_IMPLICIT_RETAIN_SELF = YES; CLANG_WARN_OBJC_LITERAL_CONVERSION = YES; "
        f"CLANG_WARN_OBJC_ROOT_CLASS = YES_ERROR; CLANG_WARN_QUOTED_INCLUDE_IN_FRAMEWORK_HEADER = YES; "
        f"CLANG_WARN_RANGE_LOOP_ANALYSIS = YES; CLANG_WARN_STRICT_PROTOTYPES = YES; CLANG_WARN_SUSPICIOUS_MOVE = YES; "
        f"CLANG_WARN_UNGUARDED_AVAILABILITY = YES_AGGRESSIVE; CLANG_WARN_UNREACHABLE_CODE = YES; "
        f"CLANG_WARN__DUPLICATE_METHOD_MATCH = YES; COPY_PHASE_STRIP = NO; DEBUG_INFORMATION_FORMAT = \"dwarf-with-dsym\"; "
        f"ENABLE_NS_ASSERTIONS = NO; ENABLE_STRICT_OBJC_MSGSEND = YES; ENABLE_USER_SCRIPT_SANDBOXING = YES; "
        f"GCC_C_LANGUAGE_STANDARD = gnu17; GCC_NO_COMMON_BLOCKS = YES; GCC_WARN_64_TO_32_BIT_CONVERSION = YES; "
        f"GCC_WARN_ABOUT_RETURN_TYPE = YES_ERROR; GCC_WARN_UNDECLARED_SELECTOR = YES; "
        f"GCC_WARN_UNINITIALIZED_AUTOS = YES_AGGRESSIVE; GCC_WARN_UNUSED_FUNCTION = YES; GCC_WARN_UNUSED_VARIABLE = YES; "
        f"IPHONEOS_DEPLOYMENT_TARGET = 17.0; LOCALIZATION_PREFERS_STRING_CATALOGS = YES; MTL_ENABLE_DEBUG_INFO = NO; "
        f"MTL_FAST_MATH = YES; SDKROOT = iphoneos; SWIFT_COMPILATION_MODE = wholemodule; VALIDATE_PRODUCT = YES; "
        f"}}; name = Release; }};"
    )
    o(f"\t\t{dbg_t} /* Debug */ = {{isa = XCBuildConfiguration; buildSettings = {{{tgt_settings}}}; name = Debug; }};")
    o(f"\t\t{rel_t} /* Release */ = {{isa = XCBuildConfiguration; buildSettings = {{{tgt_settings}}}; name = Release; }};")
    o("/* End XCBuildConfiguration section */")

    o("/* Begin XCConfigurationList section */")
    o(f"\t\t{confproj} /* Build configuration list for PBXProject \"Vanity\" */ = {{isa = XCConfigurationList; buildConfigurations = ({dbg} /* Debug */, {rel} /* Release */); defaultConfigurationIsVisible = 0; defaultConfigurationName = Release; }};")
    o(f'\t\t{conftgt} /* Build configuration list for PBXNativeTarget "Vanity" */ = {{isa = XCConfigurationList; buildConfigurations = ({dbg_t} /* Debug */, {rel_t} /* Release */); defaultConfigurationIsVisible = 0; defaultConfigurationName = Release; }};')
    o("/* End XCConfigurationList section */")

    o("\t};")
    o(f"\trootObject = {proj} /* Project object */;")
    o("}")

    path = Path(__file__).resolve().parents[1] / "Vanity.xcodeproj" / "project.pbxproj"
    path.parent.mkdir(parents=True, exist_ok=True)
    path.write_text("\n".join(out), encoding="utf-8")
    print("Wrote", path)


if __name__ == "__main__":
    main()

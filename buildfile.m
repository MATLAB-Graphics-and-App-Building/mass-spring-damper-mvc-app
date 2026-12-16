function plan = buildfile()
%BUILDFILE Build file for the Mass Spring Damper MVC App toolbox.

% Copyright 2025-2026 The MathWorks, Inc.

% Create a plan from the local task functions.
plan = buildplan( localfunctions() );

% Package the toolbox by default.
plan.DefaultTasks = "package";

% Write down the folders of interest.
prj = plan.RootFolder;
tbx = fullfile( prj, "tbx" );
code = fullfile( tbx, tbxname() );
tests = fullfile( prj, "tests" );

% Add the standard clean task.
plan("clean") = matlab.buildtool.tasks.CleanTask();

% Add a custom check task.
plan("check:code") = matlab.buildtool.tasks.CodeIssuesTask( prj, ...
    "IncludeSubfolders", true, ...
    "Configuration", "factory", ...    
    "Description", ...
    "Assert that there are no code issues in the project.", ...
    "ErrorThreshold", 0, ...
    "WarningThreshold", 0, ...
    "InfoThreshold", 0 );
plan("check:project") = matlab.buildtool.Task( ...
    "Description", "Run MATLAB project checks", ...
    "Actions", @checkProject, ...
    "Inputs", prj );
plan("check:version") = matlab.buildtool.Task( ...
    "Description", "Check Contents.m and matlab.toml versions match", ...
    "Actions", @checkVersion );

% Add a test task.
plan("test") = matlab.buildtool.tasks.TestTask( tests, ...
    "Strict", true, ...
    "Description", "Assert that all project tests pass.", ...
    "SourceFiles", code, ...
    "SupportingFiles", fullfile( code, "models" ), ...
    "RunOnlyImpactedTests", true, ...
    "TestResults", ".buildtool/test-results.xml", ...
    "CodeCoverageResults", ".buildtool/coverage.xml", ...
    "Dependencies", "check" );

% Add the toolbox packaging task.
plan("package") = matlab.buildtool.tasks.PackageTask( ...
    "Mass_Spring_Damper_MVC_App", ...
    "Dependencies", "test" );
plan("package").Actions(end+1) = @versionPackage;

% Recheck the release tag on every package build.
plan("package").DisableIncremental = true;
plan("package").DisableOutputCache = true;

% The compile task depends on the tests passing.
plan("compile").Dependencies = "test";

end % buildfile

function name = tbxname()
%tbxname Toolbox folder name

name = "simmvc";

end % tbxname

function checkProject( ~ )
% Identify and report any project issues.

prj = currentProject();
prj.updateDependencies();
checkResults = table( prj.runChecks() );
passed = checkResults.Passed;
notPassed = ~passed;
if any( notPassed )
    disp( checkResults(notPassed, :) )
    assert( all( passed ), "buildfile:checkProject:ProjectCheckFailed", ...
        "At least one project check has failed. " + ...
        "Resolve the failure(s) shown above to continue." )    
else
    fprintf( 1, "** All project checks passed.\n\n" )
end % if

end % checkProject

function [versionName, versionString] = toolboxVersion()
%TOOLBOXVERSION Read the toolbox name and version from Contents.m.

v = ver( tbxname() );
versionName = v(1).Name;
versionString = v(1).Version;

end % toolboxVersion

function checkVersion( ~ )
%CHECKVERSION Ensure Contents.m and matlab.toml versions match.

[versionName, versionString] = toolboxVersion();
toml = readlines( "matlab.toml" );
versionLine = toml(startsWith( toml, "version = " ));
tomlVersion = strip( extractAfter( versionLine, "version = " ), ...
    "both", """" );
assert( isscalar( tomlVersion ) && versionString == tomlVersion, ...
    "buildfile:checkVersion:VersionPackageMismatch", ...
    "%s version %s (from Contents.m) does not " + ...
    "match the package version in matlab.toml.", ...
    versionName, versionString )

end % checkVersion

function versionPackage( ~ )
%VERSIONPACKAGE Ensure the package version matches the release tag.

if strcmp( getenv( "GITHUB_ACTIONS" ), "true" )
    [versionName, versionString] = toolboxVersion();
    ref = string( getenv( "GITHUB_REF" ) );
    gitTagNumber = extractAfter( ref, "refs/tags/v" );
    assert( versionString == gitTagNumber, ...
        "buildfile:versionPackage:VersionTagMismatch", ...
        "%s package version %s (from Contents.m) does not " + ...
        "match the current Git tag number (%s).", ...
        versionName, versionString, gitTagNumber )
end % if

end % versionPackage

function compileTask( c )
% Compile the web application.

projectRoot = c.Plan.RootFolder;
appFile = fullfile( projectRoot, "tbx", tbxname(), "apps", ...
    "MassSpringDamperApp.mlapp" );
simModel = fullfile( projectRoot, "tbx", tbxname(), "models", ...
    "MassSpringDamperModel.slx" );
opts = compiler.build.WebAppArchiveOptions( appFile );
opts.AdditionalFiles = simModel;
compiler.build.webAppArchive( opts );

end % compileTask

$ErrorActionPreference = 'Stop'

$projectRoot = Split-Path -Parent $MyInvocation.MyCommand.Path
$classes = Join-Path $projectRoot 'target\classes'
$checks = Join-Path $projectRoot 'target\access-checks'
$javac = Join-Path $env:JAVA_HOME 'bin\javac.exe'

if (-not (Test-Path -LiteralPath $classes)) {
    throw 'Сначала выполните mvn clean package.'
}

New-Item -ItemType Directory -Force -Path $checks | Out-Null

function Test-CompileResult($label, $relativePath, $source, $shouldCompile) {
    $file = Join-Path $checks $relativePath
    New-Item -ItemType Directory -Force -Path (Split-Path -Parent $file) | Out-Null
    Set-Content -LiteralPath $file -Value $source -Encoding utf8
    $output = & $javac -encoding UTF-8 -classpath $classes -d $checks $file 2>&1
    $exitCode = $LASTEXITCODE
    $passed = if ($shouldCompile) { $exitCode -eq 0 } else { $exitCode -ne 0 }
    "[$label] expectedCompile=$shouldCompile; exitCode=$exitCode; check=$passed"
    $output | ForEach-Object { "  $_" }
    if (-not $passed) {
        throw "Перевірка доступу '$label' дала неочікуваний результат."
    }
}

$samePackageValid = @'
package ua.edu.duikt.pr2.model;
class SamePackageValid {
    void check(Player player) {
        String level = player.level;
        int score = player.score;
        boolean online = player.online;
    }
}
'@

$samePackagePrivate = @'
package ua.edu.duikt.pr2.model;
class SamePackagePrivate {
    void check(Player player) {
        String nickname = player.nickname;
    }
}
'@

$otherPackageFields = @'
package ua.edu.duikt.pr2.app;
import ua.edu.duikt.pr2.model.Player;
class OtherPackageFields {
    void check(Player player) {
        String nickname = player.nickname;
        String level = player.level;
        int score = player.score;
        boolean online = player.online;
    }
}
'@

$finalReassignment = @'
package ua.edu.duikt.pr2.app;
class FinalReassignment {
    void check() {
        final int id = 5;
        id = 6;
    }
}
'@

Test-CompileResult 'same-package-visible' 'same\SamePackageValid.java' $samePackageValid $true
Test-CompileResult 'same-package-private' 'same\SamePackagePrivate.java' $samePackagePrivate $false
Test-CompileResult 'other-package-fields' 'other\OtherPackageFields.java' $otherPackageFields $false
Test-CompileResult 'final-reassignment' 'final\FinalReassignment.java' $finalReassignment $false

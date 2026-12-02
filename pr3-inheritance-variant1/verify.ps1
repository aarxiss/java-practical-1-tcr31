param(
    [string]$JavaHome = $env:JAVA_HOME,
    [string]$MavenCommand
)

$ErrorActionPreference = 'Stop'

$project = Split-Path -Parent $MyInvocation.MyCommand.Path
$javaCommand = Get-Command java.exe -ErrorAction SilentlyContinue
if (-not $JavaHome -and $javaCommand) {
    $JavaHome = Split-Path (Split-Path $javaCommand.Source -Parent) -Parent
}
if (-not $JavaHome -or -not (Test-Path (Join-Path $JavaHome 'bin\java.exe'))) {
    throw 'Set JAVA_HOME to a JDK 21 installation.'
}
if (-not $MavenCommand) {
    $mavenCommandInfo = Get-Command mvn.cmd -ErrorAction SilentlyContinue
    if ($mavenCommandInfo) { $MavenCommand = $mavenCommandInfo.Source }
}
if (-not $MavenCommand -or -not (Test-Path $MavenCommand)) {
    throw 'Add Maven to PATH or pass -MavenCommand with the path to mvn.cmd.'
}
$env:JAVA_HOME = (Resolve-Path $JavaHome).Path
$env:PATH = "$env:JAVA_HOME\bin;$env:PATH"

Push-Location $project
try {
    & $MavenCommand -B clean package *> (Join-Path $project 'build-output.txt')
    if ($LASTEXITCODE -ne 0) { throw "Maven завершився з кодом $LASTEXITCODE" }

    $jar = Join-Path $project 'target\java-practical-3-transport-1.0.0.jar'
    $java = Join-Path $env:JAVA_HOME 'bin\java.exe'
    $runPath = Join-Path $project 'target\run-utf8.txt'
    $process = Start-Process -FilePath $java -ArgumentList "-Dfile.encoding=UTF-8 -Dsun.stdout.encoding=UTF-8 -jar `"$jar`"" -RedirectStandardOutput $runPath -Wait -PassThru
    if ($process.ExitCode -ne 0) { throw "Приклад завершився з кодом $($process.ExitCode)" }
    $run = [IO.File]::ReadAllText($runPath, [Text.Encoding]::UTF8)
    [IO.File]::WriteAllText((Join-Path $project 'run-output.txt'), $run, [Text.UTF8Encoding]::new($false))

    $required = @(
        '[Transport] конструктор: Toyota',
        '[Car] конструктор: Toyota',
        'car.label: Автомобіль',
        'car.describe(): Базовий транспорт: Toyota -> автомобіль, кількість місць: 4',
        'vehicle.label: Toyota',
        'vehicle.describe(): Базовий транспорт: Toyota -> автомобіль, кількість місць: 4',
        'motorcycle.label: Honda',
        'motorcycle.describe(): Базовий транспорт: Honda -> мотоцикл, двигун 500 см³'
    )
    foreach ($line in $required) {
        if (-not $run.Contains($line)) { throw "У виводі немає очікуваного рядка: $line" }
    }

    $temp = Join-Path $project 'target\negative-checks'
    New-Item -ItemType Directory -Force -Path $temp | Out-Null
    $classes = Join-Path $project 'target\classes'
    $withoutSuper = Join-Path $temp 'MissingSuper.java'
    @'
package checks;
import ua.edu.duikt.pr3.model.Transport;
class MissingSuper extends Transport {
    MissingSuper() { }
}
'@ | Set-Content -Encoding UTF8 $withoutSuper
    & "$env:JAVA_HOME\bin\javac.exe" -encoding UTF-8 -classpath $classes -d $temp $withoutSuper 2>&1 | Set-Content -Encoding UTF8 (Join-Path $temp 'missing-super.txt')
    if ($LASTEXITCODE -eq 0) { throw 'Очікувалася помилка компіляції без super(...)' }

    $wrongAssignment = Join-Path $temp 'WrongAssignment.java'
    @'
package checks;
import ua.edu.duikt.pr3.model.Car;
import ua.edu.duikt.pr3.model.Transport;
class WrongAssignment {
    Car car = new Transport("Base");
}
'@ | Set-Content -Encoding UTF8 $wrongAssignment
    & "$env:JAVA_HOME\bin\javac.exe" -encoding UTF-8 -classpath $classes -d $temp $wrongAssignment 2>&1 | Set-Content -Encoding UTF8 (Join-Path $temp 'wrong-assignment.txt')
    if ($LASTEXITCODE -eq 0) { throw 'Очікувалася помилка компіляції Base → Derived' }

    $run | Write-Output
    'PASS: збірка, запуск, порядок конструкторів, поліморфізм і дві очікувані помилки компіляції.' | Write-Output
}
finally {
    Pop-Location
}

<!doctype html>
<html lang="en">
<head>
    <meta charset="utf-8">
    <title>Maven Profiler Report </title>
    <style>
        body {
            padding: 30px 50px;
        }
        h1 {
            font-size: 160%;
            margin-bottom: 10px;
        }
        h2 {
            font-size: 120%;
        }
        table {
            min-width: 350px;
            border-collapse: collapse;
        }
        th, table {
            border-bottom: solid #d0d0d0 1px;
        }
        th {
            text-align: left;
            white-space: nowrap;
            padding-left: 6em;
        }
        th:first-child {
            padding-left: 0;
        }
        td {
            white-space: nowrap;
            padding-left: 6em;
            padding-top: 5px;
            padding-bottom: 5px;
        }
        td:first-child {
            padding-left: 0;
        }
        td.time, th.time {
            text-align: right;
        }
        footer {
            margin-top: 100px;
            font-size: 80%;
            white-space: nowrap;
        }
        footer, footer a {
            color: #a0a0a0;
        }
    </style>
</head>
<body>
    <section>
        <h1>Modern Java/JVM build practices (16.16 s)</h1>
        <p>Run <b>install</b> on 2024/05/30 08:47:50 with parameters: {}</p>

        
        <article>
            <h2>Modern Java/JVM build practices (16.15 s)</h2>
            <table>
                <thead>
                <th>Plugin execution</th>
                <th class="time">Duration</th>
                </thead>
                <tbody>
                
                <tr>
                    <td>org.owasp:dependency-check-maven:9.2.0:check {execution: default}</td>
                    <td class="time">7.358 s</td>
                </tr>
                
                <tr>
                    <td>com.github.spotbugs:spotbugs-maven-plugin:4.8.5.0:spotbugs {execution: spotbugs}</td>
                    <td class="time">2.616 s</td>
                </tr>
                
                <tr>
                    <td>org.apache.maven.plugins:maven-surefire-plugin:3.2.5:test {execution: default-test}</td>
                    <td class="time">1.472 s</td>
                </tr>
                
                <tr>
                    <td>org.pitest:pitest-maven:1.16.1:mutationCoverage {execution: mutation-testing}</td>
                    <td class="time">1.142 s</td>
                </tr>
                
                <tr>
                    <td>org.apache.maven.plugins:maven-pmd-plugin:3.22.0:pmd {execution: pmd}</td>
                    <td class="time">991.8 ms</td>
                </tr>
                
                <tr>
                    <td>org.apache.maven.plugins:maven-checkstyle-plugin:3.3.1:check {execution: validate}</td>
                    <td class="time">592.0 ms</td>
                </tr>
                
                <tr>
                    <td>org.apache.maven.plugins:maven-failsafe-plugin:3.2.5:integration-test {execution: default}</td>
                    <td class="time">539.2 ms</td>
                </tr>
                
                <tr>
                    <td>org.apache.maven.plugins:maven-jdeps-plugin:3.1.2:jdkinternals {execution: default}</td>
                    <td class="time">319.9 ms</td>
                </tr>
                
                <tr>
                    <td>org.apache.maven.plugins:maven-assembly-plugin:3.7.1:single {execution: default}</td>
                    <td class="time">304.3 ms</td>
                </tr>
                
                <tr>
                    <td>org.apache.maven.plugins:maven-jdeps-plugin:3.1.2:test-jdkinternals {execution: default}</td>
                    <td class="time">211.8 ms</td>
                </tr>
                
                <tr>
                    <td>org.apache.maven.plugins:maven-jar-plugin:3.4.1:jar {execution: default-jar}</td>
                    <td class="time">85.59 ms</td>
                </tr>
                
                <tr>
                    <td>org.jacoco:jacoco-maven-plugin:0.8.12:report {execution: coverage-report}</td>
                    <td class="time">65.68 ms</td>
                </tr>
                
                <tr>
                    <td>org.apache.maven.plugins:maven-enforcer-plugin:3.4.1:enforce {execution: default}</td>
                    <td class="time">60.73 ms</td>
                </tr>
                
                <tr>
                    <td>org.apache.maven.plugins:maven-pmd-plugin:3.22.0:cpd {execution: cpd}</td>
                    <td class="time">51.25 ms</td>
                </tr>
                
                <tr>
                    <td>org.apache.maven.plugins:maven-compiler-plugin:3.13.0:compile {execution: default-compile}</td>
                    <td class="time">40.36 ms</td>
                </tr>
                
                <tr>
                    <td>org.apache.maven.plugins:maven-install-plugin:3.1.1:install {execution: default-install}</td>
                    <td class="time">31.43 ms</td>
                </tr>
                
                <tr>
                    <td>org.jacoco:jacoco-maven-plugin:0.8.12:prepare-agent {execution: prepare-coverage}</td>
                    <td class="time">28.67 ms</td>
                </tr>
                
                <tr>
                    <td>org.apache.maven.plugins:maven-failsafe-plugin:3.2.5:verify {execution: default}</td>
                    <td class="time">22.26 ms</td>
                </tr>
                
                <tr>
                    <td>com.github.spotbugs:spotbugs-maven-plugin:4.8.5.0:check {execution: default}</td>
                    <td class="time">21.50 ms</td>
                </tr>
                
                <tr>
                    <td>org.gaul:modernizer-maven-plugin:2.9.0:modernizer {execution: default}</td>
                    <td class="time">20.35 ms</td>
                </tr>
                
                <tr>
                    <td>org.apache.maven.plugins:maven-resources-plugin:3.3.1:resources {execution: default-resources}</td>
                    <td class="time">15.19 ms</td>
                </tr>
                
                <tr>
                    <td>org.jacoco:jacoco-maven-plugin:0.8.12:check {execution: check-coverage}</td>
                    <td class="time">10.69 ms</td>
                </tr>
                
                <tr>
                    <td>org.apache.maven.plugins:maven-compiler-plugin:3.13.0:testCompile {execution: default-testCompile}</td>
                    <td class="time">5.549 ms</td>
                </tr>
                
                <tr>
                    <td>org.apache.maven.plugins:maven-resources-plugin:3.3.1:testResources {execution: default-testResources}</td>
                    <td class="time">1.564 ms</td>
                </tr>
                
                <tr>
                    <td>org.apache.maven.plugins:maven-pmd-plugin:3.22.0:check {execution: default}</td>
                    <td class="time">1.347 ms</td>
                </tr>
                
                <tr>
                    <td>org.apache.maven.plugins:maven-pmd-plugin:3.22.0:cpd-check {execution: default}</td>
                    <td class="time">1.101 ms</td>
                </tr>
                
                </tbody>
            </table>
        </article>
        

        
    </section>

    <footer>Generated by <a href="https://github.com/jcgay/maven-profiler">maven-profiler</a>.</footer>
</body>
</html>

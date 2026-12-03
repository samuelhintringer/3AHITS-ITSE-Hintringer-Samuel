||SYT-B Windows Labor<br>Übung 03|~~W~~<br>Brau|~~H~~<br>nau|
|---|---|---|---|
|**Klasse:**<br>3AHITS|**Verfasser/in:**<br>**Gruppe:**<br>Maximilian Joszt<br>1|Übung am:<br>04.11.2026|Abgabe am:<br>10.11.2026|
|Übung: In|stallation und Konfiguration - Windows 10 Client 2|||



# **Installation und Konfiguration Windows 10 Clients** 

## **1 Einführung** 

Im Laufe des Schuljahres soll eine Windowsdomäne aufgebaut und laufend mit zusätzlichen Systemen und Services erweitert werden. Diese Windows Domäne wird in einer virtuellen Umgebung aufgebaut und konfiguriert. Dabei gelten die Netzwerkvorgaben aus dem jeweiligen Labornetz. Eine Übersicht der Hosts ist in der folgenden Netzwerktopologie dargestellt. 

## **2 Netzwerktopologie** 

#### LABORNETZ: labxxx 



<!-- Start of picture text -->
Internet<br>Host: ext. DNS-Server<br>A1: IP 195.3.96.67<br>Host: W2K22-1 Host: W2K22-2<br>Rolle: DomainController 1 Rolle: DomainController 2<br>Domäne: labxx.local Domäne: labxx.local<br>IP: 192.168.xxx.21 IP: 192.168.xxx.22 Host: INET-Router<br>Subnet: 255.2$5.255.0 Subnet: 255.2$5.255.0 Rolle: Perimeter<br>Gateway: 192.168.xxx.254 Gateway: 192.168.xxx.254 IP: 192.168.xxx.254<br>Subnet: 255.255.255.0<br>Gateway: ISP-Gateway<br>-192.168.xxx.0/24-<br>Host: W10-1 Host: W10-2<br>Rolle: Domain Client Rolle: Domain Client<br>IP: 192.168.xxx.11 IP: 192.168.xxx.12<br>Subnet: 255.255.255.0 Subnet: 255.255.255.0<br>Gateway: 192.168.xxx.254 Gateway: 192.168.xxx.254<br>Domäne: labxx.local Domäne: labxx.local<br>DNS intern: 192.168.1.21 DNS intern: 192.168.1.21<br><!-- End of picture text -->

Günter Straßer 

Seite: 1 von 1 

v6 

## **3 Übungsaufgaben** 

### **3.1 Aufgabe 1: Installation Windows 10 Client | WIN10-2** 

Installation 2. Windows Client. Der Installationspfad soll in dem dafür vorgesehenen Verzeichnis festgelegt werden. 

Das Windows 10 ISO-File wird vom Übungsleiter zur Verfügung gestellt. 

##### **Installationstasks:** 

- Start vmware-Player 

- Konfiguration Vmware Systemparameter 

   - Hostname: W10-2 

   - Ablageort: C:\syt-b_labor_name\W10-2 

   - Prozessoren: 2 

   - RAM: 4 GB 

   - HDD: 40 GB 

   - Netzwerk: Custom – Vmnet0 

- Start der Installation | Host W10-2 

- Abschluss Installation + Neustart 

 Usernamen und Passwörter festlegen Bitte die Vorgaben beachten User: administrator Passwort: Win#Sys#admin10 User: sysadmin Passwort: Win#Sys#admin10 

- Netzwerkkonfiguration 

   - Hostname: W10-2 

   - `o` IP-Adresse: 192.168.xxx.12 /24 `o` Gateway: 192.168.xxx.254 `o` Arbeitsgruppe: Workgroup 

- Displayauflösung anpassen 

- Konfiguration: externer DNS-Server `o` DNS-Host: 1.1.1.1 

- Test Internet Connectivity 

- System auf den aktuellen Patchlevel aktualisieren 

- Abschließende Funktionstests 

- Installation der folgenden Anwendungen 

   - Google Chrome Internetbrowser 

<u>https://www.google.com/intl/de/chrome/</u> 

- Java Runtime <u>https://www.java.com/de/download/manual.jsp</u> 

- Putty Terminal Client <u>https://www.chiark.greenend.org.uk/~sgtatham/putty/latest.html</u> 

- Adobe Acrobat Reader <u>https://get.adobe.com/de/reader/?promoid=TTGWL47M</u> 

Günter Straßer 

Seite: 2 von 1 

v6 

# **Laborbericht – Übung 03** 

#### **1 Konfiguration des VMware Workstation Players** 

**1.** VMware Player starten und auf `Create a New Virtual Machine` klicken. 

**2.** Danach `I will install the operating system later` wählen und als Betriebssystem Windows bzw. Windows 10 auswählen. 

**3.** Den Namen `W10-2` eingeben und als Speicherort den dafür vorgesehenen Ordner (W10-2) im Laborverzeichnis auf C:\ wählen. 

**4.** Die Hardware der VM einstellen: `HDD = 40 GB, RAM = 4 GB, CPU = 2 Kerne` , Netzwerk auf `Custom – VMnet0` . 

**5.** Zum Schluss in den VM-Einstellungen unter CD/DVD bei Connection `Use ISO image file` auswählen und die im ISO-Ordner gespeicherte Windows-10-Datei wählen (aufpassen, dass man nicht die Server-ISO erwischt). 

#### **2 Konfiguration in der VM selbst** 

**1.** Die VM starten und Währung, Zeitformat und Tastaturlayout auf Deutsch stellen. 

**2.** Die Lizenzbedingungen akzeptieren und die `Custom Installation` auswählen; danach startet die VM neu. 

**3.** Nach dem Neustart `Domain join instead` wählen, damit man sich nicht mit einem Microsoft-Konto anmelden muss. 

**4.** Benutzername und Passwort festlegen ( `sysadmin` / `Win#Sys#admin10` ) und die restlichen Fragen ablehnen. 

#### **3 Netzwerkeinstellungen** 

**1.** In den Netzwerkadapter-Einstellungen (IPv4) die IP-Adresse auf `192.168.5.12` , die Subnetzmaske auf `255.255.255.0` , das Default Gateway auf `192.168.5.254` und den DNS-Server auf `1.1.1.1` setzen. 



<!-- Start of picture text -->
Internet Protocol Version 4 (TCP/IPv4) Properties ×<br>General<br>You can get IP settings assigned automatically if your network supports<br>this capability. Otherwise, you need to ask your network administrator<br>for the appropriate IP settings.<br>Obtain an IP address automatically<br>Use the following IP address:<br>IP address: 192.168. 5 . 12<br>Subnet mask: 255.255.255.0<br>Default gateway: 192.168. 5 .254<br>Obtain DNS server address automatically<br>Use the following DNS server addresses:<br>Preferred DNS server: 1 . 1 . 1 . 1<br>Alternative DNS server:<br>validate settings upon exit Advanced...<br>OK Cancel<br><!-- End of picture text -->

IP-Eingabe 

**2.** Danach orf.at und den DNS-Server anpingen, um zu überprüfen, ob die Internetverbindung und die Namensauflösung funktionieren. 



<!-- Start of picture text -->
C:\Users\sysadmin>ping orf.at<br>Pinging orf.at [194.232.104.3] with 32 bytes of data:<br>Reply from 194.232.104.3: bytes=32 time=6ms TTL=51<br>Reply from 194.232.104.3: bytes=32 time=6ms TTL=51<br>Reply from 194.232.104.3: bytes=32 time=6ms TTL=51<br>Reply from 194.232.104.3: bytes=32 time=243ms TTL=51<br>Ping statistics for 194.232.104.3:<br>Packets: Sent = 4, Received = 4, Lost = 0 (0% loss),<br>Approximate round trip times in milli-seconds:<br>Minimum = 6ms, Maximum = 243ms, Average = 65ms<br>C:\Users\sysadmin>ping 1.1.1.1<br>Pinging 1.1.1.1 with 32 bytes of data:<br>Reply from 1.1.1.1: bytes=32 time=6ms TTL=57<br>Reply from 1.1.1.1: bytes=32 time=6ms TTL=57<br>Reply from 1.1.1.1: bytes=32 time=6ms TTL=57<br>Reply from 1.1.1.1: bytes=32 time=7ms TTL=57<br>Ping statistics for 1.1.1.1:<br>Packets: Sent = 4, Received = 4, Lost = 0 (0% loss),<br>Approximate round trip times in milli-seconds:<br>Minimum = 6ms, Maximum = 7ms, Average = 6ms<br>Ping-Überprüfung<br><!-- End of picture text -->

#### **4 Bildschirm und Programme** 

**1.** Die Displayauflösung auf die passende Größe stellen ( `1440 × 900` ). 

**2.** Abschließend die vier vorgegebenen Programme installieren: Google Chrome, Java Runtime, PuTTY und Adobe Acrobat Reader. 



<!-- Start of picture text -->
Java Setup - Complete ×<br>Java<br>You have successfully installed Java<br>You will be prompted when Java updates are available. Always install updates to get the latest performance<br>and security improvements.<br>More about update settings<br><!-- End of picture text -->



<!-- Start of picture text -->
Close<br>PuTTY<br>App<br>Google Adobe<br>Chrome Acrobat<br><!-- End of picture text -->

Download-Überprüfung 


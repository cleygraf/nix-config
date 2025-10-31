#!/usr/bin/python3
import os, argparse 
import re
from glob import glob
from collections import defaultdict
from datetime import datetime

argParser = argparse.ArgumentParser()
argParser.add_argument("-p", "--pfad", help="Der Pfad zu den Rechnungen", default=os.path.expanduser("~") + "/Obsidian/cleygraf/6_Rechnungen")
argParser.add_argument("-j", "--jahr", type=int, help="Das zu verarbeitende Jahr", default=datetime.now().year)

args = argParser.parse_args()
path = args.pfad
jahr = args.jahr

jetzt = datetime.now()   
rechnungen = {}
summe = {}
total = 0
primaertags = ["Einnahmen", "Literatur", "Waren", "Software", "Hosting", "Arbeitsmittel", "Telefon", "Bewirtung", "Auto", "Versicherung", "Internet", "Reisen", "Porto", "Steuerberater"]

print("\nJahr: " + str(jahr))
print("Pfad: " + path + "\n")


filenames = glob( path + '/*.*')
for filename in filenames:
    # print (filename)
    rechnung_re = re.compile(r'(?P<datum>\d\d\d\d-\d\d-\d\d) (?P<verkaeufer>.*) - (?P<artikel>[^!]*) (?P<tag_text>!!.+) (?P<betrag>(-)?\d+[.,]\d\d)\.\w\w(\w)?')
    rechnung = rechnung_re.match(os.path.basename(filename))
    if rechnung:
        # print(rechnung.groupdict())
        tags_re = re.compile(r'!!\w+')
        tags = tags_re.findall(rechnung.groupdict().get('tag_text'))
        primaertag = tags[0].strip('!!')
        # Primaertag pruefen
        if not primaertag in primaertags:
            print ('Primaertag "' + primaertag +'" passt nicht: ' + rechnung.group(0))
            continue
        # Richtiges Jahr?
        re_datum = datetime.strptime(rechnung.groupdict().get('datum'), '%Y-%m-%d')
        if not re_datum.year == jahr:
            # print ('Uebersprungen, da als Jahr ' + str(jahr) + ' erwartet wird.(' + rechnung.group(0) + ')')
            continue
        # print ("Betrag" + rechnung.groupdict().get('betrag'))
        if primaertag in summe:
            summe[primaertag] = summe[primaertag] + float(rechnung.groupdict().get('betrag').replace(",", "."))
        else:
            summe[primaertag] = float(rechnung.groupdict().get('betrag').replace(",", "."))
        total = total + float(rechnung.groupdict().get('betrag').replace(",", "."))
        if not primaertag in rechnungen:
            rechnungen[primaertag] = {}
        if not os.path.basename(filename) in rechnungen[primaertag]:
            rechnungen[primaertag][os.path.basename(filename)] = {}
        rechnungen[primaertag][os.path.basename(filename)]['datum'] = rechnung.groupdict().get('datum')
        rechnungen[primaertag][os.path.basename(filename)]['verkaeufer'] = rechnung.groupdict().get('verkaeufer')
        rechnungen[primaertag][os.path.basename(filename)]['artikel'] = rechnung.groupdict().get('artikel')
        rechnungen[primaertag][os.path.basename(filename)]['tag_text'] = rechnung.groupdict().get('tag_text').replace("!!" + primaertag, "")
        rechnungen[primaertag][os.path.basename(filename)]['betrag'] = rechnung.groupdict().get('betrag').replace(",", ".")
    else:
        print ("Dateiname passt nicht: " + f'Dateiname: {os.path.basename(filename)}')

outfile = "Bilanz-" + str(jahr) + ".md"
print( "\nAusgabe nach: " + outfile + "\n")
f = open( path + "/" + outfile, "w")
f.write("Erzeugt am " + jetzt.strftime("%Y-%m-%d %H:%M:%S") + "\n")
f.write('\n')
f.write('---\n')
f.write('\n')

f.write('## Übersicht: Ausgaben und Einnahmen\n')
f.write('|Kategorie|Summe|\n')
f.write('|:---|---:|\n')
total_ausgaben = 0
for waren_key in sorted(rechnungen):
    if waren_key == 'Einnahmen':
        continue
    gessumme = -1 * float(summe[waren_key])
    total_ausgaben = total_ausgaben + gessumme
    gessumme_out = "€ {:,.2f}".format(gessumme)
    f.write('|[[#' + waren_key + ']]|' + gessumme_out + '|\n')
total_out = "€ {:,.2f}".format(-1 * total)
f.write('| **Summe Ausgaben** | **' + "€ {:,.2f}".format(total_ausgaben) + '** |\n')
f.write('| | |\n')
f.write('|[[#Einnahmen]]|' + "€ {:,.2f}".format(-1 * float(summe["Einnahmen"])) + '|\n')
f.write('| **Todal** | **' + total_out + '** |\n')
f.write('\n')
f.write('---\n')
f.write('\n')


for waren_key in sorted(rechnungen):
    summe_out = "€ {:,.2f}".format(-1 * summe[waren_key])
    f.write('### ' + waren_key + '\n')
    f.write('|Datum|Verkaeufer|Artikel|Preis|Bemerkung|\n')
    f.write('|:---|:---|:---|---:|:---|\n')
    for rechnungen_key in sorted(rechnungen[waren_key]):
        betrag = -1 * float(rechnungen[waren_key][rechnungen_key]['betrag'])
        betrag_out = "€ {:,.2f}".format(betrag)
        f.write('|' + rechnungen[waren_key][rechnungen_key]['datum'] + '|' + rechnungen[waren_key][rechnungen_key]['verkaeufer'] + '|' + rechnungen[waren_key][rechnungen_key]['artikel'] + '|' + betrag_out  + '|'+ rechnungen[waren_key][rechnungen_key]['tag_text'] + '|\n')
    f.write('| | | |**' + summe_out + '**| |\n')
    f.write('-> [[#Übersicht]]\n')
    f.write('\n')
    f.write('---\n')
    f.write('\n')

f.close()

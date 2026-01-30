echo "============================================================================================================"
echo "    Benvenuti nella configurazione dell'applicazione 'Classeviva Web App' per i sistemi operativi Linux."
echo "============================================================================================================"
echo ""
echo "============================================================================================================"
echo "Scegliere l'operazione da eseguire:"
read -p "(1) Installazione      (2) Rimozione pacchetti" operazione
echo "============================================================================================================"

clear

echo "============================================================================================================"
echo "    Benvenuti nella configurazione dell'applicazione 'Classeviva Web App' per i sistemi operativi Linux."
echo "============================================================================================================"
echo ""
echo "============================================================================================================"
echo "Scegliere il tipo di utenza:"
read -p "(1) Studente      (2) Famiglia      (3) Docente" utenza
echo "============================================================================================================"

clear

echo "============================================================================================================"
echo "    Benvenuti nella configurazione dell'applicazione 'Classeviva Web App' per i sistemi operativi Linux."
echo "============================================================================================================"
echo ""
echo "============================================================================================================"
echo "Installazione dei pacchetti necessari in corso..."
read -p "Premere [INVIO] per continuare"
echo "============================================================================================================"

sudo apt-get update
sudo apt-get install wget gdebi-core python3.14 -y && pip install pyside6 --break-system-packages

clear


if (operazione == 1)
    then
    echo "============================================================================================================"
    echo "    Benvenuti nella configurazione dell'applicazione 'Classeviva Web App' per i sistemi operativi Linux."
    echo "============================================================================================================"
    echo ""
    echo "============================================================================================================"
    echo "Avvio della procedura di installazione dell'applicazione 'Classeviva Web App'"
    read -p "Premere [INVIO] per continuare"
    echo "============================================================================================================"
    if (utenza == 1)
        then
        mkdir -p /home/$USER/.cvv/icons
        wget https://codeberg.org/veronne2010/classeviva_linuxwebapp/raw/branch/main/classeviva_webstudenti.py -O /home/$USER/.cvv/classeviva_webstudenti.py
        wget https://codeberg.org/veronne2010/classeviva_linuxwebapp/raw/branch/images/classeviva_studenti.png -O /home/$USER/.cvv/images/classeviva_studenti.png

        echo > /home/$USER/.local/share/applications/classeviva_webstudenti.desktop "
        [Desktop Entry]
        Name=Classeviva Web Studenti
        Exec=python3 /home/$USER/.cvv/classeviva_webstudenti.py
        Icon=/home/$USER/.cvv/icons/classeviva_studenti.png
        Type=Application
        Categories=Network;
        StartupNotify=true
        "
    fi
    if (utenza == 2)
        then
        mkdir -p /home/$USER/.cvv/icons
        wget https://codeberg.org/veronne2010/classeviva_linuxwebapp/raw/branch/main/classeviva_webfamiglia.py -O /home/$USER/.cvv/classeviva_webfamiglia.py
        wget https://codeberg.org/veronne2010/classeviva_linuxwebapp/raw/branch/images/classeviva_famiglia.png -O /home/$USER/.cvv/icons/classeviva_famiglia.png

        echo > /home/$USER/.local/share/applications/classeviva_webfamiglia.desktop "
        [Desktop Entry]
        Name=Classeviva Web Famiglia
        Exec=python3 /home/$USER/.cvv/classeviva_webfamiglia.py
        Icon=/home/$USER/.cvv/icons/classeviva_famiglia.png
        Type=Application
        Categories=Network;
        StartupNotify=true
        "
    fi  
        if (utenza == 3)
        then
        mkdir -p /home/$USER/.cvv/icons
        wget https://codeberg.org/veronne2010/classeviva_linuxwebapp/raw/branch/main/classeviva_webdocenti.py -O /home/$USER/.cvv/classeviva_webdocenti.py
        wget https://codeberg.org/veronne2010/classeviva_linuxwebapp/raw/branch/images/classeviva_docenti.png -O /home/$USER/.cvv/images/classeviva_docenti.png

        echo > /home/$USER/.local/share/applications/classeviva_webdocenti.desktop "
        [Desktop Entry]
        Name=Classeviva Web Studenti
        Exec=python3 /home/$USER/.cvv/classeviva_webdocenti.py
        Icon=/home/$USER/.cvv/icons/classeviva_docenti.png
        Type=Application
        Categories=Network;
        StartupNotify=true
        "
    fi
    echo "============================================================================================================"
    echo "    Benvenuti nella configurazione dell'applicazione 'Classeviva Web App' per i sistemi operativi Linux."
    echo "============================================================================================================"
    echo ""
    echo "============================================================================================================"
    echo "Procedura di installazione dell'applicazione 'Classeviva Web App' completata con successo!"
    read -p "Premere [INVIO] per continuare"
    echo "============================================================================================================"
    exit 0
fi

elif (operazione == 2)
    then
    echo "============================================================================================================"
    echo "    Benvenuti nella configurazione dell'applicazione 'Classeviva Web App' per i sistemi operativi Linux."
    echo "============================================================================================================"
    echo ""
    echo "============================================================================================================"
    echo "Avvio della procedura di rimozione dell'applicazione 'Classeviva Web App'"
    read -p "Premere [INVIO] per continuare"
    echo "============================================================================================================"
    rm -rf /home/$USER/.cvv
    rm -rf /home/$USER/.local/share/applications/classeviva*
    clear
    echo "============================================================================================================"
    echo "    Benvenuti nella configurazione dell'applicazione 'Classeviva Web App' per i sistemi operativi Linux."
    echo "============================================================================================================"
    echo ""
    echo "============================================================================================================"
    echo "Procedura di rimozione dell'applicazione 'Classeviva Web App' completata con successo!"
    read -p "Premere [INVIO] per continuare"
    echo "============================================================================================================"
    exit 0
fi

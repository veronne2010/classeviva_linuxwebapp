echo "===================================================================================================="
echo "Benvenuti nella configurazione dell'applicazione 'Classeviva Web App' per i sistemi operativi Linux."
echo "===================================================================================================="
echo ""
echo "===================================================================================================="
echo "Scegliere l'operazione da eseguire:"
read -p "(1) Installazione      (2) Aggiornamento      (3) Rimozione pacchetti" operatione
echo "===================================================================================================="

clear

echo "===================================================================================================="
echo "Benvenuti nella configurazione dell'applicazione 'Classeviva Web App' per i sistemi operativi Linux."
echo "===================================================================================================="
echo ""
echo "===================================================================================================="
echo "Scegliere il tipo di utenza:"
read -p "(1) Studente      (2) Famiglia      (3) Docente" utenza
echo "===================================================================================================="

clear

echo "===================================================================================================="
echo "Benvenuti nella configurazione dell'applicazione 'Classeviva Web App' per i sistemi operativi Linux."
echo "===================================================================================================="
echo ""
echo "===================================================================================================="
echo "Installazione dei pacchetti necessari in corso..."
read -p "Premere [INVIO] per continuare"
echo "===================================================================================================="

sudo apt-get update
sudo apt-get install wget gdebi-core python3.14 -y && pip install pyside6 --break-system-packages

clear

echo "===================================================================================================="
echo "Benvenuti nella configurazione dell'applicazione 'Classeviva Web App' per i sistemi operativi Linux."
echo "===================================================================================================="
echo ""
echo "===================================================================================================="
echo "Avvio della procedura di installazione dell'applicazione 'Classeviva Web App'"
read -p "Premere [INVIO] per continuare"
echo "===================================================================================================="

if (operazione == 1)
    then
    if (utenza == 1)
        then
        mkdir -p /home/$USER/.cvv/icons
        wget https://codeberg.org/veronne2010/classeviva_linuxwebapp/raw/branch/main/classeviva_webstudenti.py -O /home/$USER/.cvv/classeviva_webstudenti.py
        wget https://codeberg.org/veronne2010/classeviva_linuxwebapp/raw/branch/images/classeviva_webstudenti.py -O /home/$USER/.cvv/classeviva_webstudenti.py

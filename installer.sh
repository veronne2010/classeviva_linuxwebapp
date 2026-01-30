echo "===================================================================================================="
echo "Benvenuti nella configurazione dell'applicazione 'Classeviva Web App' per i sistemi operativi Linux."
echo "===================================================================================================="
echo ""
echo "===================================================================================================="
echo "Scegliere l'operazione da eseguire:"
echo ""
read -p "(1) Installazione      (2) Aggiornamento      (3) Rimozione pacchetti" operatione
echo "===================================================================================================="


clear

echo "===================================================================================================="
echo "Benvenuti nella configurazione dell'applicazione 'Classeviva Web App' per i sistemi operativi Linux."
echo "===================================================================================================="
echo ""
echo "===================================================================================================="
echo "Scegliere il tipo di utenza:"
echo ""
read -p "(1) Studente      (2) Famiglia      (3) Docente" utenza
echo "===================================================================================================="

clear

echo "===================================================================================================="
echo "Benvenuti nella configurazione dell'applicazione 'Classeviva Web App' per i sistemi operativi Linux."
echo "===================================================================================================="
echo ""
echo "===================================================================================================="
echo "Installazione dei pacchetti necessari in corso..."
echo ""
read -p "Premere [INVIO] per continuare"
echo "===================================================================================================="

sudo apt-get update
sudo apt-get install wget gdebi-core python3.14 -y && pip install pyside6 --break-system-packages

clear


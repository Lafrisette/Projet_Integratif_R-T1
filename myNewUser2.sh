#!/bin/bash

IFS=','
shell='/bin/bash' #Pour que shell soit tout le temps le mm chemin
while read -r nom prenom groupe password email login id #Lire la ligne et affecte les emplacements 
    
    do
        home="/ftp/$login" #pour definir le chemin du dossier de chaque user

        id $login &> /dev/null 

        present=$?

        if [ $present -ne 0 ]; then

                ./myNewUser1.sh $nom $login $password $home $shell $groupe #La fonction est utiliser avec les parametre affecter

        fi
done < <(tail -n +2 utilisateur.csv) #lecture du fichier csv (elle seffectue en premier mais est mise en dernier, logique de bash :) ...) 







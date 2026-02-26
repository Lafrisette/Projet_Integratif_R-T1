#!/bin/bash


if [ "$#" -ne 6 ]; then
  echo "Usage : $0 NOM LOGIN PASSWORD /home/mendyt /bin/bash groupe"
  exit 0
fi

id $2 &>/dev/null; #envoie message dans le void

present=$? #code d'erreur 0 pas derreur ou 1 erreur

if [ $present -ne 0 ]; then
  if ! getent group "$6" > /dev/null; then #si le groupe nexiste pas creation du groupe 
    echo "Création du groupe '$6'"
    groupadd "$6"
    useradd -m -d "$4" -s "$5" -g "$6" "$2"
    chmod 755 "$4"
    echo "$2:$3" | chpasswd
  else
    useradd -m -d "$4" -s "$5" -g "$6" "$2"
    chmod 755 "$4"
    echo "$2:$3" | chpasswd
  fi
  echo "Utilisateur $2 ($1) créé."
else
  echo "L'utilisateur '$2' existe déjà."
fi

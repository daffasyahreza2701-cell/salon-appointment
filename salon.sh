#!/bin/bash
# This is a script for making appointments in the salon
PSQL="psql --username=freecodecamp --dbname=salon --tuples-only --no-align -c" 
echo -e "\n~~Princess Salon~~\n"
echo -e "\nWelcome to Princess Salon! How can we help you?\n"
# Read the services (MAIN MENU)
  MAIN_MENU() {
    if [[ $1 ]]
    then
      echo -e "\n$1"
    fi

    $PSQL "SELECT service_id, name FROM services" | while IFS="|" read SERVICE_ID SERVICE_NAME
  do
    echo "$SERVICE_ID) $SERVICE_NAME"
  done
  read SERVICE_ID_SELECTED

  SERVICE_ID=$($PSQL "SELECT service_id FROM services WHERE service_id= $SERVICE_ID_SELECTED")
  SERVICE_NAME=$($PSQL "SELECT name FROM services WHERE service_id= $SERVICE_ID_SELECTED")
      if [[ -z $SERVICE_NAME ]]
        then
        MAIN_MENU "Sorry we don't have that here"
        return
      fi

  echo -e "\nWhat's your phone number?"
  read CUSTOMER_PHONE

CUSTOMER_NAME=$($PSQL "SELECT name FROM customers WHERE phone= '$CUSTOMER_PHONE'")

  if [[ -z $CUSTOMER_NAME ]]
    then 
    echo -e "\nWrite down your name sweetheart"
    read CUSTOMER_NAME

    INSERT_CUSTOMER_RESULT=$($PSQL "INSERT INTO customers(phone, name) VALUES('$CUSTOMER_PHONE', '$CUSTOMER_NAME')")
  fi

CUSTOMER_ID=$($PSQL "SELECT customer_id FROM customers WHERE phone= '$CUSTOMER_PHONE'")

    echo -e "\nWhat time would be best for the appointment?"
    read SERVICE_TIME
    
    INSERT_SERVICE_TIME=$($PSQL "INSERT INTO appointments( customer_id, service_id, time) VALUES($CUSTOMER_ID, $SERVICE_ID, '$SERVICE_TIME')")

    echo -e "\nI have put you down for a $SERVICE_NAME at $SERVICE_TIME, $CUSTOMER_NAME."
}
  MAIN_MENU
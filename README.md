# Desafio Backend Picpay

Test link: [Desafio Backend Picpay](https://github.com/PicPay/picpay-desafio-backend)

## Stack

- Darto (Framework Web)
- Dartonic (ORM) (SQLITE)
- Zard (Validator)

## Architecture

- Clean Arch + DDD + SOLID

## Requeriments

- User must have: fullname, document, email, password and type.
- Document and Password must be unique.
- Types of users: commun and merchant.
- Commun users can to send money for merchant and others commun users.
- Merchant users can not be send money.
- Before send money check if user have balance.
- Chekc authorize service is success, if failure must be rollback transfer, GET https://util.devi.tools/api/v2/authorize.
- Transfer service must be a transaction.
- After approved transfer call the route to send notification with POST https://util.devi.tools/api/v1/notify

## Endpoint HTTP

```json
### CREATE USER
POST http://localhost:3000/users
Content-Type: application/json

{
    "fullname": "John Doe",
    "email": "johdoe@mail.com",
    "password": "123456",
    "document": "01234567891",
    "type": "merchant",
    "balance": 500.0
}


### LIST USERS
GET http://localhost:3000/users


### TRANSFER

POST http://localhost:3000/transfer
Content-Type: application/json

{
    "payer": "bcdb051d-c6f3-40af-8034-6b84fcbc48f8",
    "payee": "52050007-8b5b-4c97-8d58-8d006b7bdd20",
    "value": 400.0
}}
```

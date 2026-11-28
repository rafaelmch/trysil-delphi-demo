# Trysil Delphi Demo

A Delphi demo exploring typed database access with [Trysil](https://davidlastrucci.github.io/Trysil/), an ORM for Delphi created by **David Lastrucci**.

This project demonstrates mapping a Delphi class to a database table, loading customers into a grid, and handling a stale update with two Trysil contexts.

## Requirements

- Embarcadero RAD Studio / Delphi 13 Florence (the version used for this project)
- Trysil installed. This demo was developed with Trysil 2.1.0.
- A locally configured Firebird database connection named `CartSysTrysil`

## Run the demo

1. Set up Trysil and the Firebird connection for your local environment.
2. Open `source/Trysil_RafaelHassegawa.dproj` in Delphi.
3. Build and run the project.

The CartSys database is not included. Configure your own test database and keep local connection credentials out of this repository.

## Demonstrations

- Mapping a `TCustomer` class to the customer table with Trysil attributes.
- Loading customers through Trysil into a `TFDMemTable` displayed in a `TDBGrid`.
- Demonstrating optimistic concurrency with two contexts: one update succeeds, and a stale update is rejected.

**Important:** The concurrency demo updates the customer with ID 38. Run it only against a test database.

## Credits

Trysil was created by David Lastrucci. Visit the [official Trysil project page](https://davidlastrucci.github.io/Trysil/).

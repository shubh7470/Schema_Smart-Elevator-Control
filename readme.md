# Smart Elevator Control

Smart Elevator Control ek database-first project hai jo multi-building elevator management system ko model karta hai. Isme buildings, floors, elevators, requests, assignments, ride logs, aur maintenance logs ka complete relational design diya gaya hai.

## Project Objective

Is schema ka goal hai:

- Multiple buildings aur unke floors ko manage karna.
- Elevator shafts aur elevators ka mapping maintain karna.
- User floor requests ko track karna.
- Requests ko elevator se assign karna.
- Ride history aur maintenance history ko log karna.

## Project Structure

- `index.sql`: Core schema definition (DB model style syntax).
- `schema_image.png`: Schema diagram preview.
- `readme.md`: Project documentation.

## High-Level Data Model

Main entities:

- `buildings`: Building master details.
- `floors`: Har building ke floors.
- `elevator_shafts`: Building ke shaft containers.
- `elevators`: Actual elevators with capacity and active status.
- `elevators_floors`: Elevator-to-floor accessibility mapping.
- `elevator_status`: Realtime status (idle, moving, maintenance, disabled).
- `floor_requests`: Passenger ride requests (source, destination, direction, status).
- `ride_assignments`: Request to elevator assignment.
- `ride_logs`: Completed/failed rides ka history.
- `maintenance_logs`: Elevator issue and resolution tracking.

## Core Relationships

- One building -> many floors.
- One building -> many elevator shafts.
- One building -> many elevators.
- One shaft -> many elevators.
- Many-to-many: elevators <-> floors (via `elevators_floors`).
- One floor request -> one assignment (logical flow).
- One elevator -> many assignments, ride logs, and maintenance logs.

## Request Lifecycle

1. User source aur destination floor choose karta hai.
2. Entry `floor_requests` me `pending` status ke saath create hoti hai.
3. Scheduling logic kisi available elevator ko select karta hai.
4. Mapping `ride_assignments` me store hoti hai.
5. Ride start/end events `ride_logs` me save hote hain.
6. Completion par request status `completed` ho jata hai.

## Elevator Status Flow

Possible status values:

- `idle`
- `moving`
- `maintenance`
- `disabled`

Ye status transitions operations monitoring aur dispatch decisions ke liye important hain.

## Diagram

![Smart Elevator Schema](schema_image.png)

## Notes

- `index.sql` currently model-definition style me hai (strict PostgreSQL DDL nahi).
- Agar aapko production DB setup chahiye ho, to is model ko actual `CREATE TABLE` statements me convert kiya ja sakta hai.


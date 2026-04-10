buildings [icon: user, color: blue] {
  id serial pk
   name VARCHAR(100) NOT NULL,
  address TEXT,
  city VARCHAR(50),
  createdAt timestamp
  updatedAt timestamp
}

floors [icon: users, color: blue] {
  id serial pk
 floor_number INT
 buildings_id int fk
}
buildings.id < floors.buildings_id

elevator_shafts [icon: home] {
  id serial pk
  buildings_id int fk
  shaft_code varchar(50)

}
elevator_shafts.buildings_id > buildings.id

elevators [icon: folder] {
  id serial pk
  buildings_id int fk
  shaft_id int fk
  elevator_code varchar(50)
  capacity int
  installed_at date
  isactive boolean

}
buildings.id < elevators.buildings_id
elevator_shafts.id - elevators.shaft_id

elevators_floors [ color: green] {
  id serial pk
  elevator_id int fk
  floor_id int fk

}
elevators.id <> elevators_floors.elevator_id

elevator_status { 
  id SERIAL Pk,
  elevator_id INT fk,
  status enum ('idle', 'moving', 'maintenance', 'disabled')
  current_floor_id INT fk
  updatedAt TIMESTAMP 
}
floor_requests {  
  id SERIAL pk,
  building_id INT fk
  source_floor_id INT fk
  destination_floor_id INT fk
  direction enum CHECK (direction IN ('up', 'down')),
  status enum ('pending', 'assigned', 'completed', 'cancelled') 
}
floors.id < floor_requests.source_floor_id
floors.id <> elevators_floors.floor_id
floors.id < floor_requests.destination_floor_id

ride_assignments{
  id serail pk
  request_id int fk
  elevator_id int fk

}
floor_requests.id < ride_assignments.request_id

ride_logs {
  id SERIAL PK
  elevator_id INT FK
  request_id INT FK
  start_floor_id INT FK
  end_floor_id INT FK
  start_time TIMESTAMP
  end_time TIMESTAMP
  status ENUM('completed', 'failed')
}
elevators.id < ride_logs.elevator_id
floors.id < ride_logs.start_floor_id
floors.id < ride_logs.end_floor_id

maintenance_logs {
  id SERIAL PK
  elevator_id INT FK
  issue_description TEXT
  status ENUM('open','in_progress','resolved')
  started_at TIMESTAMP
  resolved_at TIMESTAMP
}
elevators.id < maintenance_logs.elevator_id
elevators.id < ride_assignments.elevator_id
buildings.id < floor_requests.building_id
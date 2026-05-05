create database bt3;
 use bt3;

create table Drivers(
 id INT PRIMARY KEY AUTO_INCREMENT,
    name VARCHAR(100),
    status VARCHAR(20),        
    trust_score INT,           
    distance_km DECIMAL(4,2)
);

INSERT INTO Drivers (name, status, trust_score, distance_km) VALUES
('A', 'AVAILABLE', 90, 1.0),
('B', 'AVAILABLE', 85, 1.0),
('C', 'AVAILABLE', 70, 0.5),   
('D', 'BUSY', 95, 0.8),        
('E', 'AVAILABLE', 88, 1.5),   
('F', 'AVAILABLE', -5, 0.4);   

select * from Drivers
where status ='AVAILABLE' and trust_score > 80
order by distance_km asc ,trust_score desc
limit 1;
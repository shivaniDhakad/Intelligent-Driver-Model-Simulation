%% Load Traffic Data
trafficData = readtable('vehicle_position_data.xlsx');
trafficData = table2array(trafficData(:,2:3));

%% Extracting Data
time = 60*trafficData(1:31, 1);
position1 = trafficData(1:31, 2); % Position data for Vehicle 1
position2 = trafficData(32:62, 2); % Position data for Vehicle 2
position3 = trafficData(63:end, 2); % Position data for Vehicle 3
deltat = 60;
startIdx = 1;
endIdx = size(position1,1);

%% Position (m) v/s Time (s)
grid on;
figure(1);
plot(time, position1, 'r',...
    time, position2, 'g',...
    time, position3, 'b');
xlabel('Time (s)'); % Label x-axis
ylabel('Position (m)'); % Label y-axis
legend('Vehicle 1', 'Vehicle 2', 'Vehicle 3');
title('Position v/s Time');

%% Speed (m/s) v/s Time (s)
speed1 = (position1(startIdx+2:endIdx) - position1(startIdx:endIdx-2))/(2*deltat); % Speed data for Vehicle 1
speed2 = (position2(startIdx+2:endIdx) - position2(startIdx:endIdx-2))/(2*deltat); % Speed data for Vehicle 2
speed3 = (position3(startIdx+2:endIdx) - position3(startIdx:endIdx-2))/(2*deltat); % Speed data for Vehicle 3
figure(2);
plot(time(2:end-1), speed1, 'r',...
    time(2:end-1), speed2, 'g',...
    time(2:end-1), speed3, 'b');
xlabel('Time (s)'); % Label x-axis
ylabel('Speed (m/s)'); % Label y-axis
legend('Vehicle 1', 'Vehicle 2', 'Vehicle 3'); % Add legend
title('Speed v/s Time'); % Add title

%% Acceleration (m/s^2) v/s Time (s)
acc1 = (position1(startIdx+2:endIdx) - 2*position1(startIdx+1:endIdx-1) + position1(startIdx:endIdx-2))/(deltat^2); % Acceleration data for Vehicle 1
acc2 = (position2(startIdx+2:endIdx) - 2*position2(startIdx+1:endIdx-1) + position2(startIdx:endIdx-2))/(deltat^2); % Acceleration data for Vehicle 2
acc3 = (position3(startIdx+2:endIdx) - 2*position3(startIdx+1:endIdx-1) + position3(startIdx:endIdx-2))/(deltat^2); % Acceleration data for Vehicle 3

figure(3);
plot(time(2:end-1), acc1, 'r',...
    time(2:end-1), acc2, 'g',...
    time(2:end-1), acc3, 'b');
xlabel('Time (s)'); % Label x-axis
ylabel('Acceleration (m/s^2)'); % Label y-axis
legend('Vehicle 1', 'Vehicle 2', 'Vehicle 3'); % Add legend
title('Acceleration v/s Time'); % Add title
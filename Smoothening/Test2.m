trafficData = readtable("leader_follower1.xlsx");
rawData = table2array(trafficData);
smoothingTime = 0.7;
deltat = 0.1;

startLeader = 1;
endLeader = size(rawData,1);

startFollower = 1;
endFollower = find(isnan(rawData(:,3)),1) - 1; 

timeLeader = rawData(startLeader:endLeader,1);
rawpositionL = rawData(startLeader:endLeader,2);

timeFollower = rawData(startFollower:endFollower,3);
rawpositionF = rawData(startFollower:endFollower,4);

% Raw Speed & Acceleration of Leader
rawspeedL = (rawpositionL(startLeader+2:endLeader) - rawpositionL(startLeader:endLeader-2))/(2*deltat);
rawaccL = (rawpositionL(startLeader+2:endLeader) - 2*rawpositionL(startLeader+1:endLeader-1) + rawpositionL(startLeader:endLeader-2))/(deltat^2);

rawTrajectoryL = [timeLeader(2:end-1), rawpositionL(2:end-1), rawspeedL, rawaccL];

grid on;
figure(1);
plot(rawTrajectoryL(:,1), rawTrajectoryL(:,2));
xlabel('Time (s)');
ylabel('Position (m)');
title('Position v/s Time (Leader)');
legend('Raw Data');

figure(2);
plot(rawTrajectoryL(:,1), rawTrajectoryL(:,3));
xlabel('Time (s)');
ylabel('Speed (m/s)');
title('Speed v/s Time (Leader)');
legend('Raw Data');

figure(3);
plot(rawTrajectoryL(:,1), rawTrajectoryL(:,4));
xlabel('Time (s)');
ylabel('Acceleration (m/s^2)');
title('Acceleration v/s Time (Leader)');
legend('Raw Data');

% Raw Speed & Acceleration of Follower
rawspeedF = (rawpositionF(startFollower+2:endFollower) - rawpositionF(startFollower:endFollower-2))/(2*deltat);
rawaccF = (rawpositionF(startFollower+2:endFollower) - 2*rawpositionF(startFollower+1:endFollower-1) + rawpositionF(startFollower:endFollower-2))/(deltat^2);

rawTrajectoryF = [timeFollower(2:end-1), rawpositionF(2:end-1), rawspeedF, rawaccF];

figure(4);
plot(rawTrajectoryF(:,1), rawTrajectoryF(:,2));
xlabel('Time (s)');
ylabel('Position (m)');
title('Position v/s Time (Follower)');
legend('Raw Data');

figure(5);
plot(rawTrajectoryF(:,1), rawTrajectoryF(:,3));
xlabel('Time (s)');
ylabel('Speed (m/s)');
title('Speed v/s Time (Follower)');
legend('Raw Data');

figure(6);
plot(rawTrajectoryF(:,1), rawTrajectoryF(:,4));
xlabel('Time (s)');
ylabel('Acceleration (m/s^2)');
title('Acceleration v/s Time (Follower)');
legend('Raw Data');

smoothPositionL = smoothingFunction(rawpositionL, smoothingTime, deltat, startLeader, endLeader);
smoothspeedL = (smoothpositionL(startLeader+2:endLeader) - smoothpositionL(startLeader:endLeader-2))/(2*deltat);
smoothaccL = (smoothpositionL(startLeader+2:endLeader) - 2*smoothpositionL(startLeader+1:endLeader-1) + smoothpositionL(startLeader:endLeader-2))/(deltat^2);

smoothTrajectoryL = [timeLeader(2:end-1), smoothpositionL(2:end-1), smoothspeedL, smoothaccL];

figure(7);
plot(rawTrajectoryL(:,1), rawTrajectoryL(:,2), 'r',...
    smoothTrajectoryL(:,1), smoothTrajectoryL(:,2),'g');
xlabel('Time (s)');
ylabel('Position (m)');
title('Position v/s Time (Leader)');
legend('Raw Data', 'Smooth Data');
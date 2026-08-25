function smoothedPosition = smoothingFunction(rawPosition, smoothingTime, ...
    timeInterval, startTime, endTime)
    smoothingWindow = smoothingTime/timeInterval;
    fullsmoothingWindow = ceil(3*smoothingWindow);
    numDataPoints = numel(rawPosition);
    smoothedPosition = zeros(numDataPoints, 1);

    for counter = (startTime+1):(endTime-1)
        if counter <= fullsmoothingWindow % Near start bondary
            smoothingWindow = counter-1;
        elseif counter >= (endTime-fullsmoothingWindow) % Near end boundary
            smoothingWindow = endTime - counter;
        else
            smoothingWindow = counter; % Regular case
        end

        startIdx = max(1,counter-smoothingWindow);
        endIdx = min(numDataPoints, counter+smoothingWindow);
        indices = startIdx:endIdx;

        kernelfunction = exp(-abs(indices-counter)/smoothingTime);

        smoothedPosition(counter) = sum(kernelfunction .* rawPosition(indices)') / sum(kernelfunction);
    end
end
function smoothedPosition = exponentialSmoothing(positionData, timeInterval, ...
    smoothingTime, startTime, endTime)
    % Exponential smoothing of position data over a specified time range

    % INPUT:
    % positionData - Vector containing position values
    % timeInterval - Time step b/w successive data points
    % smoothingTime - Characteristic smoothing time constant
    % startTime - Index of first point to smooth
    % endTime - Index of last point to smooth
    %
    % OUTPUT:
    % smoothedPosition - Smoothed position data

    % Compute the smoothing width in number of time steps
    smoothingWidth = smoothingTime / timeInterval;
    numDataPoints = numel(positionData);

    % Preallocate output for efficiency
    smoothedPosition = zeros(size(positionData));

    % Define the smoothing window size (3 * smoothingWidth for full smoothing)
    fullWindowWidth = ceil(3 * smoothingWidth);
    % Loop through the data range
    for counter = (startTime+1):(endTime-1)
        % Determine the actual window size based on data boundaries
        if counter <= fullWindowWidth
            smoothingWindowWidth = counter - 1; % Near start boundary
        elseif counter >= (endTime - fullWindowWidth+1)
            smoothingWindowWidth = endTime - counter; % Near end boundary
        else
            smoothingWindowWidth = fullWindowWidth; % Regular case
        end

        % Define the range of indices for smoothing
        startIdx = max(1, counter - smoothingWindowWidth);
        endIdx = min(numDataPoints, counter + smoothingWindowWidth);
        indices = startIdx:endIdx;

        % Compute the exponential smoothing kernel
        kernelFunction = exp(-abs(indices - counter) / smoothingWidth);

        % Compute the weighted sum for smoothing
        smoothedPosition(counter) = sum(kernelFunction .* positionData(indices)')/sum(kernelFunction);
    end
end
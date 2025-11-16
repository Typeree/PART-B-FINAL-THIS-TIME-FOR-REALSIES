function SIgnUp() % I capitall too lazy to fix | please dont read this doctor 
userDataFile = 'UserData.mat'; % file to store the information (excel sucks)
idFile = 'ID_counter.mat'; % file to store ID (idk any other way)
baseID = 1000000; % ADU ID INSPIRATION


if isfile(idFile) % ID exists so it loads last ID file
    loadedData = load(idFile, 'lastID');
    lastID = loadedData.lastID;
else
    lastID = baseID; % no ID? NO BROMBLEM it loads the base ID and it uses it
end
newID = lastID + 1; % woah i wonder what this does

if isfile(userDataFile) % this section loads the UserData file to see if it exists
    loadedTable = load(userDataFile, 'Information');
    if isfield(loadedTable, 'Information')
        Information = loadedTable.Information; % if it exists it loads
    else
        Information = table([], [], [], [], 'VariableNames', {'Name', 'Password', 'ID', 'Role'}); % doesnt exist new table
    end
else
    Information = table([], [], [], [], 'VariableNames', {'Name', 'Password', 'ID', 'Role'}); % doesnt exist new table
end

LUser = input('Enter New Username: ', 's');
Lpass = input('Password: ', 's');
RoleS = input('If you are an admin, enter the secret code (otherwise press Enter): ');

while isempty(LUser) || isempty(Lpass) % basically you cant make it empty
    disp('Username or password cannot be empty. Try again :) ');
    LUser = input('Enter New Username: ', 's');
    Lpass = input('Password: ', 's');
end

if RoleS == 191722
    Role = 'Admin';
else
    Role = 'Student';
end

UserInfo = table({LUser}, {Lpass}, newID, {Role},'VariableNames', {'Name', 'Password', 'ID', 'Role'}); % the table
Information = [Information; UserInfo];

if isfile(userDataFile) % basically saves it (I love indian guys on youtube wallahi ill sacrafice myself for you)
    save(userDataFile, 'Information', '-append'); % saves the file if it exists
else
    save(userDataFile, 'Information'); % creates a file if it doesn't exist
end

lastID = newID;
save(idFile, 'lastID');

fprintf('Welcome %s! Your ID is %d and your Role is: %s.\n', LUser, newID, Role);
end

% this took me 2 hours btw
function Login()

userDataFile = 'UserData.mat';

if ~isfile(userDataFile)
    disp('No users found. Please sign up first.');
    return;
end

% Load user table
data = load(userDataFile, 'Information');
Information = data.Information;

% Ask for credentials
username = input('Enter Username: ', 's');
password = input('Enter Password: ', 's');

% Find matching user
userIndex = strcmpi(Information.Name, username) & strcmp(Information.Password, password);

if ~any(userIndex)
    disp('Invalid username or password.');
    return;
end

% Extract user info
user = Information(userIndex, :);
role = string(user.Role{1});
id   = user.ID;

fprintf('\nLogin successful! Welcome %s (%s)\n', username, role);

% Redirect based on role
if strcmpi(role, 'Student')
    StudentMenu(id);
elseif strcmpi(role, 'Admin')
    AdminMenu();
else
    disp('Unknown role detected.');
end

end

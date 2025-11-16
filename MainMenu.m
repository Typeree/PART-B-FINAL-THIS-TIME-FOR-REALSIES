function MainMenu()
fprintf('\n_________________ MAIN MENU _______________________________\n');
fprintf('\nHello welcome to the Main Menu please slect your next action\n');

Choice = input('To Sign up press 1, to Sign in press 2. To exit press 3: ');

if Choice == 1
    SIgnUp();
elseif Choice == 2
    Login();

elseif Choice == 3
    return
else
    fprintf('\nplease select a valid choice \n');
end

end
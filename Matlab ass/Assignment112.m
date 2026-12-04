clc; clear;

%Input and target data 
X = [1 2 3 4 5];     %1 x 5
T = [2 4 6 8 10];    %1 x 5

%create Feedforword neural network
net = feedforwardnet(5);

%Disable training window
net.trainParam.showWindow = false;

%CONFIGURE NETWORK (KEY FIX)
net = configure(net, X,T);

%Output Before Training
Y_before = net(X);

%train the Network 
net = train(net, X, T);

%Output After training
Y_after = net(X);

% display result
disp("Fedforword Neural Network Output")

disp("Input target Before_Training After_training")

for i = 1:length(X)
    fprintf(" %d      %d       %.2f        %.2f\n", ...
        X(i), T(i), Y_before(i),  Y_after(i));
end
//#macro IPAddress "127.0.0.1" //servers IP Address
global.IPAddress = get_string("Server IP: ", "127.0.0.1") //servers IP Address
UserName = get_string("Username: ", "")

Main_NetType = network_socket_tcp;
Main_Port = 64100;
Main_Socket = network_create_socket(Main_NetType);
Main_isConnected = network_connect(Main_Socket, global.IPAddress, Main_Port);
Main_CheckDelay = 0

Hot_NetType = network_socket_udp;
Hot_Port = 65100;
Hot_Socket = network_create_socket(Hot_NetType);
Hot_SocketID = -1
Hot_isConnected = false
Hot_LifeLine = -1
Hot_LifeLineAverage = -1

ParityTicket = []

BuffSize = 1;
BuffType = buffer_grow;
BuffAlignment = 1;
Buffer = buffer_create(BuffSize, BuffType, BuffAlignment);

Display = ""
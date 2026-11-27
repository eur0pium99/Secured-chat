all: client server

server: server.c
	gcc -Wall -Werror -O0 -g server.c -o server -lasan -lssl -lcrypto -fsanitize=address

client: client.c
	gcc -Wall -Werror -O0 -g client.c -o client -lasan -lssl -lcrypto -fsanitize=address

clean:
	rm -f server client

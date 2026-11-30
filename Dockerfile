FROM gcc:14

WORKDIR /app

COPY main.c .

RUN gcc main.c -o print_rescue

CMD ["./print_rescue"]

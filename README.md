Last-Minute Print Rescue

Project Overview

Last-Minute Print Rescue is a small C application designed to help students estimate whether they have enough time to print their documents before class.

The program calculates the estimated printing time and queue waiting time based on four inputs:

* Number of pages to print
* Printer speed (pages per minute)
* Number of jobs ahead
* Minutes remaining until class

It then displays one of three statuses:

* SAFE — there is enough time, including a 2-minute safety buffer.
* RISKY — printing should finish before class, but there is less than a 2-minute buffer.
* TOO LATE — the estimated printing time exceeds the available time.

How It Works

The program uses the following calculations:

* Printing time = Pages / Printer speed
* Queue waiting time = Jobs ahead × 1 minute
* Total time = Printing time + Queue waiting time

The setup time for each job is currently assumed to be 1 minute.

Requirements

* GCC compiler
* Bash terminal

How to Run

Compile the program:

gcc main.c -o print_rescue

Run it:

./print_rescue

Enter the requested information when prompted.

Running Tests

Run the automated tests with:

bash test.sh

The test script checks compilation, a normal calculation, and negative input validation.

Continuous Integration

GitHub Actions automatically runs the test script when code is pushed to the repository or a pull request is created.

Project Goal

The goal is to demonstrate how a simple C application can be developed and tested using software development and automation tools.

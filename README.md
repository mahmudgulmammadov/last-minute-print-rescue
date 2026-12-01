Last-Minute Print Rescue



1\. Project Overview



Last-Minute Print Rescue is a C application with a web interface that helps students estimate whether they have enough time to print their documents before class.



The application uses four inputs:



\* Number of pages to print

\* Printer speed (pages per minute)

\* Number of jobs ahead

\* Minutes remaining until class



It calculates the estimated total printing and waiting time and displays one of three statuses:



\* SAFE - Printing should finish with at least a 2-minute safety buffer.

\* RISKY - Printing should finish before class, but with less than a 2-minute buffer.

\* TOO LATE - The estimated printing time exceeds the available time.



2\. How It Works



The application uses the following calculations:



\* Printing time = Pages / Printer speed

\* Queue waiting time = Jobs ahead × 1 minute

\* Total time = Printing time + Queue waiting time



The setup time for each job is assumed to be 1 minute.



The program also validates user input, rejecting negative values, invalid text, non-finite numbers, and a printer speed of zero.



3\. Project Structure



\* main.c - Main C application and calculation logic.

\* Dockerfile - Builds the C application into a Docker image.

\* .dockerignore - Excludes unnecessary files from the Docker build.

\* index.html - Web interface.

\* server.py - Python HTTP server connecting the website to Docker.

\* test.sh - Automated tests for the C application.

\* test-web.sh - Automated tests for the web application.

\* Job.yaml - Kubernetes Job configuration.

\* CronJob.yaml - Kubernetes CronJob configuration.

\* .github/workflows/ci.yml - Continuous integration for C tests.

\* .github/workflows/ci-website.yml - Continuous integration for web tests.



4\. Requirements



\* GCC compiler

\* Python 3

\* Docker Desktop

\* Kubernetes-enabled Docker Desktop

\* Git and Bash



5\. Running the C Application



Compile the program:



gcc main.c -o print\_rescue -lm



Run it:



./print\_rescue



Enter the requested values when prompted.



6\. Running the Web Interface



First, build the Docker image as described in the Docker section.



Start the Python server:



python server.py



Open the following address in your browser:



http://127.0.0.1:8000



Enter the four requested values and click Check My Time.



The Python server sends the calculation request to the Docker container and returns the result to the website.



7\. Docker



Build the Docker image:



docker build -t print-rescue .



Run the container:



docker run --rm -i print-rescue



Enter the requested values when prompted.



8\. Kubernetes



Make sure Kubernetes is running and the print-rescue image is available to the cluster.



Apply the Kubernetes Job:



kubectl apply -f Job.yaml



Check the Job:



kubectl get jobs



View its output:



kubectl logs job/print-rescue-job



Apply the CronJob:



kubectl apply -f CronJob.yaml



Check the CronJob:



kubectl get cronjobs



The CronJob is configured to create a new Job every five minutes.



9\. Automated Testing



Run the C application tests:



bash test.sh



The test script checks:



\* Successful compilation

\* SAFE status

\* RISKY status

\* TOO LATE status

\* Zero pages

\* Negative input

\* Zero printer speed

\* Text instead of a number

\* Infinite and NaN values



Run the web application tests:



bash test-web.sh



These tests check Python syntax, the HTML file, and the required web endpoints.



10\. Continuous Integration



GitHub Actions automatically runs tests when code is pushed to the repository or a pull request is created.



Two workflows are configured:



\* ci.yml - Builds and tests the C application.

\* ci-website.yml - Checks the web application.



11\. Project Goal



The goal is to demonstrate how a C application can be developed, tested, containerized with Docker, orchestrated with Kubernetes, and connected to a web interface using software development and automation tools.


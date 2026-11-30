#include <stdio.h>
#include <math.h>

int main() {
    double pages;
    double printer_speed;
    double jobs_ahead;
    double minutes_until_class;

    double setup_time = 1.0;

    printf("=== LAST-MINUTE PRINT RESCUE ===\n");

    printf("Your pages to print: ");
    if (scanf("%lf", &pages) != 1 || !isfinite(pages) || pages < 0) {
        printf("Invalid input!\n");
        return 1;
    }

    printf("Printer speed (pages per minute): ");
   if (scanf("%lf", &printer_speed) != 1 || !isfinite(printer_speed) || printer_speed <= 0) {
        printf("Invalid printer speed!\n");
        return 1;
    }

    printf("Jobs ahead: ");
    if (scanf("%lf", &jobs_ahead) != 1 || !isfinite(jobs_ahead) || jobs_ahead < 0) {
        printf("Invalid input!\n");
        return 1;
    }

    printf("Minutes until class: ");
    if (scanf("%lf", &minutes_until_class) != 1 || !isfinite(minutes_until_class) || minutes_until_class < 0) {
        printf("Invalid time!\n");
        return 1;
    }

    double printing_time = pages / printer_speed;
    double waiting_time = jobs_ahead * setup_time;
    double total_time = printing_time + waiting_time;

    printf("\nEstimated total time: %.2f minutes\n", total_time);

    if (total_time + 2 <= minutes_until_class) {
        printf("STATUS: SAFE - You have enough time!\n");
    } else if (total_time <= minutes_until_class) {
        printf("STATUS: RISKY - You are almost late!\n");
    } else {
        printf("STATUS: TOO LATE - Printing may take too long!\n");
    }

    return 0;
}

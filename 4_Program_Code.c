/*
 * Experiment 2: Simple C Program (Leap Year Evaluation)
 * Course: CS4V51 Cloud Computing Laboratory
 * Target OS: Linux Virtual Machine (CorePlus / Ubuntu)
 */

#include <stdio.h>

int main() {
    int year;

    printf("Enter the Year: ");
    if (scanf("%d", &year) != 1) {
        printf("Invalid input. Please enter an integer year.\n");
        return 1;
    }

    if (year % 4 == 0) {
        if (year % 100 == 0) {
            if (year % 400 == 0) {
                printf("%d is a Leap Year\n", year);
            } else {
                printf("%d is not a Leap Year\n", year);
            }
        } else {
            printf("%d is a Leap Year\n", year);
        }
    } else {
        printf("%d is not a Leap Year\n", year);
    }

    return 0;
}

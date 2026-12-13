#include <stdbool.h>
#include <stdio.h>
#include <stdlib.h>

int main(int argc, char *argv[])
{
	int i, n_1, n_2;

	printf("Enter a two-digit number: ");
	scanf("%d", &i);

	n_1 = i % 10;
	n_2 = i / 10;

	printf("%d%d\n", n_1, n_2);

	return EXIT_SUCCESS;
}

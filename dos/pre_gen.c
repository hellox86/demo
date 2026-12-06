#include <stdio.h>
#include <stdlib.h>
#include <math.h>
#include <float.h>
#include <time.h>

#define TAB 256
#define STARBUF 100

float sintab[TAB];
 
void sintable() {
  for (size_t i = 0; i < TAB; i++) {
    sintab[i] = sinf((2.0f * M_PI * i) / TAB);
  }
}
typedef struct {
  int x, y, z;
} Point;
Point stars[STARBUF];

void gentab() {
  sintable();
  for (size_t i = 0; i < TAB; i++) {
    float e = sintab[i];
    int el = e * (1 << 16);
    printf("%d, ", el);
    if (i != 0 && i & 63) putchar('\n');
  }
  printf("\n%d", (int)M_PI * (1 << 16));
}

void genstars() {
  for (size_t i = 0; i < STARBUF; i++) { 
    int x = rand() % 310 + 10;
    int y = rand() % 190 + 10;
    int z = rand() % 2048 + 128;
    x *= (1 << 16);
    y *= (1 << 16);
    z *= (1 << 16);
    stars[i].x = x;
    stars[i].y = y;
    stars[i].z = z;
  }
}

int main() {
  srand(time(0));
  genstars();
  
  FILE *fp = fopen("output.txt", "w");
  if (fp == NULL) {
    perror("Error opening file");
    return 1;
  }

  for (size_t i = 0; i < 100; i++) {
    fprintf(fp, "%d, %d, %d, ", stars[i].x, stars[i].y, stars[i].z);
    if (i != 0 && i % 75 == 0) {
      fprintf(fp, "\n");
    }
  }

  fclose(fp);
  return 0;
}

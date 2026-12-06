MODULE mon_module
  implicit none

! Dimension par defaut de la taille des matrices
#ifndef VAL_M
#define VAL_M 701
#endif
#ifndef VAL_N
#define VAL_N 801
#endif

  integer, parameter           :: m=VAL_M, n=VAL_N

END MODULE mon_module


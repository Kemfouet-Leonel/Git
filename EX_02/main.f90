program prod_mat

!$ use OMP_LIB
 !!! OpenMp
 use mon_module

  implicit none

  real(kind=8), dimension(m,n) :: a
  real(kind=8), dimension(n,m) :: b
  real(kind=8), dimension(m,m) :: c
  integer                      :: ir, t1, t2
  real(kind=8)                 :: temps, t_cpu_0, t_cpu_1, t_cpu
  integer                      :: omp_mythd, omp_nbthd
  integer                      :: icode

  call MPI_Init (icode)


  ! Temps CPU de calcul initial
  call cpu_time(t_cpu_0)

  ! Temps elapsed de reference.
  call system_clock(count=t1, count_rate=ir)

  omp_nbthd = 1
  omp_mythd = 0

!$OMP PARALLEL DEFAULT(NONE) &
!$OMP SHARED (a, b, c) &
!$OMP PRIVATE (omp_nbthd, omp_mythd)

!$ omp_nbthd = OMP_GET_NUM_THREADS ()
!$ omp_mythd = OMP_GET_THREAD_NUM()

!$OMP MASTER
!$ write (6,'(A)') 'Execution en parallele OpenMP'
!$ write (6,'(A,I3)') 'Nombre de threads : ', omp_nbthd
!$OMP END MASTER
!$ write (6,'(A,I3)') 'Mon rang : ', omp_mythd

  ! Intialisation des matrices A, B et C.
  call init_a (a)

  call init_b (b)

  call init_c (c)

  ! Produit de matrices
  call produit (a, b, c)

!$OMP END PARALLEL

  ! Temps elapsed final
  call system_clock(count=t2, count_rate=ir)
  temps=real(t2 - t1,kind=8)/real(ir,kind=8)

  ! Temps CPU de calcul final
  call cpu_time(t_cpu_1)
  t_cpu = t_cpu_1 - t_cpu_0

  ! Impression du resultat.
  print '(//,3X,"Valeurs de m et n   : ",I5,I5/,              &
           & 3X,"Temps elapsed       : ",1PE10.3," sec.",/, &
           & 3X,"Temps CPU           : ",1PE10.3," sec.",/, &
           & 3X,"Resultat partiel    : ",2(1PE10.3,1X)," ... ",2(1PE10.3,1X),//)', &
           m,n,temps,t_cpu,c(2,2),c(3,3),c(m-2,m-2),c(m-1,m-1)

end program prod_mat

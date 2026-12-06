 SUBROUTINE init_c (c)

 USE mon_module
 !!! OpenMP

 IMPLICIT NONE

! Declaration des arguments
 real(kind=8), dimension(m,m), intent(out) :: c

! Declaation des variables locales
 integer  :: i, j
 integer  :: m4

! Debut du sous-programme
  m4 = ISHFT( ISHFT(m,-2),2)

!$OMP DO SCHEDULE (RUNTIME)
  do j = 1, m4, 4
    do i = 1, m
      c(i,j  ) = 0.0_8
      c(i,j+1) = 0.0_8
      c(i,j+2) = 0.0_8
      c(i,j+3) = 0.0_8
    end do
  end do
!$OMP END DO NOWAIT

!$OMP SINGLE
  do j = m4+1, m
    do i = 1, m
      c(i,j) = 0.0_8
    end do
  end do
!$OMP END SINGLE

 RETURN
 END SUBROUTINE init_c

 SUBROUTINE init_a (a)
 
 USE mon_module
 !!!!OpenMP

 IMPLICIT NONE

! Declaration des arguments
 real(kind=8), dimension(m,n), intent(out) :: a

! Declaation des variables locales
 integer  :: i, j
 integer  :: n2

! Debut du sous-programme
  n2 = ISHFT( ISHFT(n,-1),1)
!$OMP DO SCHEDULE (RUNTIME)
  do j = 1, n2, 2
    do i = 1, m
      a(i,j) = real(i+j, kind=8)
      a(i,j+1) = real(i+j+1, kind=8)
    end do
  end do
!$OMP END DO NOWAIT

!$OMP SINGLE
  do j = n2+1, n
    do i = 1, m
      a(i,j) = real(i+j, kind=8)
    end do
  end do
!$OMP END SINGLE NOWAIT

 RETURN
 END SUBROUTINE init_a

 SUBROUTINE init_b (b)

 USE mon_module
 !!! OpenMP

 IMPLICIT NONE

! Declaration des arguments
 real(kind=8), dimension(n,m), intent(out) :: b

! Declaation des variables locales
 integer  :: i, j
 integer  :: m2

! Debut du sous-programme
  m2 = ISHFT( ISHFT(m,-1),1)

!$OMP DO SCHEDULE (RUNTIME)
  do j = 1, m2, 2
    do i = 1, n
      b(i,j) = real(i-j, kind=8)
      b(i,j+1) = real(i-j+1, kind=8)
    end do
  end do
!$OMP END DO NOWAIT

!$OMP SINGLE
  do j = m2+1, m
    do i = 1, n
      b(i,j) = real(i-j, kind=8)
    end do
  end do
!$OMP END SINGLE NOWAIT

 RETURN
 END SUBROUTINE init_b

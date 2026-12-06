 SUBROUTINE produit (a,b,c)

 USE mon_module
 !!! OpenMP
 IMPLICIT NONE

! Declaration des arguments
  real(kind=8), dimension(m,n), intent(in) :: a
  real(kind=8), dimension(n,m), intent(in) :: b
  real(kind=8), dimension(m,m), intent(inout) :: c

! Declaation des variables locales
  integer  :: i, j, k
  integer  ::  m2

! Debut du sous-programme
  m2 = ISHFT( ISHFT(m,-1), 1)

  ! Produit de matrices
!$OMP DO SCHEDULE (RUNTIME)
  do j = 1, m2, 2
    do k = 1, n
      do i = 1, m
        c(i,j  ) = c(i,j  ) + a(i,k) * b(k,j  )
        c(i,j+1) = c(i,j+1) + a(i,k) * b(k,j+1)
      end do
    end do
  end do
!$OMP END DO NOWAIT

!$OMP SINGLE
  do j = m2+1, m
    do k = 1, n
      do i = 1, m
        c(i,j) = c(i,j) + a(i,k) * b(k,j)
      end do
    end do
  end do
!$OMP END SINGLE

 RETURN
 END SUBROUTINE produit


      PROGRAM mesh

      WRITE (6,'(A)') 'Programme de maillage'

     
      WRITE (6,'(A)') 'appel maillage 2d'
      CALL m_2d

      WRITE (6,'(A)') 'appel maillage 3d'
      CALL m_3d

      STOP
      END PROGRAM mesh


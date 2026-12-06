### include des options specifiques a l'architecture ##############
FC      = ifort
FFLAGS  = -O3 -pad -opt-prefetch -mp1 -ftz -fpe0 -unroll-aggressive
LDFLAGS = -O3
OMP     = -openmp
###
CMD     = prod_mat

SRC     = module.F90 init_a.f90 init_b.f90 init_c.f90 produit.f90 main.f90
OBJ     = module.o init_a.o init_b.o init_c.o produit.o main.o

#FFLAGS += -DVAL_M=701 -DVAL_N=801
FFLAGS += -DVAL_M=1920 -DVAL_N=2401

all: seq para

seq:
	$(FC) $(FFLAGS) -c $(SRC)
	$(FC) $(LDFLAGS) -o $(CMD)_seq.exe $(OBJ)

para: 
	$(FC) $(FFLAGS) $(OMP) -c $(SRC)
	$(FC) $(LDFLAGS) $(OMP) -o $(CMD)_omp.exe $(OBJ)

clean:
	rm -f $(CMD)*.exe *.o core *.mod


program factorial_overflow
  implicit none
  integer(kind=4) :: fact4, prev_fact4
  integer(kind=8) :: fact8, prev_fact8
  integer :: n,i

  fact4 = 1;  prev_fact4 = 1
  fact8 = 1;  prev_fact8 = 1
  i=0

  print *, "n", "     int32", "                int64"
  print *, "-----------------------------------------"

  do n = 1, 50
     if (n > 1) then
        fact4 = fact4 * n
        fact8 = fact8 * n
     end if

     print *, n, fact4, fact8

     if (fact4 < prev_fact4 .and. i==0) then
        print *, "Overflow (int32) at n =", n
        print *, "Last correct =", prev_fact4, " at n =", n-1
        i = i+1

     end if

     if (fact8 < prev_fact8) then
        print *, "Overflow (int64) at n =", n
        print *, "Last correct =", prev_fact8, " at n =", n-1
        exit
     end if

    prev_fact4 = fact4
    prev_fact8 = fact8
  end do
end program factorial_overflow

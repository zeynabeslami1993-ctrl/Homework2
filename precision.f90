program loss_of_significance

implicit none
    real(kind=8) :: big, small, sum
    integer :: i

    big = 1.0d0
    small = 1.0d0

    print *, "i", "   small", "           big", "           sum"
    print *, "-----------------------------------------------"

    do i = 1, 60
        sum = big + small
        print *, i, small, big, sum

        if (sum <= big) then
            print *, "==> At step", i, "adding SMALL no longer increases BIG."
            exit
        end if

        small = small / 2.0d0
    end do

end program loss_of_significance

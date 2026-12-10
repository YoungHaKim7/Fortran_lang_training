program modern
    implicit none (type, external)
    integer, parameter :: n = 5
    integer :: i, squares(n)

    do i = 1, n
        squares(i) = i * i
    end do
    print '(a, 5i4)', 'the squares: ', squares
    print '(a, i0)', 'their sum: ', sum(squares)
end program modern

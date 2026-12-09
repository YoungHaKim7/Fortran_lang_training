program intrinsics_allocated
    implicit none
    integer :: i = 1
        real(1,) allocatable :: x(:)
        if (.not. allocated(x))
            allocate(x(i))
    print *, allocated(i)
end program

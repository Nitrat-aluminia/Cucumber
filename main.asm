format PE console
entry start

include 'INCLUDE\win32ax.inc'

section '.data' data readable writeable
    fmt     db "Task 3: 3 * 2 = %d", 10, 0
    msg     db "Task 3: 3 * 2 = 6", 0
    caption db "Asm Task 3", 0

section '.code' code readable executable
start:
    ; 1. Честно считаем 3 * 2 в регистре EAX
    mov eax, 3
    imul eax, 2          ; EAX = 6

    ; 2. Вывод в консоль через printf (подставляем %d = EAX)
    cinvoke printf, fmt, eax

    ; 3. Всплывающее окошко
    invoke MessageBoxA, 0, msg, caption, 0

    ; 4. Выход
    invoke ExitProcess, 0

section '.idata' import data readable writeable
    library kernel32, 'KERNEL32.DLL', \
            user32,   'USER32.DLL', \
            msvcrt,   'MSVCRT.DLL'

    import kernel32, ExitProcess, 'ExitProcess'
    import user32,   MessageBoxA, 'MessageBoxA'
    import msvcrt,   printf, 'printf'
section .data
    ; Messages
    prompt_msg db "Enter the number of requests (max 10): ", 0
    start_pos_msg db "Enter the starting position: ", 0
    req_msg db "Enter request ", 0
    pos_msg db ": ", 0
    fcfs_msg db "FCFS Scheduling:", 10, 0
    sstf_msg db 10, "SSTF Scheduling:", 10, 0
    total_seek_msg db "Total seek time: ", 0
    newline db 10, 0
    space db " ", 0

    ; Format strings for printf/scanf
    fmt_num db "%d", 0
    fmt_str db "%s", 0

section .bss
    requests resw 10    ; Array to store requests
    sstf_order resw 10  ; Array to store SSTF order
    visited resb 10     ; Array to mark visited requests
    num_requests resb 1
    start_position resw 1
    current_pos resw 1
    total_movement resw 1

section .text
    global main
    extern printf, scanf

main:
    push ebp
    mov ebp, esp

    ; Get number of requests
    push prompt_msg
    push fmt_str
    call printf
    add esp, 8

    push num_requests
    push fmt_num
    call scanf
    add esp, 8

    ; Get starting position
    push start_pos_msg
    push fmt_str
    call printf
    add esp, 8

    push start_position
    push fmt_num
    call scanf
    add esp, 8

    ; Get requests
    xor esi, esi    ; Use esi as counter
input_loop:
    movzx eax, byte [num_requests]
    cmp esi, eax
    jge input_done

    ; Print prompt
    push req_msg
    push fmt_str
    call printf
    add esp, 8

    ; FIXED: Proper counter display
    mov eax, esi
    inc eax
    push eax
    push fmt_num
    call printf
    add esp, 8

    push pos_msg
    push fmt_str
    call printf
    add esp, 8

    ; Read request
    lea eax, [requests + esi * 2]
    push eax
    push fmt_num
    call scanf
    add esp, 8

    inc esi
    jmp input_loop

input_done:
    ; Process FCFS
    push fcfs_msg
    push fmt_str
    call printf
    add esp, 8

    mov word [total_movement], 0
    mov ax, [start_position]
    mov [current_pos], ax

    ; Calculate and print FCFS order
    xor esi, esi
fcfs_loop:
    movzx eax, byte [num_requests]
    cmp esi, eax
    jge fcfs_done

    ; FIXED: Calculate movement correctly
    mov ax, [requests + esi * 2]  ; Get request position
    mov bx, [current_pos]         ; Get current position
    sub ax, bx                    ; Calculate distance
    js fcfs_negative
    add [total_movement], ax
    jmp fcfs_update_pos

fcfs_negative:
    neg ax
    add [total_movement], ax

fcfs_update_pos:
    ; FIXED: Update current position to the request position
    mov ax, [requests + esi * 2]
    mov [current_pos], ax

    ; Print current request
    movzx eax, word [requests + esi * 2]
    push eax
    push fmt_num
    call printf
    add esp, 8

    push space
    push fmt_str
    call printf
    add esp, 8

    inc esi
    jmp fcfs_loop

fcfs_done:
    push newline
    push fmt_str
    call printf
    add esp, 8

    ; Print total seek time for FCFS
    push total_seek_msg
    push fmt_str
    call printf
    add esp, 8

    movzx eax, word [total_movement]
    push eax
    push fmt_num
    call printf
    add esp, 8

    ; Process SSTF
    push sstf_msg
    push fmt_str
    call printf
    add esp, 8

    mov word [total_movement], 0
    mov ax, [start_position]
    mov [current_pos], ax

    ; Initialize visited array
    movzx ecx, byte [num_requests]
clear_visited:
    mov byte [visited + ecx - 1], 0
    loop clear_visited

    ; SSTF main loop
    xor esi, esi
sstf_loop:
    movzx eax, byte [num_requests]
    cmp esi, eax
    jge sstf_done

    ; Find closest unvisited request
    mov dx, 0xFFFF    ; Minimum distance
    mov edi, -1       ; Index of closest request
    xor ebx, ebx      ; Counter

find_closest:
    movzx eax, byte [num_requests]
    cmp ebx, eax
    jge found_closest

    ; Skip if already visited
    cmp byte [visited + ebx], 0
    jne next_request

    ; Calculate distance
    mov ax, [requests + ebx * 2]
    sub ax, [current_pos]
    js negative_distance
    jmp check_distance

negative_distance:
    neg ax

check_distance:
    cmp ax, dx
    jae next_request
    mov dx, ax
    mov edi, ebx

next_request:
    inc ebx
    jmp find_closest

found_closest:
    ; Mark as visited
    mov byte [visited + edi], 1
    
    ; Add to total movement
    add [total_movement], dx
    
    ; Update current position
    mov ax, [requests + edi * 2]
    mov [current_pos], ax
    mov [sstf_order + esi * 2], ax

    ; Print current request
    movzx eax, ax
    push eax
    push fmt_num
    call printf
    add esp, 8

    push space
    push fmt_str
    call printf
    add esp, 8

    inc esi
    jmp sstf_loop

sstf_done:
    push newline
    push fmt_str
    call printf
    add esp, 8

    ; Print total seek time for SSTF
    push total_seek_msg
    push fmt_str
    call printf
    add esp, 8

    movzx eax, word [total_movement]
    push eax
    push fmt_num
    call printf
    add esp, 8

    push newline
    push fmt_str
    call printf
    add esp, 8

    mov esp, ebp
    pop ebp
    xor eax, eax
    ret
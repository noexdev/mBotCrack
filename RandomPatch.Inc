; JMP & CALL
VM_JMP	dd	00C2FA03h


RandomPatch proc

	MOV DWORD PTR [EBP+8h], 0
	MOV DWORD PTR [EBX+38h], 0
	JMP VM_JMP
	ret

RandomPatch endp

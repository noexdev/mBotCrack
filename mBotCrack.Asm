; [ ColdFever^NoEx ]
; ¤¤¤¤¤¤¤¤¤¤¤¤¤¤¤¤¤¤¤¤¤¤¤¤¤¤¤¤¤¤¤¤¤¤¤¤¤¤¤¤¤¤¤¤¤¤¤¤¤¤¤¤¤¤¤¤¤¤¤¤¤¤¤¤¤¤¤¤¤¤¤¤¤
    include \masm32\include\masm32rt.inc
    include Functions.inc
    include IPPatch.inc
    include RandomPatch.inc
    include HWIDPatch.inc
; ¤¤¤¤¤¤¤¤¤¤¤¤¤¤¤¤¤¤¤¤¤¤¤¤¤¤¤¤¤¤¤¤¤¤¤¤¤¤¤¤¤¤¤¤¤¤¤¤¤¤¤¤¤¤¤¤¤¤¤¤¤¤¤¤¤¤¤¤¤¤¤¤¤

		.data
		memAlloc dd ?
		;------ USEFUL VALUES ---------
		SERV_ADDRESS	db	"88.191.118.159", 0
		;WSTR SPOOFED_HWID,"1058-8A6A-3B20-FFD0-0816-8D05-DC0A-24CD" ; NOT NEEDED / FOR BETA TESTING

      .data?
        hInstance dd ?
 

      .code

; «««««««««««««««««««««««««««««««««««««««««««««««««««««««««««««««««««««

LibMain proc instance:DWORD,reason:DWORD,unused:DWORD 

    .if reason == DLL_PROCESS_ATTACH
      mrm hInstance, instance       ; copy local to global
      mov eax, TRUE                 ; return TRUE so DLL will start
      invoke VirtualAlloc, NULL, 4000, MEM_COMMIT,PAGE_READWRITE
        mov memAlloc,eax
		call DLLStartup

    .elseif reason == DLL_PROCESS_DETACH
    

    .elseif reason == DLL_THREAD_ATTACH

    .elseif reason == DLL_THREAD_DETACH

    .endif

    ret

LibMain endp

DLLStartup proc
	
	invoke JmpPatch, 00538345h, RandomPatch
	invoke JmpPatch, 005F4371h, IPPatch
	invoke JmpPatch, 004E8F5Eh, HWIDPatch
	invoke JmpPatch, 0049D52Eh, UpdatePatch
	ret

DLLStartup endp

end LibMain

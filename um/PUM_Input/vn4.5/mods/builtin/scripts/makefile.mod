*ID PXMAKE
*/
*/ Re-orders the load line
*/
*DECLARE makefile_exec_in
*D makefile_exec_in.38
	$(LOAD) $(OBJS) $(LOADOPTS) -o $(BINARY)
*I makefile_exec_in.40
	chmod +x $(BINARY)

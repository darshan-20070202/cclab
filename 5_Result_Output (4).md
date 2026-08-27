# Experiment 2: Result and Output

## Package Installation Log
```text
tc@box:~$ tce-load -wi compiletc
compiletc.tcz.dep OK
bison.tcz.dep OK
diffutils.tcz.dep OK
file.tcz.dep OK
gettext.tcz.dep OK
Downloading: diffutils.tcz (100%) -> diffutils.tcz: OK
Downloading: gettext.tcz (100%) -> gettext.tcz: OK
Downloading: bison.tcz (100%) -> bison.tcz: OK
Downloading: compiletc.tcz (100%) -> compiletc.tcz: OK
tc@box:~$ 
```

## Program Compilation & Execution

### Test Case 1: Non-Leap Century Year / Regular Year
```text
tc@box:~$ cc demo.c
tc@box:~$ ./a.out
Enter the Year: 1991
1991 is not a Leap Year
```

### Test Case 2: Leap Year
```text
tc@box:~$ ./a.out
Enter the Year: 2024
2024 is a Leap Year
```

### Test Case 3: Century Leap Year
```text
tc@box:~$ ./a.out
Enter the Year: 2000
2000 is a Leap Year
```

## Result
The GNU C Compiler toolchain (`compiletc`) was installed inside the virtual machine, and a C application was compiled and executed successfully.

# Experiment 2: Algorithm and Procedure

## Algorithm

1. **Start**
2. **Launch Virtual Machine**: Power on the CorePlus Linux Virtual Machine in VirtualBox/VMware.
3. **Open Terminal**: Access the command-line terminal (`tc@box:~$`).
4. **Install Compiler Toolchain**:
   - Execute package retrieval command: `tce-load -wi compiletc`
   - Verify dependencies downloaded: `compiletc.tcz`, `bison.tcz`, `diffutils.tcz`, `file.tcz`, `gettext.tcz`, `gcc`.
5. **Create C Source File**:
   - Launch terminal editor: `sudo editor demo.c` (or `nano demo.c`).
   - Write the C logic to check for a Leap Year.
   - Save and exit the editor (`Ctrl + Q` or `Ctrl + X`).
6. **Compile Source Code**:
   - Run compilation command: `cc demo.c` or `gcc demo.c -o demo`
7. **Execute Binary**:
   - Run `./a.out` (or `./demo`)
   - Supply input year when prompted.
8. **Evaluate Leap Year Conditions**:
   - If `(year % 400 == 0)` -> Leap Year.
   - Else if `(year % 100 == 0)` -> Not a Leap Year.
   - Else if `(year % 4 == 0)` -> Leap Year.
   - Else -> Not a Leap Year.
9. **Display Result**: Output status to terminal.
10. **Stop**

---

## Step-by-Step Hands-On Procedure

1. **Power on VM**: In VirtualBox, select `CorePlus` and click **Start**.
2. **Install GCC**: Open the terminal window and run:
   ```bash
   tce-load -wi compiletc
   ```
   Wait for all `.tcz` packages and dependencies (`gcc`, `make`, `glibc`, `binutils`) to download and report `OK`.
3. **Write C Program**: Open the editor:
   ```bash
   sudo editor demo.c
   ```
   Type the C code for leap year checking:
   ```c
   #include <stdio.h>

   int main() {
       int y;
       printf("Enter the Year: ");
       scanf("%d", &y);
       if (y % 4 == 0) {
           if (y % 100 == 0) {
               if (y % 400 == 0)
                   printf("%d is a Leap Year\n", y);
               else
                   printf("%d is not a Leap Year\n", y);
           } else {
               printf("%d is a Leap Year\n", y);
           }
       } else {
           printf("%d is not a Leap Year\n", y);
       }
       return 0;
   }
   ```
4. **Save and Exit**: Press `Ctrl + Q` to save and return to the terminal prompt.
5. **Compile**:
   ```bash
   cc demo.c
   ```
6. **Execute**:
   ```bash
   ./a.out
   ```
   Enter test years (e.g. `1991`, `2024`) and inspect output.

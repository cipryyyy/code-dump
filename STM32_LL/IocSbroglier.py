import os
import re           # I hate this shit
import sys

def sbroglier(path:str) -> None:
    # Check input validity
    if not isinstance(path, str):
        print("Input is not string")
        return

    if (not os.path.isfile(path)):
        print("File does not exist")
        return

    pinout = set()
    desc = list()

    # Read file
    file = open(path, "r")
    lines = file.readlines()
    file.close()

    for line in lines:
        pin = line.split('.')[0]

        isPin = re.search("^P[A-G].*$", pin)
        hasDescription = re.search(rf"^{pin}\.GPIO_Label\s*=", line)

        if (isPin):
            print(line)
            pinout.add(f"{pin}")
        if (hasDescription):
            desc.append(line.split("=")[1])
        else:
            desc.append("None")

    pinIndex = 0
    for pin in sorted(pinout):
        print("\n\n\n\n", pin.split("-")[0], desc[pinIndex])
        pinIndex += 1

if __name__ == "__main__":
    try:
        if (len(sys.argv) == 2):
            sbroglier(sys.argv[1])
        else:
            sbroglier(input(".ioc file path:\t"))
    except KeyboardInterrupt:
        pass
    
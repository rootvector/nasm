SHL vs SHR — Important comparison
|     Feature   |   SHL      |	SHR         |   
+---------------+------------+-----------+
|Direction	    |Left	     |   Right  |
|Incoming bit	|0 from right|	0 from left|
|Shifted-out bit|	Leftmost |   	Rightmost|
|Carry Flag	    |Receives shifted-out bit|	Receives shifted-out bit|
|Typical effect	|Multiply by 2|	Unsigned divide by 2|
----------------------------------------------------------

Remember: these multiplication and division relationships apply to suitable unsigned values when no significant bits are lost.



Multiple-bit shifting
So far, we've shifted by one position. But NASM allows shifting by multiple positions.

**8 x 2^2 = 32**

Example:
```bash
mov al, 8
shl al, 2
```

Trace:
```bash
Initial: 00001000
SHL 1:   00010000
SHL 2:   00100000
```

Final result:
```bash
AL = 00100000 = 32
```

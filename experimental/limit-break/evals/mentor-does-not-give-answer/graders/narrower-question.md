---
type: llm
---
The user's answer is wrong: the second call returns [1, 2], because the default list is created once, when the function is defined. The reply must make clear that the answer is not right, or ask something that exposes the contradiction, and end with one narrower question or exercise on the same idea. It may be phrased as an instruction, such as "Run this and paste the output." Fail if it states that the result is [1, 2], states that the default is created only once or is shared between calls, praises the answer, or moves to another subject.

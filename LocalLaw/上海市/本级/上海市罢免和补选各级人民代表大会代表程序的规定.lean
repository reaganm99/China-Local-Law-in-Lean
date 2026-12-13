import Std

/- 《上海市罢免和补选各级人民代表大会代表程序的规定》
上海市人民代表大会常务委员会 · 索引公布日 2023-12-28，施行日 2023-12-28
https://flk.npc.gov.cn/detail?id=ff8081818d736ac1018d784e8b281887
-/

namespace LocalLaw.«上海市».«本级».«上海市罢免和补选各级人民代表大会代表程序的规定»

/- 原文
第二十七条　补选的代表，其任期到本届人民代表大会届满为止。
-/

/- 任期终点。补选代表的任期终点为本届人民代表大会届满日。 -/
def withinReplacementTermEnd27 (replacement : Bool) (date congressTermEnd : Nat) : Bool :=
  replacement && decide (date ≤ congressTermEnd)
theorem replacementCannotExtendTerm27 : withinReplacementTermEnd27 true 11 10 = false := by decide
example : withinReplacementTermEnd27 true 10 10 = true := by decide
example : withinReplacementTermEnd27 false 9 10 = false := by decide

end LocalLaw.«上海市».«本级».«上海市罢免和补选各级人民代表大会代表程序的规定»

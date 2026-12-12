import Std

/- 《上海市华侨权益保护条例》
上海市人民代表大会常务委员会 · 索引公布日 2018-05-24，施行日 2018-06-01
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebc077452322c
-/

namespace LocalLaw.«上海市».«上海市华侨权益保护条例»

/- 原文
第二十七条　在本市居住的华侨因突发原因造成临时性困难的，其居住地的街道办事处和乡、镇人民政府应当给予必要的救助，其居住地的居民委员会、村民委员会协助做好相关救助工作。
-/

/- 在沪居住华侨的临时困难救助。在沪居住且困难由突发原因造成并具有临时性时，触发居住地街道办或乡镇政府的必要救助义务，以及居村委的协助义务。 -/
def rescueTrigger (livesLocally suddenCause temporaryHardship : Bool) : Bool :=
  livesLocally && suddenCause && temporaryHardship

theorem rescueTrigger_iff (livesLocally suddenCause temporaryHardship : Bool) :
    rescueTrigger livesLocally suddenCause temporaryHardship = true ↔
      livesLocally = true ∧ suddenCause = true ∧ temporaryHardship = true := by
  cases livesLocally <;> cases suddenCause <;> cases temporaryHardship <;> decide

example : rescueTrigger true true true = true := by decide
example : rescueTrigger true false true = false := by decide
example : rescueTrigger true true false = false := by decide

end LocalLaw.«上海市».«上海市华侨权益保护条例»

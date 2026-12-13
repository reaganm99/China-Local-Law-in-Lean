import Std

/- 《福州长乐国际机场保护条例》
福州市人民代表大会常务委员会 · 国家库快照版本 4028abcc61277793016127ed8d152d48
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127ed8d152d48
-/

namespace LocalLaw.«福建省».«福州市».«福州长乐国际机场保护条例»

/- 原文
第三十三条　机场管理机构发现违反本条例规定的行为，应当及时报告有关部门，有关行政主管部门应当在接到报告后24小时内到达违法现场，处理违法行为。
-/

/- 机场管理机构报告与行政主管部门到场处理。管理机构发现违法后应及时报告，主管部门应在接报后24小时内到达违法现场并处理。 -/
def responseCompliant (promptReport handled : Bool) (elapsedHours : Nat) : Bool :=
  promptReport && decide (elapsedHours ≤ 24) && handled

theorem arrival_at_twenty_four_hours_is_timely :
    responseCompliant true true 24 = true := by decide

example : responseCompliant true true 23 = true := by decide
example : responseCompliant true true 25 = false := by decide
example : responseCompliant true false 24 = false := by decide

end LocalLaw.«福建省».«福州市».«福州长乐国际机场保护条例»

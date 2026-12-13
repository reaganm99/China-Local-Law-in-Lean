import Std

/- 条文只译明示的法律条件。适用事实与专业结论由外部提供。
省略号标明未引录部分。示例只测试所述分支，不作个案认定。 -/

namespace LocalLaw.Supplement

/- 《宁夏回族自治区人民武装工作条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161283a2598798c
原文节选
第十九条（节选）　各级军事机关和基层人民武装部应当健全和落实……
主体及健全、落实两项要求
对所列任一机构分别审查，健全与落实两项均应有肯定结论。只核对两项关系，不推断具体管理措施。
-/
def check_256171ac2db3_19 (militaryOffice grassrootsOffice improved implemented : Bool) : Bool :=
  ((militaryOffice || grassrootsOffice) && (improved && implemented))

theorem rule_256171ac2db3_19 (militaryOffice grassrootsOffice improved implemented : Bool) :
    check_256171ac2db3_19 militaryOffice grassrootsOffice improved implemented = true ↔
      ((militaryOffice = true ∨ grassrootsOffice = true) ∧ (improved = true ∧ implemented = true)) := by
  simp [check_256171ac2db3_19]
example : check_256171ac2db3_19 true false true true = true := by decide
example : check_256171ac2db3_19 false false true true = false := by decide
example : check_256171ac2db3_19 false true true true = true := by decide
example : check_256171ac2db3_19 false true false true = false := by decide
example : check_256171ac2db3_19 false true true false = false := by decide

end LocalLaw.Supplement

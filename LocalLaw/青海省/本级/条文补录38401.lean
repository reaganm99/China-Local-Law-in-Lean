import Std

/- 各项只处理明示分支和已查明事实。仅按所列单位比较，未对零头或例外作推断。 -/
namespace LocalLaw.Supplement

/- 《青海省人民代表大会代表履职管理办法（试行）》
https://flk.npc.gov.cn/detail?id=2c90e5bb64fa831301658a1f30780e20
原文节选
第十二条（节选）　省人大代表长期不联系群众，与固定联系人失去联系一年以上的，由原选举单位相关负责同志进行约谈，约谈后仍未积极联系群众的，劝其辞去省人大代表职务。
代表约谈的联系条件
-/
-- 代表约谈的联系条件。长期不联系群众且与固定联系人失联满一年，月份为整月。
def interview_a595edca2ff9_12 (provincialDeputy prolongedAbsence : Bool) (months : Nat) : Bool :=
  provincialDeputy && prolongedAbsence && decide (12 ≤ months)
theorem rule_a595edca2ff9_12 : interview_a595edca2ff9_12 true true 12 = true ∧ interview_a595edca2ff9_12 true true 11 = false := by decide
example : interview_a595edca2ff9_12 true true 12 = true := by decide
example : interview_a595edca2ff9_12 true true 11 = false := by decide
example : interview_a595edca2ff9_12 true false 13 = false := by decide

end LocalLaw.Supplement

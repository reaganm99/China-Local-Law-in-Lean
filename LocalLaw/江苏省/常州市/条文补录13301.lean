import LocalLaw.ActionChecklist

/- 只核对同一义务下多个要求的材料。共同限定、主语、对象和各段内部的并列内容按整句核实。
逐段确认适用性与记录，至少有一段适用。只有确认不适用的段落才可略过，不能以未知代替排除。
不从记录齐备推出实体合法，也不推导各段的先后顺序。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ActionChecklist

/- 《常州市新能源产业促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d3bc018f61bc1f965d58
原文节选
第五十三条（节选）　市、县级市（区）人民政府及其有关部门应当创新监管理念和方式，建立新能源产业创新创业容错机制，对新能源领域的新技术、新产业、新业态、新模式，依法实行包容审慎监管。
同一义务下的连续要求记录
-/
def check_5e1a84009411_53 : Rule :=
  ⟨"市、县级市（区）人民政府及其有关部门", ["创新监管理念和方式", "建立新能源产业创新创业容错机制", "对新能源领域的新技术、新产业、新业态、新模式", "依法实行包容审慎监管"]⟩
theorem rule_5e1a84009411_53 (e : Evidence) :
    complete check_5e1a84009411_53 e = true ↔ e.sameCase = true ∧ e.context check_5e1a84009411_53.subject = .yes ∧
      (∃ a ∈ check_5e1a84009411_53.actions, documented check_5e1a84009411_53 e a = true) ∧
      ∀ a ∈ check_5e1a84009411_53.actions, e.applicable a = .no ∨ documented check_5e1a84009411_53 e a = true :=
  complete_iff check_5e1a84009411_53 e
set_option maxRecDepth 4096 in
example : tests check_5e1a84009411_53 =
    [true, false, false, false, false, false, false, false, true, false] := by rfl

end LocalLaw.Supplement

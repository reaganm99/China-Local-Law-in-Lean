import LocalLaw.ActionChecklist

/- 只核对同一义务下多个要求的材料。共同限定、主语、对象和各段内部的并列内容按整句核实。
逐段确认适用性与记录，至少有一段适用。只有确认不适用的段落才可略过，不能以未知代替排除。
不从记录齐备推出实体合法，也不推导各段的先后顺序。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ActionChecklist

/- 《安阳市城镇居民二次供水条例》
https://flk.npc.gov.cn/detail?id=2c90e5b9688824190168ad596a5b0b10
原文节选
第十二条（节选）　城镇居民二次供水设施涉及饮用水卫生安全的产品应当按照规定进行卫生安全性评价，符合国家卫生标准和卫生规范。
同一义务下的连续要求记录
-/
def check_2d399d8d95c9_12 : Rule :=
  ⟨"城镇居民二次供水设施涉及饮用水卫生安全的产品", ["按照规定进行卫生安全性评价", "符合国家卫生标准和卫生规范"]⟩
theorem rule_2d399d8d95c9_12 (e : Evidence) :
    complete check_2d399d8d95c9_12 e = true ↔ e.sameCase = true ∧ e.context check_2d399d8d95c9_12.subject = .yes ∧
      (∃ a ∈ check_2d399d8d95c9_12.actions, documented check_2d399d8d95c9_12 e a = true) ∧
      ∀ a ∈ check_2d399d8d95c9_12.actions, e.applicable a = .no ∨ documented check_2d399d8d95c9_12 e a = true :=
  complete_iff check_2d399d8d95c9_12 e
set_option maxRecDepth 4096 in
example : tests check_2d399d8d95c9_12 =
    [true, false, false, false, false, false, false, false, true, false] := by rfl

end LocalLaw.Supplement

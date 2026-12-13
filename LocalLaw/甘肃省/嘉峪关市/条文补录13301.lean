import LocalLaw.ActionChecklist

/- 只核对同一义务下多个要求的材料。共同限定、主语、对象和各段内部的并列内容按整句核实。
逐段确认适用性与记录，至少有一段适用。只有确认不适用的段落才可略过，不能以未知代替排除。
不从记录齐备推出实体合法，也不推导各段的先后顺序。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ActionChecklist

/- 《嘉峪关市绿化条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a03d0ad80d444c
原文节选
第二十五条（节选）　自然资源行政主管部门在编制镇级国土空间总体规划、村庄规划中应当综合考虑土地属性、土地利用结构和土地适宜性等因素，科学划定绿化用地、合理确定镇村绿化目标和重点任务。
同一义务下的连续要求记录
-/
def check_8abb29f24d27_25 : Rule :=
  ⟨"自然资源行政主管部门在编制镇级国土空间总体规划、村庄规划中", ["综合考虑土地属性、土地利用结构和土地适宜性等因素", "科学划定绿化用地、合理确定镇村绿化目标和重点任务"]⟩
theorem rule_8abb29f24d27_25 (e : Evidence) :
    complete check_8abb29f24d27_25 e = true ↔ e.sameCase = true ∧ e.context check_8abb29f24d27_25.subject = .yes ∧
      (∃ a ∈ check_8abb29f24d27_25.actions, documented check_8abb29f24d27_25 e a = true) ∧
      ∀ a ∈ check_8abb29f24d27_25.actions, e.applicable a = .no ∨ documented check_8abb29f24d27_25 e a = true :=
  complete_iff check_8abb29f24d27_25 e
set_option maxRecDepth 4096 in
example : tests check_8abb29f24d27_25 =
    [true, false, false, false, false, false, false, false, true, false] := by rfl

end LocalLaw.Supplement

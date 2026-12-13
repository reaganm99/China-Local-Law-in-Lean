import LocalLaw.ActionChecklist

/- 只核对同一义务下多个要求的材料。共同限定、主语、对象和各段内部的并列内容按整句核实。
逐段确认适用性与记录，至少有一段适用。只有确认不适用的段落才可略过，不能以未知代替排除。
不从记录齐备推出实体合法，也不推导各段的先后顺序。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ActionChecklist

/- 《长春市轨道交通管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f69d4036ff
原文节选
第十四条（节选）　综合开发应当优先建设轨道交通运营配套设施，统筹安排公共交通枢纽、交通换乘设施、公共步行空间等公共配套设施。
同一义务下的连续要求记录
-/
def check_2ed894ca30c5_14 : Rule :=
  ⟨"综合开发", ["优先建设轨道交通运营配套设施", "统筹安排公共交通枢纽、交通换乘设施、公共步行空间等公共配套设施"]⟩
theorem rule_2ed894ca30c5_14 (e : Evidence) :
    complete check_2ed894ca30c5_14 e = true ↔ e.sameCase = true ∧ e.context check_2ed894ca30c5_14.subject = .yes ∧
      (∃ a ∈ check_2ed894ca30c5_14.actions, documented check_2ed894ca30c5_14 e a = true) ∧
      ∀ a ∈ check_2ed894ca30c5_14.actions, e.applicable a = .no ∨ documented check_2ed894ca30c5_14 e a = true :=
  complete_iff check_2ed894ca30c5_14 e
set_option maxRecDepth 4096 in
example : tests check_2ed894ca30c5_14 =
    [true, false, false, false, false, false, false, false, true, false] := by rfl

end LocalLaw.Supplement

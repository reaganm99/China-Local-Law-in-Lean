import LocalLaw.ActionChecklist

/- 只核对同一义务下多个要求的材料。共同限定、主语、对象和各段内部的并列内容按整句核实。
逐段确认适用性与记录，至少有一段适用。只有确认不适用的段落才可略过，不能以未知代替排除。
不从记录齐备推出实体合法，也不推导各段的先后顺序。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ActionChecklist

/- 《丽水市促进人才科技融合发展条例》
https://flk.npc.gov.cn/detail?id=ff8081818ba420dc018bd0e6576e333e
原文节选
第七条（节选）　本市应当建立完善人才科技“跨山统筹”机制，促进人才科技资源跨区域、跨领域优化配置和有序合理流动。
同一义务下的连续要求记录
-/
def check_c473d4a755b9_7 : Rule :=
  ⟨"本市", ["建立完善人才科技“跨山统筹”机制", "促进人才科技资源跨区域、跨领域优化配置和有序合理流动"]⟩
theorem rule_c473d4a755b9_7 (e : Evidence) :
    complete check_c473d4a755b9_7 e = true ↔ e.sameCase = true ∧ e.context check_c473d4a755b9_7.subject = .yes ∧
      (∃ a ∈ check_c473d4a755b9_7.actions, documented check_c473d4a755b9_7 e a = true) ∧
      ∀ a ∈ check_c473d4a755b9_7.actions, e.applicable a = .no ∨ documented check_c473d4a755b9_7 e a = true :=
  complete_iff check_c473d4a755b9_7 e
set_option maxRecDepth 4096 in
example : tests check_c473d4a755b9_7 =
    [true, false, false, false, false, false, false, false, true, false] := by rfl

end LocalLaw.Supplement

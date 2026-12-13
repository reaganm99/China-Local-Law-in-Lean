import LocalLaw.ExpressExceptions

/- 明列例外优先于本分句通常结论。外部须先核准主体、前提、其余分句和完整行为。
例外的适用须独立取证。未能排除例外时保留待核，命中例外不推出相反义务。
仅核对一次具体行为。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ExpressExceptions

/- 《连云港市海岛保护条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016cad1f8b444221
原文节选
第二十二条（节选）　禁止在达山岛（达东礁）领海基点保护范围内进行工程建设以及其他可能改变地形、地貌的活动，但专门为了保护领海基点实施的工程建设活动除外。
禁止事项明示除外核对
-/
def check_6cff3ba4926c_22 : Rule :=
  ⟨"", .ban, "在达山岛（达东礁）领海基点保护范围内进行工程建设以及其他可能改变地形、地貌的活动", "专门为了保护领海基点实施的工程建设活动"⟩
theorem rule_6cff3ba4926c_22 (e : Evidence) :
    (review check_6cff3ba4926c_22 e = .exceptionApplies ↔
     e.scope = .yes ∧ e.excepted check_6cff3ba4926c_22.exception = .yes) ∧
    (review check_6cff3ba4926c_22 e = ordinary check_6cff3ba4926c_22.mode .yes ↔
     e.scope = .yes ∧ e.excepted check_6cff3ba4926c_22.exception = .no ∧ e.happened check_6cff3ba4926c_22.action = .yes) :=
  ⟨exception_iff check_6cff3ba4926c_22 e, main_iff check_6cff3ba4926c_22 e⟩
example : tests check_6cff3ba4926c_22 =
    [.outside, .pending, .exceptionApplies, .exceptionApplies, .exceptionApplies,
     .pending, .pending, .pending, .prohibited, .clear, .pending] := by rfl

end LocalLaw.Supplement

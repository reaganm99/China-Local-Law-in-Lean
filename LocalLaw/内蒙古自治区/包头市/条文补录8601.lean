import LocalLaw.ExpressExceptions

/- 明列例外优先于本分句通常结论。外部须先核准主体、前提、其余分句和完整行为。
例外的适用须独立取证。未能排除例外时保留待核，命中例外不推出相反义务。
仅核对一次具体行为。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ExpressExceptions

/- 《包头市志愿服务条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612814467454e6
原文节选
第二十五条（节选）　志愿服务组织应当避免安排志愿者参加具有高风险的志愿服务活动，但志愿服务组织与志愿者另有约定的除外。
义务事项明示除外核对
-/
def check_194f17f0e88d_25 : Rule :=
  ⟨"志愿服务组织", .duty, "避免安排志愿者参加具有高风险的志愿服务活动", "志愿服务组织与志愿者另有约定的"⟩
theorem rule_194f17f0e88d_25 (e : Evidence) :
    (review check_194f17f0e88d_25 e = .exceptionApplies ↔
     e.scope = .yes ∧ e.excepted check_194f17f0e88d_25.exception = .yes) ∧
    (review check_194f17f0e88d_25 e = ordinary check_194f17f0e88d_25.mode .yes ↔
     e.scope = .yes ∧ e.excepted check_194f17f0e88d_25.exception = .no ∧ e.happened check_194f17f0e88d_25.action = .yes) :=
  ⟨exception_iff check_194f17f0e88d_25 e, main_iff check_194f17f0e88d_25 e⟩
example : tests check_194f17f0e88d_25 =
    [.outside, .pending, .exceptionApplies, .exceptionApplies, .exceptionApplies,
     .pending, .pending, .pending, .fulfilled, .missing, .pending] := by rfl

end LocalLaw.Supplement

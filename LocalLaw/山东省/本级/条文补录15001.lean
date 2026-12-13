import LocalLaw.ExpressExceptions

/- 明列例外优先于本分句通常结论。外部须先核准主体、前提、其余分句和完整行为。
例外的适用须独立取证。未能排除例外时保留待核，命中例外不推出相反义务。
仅核对一次具体行为。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ExpressExceptions

/- 《山东省道路运输条例》
https://flk.npc.gov.cn/detail?id=ff80818180adcc8a0180d11251fc6d8d
原文节选
第三十二条（节选）　除驾驶人员外，应当随车配备押运人员。
义务事项明示除外核对
-/
def check_9086c9792e3b_32 : Rule :=
  ⟨"", .duty, "随车配备押运人员", "驾驶人员"⟩
theorem rule_9086c9792e3b_32 (e : Evidence) :
    (review check_9086c9792e3b_32 e = .exceptionApplies ↔
     e.scope = .yes ∧ e.excepted check_9086c9792e3b_32.exception = .yes) ∧
    (review check_9086c9792e3b_32 e = ordinary check_9086c9792e3b_32.mode .yes ↔
     e.scope = .yes ∧ e.excepted check_9086c9792e3b_32.exception = .no ∧ e.happened check_9086c9792e3b_32.action = .yes) :=
  ⟨exception_iff check_9086c9792e3b_32 e, main_iff check_9086c9792e3b_32 e⟩
example : tests check_9086c9792e3b_32 =
    [.outside, .pending, .exceptionApplies, .exceptionApplies, .exceptionApplies,
     .pending, .pending, .pending, .fulfilled, .missing, .pending] := by rfl

end LocalLaw.Supplement

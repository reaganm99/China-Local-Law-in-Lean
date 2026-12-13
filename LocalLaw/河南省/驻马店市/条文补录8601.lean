import LocalLaw.ExpressExceptions

/- 明列例外优先于本分句通常结论。外部须先核准主体、前提、其余分句和完整行为。
例外的适用须独立取证。未能排除例外时保留待核，命中例外不推出相反义务。
仅核对一次具体行为。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ExpressExceptions

/- 《驻马店市优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff8081817e9b2546017ed3cbd92d4f0c
原文节选
第十九条（节选）　除法律、法规另有规定或者涉及国家秘密等情形外，政务服务事项应当纳入一体化在线政务服务平台办理。
义务事项明示除外核对
-/
def check_d031c4f9c2b2_19 : Rule :=
  ⟨"政务服务事项", .duty, "纳入一体化在线政务服务平台办理", "法律、法规另有规定或者涉及国家秘密等情形"⟩
theorem rule_d031c4f9c2b2_19 (e : Evidence) :
    (review check_d031c4f9c2b2_19 e = .exceptionApplies ↔
     e.scope = .yes ∧ e.excepted check_d031c4f9c2b2_19.exception = .yes) ∧
    (review check_d031c4f9c2b2_19 e = ordinary check_d031c4f9c2b2_19.mode .yes ↔
     e.scope = .yes ∧ e.excepted check_d031c4f9c2b2_19.exception = .no ∧ e.happened check_d031c4f9c2b2_19.action = .yes) :=
  ⟨exception_iff check_d031c4f9c2b2_19 e, main_iff check_d031c4f9c2b2_19 e⟩
example : tests check_d031c4f9c2b2_19 =
    [.outside, .pending, .exceptionApplies, .exceptionApplies, .exceptionApplies,
     .pending, .pending, .pending, .fulfilled, .missing, .pending] := by rfl

end LocalLaw.Supplement

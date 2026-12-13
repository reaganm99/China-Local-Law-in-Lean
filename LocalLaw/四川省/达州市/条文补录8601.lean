import LocalLaw.ExpressExceptions

/- 明列例外优先于本分句通常结论。外部须先核准主体、前提、其余分句和完整行为。
例外的适用须独立取证。未能排除例外时保留待核，命中例外不推出相反义务。
仅核对一次具体行为。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ExpressExceptions

/- 《达州市优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24df58018ca55c8dbb55ce
原文节选
第十九条（节选）　政务服务事项应当进驻政务服务中心，但法律、法规另有规定或者涉及国家安全、国家秘密等情形除外。
义务事项明示除外核对
-/
def check_3940ffaaecd4_19 : Rule :=
  ⟨"政务服务事项", .duty, "进驻政务服务中心", "法律、法规另有规定或者涉及国家安全、国家秘密等情形"⟩
theorem rule_3940ffaaecd4_19 (e : Evidence) :
    (review check_3940ffaaecd4_19 e = .exceptionApplies ↔
     e.scope = .yes ∧ e.excepted check_3940ffaaecd4_19.exception = .yes) ∧
    (review check_3940ffaaecd4_19 e = ordinary check_3940ffaaecd4_19.mode .yes ↔
     e.scope = .yes ∧ e.excepted check_3940ffaaecd4_19.exception = .no ∧ e.happened check_3940ffaaecd4_19.action = .yes) :=
  ⟨exception_iff check_3940ffaaecd4_19 e, main_iff check_3940ffaaecd4_19 e⟩
example : tests check_3940ffaaecd4_19 =
    [.outside, .pending, .exceptionApplies, .exceptionApplies, .exceptionApplies,
     .pending, .pending, .pending, .fulfilled, .missing, .pending] := by rfl

end LocalLaw.Supplement

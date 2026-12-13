import LocalLaw.ExpressExceptions

/- 明列例外优先于本分句通常结论。外部须先核准主体、前提、其余分句和完整行为。
例外的适用须独立取证。未能排除例外时保留待核，命中例外不推出相反义务。
仅核对一次具体行为。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ExpressExceptions

/- 《盐城市优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697220019b7370494e0c9e
原文节选
第二十七条（节选）　除受场地限制或者涉及国家秘密等情形外，政务服务事项应当全部纳入政务服务中心集中办理。
义务事项明示除外核对
-/
def check_6933ba02e798_27 : Rule :=
  ⟨"政务服务事项", .duty, "全部纳入政务服务中心集中办理", "受场地限制或者涉及国家秘密等情形"⟩
theorem rule_6933ba02e798_27 (e : Evidence) :
    (review check_6933ba02e798_27 e = .exceptionApplies ↔
     e.scope = .yes ∧ e.excepted check_6933ba02e798_27.exception = .yes) ∧
    (review check_6933ba02e798_27 e = ordinary check_6933ba02e798_27.mode .yes ↔
     e.scope = .yes ∧ e.excepted check_6933ba02e798_27.exception = .no ∧ e.happened check_6933ba02e798_27.action = .yes) :=
  ⟨exception_iff check_6933ba02e798_27 e, main_iff check_6933ba02e798_27 e⟩
example : tests check_6933ba02e798_27 =
    [.outside, .pending, .exceptionApplies, .exceptionApplies, .exceptionApplies,
     .pending, .pending, .pending, .fulfilled, .missing, .pending] := by rfl

end LocalLaw.Supplement

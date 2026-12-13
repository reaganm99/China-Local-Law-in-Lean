import LocalLaw.ExpressExceptions

/- 明列例外优先于本分句通常结论。外部须先核准主体、前提、其余分句和完整行为。
例外的适用须独立取证。未能排除例外时保留待核，命中例外不推出相反义务。
仅核对一次具体行为。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ExpressExceptions

/- 《许昌市政务服务条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72c4f019a6b56a67a4f42
原文节选
第九条（节选）　除法律、法规另有规定或者涉及国家秘密等情形外，本市政务服务事项应当按照规定纳入市一体化在线政务服务平台办理。
义务事项明示除外核对
-/
def check_c8ebe208d210_9 : Rule :=
  ⟨"本市政务服务事项", .duty, "按照规定纳入市一体化在线政务服务平台办理", "法律、法规另有规定或者涉及国家秘密等情形"⟩
theorem rule_c8ebe208d210_9 (e : Evidence) :
    (review check_c8ebe208d210_9 e = .exceptionApplies ↔
     e.scope = .yes ∧ e.excepted check_c8ebe208d210_9.exception = .yes) ∧
    (review check_c8ebe208d210_9 e = ordinary check_c8ebe208d210_9.mode .yes ↔
     e.scope = .yes ∧ e.excepted check_c8ebe208d210_9.exception = .no ∧ e.happened check_c8ebe208d210_9.action = .yes) :=
  ⟨exception_iff check_c8ebe208d210_9 e, main_iff check_c8ebe208d210_9 e⟩
example : tests check_c8ebe208d210_9 =
    [.outside, .pending, .exceptionApplies, .exceptionApplies, .exceptionApplies,
     .pending, .pending, .pending, .fulfilled, .missing, .pending] := by rfl

/- 《许昌市集中供热条例》
https://flk.npc.gov.cn/detail?id=ff808181971b83ab0197ab0e30175bd9
原文节选
第十一条（节选）　除特殊情况外，不得设在地下室、地下车库等地下空间。
禁止事项明示除外核对
-/
def check_c1de39ad20a4_11 : Rule :=
  ⟨"", .ban, "设在地下室、地下车库等地下空间", "特殊情况"⟩
theorem rule_c1de39ad20a4_11 (e : Evidence) :
    (review check_c1de39ad20a4_11 e = .exceptionApplies ↔
     e.scope = .yes ∧ e.excepted check_c1de39ad20a4_11.exception = .yes) ∧
    (review check_c1de39ad20a4_11 e = ordinary check_c1de39ad20a4_11.mode .yes ↔
     e.scope = .yes ∧ e.excepted check_c1de39ad20a4_11.exception = .no ∧ e.happened check_c1de39ad20a4_11.action = .yes) :=
  ⟨exception_iff check_c1de39ad20a4_11 e, main_iff check_c1de39ad20a4_11 e⟩
example : tests check_c1de39ad20a4_11 =
    [.outside, .pending, .exceptionApplies, .exceptionApplies, .exceptionApplies,
     .pending, .pending, .pending, .prohibited, .clear, .pending] := by rfl

end LocalLaw.Supplement

import LocalLaw.ExpressExceptions

/- 明列例外优先于本分句通常结论。外部须先核准主体、前提、其余分句和完整行为。
例外的适用须独立取证。未能排除例外时保留待核，命中例外不推出相反义务。
仅核对一次具体行为。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ExpressExceptions

/- 《舟山市电梯安全管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d612018f2cd1e3e6336a
原文节选
第三十四条（节选）　电梯相关信息应当向社会公开，但涉及国家秘密、商业秘密和个人隐私的除外。
义务事项明示除外核对
-/
def check_c08b5b96b71b_34 : Rule :=
  ⟨"电梯相关信息", .duty, "向社会公开", "涉及国家秘密、商业秘密和个人隐私的"⟩
theorem rule_c08b5b96b71b_34 (e : Evidence) :
    (review check_c08b5b96b71b_34 e = .exceptionApplies ↔
     e.scope = .yes ∧ e.excepted check_c08b5b96b71b_34.exception = .yes) ∧
    (review check_c08b5b96b71b_34 e = ordinary check_c08b5b96b71b_34.mode .yes ↔
     e.scope = .yes ∧ e.excepted check_c08b5b96b71b_34.exception = .no ∧ e.happened check_c08b5b96b71b_34.action = .yes) :=
  ⟨exception_iff check_c08b5b96b71b_34 e, main_iff check_c08b5b96b71b_34 e⟩
example : tests check_c08b5b96b71b_34 =
    [.outside, .pending, .exceptionApplies, .exceptionApplies, .exceptionApplies,
     .pending, .pending, .pending, .fulfilled, .missing, .pending] := by rfl

end LocalLaw.Supplement

import LocalLaw.ExpressExceptions

/- 明列例外优先于本分句通常结论。外部须先核准主体、前提、其余分句和完整行为。
例外的适用须独立取证。未能排除例外时保留待核，命中例外不推出相反义务。
仅核对一次具体行为。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ExpressExceptions

/- 《郑州市集会游行示威规定》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612844c35b042d
原文节选
第七条（节选）　公民在本市举行集会、游行、示威，必须向主管机关提出申请并获得许可。《中华人民共和国集会游行示威法》规定不需申请的除外。
义务事项明示除外核对
-/
def check_7acf1d803c0b_7 : Rule :=
  ⟨"公民在本市举行集会、游行、示威，", .duty, "向主管机关提出申请并获得许可", "《中华人民共和国集会游行示威法》规定不需申请的"⟩
theorem rule_7acf1d803c0b_7 (e : Evidence) :
    (review check_7acf1d803c0b_7 e = .exceptionApplies ↔
     e.scope = .yes ∧ e.excepted check_7acf1d803c0b_7.exception = .yes) ∧
    (review check_7acf1d803c0b_7 e = ordinary check_7acf1d803c0b_7.mode .yes ↔
     e.scope = .yes ∧ e.excepted check_7acf1d803c0b_7.exception = .no ∧ e.happened check_7acf1d803c0b_7.action = .yes) :=
  ⟨exception_iff check_7acf1d803c0b_7 e, main_iff check_7acf1d803c0b_7 e⟩
example : tests check_7acf1d803c0b_7 =
    [.outside, .pending, .exceptionApplies, .exceptionApplies, .exceptionApplies,
     .pending, .pending, .pending, .fulfilled, .missing, .pending] := by rfl

end LocalLaw.Supplement

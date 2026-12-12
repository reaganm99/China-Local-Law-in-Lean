import LocalLaw.WrittenSteps

/- 核对书面步骤，明示“并说明理由”等要求时另核说明情况。“可以”仅核对选定的程序。
主体、对象、期限、例外及电子形式等效力由外部核实。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.WrittenSteps

/- 《北京市审计条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24df58018c90c064657f94
原文节选
第二十四条（节选）　市和区审计机关正、副职负责人的任免，应当事先书面征求上一级审计机关的意见。
书面办理要求核对
-/
def check_acffbde165ae_24 : Rule :=
  ⟨"市和区审计机关正、副职负责人的任免，应当事先", false, .solicit, "上一级审计机关的意见", false⟩
theorem rule_acffbde165ae_24 (e : Evidence) :
    review check_acffbde165ae_24 e = .met ↔ complete check_acffbde165ae_24 e :=
  review_iff check_acffbde165ae_24 e
example : tests check_acffbde165ae_24 =
    [.met, .missing, .pending, .formMismatch, .pending, .met, .met, .met, .met, .outside, .pending] := by rfl

end LocalLaw.Supplement

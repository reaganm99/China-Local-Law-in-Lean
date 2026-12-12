import LocalLaw.WrittenSteps

/- 核对书面步骤，明示“并说明理由”等要求时另核说明情况。“可以”仅核对选定的程序。
主体、对象、期限、例外及电子形式等效力由外部核实。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.WrittenSteps

/- 《贵阳市人民代表大会常务委员会讨论决定重大事项规定》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161288abb2f4173
原文节选
第十五条（节选）　常务委员会应当将书面报告印发常务委员会组成人员。
书面办理要求核对
-/
def check_632d27a5ca05_15 : Rule :=
  ⟨"常务委员会应当将", false, .report, "印发常务委员会组成人员", false⟩
theorem rule_632d27a5ca05_15 (e : Evidence) :
    review check_632d27a5ca05_15 e = .met ↔ complete check_632d27a5ca05_15 e :=
  review_iff check_632d27a5ca05_15 e
example : tests check_632d27a5ca05_15 =
    [.met, .missing, .pending, .formMismatch, .pending, .met, .met, .met, .met, .outside, .pending] := by rfl

end LocalLaw.Supplement

import LocalLaw.WrittenSteps

/- 核对书面步骤，明示“并说明理由”等要求时另核说明情况。“可以”仅核对选定的程序。
主体、对象、期限、例外及电子形式等效力由外部核实。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.WrittenSteps

/- 《梧州市立法条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b3aa019efe42632f5f35
原文节选
第六十九条（节选）　地方性法规公布施行满一年的，负责法规实施的机关应当将法规的实施情况书面报告常务委员会。
书面办理要求核对
-/
def check_611093d40eb6_69 : Rule :=
  ⟨"地方性法规公布施行满一年的，负责法规实施的机关应当将法规的实施情况", false, .report, "常务委员会", false⟩
theorem rule_611093d40eb6_69 (e : Evidence) :
    review check_611093d40eb6_69 e = .met ↔ complete check_611093d40eb6_69 e :=
  review_iff check_611093d40eb6_69 e
example : tests check_611093d40eb6_69 =
    [.met, .missing, .pending, .formMismatch, .pending, .met, .met, .met, .met, .outside, .pending] := by rfl

end LocalLaw.Supplement

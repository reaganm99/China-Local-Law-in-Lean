import LocalLaw.WrittenSteps

/- 核对书面步骤，明示“并说明理由”等要求时另核说明情况。“可以”仅核对选定的程序。
主体、对象、期限、例外及电子形式等效力由外部核实。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.WrittenSteps

/- 《枣庄市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b3aa019ed8bc42ba4b27
原文节选
第六十七条（节选）　地方性法规施行满一年的，负责法规实施的单位应当向常务委员会书面报告地方性法规的实施情况。
书面办理要求核对
-/
def check_1a1ff0c24bb8_67 : Rule :=
  ⟨"地方性法规施行满一年的，负责法规实施的单位应当向常务委员会", false, .report, "地方性法规的实施情况", false⟩
theorem rule_1a1ff0c24bb8_67 (e : Evidence) :
    review check_1a1ff0c24bb8_67 e = .met ↔ complete check_1a1ff0c24bb8_67 e :=
  review_iff check_1a1ff0c24bb8_67 e
example : tests check_1a1ff0c24bb8_67 =
    [.met, .missing, .pending, .formMismatch, .pending, .met, .met, .met, .met, .outside, .pending] := by rfl

end LocalLaw.Supplement

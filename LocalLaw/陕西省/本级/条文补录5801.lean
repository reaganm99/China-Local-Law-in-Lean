import LocalLaw.WrittenSteps

/- 核对书面步骤，明示“并说明理由”等要求时另核说明情况。“可以”仅核对选定的程序。
主体、对象、期限、例外及电子形式等效力由外部核实。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.WrittenSteps

/- 《陕西省预算审查监督条例》
https://flk.npc.gov.cn/detail?id=ff808081736ba7420173c34a0cc82922
原文节选
第二十五条（节选）　本级人民政府应当按照规定时限向本级人民代表大会常务委员会书面报告处理情况。
书面办理要求核对
-/
def check_6fa6cdae210a_25 : Rule :=
  ⟨"本级人民政府应当按照规定时限向本级人民代表大会常务委员会", false, .report, "处理情况", false⟩
theorem rule_6fa6cdae210a_25 (e : Evidence) :
    review check_6fa6cdae210a_25 e = .met ↔ complete check_6fa6cdae210a_25 e :=
  review_iff check_6fa6cdae210a_25 e
example : tests check_6fa6cdae210a_25 =
    [.met, .missing, .pending, .formMismatch, .pending, .met, .met, .met, .met, .outside, .pending] := by rfl

/- 《陕西省预算审查监督条例》
https://flk.npc.gov.cn/detail?id=ff808081736ba7420173c34a0cc82922
原文节选
第四十七条（节选）　本级人民政府应当按照规定时限向本级人民代表大会常务委员会书面报告处理情况。
书面办理要求核对
-/
def check_6fa6cdae210a_47 : Rule :=
  ⟨"本级人民政府应当按照规定时限向本级人民代表大会常务委员会", false, .report, "处理情况", false⟩
theorem rule_6fa6cdae210a_47 (e : Evidence) :
    review check_6fa6cdae210a_47 e = .met ↔ complete check_6fa6cdae210a_47 e :=
  review_iff check_6fa6cdae210a_47 e
example : tests check_6fa6cdae210a_47 =
    [.met, .missing, .pending, .formMismatch, .pending, .met, .met, .met, .met, .outside, .pending] := by rfl

end LocalLaw.Supplement

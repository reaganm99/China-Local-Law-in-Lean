import LocalLaw.WrittenSteps

/- 核对书面步骤，明示“并说明理由”等要求时另核说明情况。“可以”仅核对选定的程序。
主体、对象、期限、例外及电子形式等效力由外部核实。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.WrittenSteps

/- 《海南省人民代表大会代表建议、批评和意见办理工作条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612806eaab48a8
原文节选
第十二条（节选）　代表建议、批评和意见的交办机关应当将确定的具体承办单位及时书面告知代表。
书面办理要求核对
-/
def check_a51730f02f87_12 : Rule :=
  ⟨"代表建议、批评和意见的交办机关应当将确定的具体承办单位及时", false, .inform, "代表", false⟩
theorem rule_a51730f02f87_12 (e : Evidence) :
    review check_a51730f02f87_12 e = .met ↔ complete check_a51730f02f87_12 e :=
  review_iff check_a51730f02f87_12 e
example : tests check_a51730f02f87_12 =
    [.met, .missing, .pending, .formMismatch, .pending, .met, .met, .met, .met, .outside, .pending] := by rfl

/- 《海南省人民代表大会常务委员会讨论、决定重大事项的规定》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f927fb39d6
原文节选
第十条（节选）　省人大常委会作出的重大事项决定，有关机关应当在2个月内将执行情况书面报告省人大常委会。
书面办理要求核对
-/
def check_20dd169fba70_10 : Rule :=
  ⟨"省人大常委会作出的重大事项决定，有关机关应当在2个月内将执行情况", false, .report, "省人大常委会", false⟩
theorem rule_20dd169fba70_10 (e : Evidence) :
    review check_20dd169fba70_10 e = .met ↔ complete check_20dd169fba70_10 e :=
  review_iff check_20dd169fba70_10 e
example : tests check_20dd169fba70_10 =
    [.met, .missing, .pending, .formMismatch, .pending, .met, .met, .met, .met, .outside, .pending] := by rfl

end LocalLaw.Supplement

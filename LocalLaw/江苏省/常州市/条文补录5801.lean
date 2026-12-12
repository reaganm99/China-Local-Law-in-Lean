import LocalLaw.WrittenSteps

/- 核对书面步骤，明示“并说明理由”等要求时另核说明情况。“可以”仅核对选定的程序。
主体、对象、期限、例外及电子形式等效力由外部核实。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.WrittenSteps

/- 《常州市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d3bc018f61b6f6435d08
原文节选
第十一条（节选）　国家机关、政党、人民团体、企业事业单位以及其他组织和公民都可以向市人民代表大会及其常务委员会书面提出制定地方性法规的建议。
书面可选程序核对
-/
def check_35f278c2ae71_11 : Rule :=
  ⟨"国家机关、政党、人民团体、企业事业单位以及其他组织和公民都可以向市人民代表大会及其常务委员会", true, .submit, "制定地方性法规的建议", false⟩
theorem rule_35f278c2ae71_11 (e : Evidence) :
    review check_35f278c2ae71_11 e = .met ↔ complete check_35f278c2ae71_11 e :=
  review_iff check_35f278c2ae71_11 e
example : tests check_35f278c2ae71_11 =
    [.met, .missing, .pending, .formMismatch, .pending, .met, .met, .unused, .pending, .outside, .pending] := by rfl

end LocalLaw.Supplement

import LocalLaw.WrittenSteps

/- 核对书面步骤，明示“并说明理由”等要求时另核说明情况。“可以”仅核对选定的程序。
主体、对象、期限、例外及电子形式等效力由外部核实。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.WrittenSteps

/- 《鸡西市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0196a3543bac279e
原文节选
第十四条（节选）　国家机关、政党、人民团体、企业事业单位以及其他组织和公民都可以向市人民代表大会及其常务委员会书面提出制定地方性法规的建议。
书面可选程序核对
-/
def check_e95efa563557_14 : Rule :=
  ⟨"国家机关、政党、人民团体、企业事业单位以及其他组织和公民都可以向市人民代表大会及其常务委员会", true, .submit, "制定地方性法规的建议", false⟩
theorem rule_e95efa563557_14 (e : Evidence) :
    review check_e95efa563557_14 e = .met ↔ complete check_e95efa563557_14 e :=
  review_iff check_e95efa563557_14 e
example : tests check_e95efa563557_14 =
    [.met, .missing, .pending, .formMismatch, .pending, .met, .met, .unused, .pending, .outside, .pending] := by rfl

end LocalLaw.Supplement

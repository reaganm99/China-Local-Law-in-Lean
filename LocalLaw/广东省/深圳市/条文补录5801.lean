import LocalLaw.WrittenSteps

/- 核对书面步骤，明示“并说明理由”等要求时另核说明情况。“可以”仅核对选定的程序。
主体、对象、期限、例外及电子形式等效力由外部核实。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.WrittenSteps

/- 《深圳市人民代表大会审查和批准国民经济和社会发展计划及预算规定国民经济和社会发展计划及预算规定》
https://flk.npc.gov.cn/detail?id=2c90e5b96214c5010163968acb9b443f
原文节选
第十六条（节选）　市人民代表大会代表十人以上联名可以就与计划、预算有关的问题书面提出对市人民政府及其所属工作部门的质询案。
书面可选程序核对
-/
def check_4900fe93bf39_16 : Rule :=
  ⟨"市人民代表大会代表十人以上联名可以就与计划、预算有关的问题", true, .submit, "对市人民政府及其所属工作部门的质询案", false⟩
theorem rule_4900fe93bf39_16 (e : Evidence) :
    review check_4900fe93bf39_16 e = .met ↔ complete check_4900fe93bf39_16 e :=
  review_iff check_4900fe93bf39_16 e
example : tests check_4900fe93bf39_16 =
    [.met, .missing, .pending, .formMismatch, .pending, .met, .met, .unused, .pending, .outside, .pending] := by rfl

end LocalLaw.Supplement

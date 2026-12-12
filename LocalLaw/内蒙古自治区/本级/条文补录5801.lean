import LocalLaw.WrittenSteps

/- 核对书面步骤，明示“并说明理由”等要求时另核说明情况。“可以”仅核对选定的程序。
主体、对象、期限、例外及电子形式等效力由外部核实。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.WrittenSteps

/- 《内蒙古自治区人民代表大会常务委员会询问和质询的规定》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e362e52267
原文节选
第十二条（节选）　在常务委员会会议期间，常务委员会组成人员五人以上联名可以向常务委员会书面提出对自治区人民政府及其部门和自治区高级人民法院、自治区人民检察院的质询案。
书面可选程序核对
-/
def check_84ac6b8d23b8_12 : Rule :=
  ⟨"在常务委员会会议期间，常务委员会组成人员五人以上联名可以向常务委员会", true, .submit, "对自治区人民政府及其部门和自治区高级人民法院、自治区人民检察院的质询案", false⟩
theorem rule_84ac6b8d23b8_12 (e : Evidence) :
    review check_84ac6b8d23b8_12 e = .met ↔ complete check_84ac6b8d23b8_12 e :=
  review_iff check_84ac6b8d23b8_12 e
example : tests check_84ac6b8d23b8_12 =
    [.met, .missing, .pending, .formMismatch, .pending, .met, .met, .unused, .pending, .outside, .pending] := by rfl

end LocalLaw.Supplement

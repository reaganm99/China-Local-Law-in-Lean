import LocalLaw.WrittenSteps

/- 核对书面步骤，明示“并说明理由”等要求时另核说明情况。“可以”仅核对选定的程序。
主体、对象、期限、例外及电子形式等效力由外部核实。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.WrittenSteps

/- 《临汾市地方立法条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d612018f61b95cd82c8b
原文节选
第七十条（节选）　市人民政府、市监察委员会、市中级人民法院、市人民检察院和市人民代表大会各专门委员会以及县（市、区）的人民代表大会常务委员会，可以向常务委员会书面提出法规解释要求。
书面可选程序核对
-/
def check_832ca0ef4d41_70 : Rule :=
  ⟨"市人民政府、市监察委员会、市中级人民法院、市人民检察院和市人民代表大会各专门委员会以及县（市、区）的人民代表大会常务委员会，可以向常务委员会", true, .submit, "法规解释要求", false⟩
theorem rule_832ca0ef4d41_70 (e : Evidence) :
    review check_832ca0ef4d41_70 e = .met ↔ complete check_832ca0ef4d41_70 e :=
  review_iff check_832ca0ef4d41_70 e
example : tests check_832ca0ef4d41_70 =
    [.met, .missing, .pending, .formMismatch, .pending, .met, .met, .unused, .pending, .outside, .pending] := by rfl

end LocalLaw.Supplement

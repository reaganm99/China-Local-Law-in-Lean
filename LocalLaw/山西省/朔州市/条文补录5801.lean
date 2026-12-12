import LocalLaw.WrittenSteps

/- 核对书面步骤，明示“并说明理由”等要求时另核说明情况。“可以”仅核对选定的程序。
主体、对象、期限、例外及电子形式等效力由外部核实。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.WrittenSteps

/- 《朔州市地方立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0931019305a3e2707810
原文节选
第六十九条（节选）　市人民政府、市监察委员会、市中级人民法院、市人民检察院、市人民代表大会各专门委员会以及县（市、区）人民代表大会常务委员会，可以向常务委员会书面提出法规解释要求。
书面可选程序核对
-/
def check_c616770fb9e7_69 : Rule :=
  ⟨"市人民政府、市监察委员会、市中级人民法院、市人民检察院、市人民代表大会各专门委员会以及县（市、区）人民代表大会常务委员会，可以向常务委员会", true, .submit, "法规解释要求", false⟩
theorem rule_c616770fb9e7_69 (e : Evidence) :
    review check_c616770fb9e7_69 e = .met ↔ complete check_c616770fb9e7_69 e :=
  review_iff check_c616770fb9e7_69 e
example : tests check_c616770fb9e7_69 =
    [.met, .missing, .pending, .formMismatch, .pending, .met, .met, .unused, .pending, .outside, .pending] := by rfl

end LocalLaw.Supplement

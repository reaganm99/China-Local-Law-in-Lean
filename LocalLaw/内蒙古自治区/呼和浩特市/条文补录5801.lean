import LocalLaw.WrittenSteps

/- 核对书面步骤，明示“并说明理由”等要求时另核说明情况。“可以”仅核对选定的程序。
主体、对象、期限、例外及电子形式等效力由外部核实。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.WrittenSteps

/- 《呼和浩特市人民代表大会常务委员会议事规则》
https://flk.npc.gov.cn/detail?id=ff8081818f19d612018f51ef26ed7062
原文节选
第二十八条（节选）　在常务委员会会议期间，常务委员会组成人员五人以上联名，可以向常务委员会书面提出对市人民政府及其所属委、办、局和市监察委员会、市中级人民法院、市人民检察院的质询案。
书面可选程序核对
-/
def check_225dcff0277c_28 : Rule :=
  ⟨"在常务委员会会议期间，常务委员会组成人员五人以上联名，可以向常务委员会", true, .submit, "对市人民政府及其所属委、办、局和市监察委员会、市中级人民法院、市人民检察院的质询案", false⟩
theorem rule_225dcff0277c_28 (e : Evidence) :
    review check_225dcff0277c_28 e = .met ↔ complete check_225dcff0277c_28 e :=
  review_iff check_225dcff0277c_28 e
example : tests check_225dcff0277c_28 =
    [.met, .missing, .pending, .formMismatch, .pending, .met, .met, .unused, .pending, .outside, .pending] := by rfl

end LocalLaw.Supplement

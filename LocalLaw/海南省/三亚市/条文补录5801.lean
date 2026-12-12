import LocalLaw.WrittenSteps

/- 核对书面步骤，明示“并说明理由”等要求时另核说明情况。“可以”仅核对选定的程序。
主体、对象、期限、例外及电子形式等效力由外部核实。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.WrittenSteps

/- 《三沙市人民代表大会常务委员会议事规则》
https://flk.npc.gov.cn/detail?id=ff8081819fad4019019fc76182f07438
原文节选
第三十一条（节选）　在常务委员会会议期间，常务委员会组成人员五人以上联名，可以向常务委员会书面提出对市人民政府及其所属工作部门、市监察委员会、市中级人民法院、市人民检察院的质询案。
书面可选程序核对
-/
def check_5c7e6830570b_31 : Rule :=
  ⟨"在常务委员会会议期间，常务委员会组成人员五人以上联名，可以向常务委员会", true, .submit, "对市人民政府及其所属工作部门、市监察委员会、市中级人民法院、市人民检察院的质询案", false⟩
theorem rule_5c7e6830570b_31 (e : Evidence) :
    review check_5c7e6830570b_31 e = .met ↔ complete check_5c7e6830570b_31 e :=
  review_iff check_5c7e6830570b_31 e
example : tests check_5c7e6830570b_31 =
    [.met, .missing, .pending, .formMismatch, .pending, .met, .met, .unused, .pending, .outside, .pending] := by rfl

end LocalLaw.Supplement

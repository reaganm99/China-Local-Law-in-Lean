import LocalLaw.WrittenSteps

/- 核对书面步骤，明示“并说明理由”等要求时另核说明情况。“可以”仅核对选定的程序。
主体、对象、期限、例外及电子形式等效力由外部核实。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.WrittenSteps

/- 《齐齐哈尔市人民代表大会常务委员会议事规则》
https://flk.npc.gov.cn/detail?id=ff808181857bbb76018585199c701259
原文节选
第二十九条（节选）　常务委员会会议期间，常务委员会组成人员五人以上联名，可以向常务委员会书面提出对市人民政府及其工作部门、市监察委员会、市中级人民法院、市人民检察院的质询案。
书面可选程序核对
-/
def check_1d64eb3027bf_29 : Rule :=
  ⟨"常务委员会会议期间，常务委员会组成人员五人以上联名，可以向常务委员会", true, .submit, "对市人民政府及其工作部门、市监察委员会、市中级人民法院、市人民检察院的质询案", false⟩
theorem rule_1d64eb3027bf_29 (e : Evidence) :
    review check_1d64eb3027bf_29 e = .met ↔ complete check_1d64eb3027bf_29 e :=
  review_iff check_1d64eb3027bf_29 e
example : tests check_1d64eb3027bf_29 =
    [.met, .missing, .pending, .formMismatch, .pending, .met, .met, .unused, .pending, .outside, .pending] := by rfl

end LocalLaw.Supplement

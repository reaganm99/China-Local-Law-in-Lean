import LocalLaw.WrittenSteps

/- 核对书面步骤，明示“并说明理由”等要求时另核说明情况。“可以”仅核对选定的程序。
主体、对象、期限、例外及电子形式等效力由外部核实。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.WrittenSteps

/- 《太原市人民代表大会常务委员会讨论决定重大事项的规定》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281aa1cc5ba5
原文节选
第十条（节选）　市人民代表大会常务委员会依据本规定作出的决议、决定，市人民政府、市中级人民法院、市人民检察院应当将执行情况在规定时间内书面报告常务委员会。
书面办理要求核对
-/
def check_946038493011_10 : Rule :=
  ⟨"市人民代表大会常务委员会依据本规定作出的决议、决定，市人民政府、市中级人民法院、市人民检察院应当将执行情况在规定时间内", false, .report, "常务委员会", false⟩
theorem rule_946038493011_10 (e : Evidence) :
    review check_946038493011_10 e = .met ↔ complete check_946038493011_10 e :=
  review_iff check_946038493011_10 e
example : tests check_946038493011_10 =
    [.met, .missing, .pending, .formMismatch, .pending, .met, .met, .met, .met, .outside, .pending] := by rfl

end LocalLaw.Supplement

import LocalLaw.WrittenSteps

/- 核对书面步骤，明示“并说明理由”等要求时另核说明情况。“可以”仅核对选定的程序。
主体、对象、期限、例外及电子形式等效力由外部核实。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.WrittenSteps

/- 《广州市实施《中华人民共和国工会法》办法》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b019444db541d606f
原文节选
第二十七条（节选）　相关部门应当将处理结果书面通知工会。
书面办理要求核对
-/
def check_74b8b6e1b7e0_27 : Rule :=
  ⟨"相关部门应当将处理结果", false, .notify, "工会", false⟩
theorem rule_74b8b6e1b7e0_27 (e : Evidence) :
    review check_74b8b6e1b7e0_27 e = .met ↔ complete check_74b8b6e1b7e0_27 e :=
  review_iff check_74b8b6e1b7e0_27 e
example : tests check_74b8b6e1b7e0_27 =
    [.met, .missing, .pending, .formMismatch, .pending, .met, .met, .met, .met, .outside, .pending] := by rfl

end LocalLaw.Supplement

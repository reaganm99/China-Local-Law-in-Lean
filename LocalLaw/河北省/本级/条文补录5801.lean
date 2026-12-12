import LocalLaw.WrittenSteps

/- 核对书面步骤，明示“并说明理由”等要求时另核说明情况。“可以”仅核对选定的程序。
主体、对象、期限、例外及电子形式等效力由外部核实。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.WrittenSteps

/- 《河北省实施《中华人民共和国文物保护法》办法》
https://flk.npc.gov.cn/detail?id=ff8081817cbadfae017ccb1d393150b6
原文节选
第十五条（节选）　涉及文物保护事项的基本建设项目，项目审批主管部门应当在项目审批前书面征求人民政府文物行政主管部门的意见。
书面办理要求核对
-/
def check_b2b559d2d279_15 : Rule :=
  ⟨"涉及文物保护事项的基本建设项目，项目审批主管部门应当在项目审批前", false, .solicit, "人民政府文物行政主管部门的意见", false⟩
theorem rule_b2b559d2d279_15 (e : Evidence) :
    review check_b2b559d2d279_15 e = .met ↔ complete check_b2b559d2d279_15 e :=
  review_iff check_b2b559d2d279_15 e
example : tests check_b2b559d2d279_15 =
    [.met, .missing, .pending, .formMismatch, .pending, .met, .met, .met, .met, .outside, .pending] := by rfl

end LocalLaw.Supplement

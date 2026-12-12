import LocalLaw.ChoiceRoutes

/- 分别核对“可以……，也可以……”明列的两个选项。先核实共同适用范围和主体，
再就所选的那一项核对实际行为、限制及程序。未选择另一项不影响本项核对。
能否兼用、其他路径和最终办理结果另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ChoiceRoutes

/- 《南昌市人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161287ab3f4373a
原文节选
第五十八条（节选）　主席团认为必要的时候，可以将答复质询案的情况报告印发会议，也可以提请大会全体会议作出相应的决定。
两条可选路径核对
-/
def check_04048ecbfdd0_58 : Rule := ⟨"主席团认为必要的时候，", "将答复质询案的情况报告印发会议", "提请大会全体会议作出相应的决定"⟩
theorem rule_04048ecbfdd0_58 (e : Evidence) (choice : Selection) :
    review check_04048ecbfdd0_58 e choice = .available ↔ fitsOption check_04048ecbfdd0_58 e choice :=
  review_iff check_04048ecbfdd0_58 e choice
example : tests check_04048ecbfdd0_58 =
    [.available, .conditionAbsent, .conditionAbsent, .available, .pending, .pending, .separateReview,
     .outside, .pending, .wrongActor, .pending, .notThisRoute, .pending] := by rfl

end LocalLaw.Supplement

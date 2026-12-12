import LocalLaw.ChoiceRoutes

/- 分别核对“可以……，也可以……”明列的两个选项。先核实共同适用范围和主体，
再就所选的那一项核对实际行为、限制及程序。未选择另一项不影响本项核对。
能否兼用、其他路径和最终办理结果另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ChoiceRoutes

/- 《儋州市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff80818196802109019685adf1351fc7
原文节选
第三十九条（节选）　市人大常委会会议审议地方性法规案时，可以分组审议，也可以根据需要召开联组会议或者全体会议审议。
两条可选路径核对
-/
def check_739ad2d3b121_39 : Rule := ⟨"市人大常委会会议审议地方性法规案时，", "分组审议", "根据需要召开联组会议或者全体会议审议"⟩
theorem rule_739ad2d3b121_39 (e : Evidence) (choice : Selection) :
    review check_739ad2d3b121_39 e choice = .available ↔ fitsOption check_739ad2d3b121_39 e choice :=
  review_iff check_739ad2d3b121_39 e choice
example : tests check_739ad2d3b121_39 =
    [.available, .conditionAbsent, .conditionAbsent, .available, .pending, .pending, .separateReview,
     .outside, .pending, .wrongActor, .pending, .notThisRoute, .pending] := by rfl

end LocalLaw.Supplement

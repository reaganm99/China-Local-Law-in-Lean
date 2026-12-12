import LocalLaw.ChoiceRoutes

/- 分别核对“可以……，也可以……”明列的两个选项。先核实共同适用范围和主体，
再就所选的那一项核对实际行为、限制及程序。未选择另一项不影响本项核对。
能否兼用、其他路径和最终办理结果另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ChoiceRoutes

/- 《厦门市人民代表大会代表建议、批评和意见办理办法》
https://flk.npc.gov.cn/detail?id=ff80818198a7eafa0198dfd4d1650350
原文节选
第十三条（节选）　代表建议、批评和意见，可以由代表一人提出，也可以由代表联名提出。
两条可选路径核对
-/
def check_f8b6c7fc22d6_13 : Rule := ⟨"代表建议、批评和意见，", "由代表一人提出", "由代表联名提出"⟩
theorem rule_f8b6c7fc22d6_13 (e : Evidence) (choice : Selection) :
    review check_f8b6c7fc22d6_13 e choice = .available ↔ fitsOption check_f8b6c7fc22d6_13 e choice :=
  review_iff check_f8b6c7fc22d6_13 e choice
example : tests check_f8b6c7fc22d6_13 =
    [.available, .conditionAbsent, .conditionAbsent, .available, .pending, .pending, .separateReview,
     .outside, .pending, .wrongActor, .pending, .notThisRoute, .pending] := by rfl

end LocalLaw.Supplement

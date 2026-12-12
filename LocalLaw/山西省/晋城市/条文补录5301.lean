import LocalLaw.ChoiceRoutes

/- 分别核对“可以……，也可以……”明列的两个选项。先核实共同适用范围和主体，
再就所选的那一项核对实际行为、限制及程序。未选择另一项不影响本项核对。
能否兼用、其他路径和最终办理结果另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ChoiceRoutes

/- 《晋城市机动车停车条例》
https://flk.npc.gov.cn/detail?id=ff808181844232f7018518dffcb355c4
原文节选
第二十五条（节选）　社会投资建设的停车场，投资人可以自行经营、维护和管理，也可以依法委托运营、维护和管理。
两条可选路径核对
-/
def check_75f9b2eea2da_25 : Rule := ⟨"社会投资建设的停车场，投资人", "自行经营、维护和管理", "依法委托运营、维护和管理"⟩
theorem rule_75f9b2eea2da_25 (e : Evidence) (choice : Selection) :
    review check_75f9b2eea2da_25 e choice = .available ↔ fitsOption check_75f9b2eea2da_25 e choice :=
  review_iff check_75f9b2eea2da_25 e choice
example : tests check_75f9b2eea2da_25 =
    [.available, .conditionAbsent, .conditionAbsent, .available, .pending, .pending, .separateReview,
     .outside, .pending, .wrongActor, .pending, .notThisRoute, .pending] := by rfl

end LocalLaw.Supplement

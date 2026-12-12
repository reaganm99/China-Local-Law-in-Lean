import LocalLaw.ChoiceRoutes

/- 分别核对“可以……，也可以……”明列的两个选项。先核实共同适用范围和主体，
再就所选的那一项核对实际行为、限制及程序。未选择另一项不影响本项核对。
能否兼用、其他路径和最终办理结果另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ChoiceRoutes

/- 《盐城市停车管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818b6b8423018b6f06c7550b81
原文节选
第十九条（节选）　社会投资建设的停车场，其所有权人可以自行运营、维护和管理，也可以委托运营、维护和管理。
两条可选路径核对
-/
def check_03b784ddc9c4_19 : Rule := ⟨"社会投资建设的停车场，其所有权人", "自行运营、维护和管理", "委托运营、维护和管理"⟩
theorem rule_03b784ddc9c4_19 (e : Evidence) (choice : Selection) :
    review check_03b784ddc9c4_19 e choice = .available ↔ fitsOption check_03b784ddc9c4_19 e choice :=
  review_iff check_03b784ddc9c4_19 e choice
example : tests check_03b784ddc9c4_19 =
    [.available, .conditionAbsent, .conditionAbsent, .available, .pending, .pending, .separateReview,
     .outside, .pending, .wrongActor, .pending, .notThisRoute, .pending] := by rfl

end LocalLaw.Supplement

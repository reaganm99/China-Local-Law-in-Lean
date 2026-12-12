import LocalLaw.ChoiceRoutes

/- 分别核对“可以……，也可以……”明列的两个选项。先核实共同适用范围和主体，
再就所选的那一项核对实际行为、限制及程序。未选择另一项不影响本项核对。
能否兼用、其他路径和最终办理结果另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ChoiceRoutes

/- 《榆林市机动车停车管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818a1cb709018a2bcbc97a4e2e
原文节选
第二十二条（节选）　社会资本投资建设的停车场，其所有权人可以自主经营和管理，也可以委托经营和管理。
两条可选路径核对
-/
def check_1e93dbdc540a_22 : Rule := ⟨"社会资本投资建设的停车场，其所有权人", "自主经营和管理", "委托经营和管理"⟩
theorem rule_1e93dbdc540a_22 (e : Evidence) (choice : Selection) :
    review check_1e93dbdc540a_22 e choice = .available ↔ fitsOption check_1e93dbdc540a_22 e choice :=
  review_iff check_1e93dbdc540a_22 e choice
example : tests check_1e93dbdc540a_22 =
    [.available, .conditionAbsent, .conditionAbsent, .available, .pending, .pending, .separateReview,
     .outside, .pending, .wrongActor, .pending, .notThisRoute, .pending] := by rfl

end LocalLaw.Supplement

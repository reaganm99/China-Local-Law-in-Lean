import LocalLaw.ChoiceRoutes

/- 分别核对“可以……，也可以……”明列的两个选项。先核实共同适用范围和主体，
再就所选的那一项核对实际行为、限制及程序。未选择另一项不影响本项核对。
能否兼用、其他路径和最终办理结果另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ChoiceRoutes

/- 《平凉市机动车停车条例》
https://flk.npc.gov.cn/detail?id=ff80818198a7ecd40199273598d560c2
原文节选
第二十二条（节选）　社会资本投资的停车设施，其所有权人可以自行经营、维护和管理，也可以委托停车设施经营服务单位运营、维护和管理。
两条可选路径核对
-/
def check_32af51031136_22 : Rule := ⟨"社会资本投资的停车设施，其所有权人", "自行经营、维护和管理", "委托停车设施经营服务单位运营、维护和管理"⟩
theorem rule_32af51031136_22 (e : Evidence) (choice : Selection) :
    review check_32af51031136_22 e choice = .available ↔ fitsOption check_32af51031136_22 e choice :=
  review_iff check_32af51031136_22 e choice
example : tests check_32af51031136_22 =
    [.available, .conditionAbsent, .conditionAbsent, .available, .pending, .pending, .separateReview,
     .outside, .pending, .wrongActor, .pending, .notThisRoute, .pending] := by rfl

end LocalLaw.Supplement

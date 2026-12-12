import LocalLaw.ChoiceRoutes

/- 分别核对“可以……，也可以……”明列的两个选项。先核实共同适用范围和主体，
再就所选的那一项核对实际行为、限制及程序。未选择另一项不影响本项核对。
能否兼用、其他路径和最终办理结果另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ChoiceRoutes

/- 《濮阳市居家社区养老服务设施建设管理规定》
https://flk.npc.gov.cn/detail?id=ff80818199e72d6e019a7ad89fb72da4
原文节选
第十五条（节选）　居家社区养老服务设施的产权主体可以自行运营管理，也可以委托给养老服务机构等专业组织负责运营管理。
两条可选路径核对
-/
def check_5d1db6630303_15 : Rule := ⟨"居家社区养老服务设施的产权主体", "自行运营管理", "委托给养老服务机构等专业组织负责运营管理"⟩
theorem rule_5d1db6630303_15 (e : Evidence) (choice : Selection) :
    review check_5d1db6630303_15 e choice = .available ↔ fitsOption check_5d1db6630303_15 e choice :=
  review_iff check_5d1db6630303_15 e choice
example : tests check_5d1db6630303_15 =
    [.available, .conditionAbsent, .conditionAbsent, .available, .pending, .pending, .separateReview,
     .outside, .pending, .wrongActor, .pending, .notThisRoute, .pending] := by rfl

end LocalLaw.Supplement

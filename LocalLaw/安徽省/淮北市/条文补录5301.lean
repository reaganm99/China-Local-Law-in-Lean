import LocalLaw.ChoiceRoutes

/- 分别核对“可以……，也可以……”明列的两个选项。先核实共同适用范围和主体，
再就所选的那一项核对实际行为、限制及程序。未选择另一项不影响本项核对。
能否兼用、其他路径和最终办理结果另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ChoiceRoutes

/- 《淮北市住宅小区物业管理条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72d6e0199f0e5da6a2688
原文节选
第十五条（节选）　业主大会、业主委员会工作经费，以及业主委员会委员的工作补贴可以由全体业主分摊，也可以从物业共有部分经营所得收益中列支。
两条可选路径核对
-/
def check_edf1389b5a53_15 : Rule := ⟨"业主大会、业主委员会工作经费，以及业主委员会委员的工作补贴", "由全体业主分摊", "从物业共有部分经营所得收益中列支"⟩
theorem rule_edf1389b5a53_15 (e : Evidence) (choice : Selection) :
    review check_edf1389b5a53_15 e choice = .available ↔ fitsOption check_edf1389b5a53_15 e choice :=
  review_iff check_edf1389b5a53_15 e choice
example : tests check_edf1389b5a53_15 =
    [.available, .conditionAbsent, .conditionAbsent, .available, .pending, .pending, .separateReview,
     .outside, .pending, .wrongActor, .pending, .notThisRoute, .pending] := by rfl

end LocalLaw.Supplement

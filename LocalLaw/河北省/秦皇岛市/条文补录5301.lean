import LocalLaw.ChoiceRoutes

/- 分别核对“可以……，也可以……”明列的两个选项。先核实共同适用范围和主体，
再就所选的那一项核对实际行为、限制及程序。未选择另一项不影响本项核对。
能否兼用、其他路径和最终办理结果另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ChoiceRoutes

/- 《秦皇岛市海水浴场管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96a292396016bc1335d7b2dd6
原文节选
第十三条（节选）　海水浴场可以由政府投入建设，也可以引入社会资本建设。
两条可选路径核对
-/
def check_89e5066661fc_13 : Rule := ⟨"海水浴场", "由政府投入建设", "引入社会资本建设"⟩
theorem rule_89e5066661fc_13 (e : Evidence) (choice : Selection) :
    review check_89e5066661fc_13 e choice = .available ↔ fitsOption check_89e5066661fc_13 e choice :=
  review_iff check_89e5066661fc_13 e choice
example : tests check_89e5066661fc_13 =
    [.available, .conditionAbsent, .conditionAbsent, .available, .pending, .pending, .separateReview,
     .outside, .pending, .wrongActor, .pending, .notThisRoute, .pending] := by rfl

end LocalLaw.Supplement

import LocalLaw.ChoiceRoutes

/- 分别核对“可以……，也可以……”明列的两个选项。先核实共同适用范围和主体，
再就所选的那一项核对实际行为、限制及程序。未选择另一项不影响本项核对。
能否兼用、其他路径和最终办理结果另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ChoiceRoutes

/- 《银川市停车场规划建设和车辆停放管理条例》
https://flk.npc.gov.cn/detail?id=ff80818198a7eafa0198f3b36f616b18
原文节选
第二十三条（节选）　停车场可以由停车场产权人自行管理，也可以以出租等方式经营管理。
两条可选路径核对
-/
def check_ed070bb04c60_23 : Rule := ⟨"停车场", "由停车场产权人自行管理", "以出租等方式经营管理"⟩
theorem rule_ed070bb04c60_23 (e : Evidence) (choice : Selection) :
    review check_ed070bb04c60_23 e choice = .available ↔ fitsOption check_ed070bb04c60_23 e choice :=
  review_iff check_ed070bb04c60_23 e choice
example : tests check_ed070bb04c60_23 =
    [.available, .conditionAbsent, .conditionAbsent, .available, .pending, .pending, .separateReview,
     .outside, .pending, .wrongActor, .pending, .notThisRoute, .pending] := by rfl

end LocalLaw.Supplement

import LocalLaw.ChoiceRoutes

/- 分别核对“可以……，也可以……”明列的两个选项。先核实共同适用范围和主体，
再就所选的那一项核对实际行为、限制及程序。未选择另一项不影响本项核对。
能否兼用、其他路径和最终办理结果另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ChoiceRoutes

/- 《漯河市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff808181844232f70184ec44af311b11
原文节选
第二十三条（节选）　业主可以自行管理物业，也可以委托物业服务人管理物业；
两条可选路径核对
-/
def check_4a578a5cf8b0_23 : Rule := ⟨"业主", "自行管理物业", "委托物业服务人管理物业"⟩
theorem rule_4a578a5cf8b0_23 (e : Evidence) (choice : Selection) :
    review check_4a578a5cf8b0_23 e choice = .available ↔ fitsOption check_4a578a5cf8b0_23 e choice :=
  review_iff check_4a578a5cf8b0_23 e choice
example : tests check_4a578a5cf8b0_23 =
    [.available, .conditionAbsent, .conditionAbsent, .available, .pending, .pending, .separateReview,
     .outside, .pending, .wrongActor, .pending, .notThisRoute, .pending] := by rfl

end LocalLaw.Supplement

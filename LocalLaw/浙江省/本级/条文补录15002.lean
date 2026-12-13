import LocalLaw.ChoiceRoutes

/- 分别核对“可以……，也可以……”明列的两个选项。先核实共同适用范围和主体，
再就所选的那一项核对实际行为、限制及程序。未选择另一项不影响本项核对。
能否兼用、其他路径和最终办理结果另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ChoiceRoutes

/- 《浙江省县、乡两级人民代表大会代表选举实施细则》
https://flk.npc.gov.cn/detail?id=ff80808177e75f880178fc8a0b9a48e5
原文节选
第四十四条（节选）　没有附加剥夺政治权利的社区矫正对象和正在取保候审的人，可以到投票站或者选举大会参加投票，也可以在流动票箱投票。
两条可选路径核对
-/
def check_9ec180083ac7_44 : Rule := ⟨"没有附加剥夺政治权利的社区矫正对象和正在取保候审的人，", "到投票站或者选举大会参加投票", "在流动票箱投票"⟩
theorem rule_9ec180083ac7_44 (e : Evidence) (choice : Selection) :
    review check_9ec180083ac7_44 e choice = .available ↔ fitsOption check_9ec180083ac7_44 e choice :=
  review_iff check_9ec180083ac7_44 e choice
example : tests check_9ec180083ac7_44 =
    [.available, .conditionAbsent, .conditionAbsent, .available, .pending, .pending, .separateReview,
     .outside, .pending, .wrongActor, .pending, .notThisRoute, .pending] := by rfl

end LocalLaw.Supplement

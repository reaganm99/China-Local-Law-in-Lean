import LocalLaw.ChoiceRoutes

/- 分别核对“可以……，也可以……”明列的两个选项。先核实共同适用范围和主体，
再就所选的那一项核对实际行为、限制及程序。未选择另一项不影响本项核对。
能否兼用、其他路径和最终办理结果另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ChoiceRoutes

/- 《河源市暴雨灾害预警与响应条例》
https://flk.npc.gov.cn/detail?id=ff808181844232f701845b61fce04da3
原文节选
第二十六条（节选）　防汛抢险救援物资实行分级储备、分级管理和分级负担制度，可以由政府自行储备，也可以委托企业或者其他组织代为储备。
两条可选路径核对
-/
def check_6d983bd94006_26 : Rule := ⟨"防汛抢险救援物资实行分级储备、分级管理和分级负担制度，", "由政府自行储备", "委托企业或者其他组织代为储备"⟩
theorem rule_6d983bd94006_26 (e : Evidence) (choice : Selection) :
    review check_6d983bd94006_26 e choice = .available ↔ fitsOption check_6d983bd94006_26 e choice :=
  review_iff check_6d983bd94006_26 e choice
example : tests check_6d983bd94006_26 =
    [.available, .conditionAbsent, .conditionAbsent, .available, .pending, .pending, .separateReview,
     .outside, .pending, .wrongActor, .pending, .notThisRoute, .pending] := by rfl

end LocalLaw.Supplement

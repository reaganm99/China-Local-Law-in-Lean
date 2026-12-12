import LocalLaw.ChoiceRoutes

/- 分别核对“可以……，也可以……”明列的两个选项。先核实共同适用范围和主体，
再就所选的那一项核对实际行为、限制及程序。未选择另一项不影响本项核对。
能否兼用、其他路径和最终办理结果另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ChoiceRoutes

/- 《山南市立法条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb692e8155016a00214e27713a
原文节选
第十四条（节选）　地方性法规草案由有权提出法规案的机关、市人民代表大会代表或者常务委员会组成人员组织起草，可以自行起草，也可以委托有关部门、单位和组织起草。
两条可选路径核对
-/
def check_c9885e79679d_14 : Rule := ⟨"地方性法规草案由有权提出法规案的机关、市人民代表大会代表或者常务委员会组成人员组织起草，", "自行起草", "委托有关部门、单位和组织起草"⟩
theorem rule_c9885e79679d_14 (e : Evidence) (choice : Selection) :
    review check_c9885e79679d_14 e choice = .available ↔ fitsOption check_c9885e79679d_14 e choice :=
  review_iff check_c9885e79679d_14 e choice
example : tests check_c9885e79679d_14 =
    [.available, .conditionAbsent, .conditionAbsent, .available, .pending, .pending, .separateReview,
     .outside, .pending, .wrongActor, .pending, .notThisRoute, .pending] := by rfl

end LocalLaw.Supplement

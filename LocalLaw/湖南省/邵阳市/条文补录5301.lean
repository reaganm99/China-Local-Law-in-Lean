import LocalLaw.ChoiceRoutes

/- 分别核对“可以……，也可以……”明列的两个选项。先核实共同适用范围和主体，
再就所选的那一项核对实际行为、限制及程序。未选择另一项不影响本项核对。
能否兼用、其他路径和最终办理结果另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ChoiceRoutes

/- 《邵阳市邵水保护条例》
https://flk.npc.gov.cn/detail?id=ff808181831d248b01833f0b785d627e
原文节选
第六条（节选）　对未按照规定履行邵水保护职责的部门和下一级河长，可以约谈该部门负责人和下一级河长，也可以提请本级人民政府约谈该部门负责人和下一级河长。
两条可选路径核对
-/
def check_324d4842daa0_6 : Rule := ⟨"对未按照规定履行邵水保护职责的部门和下一级河长，", "约谈该部门负责人和下一级河长", "提请本级人民政府约谈该部门负责人和下一级河长"⟩
theorem rule_324d4842daa0_6 (e : Evidence) (choice : Selection) :
    review check_324d4842daa0_6 e choice = .available ↔ fitsOption check_324d4842daa0_6 e choice :=
  review_iff check_324d4842daa0_6 e choice
example : tests check_324d4842daa0_6 =
    [.available, .conditionAbsent, .conditionAbsent, .available, .pending, .pending, .separateReview,
     .outside, .pending, .wrongActor, .pending, .notThisRoute, .pending] := by rfl

end LocalLaw.Supplement

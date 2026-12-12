import LocalLaw.ChoiceRoutes

/- 分别核对“可以……，也可以……”明列的两个选项。先核实共同适用范围和主体，
再就所选的那一项核对实际行为、限制及程序。未选择另一项不影响本项核对。
能否兼用、其他路径和最终办理结果另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ChoiceRoutes

/- 《广安市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601965ceb57bf2307
原文节选
第二十一条（节选）　专业性较强的地方性法规草案，可以吸收有关领域专家起草，也可以委托有关专家、教学科研单位、社会组织等起草。
两条可选路径核对
-/
def check_a86f31bf00d7_21 : Rule := ⟨"专业性较强的地方性法规草案，", "吸收有关领域专家起草", "委托有关专家、教学科研单位、社会组织等起草"⟩
theorem rule_a86f31bf00d7_21 (e : Evidence) (choice : Selection) :
    review check_a86f31bf00d7_21 e choice = .available ↔ fitsOption check_a86f31bf00d7_21 e choice :=
  review_iff check_a86f31bf00d7_21 e choice
example : tests check_a86f31bf00d7_21 =
    [.available, .conditionAbsent, .conditionAbsent, .available, .pending, .pending, .separateReview,
     .outside, .pending, .wrongActor, .pending, .notThisRoute, .pending] := by rfl

end LocalLaw.Supplement

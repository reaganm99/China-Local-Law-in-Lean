import LocalLaw.ChoiceRoutes

/- 分别核对“可以……，也可以……”明列的两个选项。先核实共同适用范围和主体，
再就所选的那一项核对实际行为、限制及程序。未选择另一项不影响本项核对。
能否兼用、其他路径和最终办理结果另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ChoiceRoutes

/- 《西安市城市管理综合行政执法条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f88017863d5025e1041
原文节选
第九条（节选）　市城管执法部门对有重大影响的违法案件可以直接管辖，也可以组织区县城管执法部门联合执法。
两条可选路径核对
-/
def check_48651fa8bb4e_9 : Rule := ⟨"市城管执法部门对有重大影响的违法案件", "直接管辖", "组织区县城管执法部门联合执法"⟩
theorem rule_48651fa8bb4e_9 (e : Evidence) (choice : Selection) :
    review check_48651fa8bb4e_9 e choice = .available ↔ fitsOption check_48651fa8bb4e_9 e choice :=
  review_iff check_48651fa8bb4e_9 e choice
example : tests check_48651fa8bb4e_9 =
    [.available, .conditionAbsent, .conditionAbsent, .available, .pending, .pending, .separateReview,
     .outside, .pending, .wrongActor, .pending, .notThisRoute, .pending] := by rfl

/- 《西安市燃气管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601944f24ab182a8c
原文节选
第十四条（节选）　社会资金投资建设的燃气设施，投资方可以自行经营，也可以另行选择燃气经营者。
两条可选路径核对
-/
def check_4e370f67cd8c_14 : Rule := ⟨"社会资金投资建设的燃气设施，投资方", "自行经营", "另行选择燃气经营者"⟩
theorem rule_4e370f67cd8c_14 (e : Evidence) (choice : Selection) :
    review check_4e370f67cd8c_14 e choice = .available ↔ fitsOption check_4e370f67cd8c_14 e choice :=
  review_iff check_4e370f67cd8c_14 e choice
example : tests check_4e370f67cd8c_14 =
    [.available, .conditionAbsent, .conditionAbsent, .available, .pending, .pending, .separateReview,
     .outside, .pending, .wrongActor, .pending, .notThisRoute, .pending] := by rfl

end LocalLaw.Supplement

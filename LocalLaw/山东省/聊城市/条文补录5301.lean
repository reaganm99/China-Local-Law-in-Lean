import LocalLaw.ChoiceRoutes

/- 分别核对“可以……，也可以……”明列的两个选项。先核实共同适用范围和主体，
再就所选的那一项核对实际行为、限制及程序。未选择另一项不影响本项核对。
能否兼用、其他路径和最终办理结果另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ChoiceRoutes

/- 《聊城市供热条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72aa4019a104f56dd2f21
原文节选
第四十二条（节选）　供用热双方发生供热争议的，可以依据合同的约定进行协商，也可以申请供热主管部门调解、申请仲裁或者提起民事诉讼。
两条可选路径核对
-/
def check_4e48627bf47d_42 : Rule := ⟨"供用热双方发生供热争议的，", "依据合同的约定进行协商", "申请供热主管部门调解、申请仲裁或者提起民事诉讼"⟩
theorem rule_4e48627bf47d_42 (e : Evidence) (choice : Selection) :
    review check_4e48627bf47d_42 e choice = .available ↔ fitsOption check_4e48627bf47d_42 e choice :=
  review_iff check_4e48627bf47d_42 e choice
example : tests check_4e48627bf47d_42 =
    [.available, .conditionAbsent, .conditionAbsent, .available, .pending, .pending, .separateReview,
     .outside, .pending, .wrongActor, .pending, .notThisRoute, .pending] := by rfl

/- 《聊城市养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff8080817321d55601732d66580c097e
原文节选
第四十二条（节选）　查处养犬违法行为时，各职能部门可以单独执法，也可以联合执法。
两条可选路径核对
-/
def check_9ff6b7dfdd39_42 : Rule := ⟨"查处养犬违法行为时，各职能部门", "单独执法", "联合执法"⟩
theorem rule_9ff6b7dfdd39_42 (e : Evidence) (choice : Selection) :
    review check_9ff6b7dfdd39_42 e choice = .available ↔ fitsOption check_9ff6b7dfdd39_42 e choice :=
  review_iff check_9ff6b7dfdd39_42 e choice
example : tests check_9ff6b7dfdd39_42 =
    [.available, .conditionAbsent, .conditionAbsent, .available, .pending, .pending, .separateReview,
     .outside, .pending, .wrongActor, .pending, .notThisRoute, .pending] := by rfl

end LocalLaw.Supplement

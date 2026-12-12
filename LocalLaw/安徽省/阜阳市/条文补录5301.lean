import LocalLaw.ChoiceRoutes

/- 分别核对“可以……，也可以……”明列的两个选项。先核实共同适用范围和主体，
再就所选的那一项核对实际行为、限制及程序。未选择另一项不影响本项核对。
能否兼用、其他路径和最终办理结果另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ChoiceRoutes

/- 《阜阳市餐饮服务从业人员佩戴口罩规定》
https://flk.npc.gov.cn/detail?id=ff8081818d170bdb018d1f6f03911ebe
原文节选
第七条（节选）　用餐人员等社会公众发现餐饮服务从业人员未按照规定佩戴口罩的，可以要求改正，也可以向市场监管部门举报。
两条可选路径核对
-/
def check_b8af5bcee49b_7 : Rule := ⟨"用餐人员等社会公众发现餐饮服务从业人员未按照规定佩戴口罩的，", "要求改正", "向市场监管部门举报"⟩
theorem rule_b8af5bcee49b_7 (e : Evidence) (choice : Selection) :
    review check_b8af5bcee49b_7 e choice = .available ↔ fitsOption check_b8af5bcee49b_7 e choice :=
  review_iff check_b8af5bcee49b_7 e choice
example : tests check_b8af5bcee49b_7 =
    [.available, .conditionAbsent, .conditionAbsent, .available, .pending, .pending, .separateReview,
     .outside, .pending, .wrongActor, .pending, .notThisRoute, .pending] := by rfl

end LocalLaw.Supplement

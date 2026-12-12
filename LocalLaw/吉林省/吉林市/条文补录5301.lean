import LocalLaw.ChoiceRoutes

/- 分别核对“可以……，也可以……”明列的两个选项。先核实共同适用范围和主体，
再就所选的那一项核对实际行为、限制及程序。未选择另一项不影响本项核对。
能否兼用、其他路径和最终办理结果另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ChoiceRoutes

/- 《吉林市物业管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612824c167670e
原文节选
第七十八条（节选）　物业使用人缴纳分摊的大中修改造费用后，可以向业主或者公有住房屋产权人追索，也可以冲抵向业主或者公有住房屋产权人缴纳的房屋租金。
两条可选路径核对
-/
def check_eb7a7c354e0f_78 : Rule := ⟨"物业使用人缴纳分摊的大中修改造费用后，", "向业主或者公有住房屋产权人追索", "冲抵向业主或者公有住房屋产权人缴纳的房屋租金"⟩
theorem rule_eb7a7c354e0f_78 (e : Evidence) (choice : Selection) :
    review check_eb7a7c354e0f_78 e choice = .available ↔ fitsOption check_eb7a7c354e0f_78 e choice :=
  review_iff check_eb7a7c354e0f_78 e choice
example : tests check_eb7a7c354e0f_78 =
    [.available, .conditionAbsent, .conditionAbsent, .available, .pending, .pending, .separateReview,
     .outside, .pending, .wrongActor, .pending, .notThisRoute, .pending] := by rfl

end LocalLaw.Supplement

import LocalLaw.ChoiceRoutes

/- 分别核对“可以……，也可以……”明列的两个选项。先核实共同适用范围和主体，
再就所选的那一项核对实际行为、限制及程序。未选择另一项不影响本项核对。
能否兼用、其他路径和最终办理结果另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ChoiceRoutes

/- 《承德市基层矛盾纠纷排查化解条例》
https://flk.npc.gov.cn/detail?id=ff808181927f09310193b468f2f337b1
原文节选
第二十一条（节选）　（三）对跨区域、跨部门、跨行业或者重大疑难复杂的矛盾纠纷，可以协调相关单位、组织共同化解，也可以申请共同的上级主管机关协调化解。
两条可选路径核对
-/
def check_c6a337a87b6d_21 : Rule := ⟨"（三）对跨区域、跨部门、跨行业或者重大疑难复杂的矛盾纠纷，", "协调相关单位、组织共同化解", "申请共同的上级主管机关协调化解"⟩
theorem rule_c6a337a87b6d_21 (e : Evidence) (choice : Selection) :
    review check_c6a337a87b6d_21 e choice = .available ↔ fitsOption check_c6a337a87b6d_21 e choice :=
  review_iff check_c6a337a87b6d_21 e choice
example : tests check_c6a337a87b6d_21 =
    [.available, .conditionAbsent, .conditionAbsent, .available, .pending, .pending, .separateReview,
     .outside, .pending, .wrongActor, .pending, .notThisRoute, .pending] := by rfl

end LocalLaw.Supplement

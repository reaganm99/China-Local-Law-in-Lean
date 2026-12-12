import LocalLaw.ChoiceRoutes

/- 分别核对“可以……，也可以……”明列的两个选项。先核实共同适用范围和主体，
再就所选的那一项核对实际行为、限制及程序。未选择另一项不影响本项核对。
能否兼用、其他路径和最终办理结果另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ChoiceRoutes

/- 《昌都市地方立法条例》
https://flk.npc.gov.cn/detail?id=ff808181971b86bf01977d01baa852e1
原文节选
第十七条（节选）　涉及两个以上行政主管部门的，可以联合起草，也可以由市人民政府指定的部门起草。
两条可选路径核对
-/
def check_b1817d99a17d_17 : Rule := ⟨"涉及两个以上行政主管部门的，", "联合起草", "由市人民政府指定的部门起草"⟩
theorem rule_b1817d99a17d_17 (e : Evidence) (choice : Selection) :
    review check_b1817d99a17d_17 e choice = .available ↔ fitsOption check_b1817d99a17d_17 e choice :=
  review_iff check_b1817d99a17d_17 e choice
example : tests check_b1817d99a17d_17 =
    [.available, .conditionAbsent, .conditionAbsent, .available, .pending, .pending, .separateReview,
     .outside, .pending, .wrongActor, .pending, .notThisRoute, .pending] := by rfl

end LocalLaw.Supplement

import LocalLaw.ChoiceRoutes

/- 分别核对“可以……，也可以……”明列的两个选项。先核实共同适用范围和主体，
再就所选的那一项核对实际行为、限制及程序。未选择另一项不影响本项核对。
能否兼用、其他路径和最终办理结果另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ChoiceRoutes

/- 《淮安市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d3bc018f61dd751b5e28
原文节选
第十一条（节选）　市人民代表大会代表联名或者常务委员会组成人员联名提出地方性法规案的，可以由其自行起草该地方性法规，也可以委托有关专家或者单位起草。
两条可选路径核对
-/
def check_979ba8366144_11 : Rule := ⟨"市人民代表大会代表联名或者常务委员会组成人员联名提出地方性法规案的，", "由其自行起草该地方性法规", "委托有关专家或者单位起草"⟩
theorem rule_979ba8366144_11 (e : Evidence) (choice : Selection) :
    review check_979ba8366144_11 e choice = .available ↔ fitsOption check_979ba8366144_11 e choice :=
  review_iff check_979ba8366144_11 e choice
example : tests check_979ba8366144_11 =
    [.available, .conditionAbsent, .conditionAbsent, .available, .pending, .pending, .separateReview,
     .outside, .pending, .wrongActor, .pending, .notThisRoute, .pending] := by rfl

end LocalLaw.Supplement

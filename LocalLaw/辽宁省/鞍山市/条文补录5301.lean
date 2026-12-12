import LocalLaw.ChoiceRoutes

/- 分别核对“可以……，也可以……”明列的两个选项。先核实共同适用范围和主体，
再就所选的那一项核对实际行为、限制及程序。未选择另一项不影响本项核对。
能否兼用、其他路径和最终办理结果另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ChoiceRoutes

/- 《鞍山市城市供热条例》
https://flk.npc.gov.cn/detail?id=ff8081818fe2c50201900a50b5f40f43
原文节选
第十六条（节选）　供热单位可以自行向用户收取热费，也可以委托金融机构或者其他单位代收；
两条可选路径核对
-/
def check_320040013689_16 : Rule := ⟨"供热单位", "自行向用户收取热费", "委托金融机构或者其他单位代收"⟩
theorem rule_320040013689_16 (e : Evidence) (choice : Selection) :
    review check_320040013689_16 e choice = .available ↔ fitsOption check_320040013689_16 e choice :=
  review_iff check_320040013689_16 e choice
example : tests check_320040013689_16 =
    [.available, .conditionAbsent, .conditionAbsent, .available, .pending, .pending, .separateReview,
     .outside, .pending, .wrongActor, .pending, .notThisRoute, .pending] := by rfl

end LocalLaw.Supplement

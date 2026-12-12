import LocalLaw.ChoiceRoutes

/- 分别核对“可以……，也可以……”明列的两个选项。先核实共同适用范围和主体，
再就所选的那一项核对实际行为、限制及程序。未选择另一项不影响本项核对。
能否兼用、其他路径和最终办理结果另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ChoiceRoutes

/- 《营口市城市供热条例》
https://flk.npc.gov.cn/detail?id=ff8081818a22132f018a3c4aeb89096f
原文节选
第十六条（节选）　住宅小区换热站和规划红线内供热管网的建设费用由建设单位承担，建设单位可以自行建设，也可以委托供热单位建设。
两条可选路径核对
-/
def check_1c75d3640d9e_16 : Rule := ⟨"住宅小区换热站和规划红线内供热管网的建设费用由建设单位承担，建设单位", "自行建设", "委托供热单位建设"⟩
theorem rule_1c75d3640d9e_16 (e : Evidence) (choice : Selection) :
    review check_1c75d3640d9e_16 e choice = .available ↔ fitsOption check_1c75d3640d9e_16 e choice :=
  review_iff check_1c75d3640d9e_16 e choice
example : tests check_1c75d3640d9e_16 =
    [.available, .conditionAbsent, .conditionAbsent, .available, .pending, .pending, .separateReview,
     .outside, .pending, .wrongActor, .pending, .notThisRoute, .pending] := by rfl

end LocalLaw.Supplement

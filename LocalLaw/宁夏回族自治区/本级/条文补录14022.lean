import LocalLaw.ChoiceRoutes

/- 分别核对“可以……，也可以……”明列的两个选项。先核实共同适用范围和主体，
再就所选的那一项核对实际行为、限制及程序。未选择另一项不影响本项核对。
能否兼用、其他路径和最终办理结果另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ChoiceRoutes

/- 《宁夏回族自治区科学技术进步条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24df58018c813a17521f07
原文节选
第四十一条（节选）　利用财政性资金设立的科学技术研究开发机构、高等学校的科学技术人员，按照规定可以到企业兼职、挂职、参与项目合作并取得合法报酬，也可以离岗创新创业或者在职创办企业。
两条可选路径核对
-/
def check_898d4aa30c8c_41 : Rule := ⟨"利用财政性资金设立的科学技术研究开发机构、高等学校的科学技术人员，按照规定", "到企业兼职、挂职、参与项目合作并取得合法报酬", "离岗创新创业或者在职创办企业"⟩
theorem rule_898d4aa30c8c_41 (e : Evidence) (choice : Selection) :
    review check_898d4aa30c8c_41 e choice = .available ↔ fitsOption check_898d4aa30c8c_41 e choice :=
  review_iff check_898d4aa30c8c_41 e choice
example : tests check_898d4aa30c8c_41 =
    [.available, .conditionAbsent, .conditionAbsent, .available, .pending, .pending, .separateReview,
     .outside, .pending, .wrongActor, .pending, .notThisRoute, .pending] := by rfl

end LocalLaw.Supplement

import LocalLaw.ChoiceRoutes

/- 分别核对“可以……，也可以……”明列的两个选项。先核实共同适用范围和主体，
再就所选的那一项核对实际行为、限制及程序。未选择另一项不影响本项核对。
能否兼用、其他路径和最终办理结果另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ChoiceRoutes

/- 《呼和浩特市人民代表大会常务委员会议事规则》
https://flk.npc.gov.cn/detail?id=ff8081818f19d612018f51ef26ed7062
原文节选
第二十二条（节选）　常务委员会交由专门委员会审议的议案，可以向本次常务委员会会议提出审议结果的报告，也可以向下一次或者以后的常务委员会会议提出审议结果的报告。
两条可选路径核对
-/
def check_225dcff0277c_22 : Rule := ⟨"常务委员会交由专门委员会审议的议案，", "向本次常务委员会会议提出审议结果的报告", "向下一次或者以后的常务委员会会议提出审议结果的报告"⟩
theorem rule_225dcff0277c_22 (e : Evidence) (choice : Selection) :
    review check_225dcff0277c_22 e choice = .available ↔ fitsOption check_225dcff0277c_22 e choice :=
  review_iff check_225dcff0277c_22 e choice
example : tests check_225dcff0277c_22 =
    [.available, .conditionAbsent, .conditionAbsent, .available, .pending, .pending, .separateReview,
     .outside, .pending, .wrongActor, .pending, .notThisRoute, .pending] := by rfl

end LocalLaw.Supplement

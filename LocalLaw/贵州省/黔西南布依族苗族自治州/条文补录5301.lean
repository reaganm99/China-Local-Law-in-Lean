import LocalLaw.ChoiceRoutes

/- 分别核对“可以……，也可以……”明列的两个选项。先核实共同适用范围和主体，
再就所选的那一项核对实际行为、限制及程序。未选择另一项不影响本项核对。
能否兼用、其他路径和最终办理结果另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ChoiceRoutes

/- 《黔西南布依族苗族自治州立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01967f7e66e060dd
原文节选
第二十九条（节选）　拟提请常务委员会会议审议的地方性法规案，法制委员会在提出审议结果报告前，可以对法规草案中主要制度规范的可行性、法规出台时机、法规实施的社会效果和可能出现的问题等进行评估，也可以委托第三方进行评估。
两条可选路径核对
-/
def check_236d998a8ac7_29 : Rule := ⟨"拟提请常务委员会会议审议的地方性法规案，法制委员会在提出审议结果报告前，", "对法规草案中主要制度规范的可行性、法规出台时机、法规实施的社会效果和可能出现的问题等进行评估", "委托第三方进行评估"⟩
theorem rule_236d998a8ac7_29 (e : Evidence) (choice : Selection) :
    review check_236d998a8ac7_29 e choice = .available ↔ fitsOption check_236d998a8ac7_29 e choice :=
  review_iff check_236d998a8ac7_29 e choice
example : tests check_236d998a8ac7_29 =
    [.available, .conditionAbsent, .conditionAbsent, .available, .pending, .pending, .separateReview,
     .outside, .pending, .wrongActor, .pending, .notThisRoute, .pending] := by rfl

end LocalLaw.Supplement

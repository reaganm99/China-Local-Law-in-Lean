import LocalLaw.ChoiceRoutes

/- 分别核对“可以……，也可以……”明列的两个选项。先核实共同适用范围和主体，
再就所选的那一项核对实际行为、限制及程序。未选择另一项不影响本项核对。
能否兼用、其他路径和最终办理结果另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ChoiceRoutes

/- 《嘉峪关市物业服务管理条例》
https://flk.npc.gov.cn/detail?id=ff80818190734f1d0190918f222706d6
原文节选
第四十五条（节选）　业主可以自行管理物业，也可以委托物业服务企业或者其他管理人管理。
两条可选路径核对
-/
def check_7aabbf2f887c_45 : Rule := ⟨"业主", "自行管理物业", "委托物业服务企业或者其他管理人管理"⟩
theorem rule_7aabbf2f887c_45 (e : Evidence) (choice : Selection) :
    review check_7aabbf2f887c_45 e choice = .available ↔ fitsOption check_7aabbf2f887c_45 e choice :=
  review_iff check_7aabbf2f887c_45 e choice
example : tests check_7aabbf2f887c_45 =
    [.available, .conditionAbsent, .conditionAbsent, .available, .pending, .pending, .separateReview,
     .outside, .pending, .wrongActor, .pending, .notThisRoute, .pending] := by rfl

end LocalLaw.Supplement

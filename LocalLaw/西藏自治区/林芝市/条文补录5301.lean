import LocalLaw.ChoiceRoutes

/- 分别核对“可以……，也可以……”明列的两个选项。先核实共同适用范围和主体，
再就所选的那一项核对实际行为、限制及程序。未选择另一项不影响本项核对。
能否兼用、其他路径和最终办理结果另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ChoiceRoutes

/- 《林芝市人民代表大会常务委员会议事规则》
https://flk.npc.gov.cn/detail?id=ff808181927f09310193c8e130b17756
原文节选
第四十条（节选）　常务委员会会议表决议案，可以采用无记名投票方式，也可以采用举手等其他方式。
两条可选路径核对
-/
def check_31051b4ec6b7_40 : Rule := ⟨"常务委员会会议表决议案，", "采用无记名投票方式", "采用举手等其他方式"⟩
theorem rule_31051b4ec6b7_40 (e : Evidence) (choice : Selection) :
    review check_31051b4ec6b7_40 e choice = .available ↔ fitsOption check_31051b4ec6b7_40 e choice :=
  review_iff check_31051b4ec6b7_40 e choice
example : tests check_31051b4ec6b7_40 =
    [.available, .conditionAbsent, .conditionAbsent, .available, .pending, .pending, .separateReview,
     .outside, .pending, .wrongActor, .pending, .notThisRoute, .pending] := by rfl

/- 《林芝市人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=ff808181971b83ab0197a9dda4595000
原文节选
第二十四条（节选）　会议简报、发言记录或者摘要可以为纸质版，也可以为电子版。
两条可选路径核对
-/
def check_bbf407120c28_24 : Rule := ⟨"会议简报、发言记录或者摘要", "为纸质版", "为电子版"⟩
theorem rule_bbf407120c28_24 (e : Evidence) (choice : Selection) :
    review check_bbf407120c28_24 e choice = .available ↔ fitsOption check_bbf407120c28_24 e choice :=
  review_iff check_bbf407120c28_24 e choice
example : tests check_bbf407120c28_24 =
    [.available, .conditionAbsent, .conditionAbsent, .available, .pending, .pending, .separateReview,
     .outside, .pending, .wrongActor, .pending, .notThisRoute, .pending] := by rfl

end LocalLaw.Supplement

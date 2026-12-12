import LocalLaw.ChoiceRoutes

/- 分别核对“可以……，也可以……”明列的两个选项。先核实共同适用范围和主体，
再就所选的那一项核对实际行为、限制及程序。未选择另一项不影响本项核对。
能否兼用、其他路径和最终办理结果另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ChoiceRoutes

/- 《包头市人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=ff80818181668bed01816b964cfe23a9
原文节选
第二十六条（节选）　会议简报、发言记录或者摘要可以为纸质版，也可以为电子版。
两条可选路径核对
-/
def check_d46332588422_26 : Rule := ⟨"会议简报、发言记录或者摘要", "为纸质版", "为电子版"⟩
theorem rule_d46332588422_26 (e : Evidence) (choice : Selection) :
    review check_d46332588422_26 e choice = .available ↔ fitsOption check_d46332588422_26 e choice :=
  review_iff check_d46332588422_26 e choice
example : tests check_d46332588422_26 =
    [.available, .conditionAbsent, .conditionAbsent, .available, .pending, .pending, .separateReview,
     .outside, .pending, .wrongActor, .pending, .notThisRoute, .pending] := by rfl

/- 《包头市商业网点规划建设管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d7a90f16a1
原文节选
第十六条（节选）　配套商业网点建成后，建设单位可以自己经营，也可以出租、出售给他人经营。
两条可选路径核对
-/
def check_16cacf10d39e_16 : Rule := ⟨"配套商业网点建成后，建设单位", "自己经营", "出租、出售给他人经营"⟩
theorem rule_16cacf10d39e_16 (e : Evidence) (choice : Selection) :
    review check_16cacf10d39e_16 e choice = .available ↔ fitsOption check_16cacf10d39e_16 e choice :=
  review_iff check_16cacf10d39e_16 e choice
example : tests check_16cacf10d39e_16 =
    [.available, .conditionAbsent, .conditionAbsent, .available, .pending, .pending, .separateReview,
     .outside, .pending, .wrongActor, .pending, .notThisRoute, .pending] := by rfl

end LocalLaw.Supplement

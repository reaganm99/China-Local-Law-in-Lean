import LocalLaw.Commendations

/- 仅核对单位或个人所作贡献等条件以及条文列明的表彰、奖励形式。
办理机关、评定标准、适用的外部规定、例外和程序均须另行核实。
顿号并列与合称单独处理，保留“和”与“或者”的区别。
不判断实际是否获奖，不推定有请求权、具体奖项或金额。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Commendations

/- 《陇南市饮用水水源地保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a065a085216769
原文节选
第十条（节选）　市、县（区）人民政府对在饮用水水源地保护方面做出显著成绩的单位、个人按照国家和本省有关规定给予表彰和奖励。
表彰和奖励适用对象核对
-/
def check_83f1837a87aa_10 : Rule :=
  ⟨"市、县（区）人民政府对", "在饮用水水源地保护方面做出显著成绩的", true, true, "按照国家和本省有关规定给予", .both⟩
theorem rule_83f1837a87aa_10 (e : Evidence) :
    review check_83f1837a87aa_10 e = .both ↔ ready check_83f1837a87aa_10 e :=
  ready_iff check_83f1837a87aa_10 e
example : tests check_83f1837a87aa_10 =
    [.both, .both, .pending, .missingAchievement, .pending, .differentBody,
     .pending, .conditionsUnmet, .pending, .outside, .pending] := by rfl

end LocalLaw.Supplement

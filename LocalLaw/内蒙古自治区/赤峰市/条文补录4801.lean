import LocalLaw.Commendations

/- 仅核对单位或个人所作贡献等条件以及条文列明的表彰、奖励形式。
办理机关、评定标准、适用的外部规定、例外和程序均须另行核实。
顿号并列与合称单独处理，保留“和”与“或者”的区别。
不判断实际是否获奖，不推定有请求权、具体奖项或金额。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Commendations

/- 《赤峰市农村牧区人居环境治理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a07aafcd0e7725
原文节选
第十二条（节选）　市、旗县区人民政府应当对在农村牧区人居环境治理中做出显著成绩的单位和个人，按照国家和自治区的有关规定给予表彰奖励。
表彰奖励适用对象核对
-/
def check_8447f03c27c9_12 : Rule :=
  ⟨"市、旗县区人民政府应当对", "在农村牧区人居环境治理中做出显著成绩的", true, true, "，按照国家和自治区的有关规定给予", .combined⟩
theorem rule_8447f03c27c9_12 (e : Evidence) :
    review check_8447f03c27c9_12 e = .combined ↔ ready check_8447f03c27c9_12 e :=
  ready_iff check_8447f03c27c9_12 e
example : tests check_8447f03c27c9_12 =
    [.combined, .combined, .pending, .missingAchievement, .pending, .differentBody,
     .pending, .conditionsUnmet, .pending, .outside, .pending] := by rfl

/- 《赤峰市红山文化遗址群保护条例》
https://flk.npc.gov.cn/detail?id=ff808181844232f701853f3818c40bdd
原文节选
第十条（节选）　市、红山区人民政府对在红山文化遗址群保护、管理以及科学研究等工作中做出突出贡献的单位和个人应当给予奖励。
奖励适用对象核对
-/
def check_5bf3dd6a2f04_10 : Rule :=
  ⟨"市、红山区人民政府对", "在红山文化遗址群保护、管理以及科学研究等工作中做出突出贡献的", true, true, "应当给予", .reward⟩
theorem rule_5bf3dd6a2f04_10 (e : Evidence) :
    review check_5bf3dd6a2f04_10 e = .reward ↔ ready check_5bf3dd6a2f04_10 e :=
  ready_iff check_5bf3dd6a2f04_10 e
example : tests check_5bf3dd6a2f04_10 =
    [.reward, .reward, .pending, .missingAchievement, .pending, .differentBody,
     .pending, .conditionsUnmet, .pending, .outside, .pending] := by rfl

end LocalLaw.Supplement

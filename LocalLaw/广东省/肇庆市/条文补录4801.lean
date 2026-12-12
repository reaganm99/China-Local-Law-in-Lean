import LocalLaw.Commendations

/- 仅核对单位或个人所作贡献等条件以及条文列明的表彰、奖励形式。
办理机关、评定标准、适用的外部规定、例外和程序均须另行核实。
顿号并列与合称单独处理，保留“和”与“或者”的区别。
不判断实际是否获奖，不推定有请求权、具体奖项或金额。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Commendations

/- 《肇庆市城市生活垃圾分类管理条例》
https://flk.npc.gov.cn/detail?id=ff808181a1cf065401a2067d7e6e4966
原文节选
第十条（节选）　市、县（市、区）人民政府对生活垃圾分类工作作出突出贡献的单位和个人，按照规定给予奖励。
奖励适用对象核对
-/
def check_6b16d6615c3e_10 : Rule :=
  ⟨"市、县（市、区）人民政府对", "生活垃圾分类工作作出突出贡献的", true, true, "，按照规定给予", .reward⟩
theorem rule_6b16d6615c3e_10 (e : Evidence) :
    review check_6b16d6615c3e_10 e = .reward ↔ ready check_6b16d6615c3e_10 e :=
  ready_iff check_6b16d6615c3e_10 e
example : tests check_6b16d6615c3e_10 =
    [.reward, .reward, .pending, .missingAchievement, .pending, .differentBody,
     .pending, .conditionsUnmet, .pending, .outside, .pending] := by rfl

end LocalLaw.Supplement

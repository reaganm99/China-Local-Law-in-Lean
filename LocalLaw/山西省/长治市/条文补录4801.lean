import LocalLaw.Commendations

/- 仅核对单位或个人所作贡献等条件以及条文列明的表彰、奖励形式。
办理机关、评定标准、适用的外部规定、例外和程序均须另行核实。
顿号并列与合称单独处理，保留“和”与“或者”的区别。
不判断实际是否获奖，不推定有请求权、具体奖项或金额。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Commendations

/- 《长治市海绵城市建设管理条例》
https://flk.npc.gov.cn/detail?id=ff80818187c29620018831b96aa22434
原文节选
第八条（节选）　市、县（区）人民政府应当广泛开展海绵城市知识科普宣传，引导、鼓励单位和个人参与海绵城市建设和管理，对在海绵城市建设管理工作中做出突出贡献的单位和个人，应当给予表彰或者奖励。
表彰或者奖励适用对象核对
-/
def check_f0ec535b201b_8 : Rule :=
  ⟨"市、县（区）人民政府应当广泛开展海绵城市知识科普宣传，引导、鼓励单位和个人参与海绵城市建设和管理，对", "在海绵城市建设管理工作中做出突出贡献的", true, true, "，应当给予", .either⟩
theorem rule_f0ec535b201b_8 (e : Evidence) :
    review check_f0ec535b201b_8 e = .either ↔ ready check_f0ec535b201b_8 e :=
  ready_iff check_f0ec535b201b_8 e
example : tests check_f0ec535b201b_8 =
    [.either, .either, .pending, .missingAchievement, .pending, .differentBody,
     .pending, .conditionsUnmet, .pending, .outside, .pending] := by rfl

end LocalLaw.Supplement

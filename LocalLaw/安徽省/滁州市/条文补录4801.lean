import LocalLaw.Commendations

/- 仅核对单位或个人所作贡献等条件以及条文列明的表彰、奖励形式。
办理机关、评定标准、适用的外部规定、例外和程序均须另行核实。
顿号并列与合称单独处理，保留“和”与“或者”的区别。
不判断实际是否获奖，不推定有请求权、具体奖项或金额。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Commendations

/- 《滁州市历史文化名城保护条例》
https://flk.npc.gov.cn/detail?id=ff8081818b81a500018b82d166a20a62
原文节选
第七条（节选）　市、县（市、区）人民政府对在历史文化名城保护工作中做出突出贡献的单位和个人，按照国家和省有关规定给予表彰和奖励。
表彰和奖励适用对象核对
-/
def check_1ee4ce11d046_7 : Rule :=
  ⟨"市、县（市、区）人民政府对", "在历史文化名城保护工作中做出突出贡献的", true, true, "，按照国家和省有关规定给予", .both⟩
theorem rule_1ee4ce11d046_7 (e : Evidence) :
    review check_1ee4ce11d046_7 e = .both ↔ ready check_1ee4ce11d046_7 e :=
  ready_iff check_1ee4ce11d046_7 e
example : tests check_1ee4ce11d046_7 =
    [.both, .both, .pending, .missingAchievement, .pending, .differentBody,
     .pending, .conditionsUnmet, .pending, .outside, .pending] := by rfl

/- 《滁州市城市绿化条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016cdb00ddba4eda
原文节选
第七条（节选）　对在城市绿化工作中成绩显著的单位和个人，由人民政府给予表彰和奖励。
表彰和奖励适用对象核对
-/
def check_49cd2bc0ffd3_7 : Rule :=
  ⟨"对", "在城市绿化工作中成绩显著的", true, true, "，由人民政府给予", .both⟩
theorem rule_49cd2bc0ffd3_7 (e : Evidence) :
    review check_49cd2bc0ffd3_7 e = .both ↔ ready check_49cd2bc0ffd3_7 e :=
  ready_iff check_49cd2bc0ffd3_7 e
example : tests check_49cd2bc0ffd3_7 =
    [.both, .both, .pending, .missingAchievement, .pending, .differentBody,
     .pending, .conditionsUnmet, .pending, .outside, .pending] := by rfl

end LocalLaw.Supplement

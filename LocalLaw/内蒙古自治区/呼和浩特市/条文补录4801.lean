import LocalLaw.Commendations

/- 仅核对单位或个人所作贡献等条件以及条文列明的表彰、奖励形式。
办理机关、评定标准、适用的外部规定、例外和程序均须另行核实。
顿号并列与合称单独处理，保留“和”与“或者”的区别。
不判断实际是否获奖，不推定有请求权、具体奖项或金额。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Commendations

/- 《呼和浩特市大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a056bd2ae53327
原文节选
第八条（节选）　市和旗县区人民政府对在防治大气污染、保护和改善大气环境工作中做出显著成绩的单位和个人，按照国家和自治区有关规定给予表彰和奖励。
表彰和奖励适用对象核对
-/
def check_27e40f54ab2c_8 : Rule :=
  ⟨"市和旗县区人民政府对", "在防治大气污染、保护和改善大气环境工作中做出显著成绩的", true, true, "，按照国家和自治区有关规定给予", .both⟩
theorem rule_27e40f54ab2c_8 (e : Evidence) :
    review check_27e40f54ab2c_8 e = .both ↔ ready check_27e40f54ab2c_8 e :=
  ready_iff check_27e40f54ab2c_8 e
example : tests check_27e40f54ab2c_8 =
    [.both, .both, .pending, .missingAchievement, .pending, .differentBody,
     .pending, .conditionsUnmet, .pending, .outside, .pending] := by rfl

/- 《呼和浩特市水资源管理条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72d6e019a70d135447dbd
原文节选
第七条（节选）　市、旗县区人民政府应当对在水资源开发、利用、节约、保护和管理工作中做出显著成绩的单位和个人，按照国家和自治区有关规定给予表彰和奖励。
表彰和奖励适用对象核对
-/
def check_254c8a2a0995_7 : Rule :=
  ⟨"市、旗县区人民政府应当对", "在水资源开发、利用、节约、保护和管理工作中做出显著成绩的", true, true, "，按照国家和自治区有关规定给予", .both⟩
theorem rule_254c8a2a0995_7 (e : Evidence) :
    review check_254c8a2a0995_7 e = .both ↔ ready check_254c8a2a0995_7 e :=
  ready_iff check_254c8a2a0995_7 e
example : tests check_254c8a2a0995_7 =
    [.both, .both, .pending, .missingAchievement, .pending, .differentBody,
     .pending, .conditionsUnmet, .pending, .outside, .pending] := by rfl

end LocalLaw.Supplement

import LocalLaw.Commendations

/- 仅核对单位或个人所作贡献等条件以及条文列明的表彰、奖励形式。
办理机关、评定标准、适用的外部规定、例外和程序均须另行核实。
顿号并列与合称单独处理，保留“和”与“或者”的区别。
不判断实际是否获奖，不推定有请求权、具体奖项或金额。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Commendations

/- 《沈阳历史文化名城保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f9f8f13abd
原文节选
第八条（节选）　市和区、县（市）人民政府及其有关行政部门应当对在历史文化名城保护工作中做出突出贡献的单位和个人，给予表彰和奖励。
表彰和奖励适用对象核对
-/
def check_cdd50cb917f6_8 : Rule :=
  ⟨"市和区、县（市）人民政府及其有关行政部门应当对", "在历史文化名城保护工作中做出突出贡献的", true, true, "，给予", .both⟩
theorem rule_cdd50cb917f6_8 (e : Evidence) :
    review check_cdd50cb917f6_8 e = .both ↔ ready check_cdd50cb917f6_8 e :=
  ready_iff check_cdd50cb917f6_8 e
example : tests check_cdd50cb917f6_8 =
    [.both, .both, .pending, .missingAchievement, .pending, .differentBody,
     .pending, .conditionsUnmet, .pending, .outside, .pending] := by rfl

/- 《沈阳市城市供水用水管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c101708b04cba21d8c
原文节选
第七条（节选）　对在城市供水、节水工作中作出显著成绩的单位和个人，给予奖励。
奖励适用对象核对
-/
def check_f2d8f4d6441a_7 : Rule :=
  ⟨"对", "在城市供水、节水工作中作出显著成绩的", true, true, "，给予", .reward⟩
theorem rule_f2d8f4d6441a_7 (e : Evidence) :
    review check_f2d8f4d6441a_7 e = .reward ↔ ready check_f2d8f4d6441a_7 e :=
  ready_iff check_f2d8f4d6441a_7 e
example : tests check_f2d8f4d6441a_7 =
    [.reward, .reward, .pending, .missingAchievement, .pending, .differentBody,
     .pending, .conditionsUnmet, .pending, .outside, .pending] := by rfl

/- 《沈阳市城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a094e4af1675dd
原文节选
第九条（节选）　市和区、县（市）人民政府对在市容和环境卫生工作中成绩显著的单位和个人应当给予表彰和奖励。
表彰和奖励适用对象核对
-/
def check_2f130a0cf90e_9 : Rule :=
  ⟨"市和区、县（市）人民政府对", "在市容和环境卫生工作中成绩显著的", true, true, "应当给予", .both⟩
theorem rule_2f130a0cf90e_9 (e : Evidence) :
    review check_2f130a0cf90e_9 e = .both ↔ ready check_2f130a0cf90e_9 e :=
  ready_iff check_2f130a0cf90e_9 e
example : tests check_2f130a0cf90e_9 =
    [.both, .both, .pending, .missingAchievement, .pending, .differentBody,
     .pending, .conditionsUnmet, .pending, .outside, .pending] := by rfl

/- 《沈阳市城市绿化条例》
https://flk.npc.gov.cn/detail?id=ff8081818ba41cb4018bc37e21ca0d45
原文节选
第九条（节选）　市和区、县（市）人民政府对在城市绿化工作中做出突出贡献的单位和个人给予表彰和奖励。
表彰和奖励适用对象核对
-/
def check_a1efe5e31b9a_9 : Rule :=
  ⟨"市和区、县（市）人民政府对", "在城市绿化工作中做出突出贡献的", true, true, "给予", .both⟩
theorem rule_a1efe5e31b9a_9 (e : Evidence) :
    review check_a1efe5e31b9a_9 e = .both ↔ ready check_a1efe5e31b9a_9 e :=
  ready_iff check_a1efe5e31b9a_9 e
example : tests check_a1efe5e31b9a_9 =
    [.both, .both, .pending, .missingAchievement, .pending, .differentBody,
     .pending, .conditionsUnmet, .pending, .outside, .pending] := by rfl

/- 《沈阳市大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a094e4aee175db
原文节选
第六条（节选）　对在防治大气污染、保护和改善大气环境方面做出显著成绩的单位和个人给予表彰和奖励。
表彰和奖励适用对象核对
-/
def check_98dd6e7f29af_6 : Rule :=
  ⟨"对", "在防治大气污染、保护和改善大气环境方面做出显著成绩的", true, true, "给予", .both⟩
theorem rule_98dd6e7f29af_6 (e : Evidence) :
    review check_98dd6e7f29af_6 e = .both ↔ ready check_98dd6e7f29af_6 e :=
  ready_iff check_98dd6e7f29af_6 e
example : tests check_98dd6e7f29af_6 =
    [.both, .both, .pending, .missingAchievement, .pending, .differentBody,
     .pending, .conditionsUnmet, .pending, .outside, .pending] := by rfl

/- 《沈阳市工会劳动法律监督条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612802089a4397
原文节选
第九条（节选）　对开展工会劳动法律监督工作成绩显著的单位和个人，应当给予表彰和奖励。
表彰和奖励适用对象核对
-/
def check_fe5935cf430c_9 : Rule :=
  ⟨"对", "开展工会劳动法律监督工作成绩显著的", true, true, "，应当给予", .both⟩
theorem rule_fe5935cf430c_9 (e : Evidence) :
    review check_fe5935cf430c_9 e = .both ↔ ready check_fe5935cf430c_9 e :=
  ready_iff check_fe5935cf430c_9 e
example : tests check_fe5935cf430c_9 =
    [.both, .both, .pending, .missingAchievement, .pending, .differentBody,
     .pending, .conditionsUnmet, .pending, .outside, .pending] := by rfl

/- 《沈阳市献血条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01943f6b55834bb8
原文节选
第二十四条（节选）　市和区、县（市）人民政府和红十字会对积极参加献血和在献血工作中做出显著成绩的单位和个人，依法给予表彰和奖励。
表彰和奖励适用对象核对
-/
def check_ba83d0091929_24 : Rule :=
  ⟨"市和区、县（市）人民政府和红十字会对", "积极参加献血和在献血工作中做出显著成绩的", true, true, "，依法给予", .both⟩
theorem rule_ba83d0091929_24 (e : Evidence) :
    review check_ba83d0091929_24 e = .both ↔ ready check_ba83d0091929_24 e :=
  ready_iff check_ba83d0091929_24 e
example : tests check_ba83d0091929_24 =
    [.both, .both, .pending, .missingAchievement, .pending, .differentBody,
     .pending, .conditionsUnmet, .pending, .outside, .pending] := by rfl

end LocalLaw.Supplement

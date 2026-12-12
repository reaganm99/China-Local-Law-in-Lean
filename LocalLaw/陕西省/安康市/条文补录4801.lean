import LocalLaw.Commendations

/- 仅核对单位或个人所作贡献等条件以及条文列明的表彰、奖励形式。
办理机关、评定标准、适用的外部规定、例外和程序均须另行核实。
顿号并列与合称单独处理，保留“和”与“或者”的区别。
不判断实际是否获奖，不推定有请求权、具体奖项或金额。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Commendations

/- 《安康市历史文化街区保护条例》
https://flk.npc.gov.cn/detail?id=ff808181915044450191971b88841abf
原文节选
第十四条（节选）　市、县（市、区）人民政府对在历史文化街区保护工作中作出突出贡献的单位和个人，按照国家和本省有关规定给予表彰。
表彰适用对象核对
-/
def check_32044757cabb_14 : Rule :=
  ⟨"市、县（市、区）人民政府对", "在历史文化街区保护工作中作出突出贡献的", true, true, "，按照国家和本省有关规定给予", .praise⟩
theorem rule_32044757cabb_14 (e : Evidence) :
    review check_32044757cabb_14 e = .praise ↔ ready check_32044757cabb_14 e :=
  ready_iff check_32044757cabb_14 e
example : tests check_32044757cabb_14 =
    [.praise, .praise, .pending, .missingAchievement, .pending, .differentBody,
     .pending, .conditionsUnmet, .pending, .outside, .pending] := by rfl

/- 《安康市汉江水质保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819fad31e2019feae63d750041
原文节选
第十条（节选）　对在汉江流域水质保护工作中做出突出贡献的单位和个人，按照国家规定给予表彰和奖励。
表彰和奖励适用对象核对
-/
def check_cd8b0bce80e4_10 : Rule :=
  ⟨"对", "在汉江流域水质保护工作中做出突出贡献的", true, true, "，按照国家规定给予", .both⟩
theorem rule_cd8b0bce80e4_10 (e : Evidence) :
    review check_cd8b0bce80e4_10 e = .both ↔ ready check_cd8b0bce80e4_10 e :=
  ready_iff check_cd8b0bce80e4_10 e
example : tests check_cd8b0bce80e4_10 =
    [.both, .both, .pending, .missingAchievement, .pending, .differentBody,
     .pending, .conditionsUnmet, .pending, .outside, .pending] := by rfl

/- 《安康市河道管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601943abc8346503a
原文节选
第八条（节选）　对在河道整治、保护、管理等工作中做出突出贡献的单位和个人，由市、县（市、区）人民政府按照有关规定给予表彰奖励。
表彰奖励适用对象核对
-/
def check_37668a2b39dc_8 : Rule :=
  ⟨"对", "在河道整治、保护、管理等工作中做出突出贡献的", true, true, "，由市、县（市、区）人民政府按照有关规定给予", .combined⟩
theorem rule_37668a2b39dc_8 (e : Evidence) :
    review check_37668a2b39dc_8 e = .combined ↔ ready check_37668a2b39dc_8 e :=
  ready_iff check_37668a2b39dc_8 e
example : tests check_37668a2b39dc_8 =
    [.combined, .combined, .pending, .missingAchievement, .pending, .differentBody,
     .pending, .conditionsUnmet, .pending, .outside, .pending] := by rfl

/- 《安康市生态文明建设促进条例》
https://flk.npc.gov.cn/detail?id=ff808181968021090196aa218e01794c
原文节选
第九条（节选）　对促进生态文明建设成绩显著的单位和个人，由市、县（市、区）人民政府按照有关规定给予表彰、奖励。
表彰、奖励适用对象核对
-/
def check_5d7e0c0b3893_9 : Rule :=
  ⟨"对", "促进生态文明建设成绩显著的", true, true, "，由市、县（市、区）人民政府按照有关规定给予", .listed⟩
theorem rule_5d7e0c0b3893_9 (e : Evidence) :
    review check_5d7e0c0b3893_9 e = .listed ↔ ready check_5d7e0c0b3893_9 e :=
  ready_iff check_5d7e0c0b3893_9 e
example : tests check_5d7e0c0b3893_9 =
    [.listed, .listed, .pending, .missingAchievement, .pending, .differentBody,
     .pending, .conditionsUnmet, .pending, .outside, .pending] := by rfl

/- 《安康市生态旅游促进条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b019348f4d2f75a8a
原文节选
第十条（节选）　市、县（市、区）人民政府对促进生态旅游发展作出突出贡献的单位和个人，按照有关规定给予表彰奖励。
表彰奖励适用对象核对
-/
def check_4bfbf97d6eb8_10 : Rule :=
  ⟨"市、县（市、区）人民政府对", "促进生态旅游发展作出突出贡献的", true, true, "，按照有关规定给予", .combined⟩
theorem rule_4bfbf97d6eb8_10 (e : Evidence) :
    review check_4bfbf97d6eb8_10 e = .combined ↔ ready check_4bfbf97d6eb8_10 e :=
  ready_iff check_4bfbf97d6eb8_10 e
example : tests check_4bfbf97d6eb8_10 =
    [.combined, .combined, .pending, .missingAchievement, .pending, .differentBody,
     .pending, .conditionsUnmet, .pending, .outside, .pending] := by rfl

/- 《安康市硒资源保护与利用条例》
https://flk.npc.gov.cn/detail?id=ff8081819fad4019019feae5c7101af3
原文节选
第八条（节选）　对在硒资源保护、利用与管理等方面成绩显著的单位和个人，按照国家规定给予表彰和奖励。
表彰和奖励适用对象核对
-/
def check_cb192b0190a6_8 : Rule :=
  ⟨"对", "在硒资源保护、利用与管理等方面成绩显著的", true, true, "，按照国家规定给予", .both⟩
theorem rule_cb192b0190a6_8 (e : Evidence) :
    review check_cb192b0190a6_8 e = .both ↔ ready check_cb192b0190a6_8 e :=
  ready_iff check_cb192b0190a6_8 e
example : tests check_cb192b0190a6_8 =
    [.both, .both, .pending, .missingAchievement, .pending, .differentBody,
     .pending, .conditionsUnmet, .pending, .outside, .pending] := by rfl

/- 《安康市红色文化遗存保护利用条例》
https://flk.npc.gov.cn/detail?id=ff80818198a7ecd40198e09eea7e2d0c
原文节选
第十条（节选）　对在红色文化遗存保护利用工作中作出突出贡献的单位和个人，按照有关规定给予表彰奖励。
表彰奖励适用对象核对
-/
def check_279066df337a_10 : Rule :=
  ⟨"对", "在红色文化遗存保护利用工作中作出突出贡献的", true, true, "，按照有关规定给予", .combined⟩
theorem rule_279066df337a_10 (e : Evidence) :
    review check_279066df337a_10 e = .combined ↔ ready check_279066df337a_10 e :=
  ready_iff check_279066df337a_10 e
example : tests check_279066df337a_10 =
    [.combined, .combined, .pending, .missingAchievement, .pending, .differentBody,
     .pending, .conditionsUnmet, .pending, .outside, .pending] := by rfl

end LocalLaw.Supplement

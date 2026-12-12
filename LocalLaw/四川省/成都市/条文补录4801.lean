import LocalLaw.Commendations

/- 仅核对单位或个人所作贡献等条件以及条文列明的表彰、奖励形式。
办理机关、评定标准、适用的外部规定、例外和程序均须另行核实。
顿号并列与合称单独处理，保留“和”与“或者”的区别。
不判断实际是否获奖，不推定有请求权、具体奖项或金额。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Commendations

/- 《成都市《中华人民共和国献血法》实施办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161288700963e7e
原文节选
第八条（节选）　市、区（市）县人民政府对无偿献血成绩突出的单位和个人应当给予表彰和奖励。
表彰和奖励适用对象核对
-/
def check_a6da7749e7e3_8 : Rule :=
  ⟨"市、区（市）县人民政府对", "无偿献血成绩突出的", true, true, "应当给予", .both⟩
theorem rule_a6da7749e7e3_8 (e : Evidence) :
    review check_a6da7749e7e3_8 e = .both ↔ ready check_a6da7749e7e3_8 e :=
  ready_iff check_a6da7749e7e3_8 e
example : tests check_a6da7749e7e3_8 =
    [.both, .both, .pending, .missingAchievement, .pending, .differentBody,
     .pending, .conditionsUnmet, .pending, .outside, .pending] := by rfl

/- 《成都市历史文化名镇名村和传统村落保护条例》
https://flk.npc.gov.cn/detail?id=ff808181842c261c01855ce854fe796a
原文节选
第八条（节选）　市人民政府对在历史文化名镇、名村和传统村落保护工作中做出突出贡献的单位和个人，按照有关规定给予表彰和奖励。
表彰和奖励适用对象核对
-/
def check_9df9ff1376d5_8 : Rule :=
  ⟨"市人民政府对", "在历史文化名镇、名村和传统村落保护工作中做出突出贡献的", true, true, "，按照有关规定给予", .both⟩
theorem rule_9df9ff1376d5_8 (e : Evidence) :
    review check_9df9ff1376d5_8 e = .both ↔ ready check_9df9ff1376d5_8 e :=
  ready_iff check_9df9ff1376d5_8 e
example : tests check_9df9ff1376d5_8 =
    [.both, .both, .pending, .missingAchievement, .pending, .differentBody,
     .pending, .conditionsUnmet, .pending, .outside, .pending] := by rfl

/- 《成都市大遗址保护条例》
https://flk.npc.gov.cn/detail?id=ff808181857bc62f01859b3a4ecc3f3c
原文节选
第九条（节选）　市和区（市）县人民政府对在大遗址保护工作中作出突出贡献的单位和个人，按照有关规定给予表彰和奖励。
表彰和奖励适用对象核对
-/
def check_0dc2fec6ae05_9 : Rule :=
  ⟨"市和区（市）县人民政府对", "在大遗址保护工作中作出突出贡献的", true, true, "，按照有关规定给予", .both⟩
theorem rule_0dc2fec6ae05_9 (e : Evidence) :
    review check_0dc2fec6ae05_9 e = .both ↔ ready check_0dc2fec6ae05_9 e :=
  ready_iff check_0dc2fec6ae05_9 e
example : tests check_0dc2fec6ae05_9 =
    [.both, .both, .pending, .missingAchievement, .pending, .differentBody,
     .pending, .conditionsUnmet, .pending, .outside, .pending] := by rfl

/- 《成都市法制宣传教育条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612815d798569f
原文节选
第二十三条（节选）　对在法制宣传教育工作中成绩显著的单位和个人，各级人民政府应当给予表彰和奖励。
表彰和奖励适用对象核对
-/
def check_f7b7ac4345d5_23 : Rule :=
  ⟨"对", "在法制宣传教育工作中成绩显著的", true, true, "，各级人民政府应当给予", .both⟩
theorem rule_f7b7ac4345d5_23 (e : Evidence) :
    review check_f7b7ac4345d5_23 e = .both ↔ ready check_f7b7ac4345d5_23 e :=
  ready_iff check_f7b7ac4345d5_23 e
example : tests check_f7b7ac4345d5_23 =
    [.both, .both, .pending, .missingAchievement, .pending, .differentBody,
     .pending, .conditionsUnmet, .pending, .outside, .pending] := by rfl

/- 《成都市社区教育促进条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128206da46209
原文节选
第五条（节选）　对在开展社区教育工作中做出突出成绩的单位和个人，给予表彰和奖励。
表彰和奖励适用对象核对
-/
def check_946588ca726c_5 : Rule :=
  ⟨"对", "在开展社区教育工作中做出突出成绩的", true, true, "，给予", .both⟩
theorem rule_946588ca726c_5 (e : Evidence) :
    review check_946588ca726c_5 e = .both ↔ ready check_946588ca726c_5 e :=
  ready_iff check_946588ca726c_5 e
example : tests check_946588ca726c_5 =
    [.both, .both, .pending, .missingAchievement, .pending, .differentBody,
     .pending, .conditionsUnmet, .pending, .outside, .pending] := by rfl

/- 《成都市节约用水管理条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440bbc01a1571588cb43b0
原文节选
第七条（节选）　市和区（市）县人民政府、水行政主管部门应当对在节约用水工作中做出突出成绩的单位和个人给予表彰和奖励。
表彰和奖励适用对象核对
-/
def check_62f076ed3d17_7 : Rule :=
  ⟨"市和区（市）县人民政府、水行政主管部门应当对", "在节约用水工作中做出突出成绩的", true, true, "给予", .both⟩
theorem rule_62f076ed3d17_7 (e : Evidence) :
    review check_62f076ed3d17_7 e = .both ↔ ready check_62f076ed3d17_7 e :=
  ready_iff check_62f076ed3d17_7 e
example : tests check_62f076ed3d17_7 =
    [.both, .both, .pending, .missingAchievement, .pending, .differentBody,
     .pending, .conditionsUnmet, .pending, .outside, .pending] := by rfl

/- 《成都市计量管理监督条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161288279763b75
原文节选
第七条（节选）　市和区(市)县人民政府或者质量技术监督行政管理部门对在计量工作中作出显著成绩的单位和个人给予表彰、奖励。
表彰、奖励适用对象核对
-/
def check_0cf9e7f12707_7 : Rule :=
  ⟨"市和区(市)县人民政府或者质量技术监督行政管理部门对", "在计量工作中作出显著成绩的", true, true, "给予", .listed⟩
theorem rule_0cf9e7f12707_7 (e : Evidence) :
    review check_0cf9e7f12707_7 e = .listed ↔ ready check_0cf9e7f12707_7 e :=
  ready_iff check_0cf9e7f12707_7 e
example : tests check_0cf9e7f12707_7 =
    [.listed, .listed, .pending, .missingAchievement, .pending, .differentBody,
     .pending, .conditionsUnmet, .pending, .outside, .pending] := by rfl

end LocalLaw.Supplement

import LocalLaw.Commendations

/- 仅核对单位或个人所作贡献等条件以及条文列明的表彰、奖励形式。
办理机关、评定标准、适用的外部规定、例外和程序均须另行核实。
顿号并列与合称单独处理，保留“和”与“或者”的区别。
不判断实际是否获奖，不推定有请求权、具体奖项或金额。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Commendations

/- 《辽宁省人民代表大会代表建议、批评和意见工作条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161285f760e1ea5
原文节选
第二十五条（节选）　在办理代表建议、批评和意见工作中，对办理认真、成绩突出的单位或者个人，应当给予表彰；
表彰适用对象核对
-/
def check_e9a340d2d2fb_25 : Rule :=
  ⟨"在办理代表建议、批评和意见工作中，对", "办理认真、成绩突出的", true, true, "，应当给予", .praise⟩
theorem rule_e9a340d2d2fb_25 (e : Evidence) :
    review check_e9a340d2d2fb_25 e = .praise ↔ ready check_e9a340d2d2fb_25 e :=
  ready_iff check_e9a340d2d2fb_25 e
example : tests check_e9a340d2d2fb_25 =
    [.praise, .praise, .pending, .missingAchievement, .pending, .differentBody,
     .pending, .conditionsUnmet, .pending, .outside, .pending] := by rfl

/- 《辽宁省农业资源综合管理与保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161286665432530
原文节选
第九条（节选）　对在管理、保护农业资源事业中作出贡献的单位和个人，由人民政府给予表彰或奖励。
表彰或奖励适用对象核对
-/
def check_fab2807a45f4_9 : Rule :=
  ⟨"对", "在管理、保护农业资源事业中作出贡献的", true, true, "，由人民政府给予", .either⟩
theorem rule_fab2807a45f4_9 (e : Evidence) :
    review check_fab2807a45f4_9 e = .either ↔ ready check_fab2807a45f4_9 e :=
  ready_iff check_fab2807a45f4_9 e
example : tests check_fab2807a45f4_9 =
    [.either, .either, .pending, .missingAchievement, .pending, .differentBody,
     .pending, .conditionsUnmet, .pending, .outside, .pending] := by rfl

/- 《辽宁省市政公用设施保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161288c126942af
原文节选
第七条（节选）　对维护市政公用设施做出显著成绩的单位和个人，人民政府应当给予表彰或者奖励。
表彰或者奖励适用对象核对
-/
def check_af4bfef039e4_7 : Rule :=
  ⟨"对", "维护市政公用设施做出显著成绩的", true, true, "，人民政府应当给予", .either⟩
theorem rule_af4bfef039e4_7 (e : Evidence) :
    review check_af4bfef039e4_7 e = .either ↔ ready check_af4bfef039e4_7 e :=
  ready_iff check_af4bfef039e4_7 e
example : tests check_af4bfef039e4_7 =
    [.either, .either, .pending, .missingAchievement, .pending, .differentBody,
     .pending, .conditionsUnmet, .pending, .outside, .pending] := by rfl

/- 《辽宁省建设工程质量条例》
https://flk.npc.gov.cn/detail?id=ff808181971b897301979693d62b4d17
原文节选
第七条（节选）　各级人民政府或建设行政管理部门，应对执行本条例作出突出贡献的单位和个人予以表彰和奖励。
表彰和奖励适用对象核对
-/
def check_9b8b0c46fd08_7 : Rule :=
  ⟨"各级人民政府或建设行政管理部门，应对", "执行本条例作出突出贡献的", true, true, "予以", .both⟩
theorem rule_9b8b0c46fd08_7 (e : Evidence) :
    review check_9b8b0c46fd08_7 e = .both ↔ ready check_9b8b0c46fd08_7 e :=
  ready_iff check_9b8b0c46fd08_7 e
example : tests check_9b8b0c46fd08_7 =
    [.both, .both, .pending, .missingAchievement, .pending, .differentBody,
     .pending, .conditionsUnmet, .pending, .outside, .pending] := by rfl

/- 《辽宁省技术市场管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612869a9bb283f
原文节选
第二十三条（节选）　对在技术贸易、技术贸易服务活动中做出突出贡献的单位和个人，科学技术行政部门应当给予表彰和奖励。
表彰和奖励适用对象核对
-/
def check_7edd109c8392_23 : Rule :=
  ⟨"对", "在技术贸易、技术贸易服务活动中做出突出贡献的", true, true, "，科学技术行政部门应当给予", .both⟩
theorem rule_7edd109c8392_23 (e : Evidence) :
    review check_7edd109c8392_23 e = .both ↔ ready check_7edd109c8392_23 e :=
  ready_iff check_7edd109c8392_23 e
example : tests check_7edd109c8392_23 =
    [.both, .both, .pending, .missingAchievement, .pending, .differentBody,
     .pending, .conditionsUnmet, .pending, .outside, .pending] := by rfl

/- 《辽宁省散居少数民族权益保障条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280d46d84dbc
原文节选
第五条（节选）　对在保障散居少数民族权益工作中做出显著成绩的单位和个人，由省、市、县人民政府给予表彰和奖励。
表彰和奖励适用对象核对
-/
def check_9c78eff26d9c_5 : Rule :=
  ⟨"对", "在保障散居少数民族权益工作中做出显著成绩的", true, true, "，由省、市、县人民政府给予", .both⟩
theorem rule_9c78eff26d9c_5 (e : Evidence) :
    review check_9c78eff26d9c_5 e = .both ↔ ready check_9c78eff26d9c_5 e :=
  ready_iff check_9c78eff26d9c_5 e
example : tests check_9c78eff26d9c_5 =
    [.both, .both, .pending, .missingAchievement, .pending, .differentBody,
     .pending, .conditionsUnmet, .pending, .outside, .pending] := by rfl

/- 《辽宁省爱国卫生管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161288bce5c4269
原文节选
第五条（节选）　对开展爱国卫生工作有突出贡献的单位和个人，各级人民政府或者爱国卫生运动委员会（以下简称爱卫会）应给予表彰、奖励。
表彰、奖励适用对象核对
-/
def check_e67428e3329d_5 : Rule :=
  ⟨"对", "开展爱国卫生工作有突出贡献的", true, true, "，各级人民政府或者爱国卫生运动委员会（以下简称爱卫会）应给予", .listed⟩
theorem rule_e67428e3329d_5 (e : Evidence) :
    review check_e67428e3329d_5 e = .listed ↔ ready check_e67428e3329d_5 e :=
  ready_iff check_e67428e3329d_5 e
example : tests check_e67428e3329d_5 =
    [.listed, .listed, .pending, .missingAchievement, .pending, .differentBody,
     .pending, .conditionsUnmet, .pending, .outside, .pending] := by rfl

end LocalLaw.Supplement

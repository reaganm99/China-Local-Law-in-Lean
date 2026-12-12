import LocalLaw.Commendations

/- 仅核对单位或个人所作贡献等条件以及条文列明的表彰、奖励形式。
办理机关、评定标准、适用的外部规定、例外和程序均须另行核实。
顿号并列与合称单独处理，保留“和”与“或者”的区别。
不判断实际是否获奖，不推定有请求权、具体奖项或金额。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Commendations

/- 《苏州市专业技术人员继续教育条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c4c1ca0597
原文节选
第十五条（节选）　对继续教育工作作出显著成绩的单位和个人，由各级人民政府或者人事行政主管部门给予表彰和奖励。
表彰和奖励适用对象核对
-/
def check_2a212e78adea_15 : Rule :=
  ⟨"对", "继续教育工作作出显著成绩的", true, true, "，由各级人民政府或者人事行政主管部门给予", .both⟩
theorem rule_2a212e78adea_15 (e : Evidence) :
    review check_2a212e78adea_15 e = .both ↔ ready check_2a212e78adea_15 e :=
  ready_iff check_2a212e78adea_15 e
example : tests check_2a212e78adea_15 =
    [.both, .both, .pending, .missingAchievement, .pending, .differentBody,
     .pending, .conditionsUnmet, .pending, .outside, .pending] := by rfl

/- 《苏州市乡村建设条例》
https://flk.npc.gov.cn/detail?id=ff8081818d736dae018dc53651ce6eb0
原文节选
第九条（节选）　对在乡村建设工作中做出突出贡献的单位和个人，按照国家和省有关规定给予表彰、奖励。
表彰、奖励适用对象核对
-/
def check_c2dd2bc45fb5_9 : Rule :=
  ⟨"对", "在乡村建设工作中做出突出贡献的", true, true, "，按照国家和省有关规定给予", .listed⟩
theorem rule_c2dd2bc45fb5_9 (e : Evidence) :
    review check_c2dd2bc45fb5_9 e = .listed ↔ ready check_c2dd2bc45fb5_9 e :=
  ready_iff check_c2dd2bc45fb5_9 e
example : tests check_c2dd2bc45fb5_9 =
    [.listed, .listed, .pending, .missingAchievement, .pending, .differentBody,
     .pending, .conditionsUnmet, .pending, .outside, .pending] := by rfl

/- 《苏州市古建筑保护条例》
https://flk.npc.gov.cn/detail?id=ff808181842c261c018435dc71fa1905
原文节选
第六条（节选）　对在古建筑保护和管理工作中做出显著成绩的单位和个人，由当地人民政府或者文物行政主管部门给予表彰、奖励。
表彰、奖励适用对象核对
-/
def check_f7da12695197_6 : Rule :=
  ⟨"对", "在古建筑保护和管理工作中做出显著成绩的", true, true, "，由当地人民政府或者文物行政主管部门给予", .listed⟩
theorem rule_f7da12695197_6 (e : Evidence) :
    review check_f7da12695197_6 e = .listed ↔ ready check_f7da12695197_6 e :=
  ready_iff check_f7da12695197_6 e
example : tests check_f7da12695197_6 =
    [.listed, .listed, .pending, .missingAchievement, .pending, .differentBody,
     .pending, .conditionsUnmet, .pending, .outside, .pending] := by rfl

/- 《苏州市古树名木保护管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127cc08030c54
原文节选
第十六条（节选）　对保护管理古树名木成绩显著的单位和个人，由当地人民政府或者古树名木主管部门给予表彰、奖励。
表彰、奖励适用对象核对
-/
def check_1df5fb211bee_16 : Rule :=
  ⟨"对", "保护管理古树名木成绩显著的", true, true, "，由当地人民政府或者古树名木主管部门给予", .listed⟩
theorem rule_1df5fb211bee_16 (e : Evidence) :
    review check_1df5fb211bee_16 e = .listed ↔ ready check_1df5fb211bee_16 e :=
  ready_iff check_1df5fb211bee_16 e
example : tests check_1df5fb211bee_16 =
    [.listed, .listed, .pending, .missingAchievement, .pending, .differentBody,
     .pending, .conditionsUnmet, .pending, .outside, .pending] := by rfl

/- 《苏州市城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24da9e018ca420dd965682
原文节选
第十条（节选）　对在市容环卫工作中做出突出贡献的单位和个人，按照国家和省有关规定给予表彰、奖励。
表彰、奖励适用对象核对
-/
def check_de15729894bf_10 : Rule :=
  ⟨"对", "在市容环卫工作中做出突出贡献的", true, true, "，按照国家和省有关规定给予", .listed⟩
theorem rule_de15729894bf_10 (e : Evidence) :
    review check_de15729894bf_10 e = .listed ↔ ready check_de15729894bf_10 e :=
  ready_iff check_de15729894bf_10 e
example : tests check_de15729894bf_10 =
    [.listed, .listed, .pending, .missingAchievement, .pending, .differentBody,
     .pending, .conditionsUnmet, .pending, .outside, .pending] := by rfl

/- 《苏州市大运河文化保护传承利用条例》
https://flk.npc.gov.cn/detail?id=ff80818186548a900186582004a068ff
原文节选
第九条（节选）　对在大运河文化保护传承利用工作中做出突出贡献的单位和个人，按照国家和省有关规定给予表彰、奖励。
表彰、奖励适用对象核对
-/
def check_f080900bd144_9 : Rule :=
  ⟨"对", "在大运河文化保护传承利用工作中做出突出贡献的", true, true, "，按照国家和省有关规定给予", .listed⟩
theorem rule_f080900bd144_9 (e : Evidence) :
    review check_f080900bd144_9 e = .listed ↔ ready check_f080900bd144_9 e :=
  ready_iff check_f080900bd144_9 e
example : tests check_f080900bd144_9 =
    [.listed, .listed, .pending, .missingAchievement, .pending, .differentBody,
     .pending, .conditionsUnmet, .pending, .outside, .pending] := by rfl

/- 《苏州市实施《中华人民共和国文物保护法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161283de2a97d60
原文节选
第五条（节选）　对文物保护作出显著成绩的单位和个人，由各级人民政府或者文物行政主管部门给予表彰、奖励。
表彰、奖励适用对象核对
-/
def check_2e2051e25932_5 : Rule :=
  ⟨"对", "文物保护作出显著成绩的", true, true, "，由各级人民政府或者文物行政主管部门给予", .listed⟩
theorem rule_2e2051e25932_5 (e : Evidence) :
    review check_2e2051e25932_5 e = .listed ↔ ready check_2e2051e25932_5 e :=
  ready_iff check_2e2051e25932_5 e
example : tests check_2e2051e25932_5 =
    [.listed, .listed, .pending, .missingAchievement, .pending, .differentBody,
     .pending, .conditionsUnmet, .pending, .outside, .pending] := by rfl

/- 《苏州市市政设施管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161283def357d6d
原文节选
第七条（节选）　对保护市政设施作出显著贡献的单位和个人，由各级人民政府或者市政设施行政主管部门给予表彰、奖励。
表彰、奖励适用对象核对
-/
def check_8cac99031325_7 : Rule :=
  ⟨"对", "保护市政设施作出显著贡献的", true, true, "，由各级人民政府或者市政设施行政主管部门给予", .listed⟩
theorem rule_8cac99031325_7 (e : Evidence) :
    review check_8cac99031325_7 e = .listed ↔ ready check_8cac99031325_7 e :=
  ready_iff check_8cac99031325_7 e
example : tests check_8cac99031325_7 =
    [.listed, .listed, .pending, .missingAchievement, .pending, .differentBody,
     .pending, .conditionsUnmet, .pending, .outside, .pending] := by rfl

/- 《苏州市房屋使用安全管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba64fa820601658a512b0b0e90
原文节选
第九条（节选）　对在房屋使用安全管理工作中做出显著成绩的单位和个人，由市、县级市（区）人民政府或者住房城乡建设部门予以表彰、奖励。
表彰、奖励适用对象核对
-/
def check_5d58f81c4c83_9 : Rule :=
  ⟨"对", "在房屋使用安全管理工作中做出显著成绩的", true, true, "，由市、县级市（区）人民政府或者住房城乡建设部门予以", .listed⟩
theorem rule_5d58f81c4c83_9 (e : Evidence) :
    review check_5d58f81c4c83_9 e = .listed ↔ ready check_5d58f81c4c83_9 e :=
  ready_iff check_5d58f81c4c83_9 e
example : tests check_5d58f81c4c83_9 =
    [.listed, .listed, .pending, .missingAchievement, .pending, .differentBody,
     .pending, .conditionsUnmet, .pending, .outside, .pending] := by rfl

/- 《苏州市旅游条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb65c68cfd0167dfc281ab433b
原文节选
第七条（节选）　市、县级市（区）人民政府应当对促进旅游业发展做出显著成绩的单位和个人给予奖励。
奖励适用对象核对
-/
def check_9154d71e5356_7 : Rule :=
  ⟨"市、县级市（区）人民政府应当对", "促进旅游业发展做出显著成绩的", true, true, "给予", .reward⟩
theorem rule_9154d71e5356_7 (e : Evidence) :
    review check_9154d71e5356_7 e = .reward ↔ ready check_9154d71e5356_7 e :=
  ready_iff check_9154d71e5356_7 e
example : tests check_9154d71e5356_7 =
    [.reward, .reward, .pending, .missingAchievement, .pending, .differentBody,
     .pending, .conditionsUnmet, .pending, .outside, .pending] := by rfl

/- 《苏州市终身学习促进条例》
https://flk.npc.gov.cn/detail?id=ff80818186548a9001865814381968a8
原文节选
第四十一条（节选）　对在开展终身学习促进工作中做出突出贡献的单位和个人，按照国家和省有关规定给予表彰、奖励。
表彰、奖励适用对象核对
-/
def check_20e22f94e454_41 : Rule :=
  ⟨"对", "在开展终身学习促进工作中做出突出贡献的", true, true, "，按照国家和省有关规定给予", .listed⟩
theorem rule_20e22f94e454_41 (e : Evidence) :
    review check_20e22f94e454_41 e = .listed ↔ ready check_20e22f94e454_41 e :=
  ready_iff check_20e22f94e454_41 e
example : tests check_20e22f94e454_41 =
    [.listed, .listed, .pending, .missingAchievement, .pending, .differentBody,
     .pending, .conditionsUnmet, .pending, .outside, .pending] := by rfl

/- 《苏州市长江防洪工程管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818a22132f018a251c675b06c4
原文节选
第五条（节选）　对管理和保护防洪工程做出突出贡献的单位和个人，按照国家和省有关规定给予表彰、奖励。
表彰、奖励适用对象核对
-/
def check_0f3546ea7ea9_5 : Rule :=
  ⟨"对", "管理和保护防洪工程做出突出贡献的", true, true, "，按照国家和省有关规定给予", .listed⟩
theorem rule_0f3546ea7ea9_5 (e : Evidence) :
    review check_0f3546ea7ea9_5 e = .listed ↔ ready check_0f3546ea7ea9_5 e :=
  ready_iff check_0f3546ea7ea9_5 e
example : tests check_0f3546ea7ea9_5 =
    [.listed, .listed, .pending, .missingAchievement, .pending, .differentBody,
     .pending, .conditionsUnmet, .pending, .outside, .pending] := by rfl

end LocalLaw.Supplement

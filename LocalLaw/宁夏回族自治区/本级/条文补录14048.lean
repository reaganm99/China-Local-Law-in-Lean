import LocalLaw.EventCriteria

/- 仅核对这一句的触发事实和指定场合内的行为记录。依全文在外部核实地域、主体、完整前提、例外及其他限定。
“时”按所述场合核对。“前”“后”按外部已核实的同一事件顺序核对。仅列条件时不额外推定先后。
主体栏保留从分隔符至规范词的文字，省略的主语及共同成分须依上下文还原。义务记录欠缺不自动推定已逾期，
未采用可选路径不算违反义务。本句以外的条件、责任或办理结果另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.EventCriteria
open LocalLaw.Conditional (Fact)

/- 《宁夏回族自治区供热条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72aa4019a2a1095cc1b0c
原文节选
第三十五条（节选）　热用户未与供热单位签订供用热合同，供热单位已经向热用户履行主要供热义务，热用户接受的，应当支付采暖费。
触发事实下的义务记录
-/
def check_99fc5d1f9424_35 : Rule :=
  ⟨"热用户未与供热单位签订供用热合同，供热单位已经向热用户履行主要供热义务，热用户接受的", "", "支付采暖费", .condition, .duty⟩
theorem rule_99fc5d1f9424_35 (e : Evidence) :
    review check_99fc5d1f9424_35 e = .dutyRecorded ↔ e.scope = .yes ∧ e.facts check_99fc5d1f9424_35.condition = .yes ∧
      e.sameSubject check_99fc5d1f9424_35.subject = .yes ∧ stageFact check_99fc5d1f9424_35 e = .yes ∧
      e.occurrence check_99fc5d1f9424_35.action = .yes :=
  positive_iff check_99fc5d1f9424_35 e
example : tests check_99fc5d1f9424_35 =
    [.dutyRecorded, .outside, .pending, .notTriggered, .pending, .otherSubject, .pending,
     .dutyAbsent, .pending, .dutyRecorded, .dutyRecorded, .dutyRecorded, .dutyRecorded] := by rfl

/- 《宁夏回族自治区促进科技成果转化条例》
https://flk.npc.gov.cn/detail?id=2c90e5b965c6ae13016652c82be502a8
原文节选
第八条（节选）　利用财政资金实施的科技项目完成后，项目承担单位应当按照规定提交科技报告，将科技成果和相关知识产权信息汇交到科技成果信息系统。
后续时点下的义务记录
-/
def check_5b27dbb86639_8 : Rule :=
  ⟨"利用财政资金实施的科技项目完成后", "项目承担单位", "按照规定提交科技报告，将科技成果和相关知识产权信息汇交到科技成果信息系统", .after, .duty⟩
theorem rule_5b27dbb86639_8 (e : Evidence) :
    review check_5b27dbb86639_8 e = .dutyRecorded ↔ e.scope = .yes ∧ e.facts check_5b27dbb86639_8.condition = .yes ∧
      e.sameSubject check_5b27dbb86639_8.subject = .yes ∧ stageFact check_5b27dbb86639_8 e = .yes ∧
      e.occurrence check_5b27dbb86639_8.action = .yes :=
  positive_iff check_5b27dbb86639_8 e
example : tests check_5b27dbb86639_8 =
    [.dutyRecorded, .outside, .pending, .notTriggered, .pending, .otherSubject, .pending,
     .dutyAbsent, .pending, .pending, .otherStage, .otherStage, .dutyRecorded] := by rfl

/- 《宁夏回族自治区公证条例》
https://flk.npc.gov.cn/detail?id=ff8081817c635ffe017c6d5669b84557
原文节选
第二十七条（节选）　特殊情况下只有一人外出核实的，应当有一名与公证事项无利害关系的见证人在场。
触发事实下的义务记录
-/
def check_84a55c1379d8_27 : Rule :=
  ⟨"特殊情况下只有一人外出核实的", "", "有一名与公证事项无利害关系的见证人在场", .condition, .duty⟩
theorem rule_84a55c1379d8_27 (e : Evidence) :
    review check_84a55c1379d8_27 e = .dutyRecorded ↔ e.scope = .yes ∧ e.facts check_84a55c1379d8_27.condition = .yes ∧
      e.sameSubject check_84a55c1379d8_27.subject = .yes ∧ stageFact check_84a55c1379d8_27 e = .yes ∧
      e.occurrence check_84a55c1379d8_27.action = .yes :=
  positive_iff check_84a55c1379d8_27 e
example : tests check_84a55c1379d8_27 =
    [.dutyRecorded, .outside, .pending, .notTriggered, .pending, .otherSubject, .pending,
     .dutyAbsent, .pending, .dutyRecorded, .dutyRecorded, .dutyRecorded, .dutyRecorded] := by rfl

/- 《宁夏回族自治区公路路政管理条例》
https://flk.npc.gov.cn/detail?id=ff80808172b5fee801730d91e28f2645
原文节选
第十七条（节选）　对公路造成损坏的，应当按照损坏程度给予补偿。
触发事实下的义务记录
-/
def check_1db3dfbe6d54_17 : Rule :=
  ⟨"对公路造成损坏的", "", "按照损坏程度给予补偿", .condition, .duty⟩
theorem rule_1db3dfbe6d54_17 (e : Evidence) :
    review check_1db3dfbe6d54_17 e = .dutyRecorded ↔ e.scope = .yes ∧ e.facts check_1db3dfbe6d54_17.condition = .yes ∧
      e.sameSubject check_1db3dfbe6d54_17.subject = .yes ∧ stageFact check_1db3dfbe6d54_17 e = .yes ∧
      e.occurrence check_1db3dfbe6d54_17.action = .yes :=
  positive_iff check_1db3dfbe6d54_17 e
example : tests check_1db3dfbe6d54_17 =
    [.dutyRecorded, .outside, .pending, .notTriggered, .pending, .otherSubject, .pending,
     .dutyAbsent, .pending, .dutyRecorded, .dutyRecorded, .dutyRecorded, .dutyRecorded] := by rfl

/- 《宁夏回族自治区公路路政管理条例》
https://flk.npc.gov.cn/detail?id=ff80808172b5fee801730d91e28f2645
原文节选
第二十二条（节选）　在公路两侧建筑控制区范围内设置除公路标志以外的标牌的，必须符合交通安全要求，标牌与公路路肩边缘的间距保持在五米以上。
触发事实下的义务记录
-/
def check_1db3dfbe6d54_22 : Rule :=
  ⟨"在公路两侧建筑控制区范围内设置除公路标志以外的标牌的", "", "符合交通安全要求，标牌与公路路肩边缘的间距保持在五米以上", .condition, .duty⟩
theorem rule_1db3dfbe6d54_22 (e : Evidence) :
    review check_1db3dfbe6d54_22 e = .dutyRecorded ↔ e.scope = .yes ∧ e.facts check_1db3dfbe6d54_22.condition = .yes ∧
      e.sameSubject check_1db3dfbe6d54_22.subject = .yes ∧ stageFact check_1db3dfbe6d54_22 e = .yes ∧
      e.occurrence check_1db3dfbe6d54_22.action = .yes :=
  positive_iff check_1db3dfbe6d54_22 e
example : tests check_1db3dfbe6d54_22 =
    [.dutyRecorded, .outside, .pending, .notTriggered, .pending, .otherSubject, .pending,
     .dutyAbsent, .pending, .dutyRecorded, .dutyRecorded, .dutyRecorded, .dutyRecorded] := by rfl

/- 《宁夏回族自治区农村集体经济承包合同管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161283ac1507a35
原文节选
第十四条（节选）　承包合同订立后，不得因发包方法定代表人的变动和发包组织的合并、分立而变更或者解除。
后续时点下的禁令记录
-/
def check_5a3e4f3f5065_14 : Rule :=
  ⟨"承包合同订立后", "", "因发包方法定代表人的变动和发包组织的合并、分立而变更或者解除", .after, .ban⟩
theorem rule_5a3e4f3f5065_14 (e : Evidence) :
    review check_5a3e4f3f5065_14 e = .prohibitedAct ↔ e.scope = .yes ∧ e.facts check_5a3e4f3f5065_14.condition = .yes ∧
      e.sameSubject check_5a3e4f3f5065_14.subject = .yes ∧ stageFact check_5a3e4f3f5065_14 e = .yes ∧
      e.occurrence check_5a3e4f3f5065_14.action = .yes :=
  positive_iff check_5a3e4f3f5065_14 e
example : tests check_5a3e4f3f5065_14 =
    [.prohibitedAct, .outside, .pending, .notTriggered, .pending, .otherSubject, .pending,
     .notSeen, .pending, .pending, .otherStage, .otherStage, .prohibitedAct] := by rfl

/- 《宁夏回族自治区城镇地下管线管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612828fc766bce
原文节选
第二十九条（节选）　地下管线发生故障需要紧急抢修的，地下管线权属单位可以先行破路抢修，同时报告有关部门和单位，依法补办批准手续。
触发事实下的可选路径记录
-/
def check_fbf0b50c0bdb_29 : Rule :=
  ⟨"地下管线发生故障需要紧急抢修的", "地下管线权属单位", "先行破路抢修，同时报告有关部门和单位，依法补办批准手续", .condition, .option⟩
theorem rule_fbf0b50c0bdb_29 (e : Evidence) :
    review check_fbf0b50c0bdb_29 e = .selected ↔ e.scope = .yes ∧ e.facts check_fbf0b50c0bdb_29.condition = .yes ∧
      e.sameSubject check_fbf0b50c0bdb_29.subject = .yes ∧ stageFact check_fbf0b50c0bdb_29 e = .yes ∧
      e.occurrence check_fbf0b50c0bdb_29.action = .yes :=
  positive_iff check_fbf0b50c0bdb_29 e
example : tests check_fbf0b50c0bdb_29 =
    [.selected, .outside, .pending, .notTriggered, .pending, .otherSubject, .pending,
     .notSelected, .pending, .selected, .selected, .selected, .selected] := by rfl

/- 《宁夏回族自治区实施《中华人民共和国全国人民代表大会和地方各级人民代表大会选举法》细则》
https://flk.npc.gov.cn/detail?id=ff80808177e75f880178c5321b007796
原文节选
第二十五条（节选）　（四）从外省（市、区）到本自治区居住，已取得本地居（暂）住证，不能回原居住地参加选举的，在由本人取得原居住地选民资格证明后，可以在现居住地的选区登记。
后续时点下的可选路径记录
-/
def check_da67b11b6fa3_25 : Rule :=
  ⟨"（四）从外省（市、区）到本自治区居住，已取得本地居（暂）住证，不能回原居住地参加选举的，在由本人取得原居住地选民资格证明后", "", "在现居住地的选区登记", .after, .option⟩
theorem rule_da67b11b6fa3_25 (e : Evidence) :
    review check_da67b11b6fa3_25 e = .selected ↔ e.scope = .yes ∧ e.facts check_da67b11b6fa3_25.condition = .yes ∧
      e.sameSubject check_da67b11b6fa3_25.subject = .yes ∧ stageFact check_da67b11b6fa3_25 e = .yes ∧
      e.occurrence check_da67b11b6fa3_25.action = .yes :=
  positive_iff check_da67b11b6fa3_25 e
example : tests check_da67b11b6fa3_25 =
    [.selected, .outside, .pending, .notTriggered, .pending, .otherSubject, .pending,
     .notSelected, .pending, .pending, .otherStage, .otherStage, .selected] := by rfl

/- 《宁夏回族自治区实施《中华人民共和国城市居民委员会组织法》办法》
https://flk.npc.gov.cn/detail?id=ff808181a144173201a15d94b3670c39
原文节选
第二十六条（节选）　居民委员会组织讨论同驻社区单位有关的问题，需要驻社区单位参加会议时，驻社区单位应当派代表参加。
办理场合下的义务记录
-/
def check_db5c74670888_26 : Rule :=
  ⟨"居民委员会组织讨论同驻社区单位有关的问题，需要驻社区单位参加会议时", "驻社区单位", "派代表参加", .during, .duty⟩
theorem rule_db5c74670888_26 (e : Evidence) :
    review check_db5c74670888_26 e = .dutyRecorded ↔ e.scope = .yes ∧ e.facts check_db5c74670888_26.condition = .yes ∧
      e.sameSubject check_db5c74670888_26.subject = .yes ∧ stageFact check_db5c74670888_26 e = .yes ∧
      e.occurrence check_db5c74670888_26.action = .yes :=
  positive_iff check_db5c74670888_26 e
example : tests check_db5c74670888_26 =
    [.dutyRecorded, .outside, .pending, .notTriggered, .pending, .otherSubject, .pending,
     .dutyAbsent, .pending, .pending, .otherStage, .dutyRecorded, .otherStage] := by rfl

/- 《宁夏回族自治区实施《中华人民共和国工会法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819014e99a01902f5716c50713
原文节选
第三十五条（节选）　基层工会委员会召开会议或者组织职工活动，需要占用生产或者工作时间的，应当事先征得企业、事业单位、社会组织的同意。
触发事实下的义务记录
-/
def check_14a8966173ab_35 : Rule :=
  ⟨"基层工会委员会召开会议或者组织职工活动，需要占用生产或者工作时间的", "", "事先征得企业、事业单位、社会组织的同意", .condition, .duty⟩
theorem rule_14a8966173ab_35 (e : Evidence) :
    review check_14a8966173ab_35 e = .dutyRecorded ↔ e.scope = .yes ∧ e.facts check_14a8966173ab_35.condition = .yes ∧
      e.sameSubject check_14a8966173ab_35.subject = .yes ∧ stageFact check_14a8966173ab_35 e = .yes ∧
      e.occurrence check_14a8966173ab_35.action = .yes :=
  positive_iff check_14a8966173ab_35 e
example : tests check_14a8966173ab_35 =
    [.dutyRecorded, .outside, .pending, .notTriggered, .pending, .otherSubject, .pending,
     .dutyAbsent, .pending, .dutyRecorded, .dutyRecorded, .dutyRecorded, .dutyRecorded] := by rfl

/- 《宁夏回族自治区实施《中华人民共和国节约能源法》办法》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d01744e395bbe0e3b
原文节选
第八条（节选）　对尚未制定节能国家标准、行业标准的，自治区质量技术监督部门应当根据技术先进、经济合理的原则，组织制定地方标准。
触发事实下的义务记录
-/
def check_cc38368cd389_8 : Rule :=
  ⟨"对尚未制定节能国家标准、行业标准的", "自治区质量技术监督部门", "根据技术先进、经济合理的原则，组织制定地方标准", .condition, .duty⟩
theorem rule_cc38368cd389_8 (e : Evidence) :
    review check_cc38368cd389_8 e = .dutyRecorded ↔ e.scope = .yes ∧ e.facts check_cc38368cd389_8.condition = .yes ∧
      e.sameSubject check_cc38368cd389_8.subject = .yes ∧ stageFact check_cc38368cd389_8 e = .yes ∧
      e.occurrence check_cc38368cd389_8.action = .yes :=
  positive_iff check_cc38368cd389_8 e
example : tests check_cc38368cd389_8 =
    [.dutyRecorded, .outside, .pending, .notTriggered, .pending, .otherSubject, .pending,
     .dutyAbsent, .pending, .dutyRecorded, .dutyRecorded, .dutyRecorded, .dutyRecorded] := by rfl

/- 《宁夏回族自治区实施《中华人民共和国节约能源法》办法》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d01744e395bbe0e3b
原文节选
第五十五条（节选）　当事人对作出的具体行政行为决定不服的,可以依法申请行政复议或者提起行政诉讼。
触发事实下的可选路径记录
-/
def check_cc38368cd389_55 : Rule :=
  ⟨"当事人对作出的具体行政行为决定不服的", "", "依法申请行政复议或者提起行政诉讼", .condition, .option⟩
theorem rule_cc38368cd389_55 (e : Evidence) :
    review check_cc38368cd389_55 e = .selected ↔ e.scope = .yes ∧ e.facts check_cc38368cd389_55.condition = .yes ∧
      e.sameSubject check_cc38368cd389_55.subject = .yes ∧ stageFact check_cc38368cd389_55 e = .yes ∧
      e.occurrence check_cc38368cd389_55.action = .yes :=
  positive_iff check_cc38368cd389_55 e
example : tests check_cc38368cd389_55 =
    [.selected, .outside, .pending, .notTriggered, .pending, .otherSubject, .pending,
     .notSelected, .pending, .selected, .selected, .selected, .selected] := by rfl

/- 《宁夏回族自治区政府非税收入管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6200715a01638ff5a46551d7
原文节选
第十六条（节选）　经确认属于误缴误征、多缴多征非税收入的，以及符合其他需要退付情形的，财政部门、执收单位应当在十日内办理退付。
触发事实下的义务记录
-/
def check_fbc7bc9088fc_16 : Rule :=
  ⟨"经确认属于误缴误征、多缴多征非税收入的，以及符合其他需要退付情形的", "财政部门、执收单位", "在十日内办理退付", .condition, .duty⟩
theorem rule_fbc7bc9088fc_16 (e : Evidence) :
    review check_fbc7bc9088fc_16 e = .dutyRecorded ↔ e.scope = .yes ∧ e.facts check_fbc7bc9088fc_16.condition = .yes ∧
      e.sameSubject check_fbc7bc9088fc_16.subject = .yes ∧ stageFact check_fbc7bc9088fc_16 e = .yes ∧
      e.occurrence check_fbc7bc9088fc_16.action = .yes :=
  positive_iff check_fbc7bc9088fc_16 e
example : tests check_fbc7bc9088fc_16 =
    [.dutyRecorded, .outside, .pending, .notTriggered, .pending, .otherSubject, .pending,
     .dutyAbsent, .pending, .dutyRecorded, .dutyRecorded, .dutyRecorded, .dutyRecorded] := by rfl

/- 《宁夏回族自治区村民委员会选举办法》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebbd2528d288d
原文节选
第二十七条（节选）　村民因故不能参加投票的，可以书面委托本村有选举权的近亲属代为投票。
触发事实下的可选路径记录
-/
def check_03e8974e4416_27 : Rule :=
  ⟨"村民因故不能参加投票的", "", "书面委托本村有选举权的近亲属代为投票", .condition, .option⟩
theorem rule_03e8974e4416_27 (e : Evidence) :
    review check_03e8974e4416_27 e = .selected ↔ e.scope = .yes ∧ e.facts check_03e8974e4416_27.condition = .yes ∧
      e.sameSubject check_03e8974e4416_27.subject = .yes ∧ stageFact check_03e8974e4416_27 e = .yes ∧
      e.occurrence check_03e8974e4416_27.action = .yes :=
  positive_iff check_03e8974e4416_27 e
example : tests check_03e8974e4416_27 =
    [.selected, .outside, .pending, .notTriggered, .pending, .otherSubject, .pending,
     .notSelected, .pending, .selected, .selected, .selected, .selected] := by rfl

/- 《宁夏回族自治区法律援助条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a036af0e1638c6
原文节选
第二十六条（节选）　经审查合格的，应当依照有关规定及时向办理该法律援助案件的法律援助人员支付法律援助补贴。
触发事实下的义务记录
-/
def check_35eb53f3edd1_26 : Rule :=
  ⟨"经审查合格的", "", "依照有关规定及时向办理该法律援助案件的法律援助人员支付法律援助补贴", .condition, .duty⟩
theorem rule_35eb53f3edd1_26 (e : Evidence) :
    review check_35eb53f3edd1_26 e = .dutyRecorded ↔ e.scope = .yes ∧ e.facts check_35eb53f3edd1_26.condition = .yes ∧
      e.sameSubject check_35eb53f3edd1_26.subject = .yes ∧ stageFact check_35eb53f3edd1_26 e = .yes ∧
      e.occurrence check_35eb53f3edd1_26.action = .yes :=
  positive_iff check_35eb53f3edd1_26 e
example : tests check_35eb53f3edd1_26 =
    [.dutyRecorded, .outside, .pending, .notTriggered, .pending, .otherSubject, .pending,
     .dutyAbsent, .pending, .dutyRecorded, .dutyRecorded, .dutyRecorded, .dutyRecorded] := by rfl

/- 《宁夏回族自治区法律援助条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a036af0e1638c6
原文节选
第二十八条（节选）　有关组织对法律援助人员利用档案资料的，可以减收或者免收档案资料相关费用。
触发事实下的可选路径记录
-/
def check_35eb53f3edd1_28 : Rule :=
  ⟨"有关组织对法律援助人员利用档案资料的", "", "减收或者免收档案资料相关费用", .condition, .option⟩
theorem rule_35eb53f3edd1_28 (e : Evidence) :
    review check_35eb53f3edd1_28 e = .selected ↔ e.scope = .yes ∧ e.facts check_35eb53f3edd1_28.condition = .yes ∧
      e.sameSubject check_35eb53f3edd1_28.subject = .yes ∧ stageFact check_35eb53f3edd1_28 e = .yes ∧
      e.occurrence check_35eb53f3edd1_28.action = .yes :=
  positive_iff check_35eb53f3edd1_28 e
example : tests check_35eb53f3edd1_28 =
    [.selected, .outside, .pending, .notTriggered, .pending, .otherSubject, .pending,
     .notSelected, .pending, .selected, .selected, .selected, .selected] := by rfl

/- 《宁夏回族自治区道路交通安全条例》
https://flk.npc.gov.cn/detail?id=ff808181844232f70184a91474853daf
原文节选
第四十二条（节选）　机动车在夜间行驶时，应当开启前照灯、示廓灯和后位灯。
办理场合下的义务记录
-/
def check_50e39f718b2e_42 : Rule :=
  ⟨"机动车在夜间行驶时", "", "开启前照灯、示廓灯和后位灯", .during, .duty⟩
theorem rule_50e39f718b2e_42 (e : Evidence) :
    review check_50e39f718b2e_42 e = .dutyRecorded ↔ e.scope = .yes ∧ e.facts check_50e39f718b2e_42.condition = .yes ∧
      e.sameSubject check_50e39f718b2e_42.subject = .yes ∧ stageFact check_50e39f718b2e_42 e = .yes ∧
      e.occurrence check_50e39f718b2e_42.action = .yes :=
  positive_iff check_50e39f718b2e_42 e
example : tests check_50e39f718b2e_42 =
    [.dutyRecorded, .outside, .pending, .notTriggered, .pending, .otherSubject, .pending,
     .dutyAbsent, .pending, .pending, .otherStage, .dutyRecorded, .otherStage] := by rfl

end LocalLaw.Supplement

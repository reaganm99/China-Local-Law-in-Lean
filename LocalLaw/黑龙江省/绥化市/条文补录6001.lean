import LocalLaw.JointSteps

/- 仅核对同一场景的两项行为。主体、条件、例外、连接词含义及时间关系须结合上下文核实。
后段为“不得”时以禁止的行为发生为肯定事实。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.JointSteps

/- 《绥化市中小学校校园周边环境管理条例》
https://flk.npc.gov.cn/detail?id=ff808181857bc62f018594dfce542cd6
原文节选
第十一条（节选）　新闻媒体采访报道涉及未成年人事件应当客观、审慎和适度，不得侵犯未成年人的名誉、隐私和其他合法权益。
同案履行及禁止核对
-/
def check_3b7ebb80b7b3_11 : Rule :=
  ⟨"新闻媒体采访报道涉及未成年人事件应当", "客观、审慎和适度", "不得", "侵犯未成年人的名誉、隐私和其他合法权益", .mustNot⟩
theorem rule_3b7ebb80b7b3_11 (e : Evidence) :
    review check_3b7ebb80b7b3_11 e = .met ↔ complete check_3b7ebb80b7b3_11 e :=
  met_iff check_3b7ebb80b7b3_11 e
example : tests check_3b7ebb80b7b3_11 =
    [.prohibited, .met, .bothFail, .missingFirst, .pending, .pending, .missingFirst, .pending,
     .outside, .pending, .unrelated, .pending] := by rfl

/- 《绥化市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0196a36d45192a79
原文节选
第三十一条（节选）　提出地方性法规案，提案人应当在市人民代表大会会议、常务委员会会议举行的一个月前提交法规草案文本及其说明，并提供必要的参阅资料。
同案两步履行核对
-/
def check_6afa2c987780_31 : Rule :=
  ⟨"提出地方性法规案，提案人应当", "在市人民代表大会会议、常务委员会会议举行的一个月前提交法规草案文本及其说明", "并", "提供必要的参阅资料", .must⟩
theorem rule_6afa2c987780_31 (e : Evidence) :
    review check_6afa2c987780_31 e = .met ↔ complete check_6afa2c987780_31 e :=
  met_iff check_6afa2c987780_31 e
example : tests check_6afa2c987780_31 =
    [.met, .missingSecond, .missingFirst, .bothFail, .pending, .pending, .missingFirst, .pending,
     .outside, .pending, .unrelated, .pending] := by rfl

/- 《绥化市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0196a36d45192a79
原文节选
第四十七条（节选）　市人民政府提出的地方性法规案，应当经其全体会议或者常务会议讨论通过，并于市人民代表大会常务委员会举行会议十五日前提交常务委员会。
同案两步履行核对
-/
def check_6afa2c987780_47 : Rule :=
  ⟨"市人民政府提出的地方性法规案，应当", "经其全体会议或者常务会议讨论通过", "并", "于市人民代表大会常务委员会举行会议十五日前提交常务委员会", .must⟩
theorem rule_6afa2c987780_47 (e : Evidence) :
    review check_6afa2c987780_47 e = .met ↔ complete check_6afa2c987780_47 e :=
  met_iff check_6afa2c987780_47 e
example : tests check_6afa2c987780_47 =
    [.met, .missingSecond, .missingFirst, .bothFail, .pending, .pending, .missingFirst, .pending,
     .outside, .pending, .unrelated, .pending] := by rfl

/- 《绥化市城市供水用水管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24e05b018d0acd229f39d9
原文节选
第十四条（节选）　用水量较大，影响城市区域加压供水安全运行的经营服务、特种行业用水户，应当采用从城市供水管网干线、支线单独接水进户方式，并按供水单位要求设置户外闸门、水表井及计量水表。
同案两步履行核对
-/
def check_d8e0969f6ada_14 : Rule :=
  ⟨"用水量较大，影响城市区域加压供水安全运行的经营服务、特种行业用水户，应当", "采用从城市供水管网干线、支线单独接水进户方式", "并", "按供水单位要求设置户外闸门、水表井及计量水表", .must⟩
theorem rule_d8e0969f6ada_14 (e : Evidence) :
    review check_d8e0969f6ada_14 e = .met ↔ complete check_d8e0969f6ada_14 e :=
  met_iff check_d8e0969f6ada_14 e
example : tests check_d8e0969f6ada_14 =
    [.met, .missingSecond, .missingFirst, .bothFail, .pending, .pending, .missingFirst, .pending,
     .outside, .pending, .unrelated, .pending] := by rfl

/- 《绥化市城市公园条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb681ce12801682749d2a00163
原文节选
第二十五条（节选）　准许进入的车辆应当按指定地点停放，不得影响游人通行和危害人身安全。
同案履行及禁止核对
-/
def check_e1337683b5ad_25 : Rule :=
  ⟨"准许进入的车辆应当", "按指定地点停放", "不得", "影响游人通行和危害人身安全", .mustNot⟩
theorem rule_e1337683b5ad_25 (e : Evidence) :
    review check_e1337683b5ad_25 e = .met ↔ complete check_e1337683b5ad_25 e :=
  met_iff check_e1337683b5ad_25 e
example : tests check_e1337683b5ad_25 =
    [.prohibited, .met, .bothFail, .missingFirst, .pending, .pending, .missingFirst, .pending,
     .outside, .pending, .unrelated, .pending] := by rfl

/- 《绥化市城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff808081736ba74201736ffd072a03ff
原文节选
第三十四条（节选）　因道路维修与养护、园林植物修剪，供水、排水、热力、燃气及其他各类线路维护等施工作业产生废弃物的，施工单位应当在工程完工后及时清理，不得乱堆乱放。
同案履行及禁止核对
-/
def check_210b5451dcb0_34 : Rule :=
  ⟨"因道路维修与养护、园林植物修剪，供水、排水、热力、燃气及其他各类线路维护等施工作业产生废弃物的，施工单位应当", "在工程完工后及时清理", "不得", "乱堆乱放", .mustNot⟩
theorem rule_210b5451dcb0_34 (e : Evidence) :
    review check_210b5451dcb0_34 e = .met ↔ complete check_210b5451dcb0_34 e :=
  met_iff check_210b5451dcb0_34 e
example : tests check_210b5451dcb0_34 =
    [.prohibited, .met, .bothFail, .missingFirst, .pending, .pending, .missingFirst, .pending,
     .outside, .pending, .unrelated, .pending] := by rfl

/- 《绥化市机动车停车管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818bd2739d018bf0b058ac73a3
原文节选
第十五条（节选）　建设单位依法通过规划验收且尚未出售的机动车停车位、车库，应当出租给业主停放车辆，不得以只售不租为由拒绝出租。
同案履行及禁止核对
-/
def check_ccd3b0747a7a_15 : Rule :=
  ⟨"建设单位依法通过规划验收且尚未出售的机动车停车位、车库，应当", "出租给业主停放车辆", "不得", "以只售不租为由拒绝出租", .mustNot⟩
theorem rule_ccd3b0747a7a_15 (e : Evidence) :
    review check_ccd3b0747a7a_15 e = .met ↔ complete check_ccd3b0747a7a_15 e :=
  met_iff check_ccd3b0747a7a_15 e
example : tests check_ccd3b0747a7a_15 =
    [.prohibited, .met, .bothFail, .missingFirst, .pending, .pending, .missingFirst, .pending,
     .outside, .pending, .unrelated, .pending] := by rfl

end LocalLaw.Supplement

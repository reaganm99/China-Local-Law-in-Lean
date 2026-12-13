import LocalLaw.ConditionalRoutes

/- 仅判断完整条件成立时是否进入相应后件。前件内的否定、并列、择一、期限和交叉引用须整体核实。
适用主体、例外及后件的程序前提均另核。后件全文作为本分支的定位依据，仍须逐项核对其中的要求。
未触发不能反推出相反的实体结论。本模型不判断其他依据的效力。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ConditionalRoutes

/- 《重庆市中医药条例》
https://flk.npc.gov.cn/detail?id=ff8081817dc68c03017de0f8c1612a29
原文节选
第五十八条（节选）　违反本条例第二十五条规定，提供中医养生保健服务的单位或者个人开展诊疗活动的，由中医药主管部门依法查处；
分句明示条件·完整前件与指定办理分支
-/
def check_d630eb2dfddc_58 : Rule :=
  ⟨"违反本条例第二十五条规定，提供中医养生保健服务的单位或者个人开展诊疗活动的", "由中医药主管部门依法查处", .assignment⟩
theorem rule_d630eb2dfddc_58 (e : Evidence) :
    applyRule check_d630eb2dfddc_58 e = result check_d630eb2dfddc_58.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_d630eb2dfddc_58.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_d630eb2dfddc_58.response = .yes :=
  triggered_iff check_d630eb2dfddc_58 e
example : tests check_d630eb2dfddc_58 =
    [.assigned, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《重庆市产品质量条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127fcdd813dd8
原文节选
第十七条（节选）　因检验、展示、保管、运输等导致产品存在使用性能瑕疵，且该瑕疵不违反法律强制性规定的，生产者、销售者、服务业经营者提供产品或者服务时应当明示。
分句明示条件·完整前件与应办分支
-/
def check_0dd2d8b7571c_17 : Rule :=
  ⟨"因检验、展示、保管、运输等导致产品存在使用性能瑕疵，且该瑕疵不违反法律强制性规定的", "生产者、销售者、服务业经营者提供产品或者服务时应当明示", .duty⟩
theorem rule_0dd2d8b7571c_17 (e : Evidence) :
    applyRule check_0dd2d8b7571c_17 e = result check_0dd2d8b7571c_17.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_0dd2d8b7571c_17.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_0dd2d8b7571c_17.response = .yes :=
  triggered_iff check_0dd2d8b7571c_17 e
example : tests check_0dd2d8b7571c_17 =
    [.required, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《重庆市人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=ff8081817fd986250180504d17aa36c5
原文节选
第四十二条（节选）　市人民政府向市人民代表大会会议提出其他重要专项工作报告的，由各代表团审议，并由市人民代表大会有关专门委员会同时进行审议。
分句明示条件·完整前件与指定办理分支
-/
def check_d51fe30272d4_42 : Rule :=
  ⟨"市人民政府向市人民代表大会会议提出其他重要专项工作报告的", "由各代表团审议，并由市人民代表大会有关专门委员会同时进行审议", .assignment⟩
theorem rule_d51fe30272d4_42 (e : Evidence) :
    applyRule check_d51fe30272d4_42 e = result check_d51fe30272d4_42.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_d51fe30272d4_42.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_d51fe30272d4_42.response = .yes :=
  triggered_iff check_d51fe30272d4_42 e
example : tests check_d51fe30272d4_42 =
    [.assigned, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《重庆市养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a05ad51e5e5d57
原文节选
第四十四条（节选）　养犬人因违反本条例规定，被公安机关没收犬只的，三年内不予办理养犬登记。
分句明示条件·完整前件与排除分支
-/
def check_94ba3c592b64_44 : Rule :=
  ⟨"养犬人因违反本条例规定，被公安机关没收犬只的", "三年内不予办理养犬登记", .exclusion⟩
theorem rule_94ba3c592b64_44 (e : Evidence) :
    applyRule check_94ba3c592b64_44 e = result check_94ba3c592b64_44.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_94ba3c592b64_44.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_94ba3c592b64_44.response = .yes :=
  triggered_iff check_94ba3c592b64_44 e
example : tests check_94ba3c592b64_44 =
    [.excluded, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《重庆市养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a05ad51e5e5d57
原文节选
第四十五条（节选）　养犬人违反本条例规定，受到行政处罚的，有关部门应当按照规定将其纳入社会信用系统，依法实施信用监管。
分句明示条件·完整前件与应办分支
-/
def check_94ba3c592b64_45 : Rule :=
  ⟨"养犬人违反本条例规定，受到行政处罚的", "有关部门应当按照规定将其纳入社会信用系统，依法实施信用监管", .duty⟩
theorem rule_94ba3c592b64_45 (e : Evidence) :
    applyRule check_94ba3c592b64_45 e = result check_94ba3c592b64_45.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_94ba3c592b64_45.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_94ba3c592b64_45.response = .yes :=
  triggered_iff check_94ba3c592b64_45 e
example : tests check_94ba3c592b64_45 =
    [.required, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《重庆市司法鉴定条例》
https://flk.npc.gov.cn/detail?id=ff8081818b288414018b4ab61f7e43e2
原文节选
第八条（节选）　申请从事的司法鉴定业务，有特殊资质要求的，应当符合法律、行政法规的规定。
分句明示条件·完整前件与应办分支
-/
def check_7ec003e486ca_8 : Rule :=
  ⟨"申请从事的司法鉴定业务，有特殊资质要求的", "应当符合法律、行政法规的规定", .duty⟩
theorem rule_7ec003e486ca_8 (e : Evidence) :
    applyRule check_7ec003e486ca_8 e = result check_7ec003e486ca_8.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_7ec003e486ca_8.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_7ec003e486ca_8.response = .yes :=
  triggered_iff check_7ec003e486ca_8 e
example : tests check_7ec003e486ca_8 =
    [.required, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《重庆市司法鉴定条例》
https://flk.npc.gov.cn/detail?id=ff8081818b288414018b4ab61f7e43e2
原文节选
第四十八条（节选）　法人或者非法人组织、个人未经依法登记从事司法鉴定业务的，由司法行政部门责令其停止违法活动，并处以违法所得一至三倍的罚款，罚款总额最高不得超过三万元。
分句明示条件·完整前件与禁止分支
-/
def check_7ec003e486ca_48 : Rule :=
  ⟨"法人或者非法人组织、个人未经依法登记从事司法鉴定业务的", "由司法行政部门责令其停止违法活动，并处以违法所得一至三倍的罚款，罚款总额最高不得超过三万元", .ban⟩
theorem rule_7ec003e486ca_48 (e : Evidence) :
    applyRule check_7ec003e486ca_48 e = result check_7ec003e486ca_48.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_7ec003e486ca_48.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_7ec003e486ca_48.response = .yes :=
  triggered_iff check_7ec003e486ca_48 e
example : tests check_7ec003e486ca_48 =
    [.prohibited, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《重庆市各级人民代表大会常务委员会规范性文件备案审查条例》
https://flk.npc.gov.cn/detail?id=ff8081818e750bc6018ee5ccf3403752
原文节选
第三十四条（节选）　经审查，备案审查工作机构、相关专工委认为规范性文件有本条例第二十四条所列情形之一的，可以采取召开座谈会、情况通报会等方式与制定机关交换意见，或者采取书面形式向制定机关询问有关情况。
分句明示条件·完整前件与可选分支
-/
def check_db50c4654fe3_34 : Rule :=
  ⟨"经审查，备案审查工作机构、相关专工委认为规范性文件有本条例第二十四条所列情形之一的", "可以采取召开座谈会、情况通报会等方式与制定机关交换意见，或者采取书面形式向制定机关询问有关情况", .option⟩
theorem rule_db50c4654fe3_34 (e : Evidence) :
    applyRule check_db50c4654fe3_34 e = result check_db50c4654fe3_34.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_db50c4654fe3_34.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_db50c4654fe3_34.response = .yes :=
  triggered_iff check_db50c4654fe3_34 e
example : tests check_db50c4654fe3_34 =
    [.possible, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《重庆市基层法律服务条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016eba387fd56334
原文节选
第四十五条（节选）　基层法律服务工作者受到六个月以上停止执业处罚，处罚期满未逾三年的，不得担任基层法律服务所合伙人。
分句明示条件·完整前件与禁止分支
-/
def check_6ddbca4bca15_45 : Rule :=
  ⟨"基层法律服务工作者受到六个月以上停止执业处罚，处罚期满未逾三年的", "不得担任基层法律服务所合伙人", .ban⟩
theorem rule_6ddbca4bca15_45 (e : Evidence) :
    applyRule check_6ddbca4bca15_45 e = result check_6ddbca4bca15_45.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_6ddbca4bca15_45.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_6ddbca4bca15_45.response = .yes :=
  triggered_iff check_6ddbca4bca15_45 e
example : tests check_6ddbca4bca15_45 =
    [.prohibited, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《重庆市失业保险条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161286bb1392a26
原文节选
第三十条（节选）　失业人员领取失业保险金期间或领取期限届满后，符合享受城市居民最低生活保障条件的，可按规定在户口所在地申请享受城市居民最低生活保障。
分句明示条件·完整前件与可选分支
-/
def check_e06597f54209_30 : Rule :=
  ⟨"失业人员领取失业保险金期间或领取期限届满后，符合享受城市居民最低生活保障条件的", "可按规定在户口所在地申请享受城市居民最低生活保障", .option⟩
theorem rule_e06597f54209_30 (e : Evidence) :
    applyRule check_e06597f54209_30 e = result check_e06597f54209_30.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_e06597f54209_30.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_e06597f54209_30.response = .yes :=
  triggered_iff check_e06597f54209_30 e
example : tests check_e06597f54209_30 =
    [.possible, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《重庆市妇女权益保障条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128652db72412
原文节选
第四十九条（节选）　夫妻双方约定或按有关规定离婚后房屋由男方所有或继续使用，女方无房居住要求暂住的，应予支持。
分句明示条件·完整前件与应办分支
-/
def check_9d665c54bbbc_49 : Rule :=
  ⟨"夫妻双方约定或按有关规定离婚后房屋由男方所有或继续使用，女方无房居住要求暂住的", "应予支持", .duty⟩
theorem rule_9d665c54bbbc_49 (e : Evidence) :
    applyRule check_9d665c54bbbc_49 e = result check_9d665c54bbbc_49.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_9d665c54bbbc_49.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_9d665c54bbbc_49.response = .yes :=
  triggered_iff check_9d665c54bbbc_49 e
example : tests check_9d665c54bbbc_49 =
    [.required, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《重庆市安全生产条例》
https://flk.npc.gov.cn/detail?id=ff8081818e750aac018ee4bd34a45efe
原文节选
第二条（节选）　有关法律、法规对消防安全和道路交通安全、铁路交通安全、水上交通安全、民用航空安全以及核与辐射安全、特种设备安全另有规定的，适用其规定。
分句明示条件·完整前件与适用依据分支
-/
def check_a76a38920ba6_2 : Rule :=
  ⟨"有关法律、法规对消防安全和道路交通安全、铁路交通安全、水上交通安全、民用航空安全以及核与辐射安全、特种设备安全另有规定的", "适用其规定", .referral⟩
theorem rule_a76a38920ba6_2 (e : Evidence) :
    applyRule check_a76a38920ba6_2 e = result check_a76a38920ba6_2.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_a76a38920ba6_2.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_a76a38920ba6_2.response = .yes :=
  triggered_iff check_a76a38920ba6_2 e
example : tests check_a76a38920ba6_2 =
    [.referred, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《重庆市实施《中华人民共和国农业技术推广法》办法》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebbdae5fb2bab
原文节选
第三十八条（节选）　当事人对行政处罚不服的，可依法申请复议或直接向人民法院起诉。
分句明示条件·完整前件与可选分支
-/
def check_103868b70616_38 : Rule :=
  ⟨"当事人对行政处罚不服的", "可依法申请复议或直接向人民法院起诉", .option⟩
theorem rule_103868b70616_38 (e : Evidence) :
    applyRule check_103868b70616_38 e = result check_103868b70616_38.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_103868b70616_38.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_103868b70616_38.response = .yes :=
  triggered_iff check_103868b70616_38 e
example : tests check_103868b70616_38 =
    [.possible, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《重庆市实施《中华人民共和国农村土地承包法》办法》
https://flk.npc.gov.cn/detail?id=ff8081817c92e0b4017ca23d366a07e5
原文节选
第六条（节选）　村农民集体所有的土地，由村集体经济组织发包，未设立村集体经济组织的，由村民委员会发包；
分句明示条件·完整前件与指定办理分支
-/
def check_209bd84f4ce5_6 : Rule :=
  ⟨"村农民集体所有的土地，由村集体经济组织发包，未设立村集体经济组织的", "由村民委员会发包", .assignment⟩
theorem rule_209bd84f4ce5_6 (e : Evidence) :
    applyRule check_209bd84f4ce5_6 e = result check_209bd84f4ce5_6.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_209bd84f4ce5_6.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_209bd84f4ce5_6.response = .yes :=
  triggered_iff check_209bd84f4ce5_6 e
example : tests check_209bd84f4ce5_6 =
    [.assigned, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《重庆市实施《中华人民共和国各级人民代表大会常务委员会监督法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f396019d752818ee5b63
原文节选
第五十五条（节选）　人大常委会对属于其职权范围内的事项，需要作出决议、决定，但有关重大事实不清的，可以组织关于特定问题的调查委员会进行调查。
分句明示条件·完整前件与可选分支
-/
def check_5da8a2c44507_55 : Rule :=
  ⟨"人大常委会对属于其职权范围内的事项，需要作出决议、决定，但有关重大事实不清的", "可以组织关于特定问题的调查委员会进行调查", .option⟩
theorem rule_5da8a2c44507_55 (e : Evidence) :
    applyRule check_5da8a2c44507_55 e = result check_5da8a2c44507_55.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_5da8a2c44507_55.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_5da8a2c44507_55.response = .yes :=
  triggered_iff check_5da8a2c44507_55 e
example : tests check_5da8a2c44507_55 =
    [.possible, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《重庆市实施《中华人民共和国国家赔偿法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161285868bc17bd
原文节选
第十七条（节选）　行政行为被行政机关复议决定或者人民法院生效判决维持的，赔偿请求人向赔偿义务机关提出行政赔偿申请，赔偿义务机关受理后作出不予赔偿的决定。
分句明示条件·完整前件与排除分支
-/
def check_c9128369c006_17 : Rule :=
  ⟨"行政行为被行政机关复议决定或者人民法院生效判决维持的", "赔偿请求人向赔偿义务机关提出行政赔偿申请，赔偿义务机关受理后作出不予赔偿的决定", .exclusion⟩
theorem rule_c9128369c006_17 (e : Evidence) :
    applyRule check_c9128369c006_17 e = result check_c9128369c006_17.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_c9128369c006_17.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_c9128369c006_17.response = .yes :=
  triggered_iff check_c9128369c006_17 e
example : tests check_c9128369c006_17 =
    [.excluded, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《重庆市实施《中华人民共和国国家赔偿法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161285868bc17bd
原文节选
第三十三条（节选）　人民法院审理行政赔偿案件，行政行为未被撤销或者未被确认违法的，审查赔偿请求时应当对行政行为的合法性一并进行审查。
分句明示条件·完整前件与应办分支
-/
def check_c9128369c006_33 : Rule :=
  ⟨"人民法院审理行政赔偿案件，行政行为未被撤销或者未被确认违法的", "审查赔偿请求时应当对行政行为的合法性一并进行审查", .duty⟩
theorem rule_c9128369c006_33 (e : Evidence) :
    applyRule check_c9128369c006_33 e = result check_c9128369c006_33.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_c9128369c006_33.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_c9128369c006_33.response = .yes :=
  triggered_iff check_c9128369c006_33 e
example : tests check_c9128369c006_33 =
    [.required, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《重庆市实施《中华人民共和国国家赔偿法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161285868bc17bd
原文节选
第六十四条（节选）　办理国家赔偿案件的程序，国家赔偿法及本办法未作规定的，参照适用《中华人民共和国民事诉讼法》和《中华人民共和国行政诉讼法》的有关规定。
分句明示条件·完整前件与适用依据分支
-/
def check_c9128369c006_64 : Rule :=
  ⟨"办理国家赔偿案件的程序，国家赔偿法及本办法未作规定的", "参照适用《中华人民共和国民事诉讼法》和《中华人民共和国行政诉讼法》的有关规定", .referral⟩
theorem rule_c9128369c006_64 (e : Evidence) :
    applyRule check_c9128369c006_64 e = result check_c9128369c006_64.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_c9128369c006_64.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_c9128369c006_64.response = .yes :=
  triggered_iff check_c9128369c006_64 e
example : tests check_c9128369c006_64 =
    [.referred, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《重庆市实施《中华人民共和国母婴保健法》办法》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebb5e002208d5
原文节选
第二十一条（节选）　家庭接生的，由接生员签署出生医学记录，户籍所在地的医疗保健机构出具《出生医学证明》。
分句明示条件·完整前件与指定办理分支
-/
def check_e957d3c4857e_21 : Rule :=
  ⟨"家庭接生的", "由接生员签署出生医学记录，户籍所在地的医疗保健机构出具《出生医学证明》", .assignment⟩
theorem rule_e957d3c4857e_21 (e : Evidence) :
    applyRule check_e957d3c4857e_21 e = result check_e957d3c4857e_21.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_e957d3c4857e_21.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_e957d3c4857e_21.response = .yes :=
  triggered_iff check_e957d3c4857e_21 e
example : tests check_e957d3c4857e_21 =
    [.assigned, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《重庆市实施《长江三峡工程建设移民条例》办法》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612862b44821be
原文节选
第六十九条（节选）　对需要治理的移民迁建区的滑坡、变形体、坍岸、高边坡，不予治理或虽经治理但没有达到规定要求而进行建设和搬迁的，由区县（自治县）人民政府责令停止建设、搬迁并限期治理，可按工程造价的百分之一至百分之五给予罚款；
分句明示条件·完整前件与指定办理分支
-/
def check_540e00300e52_69 : Rule :=
  ⟨"对需要治理的移民迁建区的滑坡、变形体、坍岸、高边坡，不予治理或虽经治理但没有达到规定要求而进行建设和搬迁的", "由区县（自治县）人民政府责令停止建设、搬迁并限期治理，可按工程造价的百分之一至百分之五给予罚款", .assignment⟩
theorem rule_540e00300e52_69 (e : Evidence) :
    applyRule check_540e00300e52_69 e = result check_540e00300e52_69.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_540e00300e52_69.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_540e00300e52_69.response = .yes :=
  triggered_iff check_540e00300e52_69 e
example : tests check_540e00300e52_69 =
    [.assigned, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《重庆市家庭教育促进条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f9235339d2
原文节选
第四十三条（节选）　负有家庭教育指导、管理职责的部门、机构和组织有以下情形的，由其所在单位或者上级机关责令改正；
分句明示条件·完整前件与指定办理分支
-/
def check_c88e19429304_43 : Rule :=
  ⟨"负有家庭教育指导、管理职责的部门、机构和组织有以下情形的", "由其所在单位或者上级机关责令改正", .assignment⟩
theorem rule_c88e19429304_43 (e : Evidence) :
    applyRule check_c88e19429304_43 e = result check_c88e19429304_43.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_c88e19429304_43.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_c88e19429304_43.response = .yes :=
  triggered_iff check_c88e19429304_43 e
example : tests check_c88e19429304_43 =
    [.assigned, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《重庆市市容环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a05ad46bcc4f48
原文节选
第七十三条（节选）　当事人对市容环境卫生主管部门作出的具体行政行为不服的，可依法申请行政复议或者提起行政诉讼。
分句明示条件·完整前件与可选分支
-/
def check_2d3be3925d68_73 : Rule :=
  ⟨"当事人对市容环境卫生主管部门作出的具体行政行为不服的", "可依法申请行政复议或者提起行政诉讼", .option⟩
theorem rule_2d3be3925d68_73 (e : Evidence) :
    applyRule check_2d3be3925d68_73 e = result check_2d3be3925d68_73.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_2d3be3925d68_73.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_2d3be3925d68_73.response = .yes :=
  triggered_iff check_2d3be3925d68_73 e
example : tests check_2d3be3925d68_73 =
    [.possible, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《重庆市技术市场条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161285f11611e42
原文节选
第三十四条（节选）　当事人对行政处罚不服的，可依法申请复议或者提起诉讼。
分句明示条件·完整前件与可选分支
-/
def check_a3e27370ee86_34 : Rule :=
  ⟨"当事人对行政处罚不服的", "可依法申请复议或者提起诉讼", .option⟩
theorem rule_a3e27370ee86_34 (e : Evidence) :
    applyRule check_a3e27370ee86_34 e = result check_a3e27370ee86_34.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_a3e27370ee86_34.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_a3e27370ee86_34.response = .yes :=
  triggered_iff check_a3e27370ee86_34 e
example : tests check_a3e27370ee86_34 =
    [.possible, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《重庆市未成年人保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128761d993405
原文节选
第五十五条（节选）　对违反本条例第三十四条规定，未落实身份证登记制度的，由公安机关依法查处；
分句明示条件·完整前件与指定办理分支
-/
def check_3319b6f498f7_55 : Rule :=
  ⟨"对违反本条例第三十四条规定，未落实身份证登记制度的", "由公安机关依法查处", .assignment⟩
theorem rule_3319b6f498f7_55 (e : Evidence) :
    applyRule check_3319b6f498f7_55 e = result check_3319b6f498f7_55.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_3319b6f498f7_55.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_3319b6f498f7_55.response = .yes :=
  triggered_iff check_3319b6f498f7_55 e
example : tests check_3319b6f498f7_55 =
    [.assigned, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《重庆市查禁赌博条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161285ed6821e09
原文节选
第十六条（节选）　当事人对公安机关依照本条例作出的具体行政行为不服的，可依法申请行政复议，或者直接向人民法院提起行政诉讼。
分句明示条件·完整前件与可选分支
-/
def check_e75967f0f818_16 : Rule :=
  ⟨"当事人对公安机关依照本条例作出的具体行政行为不服的", "可依法申请行政复议，或者直接向人民法院提起行政诉讼", .option⟩
theorem rule_e75967f0f818_16 (e : Evidence) :
    applyRule check_e75967f0f818_16 e = result check_e75967f0f818_16.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_e75967f0f818_16.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_e75967f0f818_16.response = .yes :=
  triggered_iff check_e75967f0f818_16 e
example : tests check_e75967f0f818_16 =
    [.possible, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《重庆市殡葬管理条例》
https://flk.npc.gov.cn/detail?id=ff808181842c283a01842d65dcda05a4
原文节选
第二十四条（节选）　办理丧事活动违反本条例第十三条规定的，由民政部门、街道办事处予以制止；
分句明示条件·完整前件与指定办理分支
-/
def check_30103694f75a_24 : Rule :=
  ⟨"办理丧事活动违反本条例第十三条规定的", "由民政部门、街道办事处予以制止", .assignment⟩
theorem rule_30103694f75a_24 (e : Evidence) :
    applyRule check_30103694f75a_24 e = result check_30103694f75a_24.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_30103694f75a_24.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_30103694f75a_24.response = .yes :=
  triggered_iff check_30103694f75a_24 e
example : tests check_30103694f75a_24 =
    [.assigned, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《重庆市民用航空条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb65c68cfd0167a6d5f1ea1f26
原文节选
第五十六条（节选）　违反本条例第二十二条第七项、第八项、第十三项规定的，机场管理机构发现后应当予以制止，并及时通知或者移送公安机关处理。
分句明示条件·完整前件与应办分支
-/
def check_aeaff8dfa986_56 : Rule :=
  ⟨"违反本条例第二十二条第七项、第八项、第十三项规定的", "机场管理机构发现后应当予以制止，并及时通知或者移送公安机关处理", .duty⟩
theorem rule_aeaff8dfa986_56 (e : Evidence) :
    applyRule check_aeaff8dfa986_56 e = result check_aeaff8dfa986_56.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_aeaff8dfa986_56.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_aeaff8dfa986_56.response = .yes :=
  triggered_iff check_aeaff8dfa986_56 e
example : tests check_aeaff8dfa986_56 =
    [.required, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《重庆市民用航空条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb65c68cfd0167a6d5f1ea1f26
原文节选
第五十七条（节选）　当事人对机场管理机构的具体行政行为不服的，按照管理权限分别向市、区县（自治县）人民政府申请行政复议，或者依照《中华人民共和国行政诉讼法》的规定提起行政诉讼。
分句明示条件·完整前件与适用依据分支
-/
def check_aeaff8dfa986_57 : Rule :=
  ⟨"当事人对机场管理机构的具体行政行为不服的", "按照管理权限分别向市、区县（自治县）人民政府申请行政复议，或者依照《中华人民共和国行政诉讼法》的规定提起行政诉讼", .referral⟩
theorem rule_aeaff8dfa986_57 (e : Evidence) :
    applyRule check_aeaff8dfa986_57 e = result check_aeaff8dfa986_57.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_aeaff8dfa986_57.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_aeaff8dfa986_57.response = .yes :=
  triggered_iff check_aeaff8dfa986_57 e
example : tests check_aeaff8dfa986_57 =
    [.referred, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《重庆市气象灾害防御条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161288bf199428d
原文节选
第二条（节选）　本市其他地方性法规对水旱灾害、地质灾害、森林火灾等因气象因素引发的衍生、次生灾害的防御工作另有规定的，依照其规定。
分句明示条件·完整前件与适用依据分支
-/
def check_655ed2704514_2 : Rule :=
  ⟨"本市其他地方性法规对水旱灾害、地质灾害、森林火灾等因气象因素引发的衍生、次生灾害的防御工作另有规定的", "依照其规定", .referral⟩
theorem rule_655ed2704514_2 (e : Evidence) :
    applyRule check_655ed2704514_2 e = result check_655ed2704514_2.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_655ed2704514_2.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_655ed2704514_2.response = .yes :=
  triggered_iff check_655ed2704514_2 e
example : tests check_655ed2704514_2 =
    [.referred, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《重庆市水域治安管理条例》
https://flk.npc.gov.cn/detail?id=ff80818188d322d50188dcd012b83157
原文节选
第二条（节选）　法律、行政法规另有规定的，适用其规定。
分句明示条件·完整前件与适用依据分支
-/
def check_52985f94780a_2 : Rule :=
  ⟨"法律、行政法规另有规定的", "适用其规定", .referral⟩
theorem rule_52985f94780a_2 (e : Evidence) :
    applyRule check_52985f94780a_2 e = result check_52985f94780a_2.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_52985f94780a_2.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_52985f94780a_2.response = .yes :=
  triggered_iff check_52985f94780a_2 e
example : tests check_52985f94780a_2 =
    [.referred, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《重庆市港口条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161286ce44a2b46
原文节选
第三十二条（节选）　本条例规定的行政处罚，实施交通综合执法的，由交通综合执法机构负责实施。
分句明示条件·完整前件与指定办理分支
-/
def check_cc0e1a55e400_32 : Rule :=
  ⟨"本条例规定的行政处罚，实施交通综合执法的", "由交通综合执法机构负责实施", .assignment⟩
theorem rule_cc0e1a55e400_32 (e : Evidence) :
    applyRule check_cc0e1a55e400_32 e = result check_cc0e1a55e400_32.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_cc0e1a55e400_32.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_cc0e1a55e400_32.response = .yes :=
  triggered_iff check_cc0e1a55e400_32 e
example : tests check_cc0e1a55e400_32 =
    [.assigned, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《重庆市烟草专卖管理条例》
https://flk.npc.gov.cn/detail?id=ff808181842c261c01842d53a870061d
原文节选
第三十五条（节选）　储存卷烟、雪茄烟五十条以上或烟叶一百公斤以上以及储存其它烟草专卖品无合法有效证明的，由烟草专卖行政主管部门予以没收或处货值百分之五十以上一倍以下的罚款。
分句明示条件·完整前件与指定办理分支
-/
def check_a833291cc530_35 : Rule :=
  ⟨"储存卷烟、雪茄烟五十条以上或烟叶一百公斤以上以及储存其它烟草专卖品无合法有效证明的", "由烟草专卖行政主管部门予以没收或处货值百分之五十以上一倍以下的罚款", .assignment⟩
theorem rule_a833291cc530_35 (e : Evidence) :
    applyRule check_a833291cc530_35 e = result check_a833291cc530_35.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_a833291cc530_35.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_a833291cc530_35.response = .yes :=
  triggered_iff check_a833291cc530_35 e
example : tests check_a833291cc530_35 =
    [.assigned, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《重庆市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819014e99a019048a445871312
原文节选
第一百零九条（节选）　建设单位、物业服务企业、业主委员会违反本条例有关规定，非法使用、出售、提供、传播业主信息，不及时移交相关资料、印章和财物，或者不按照约定退出物业管理区域，违反治安管理规定的，由公安机关依法查处。
分句明示条件·完整前件与指定办理分支
-/
def check_53b44a05d5c7_109 : Rule :=
  ⟨"建设单位、物业服务企业、业主委员会违反本条例有关规定，非法使用、出售、提供、传播业主信息，不及时移交相关资料、印章和财物，或者不按照约定退出物业管理区域，违反治安管理规定的", "由公安机关依法查处", .assignment⟩
theorem rule_53b44a05d5c7_109 (e : Evidence) :
    applyRule check_53b44a05d5c7_109 e = result check_53b44a05d5c7_109.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_53b44a05d5c7_109.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_53b44a05d5c7_109.response = .yes :=
  triggered_iff check_53b44a05d5c7_109 e
example : tests check_53b44a05d5c7_109 =
    [.assigned, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《重庆市矿产资源管理条例》
https://flk.npc.gov.cn/detail?id=ff80808172b5f6e30172c116454706c3
原文节选
第四十条（节选）　探矿权人在矿产资源勘查活动结束后未申请采矿权的，应当采取相应的治理恢复措施，对其勘查矿产资源遗留的钻孔、探井、探槽、巷道进行回填、封闭，对形成的危岩、危坡等进行治理，消除安全隐患。
分句明示条件·完整前件与应办分支
-/
def check_6a8481b08d26_40 : Rule :=
  ⟨"探矿权人在矿产资源勘查活动结束后未申请采矿权的", "应当采取相应的治理恢复措施，对其勘查矿产资源遗留的钻孔、探井、探槽、巷道进行回填、封闭，对形成的危岩、危坡等进行治理，消除安全隐患", .duty⟩
theorem rule_6a8481b08d26_40 (e : Evidence) :
    applyRule check_6a8481b08d26_40 e = result check_6a8481b08d26_40.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_6a8481b08d26_40.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_6a8481b08d26_40.response = .yes :=
  triggered_iff check_6a8481b08d26_40 e
example : tests check_6a8481b08d26_40 =
    [.required, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《重庆市禁止非法增加企业负担条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612871505d2f65
原文节选
第三十六条（节选）　对非法增加个体工商户、事业单位、其他社会组织负担的，比照本条例处理。
分句明示条件·完整前件与适用依据分支
-/
def check_e2af3ded93f5_36 : Rule :=
  ⟨"对非法增加个体工商户、事业单位、其他社会组织负担的", "比照本条例处理", .referral⟩
theorem rule_e2af3ded93f5_36 (e : Evidence) :
    applyRule check_e2af3ded93f5_36 e = result check_e2af3ded93f5_36.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_e2af3ded93f5_36.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_e2af3ded93f5_36.response = .yes :=
  triggered_iff check_e2af3ded93f5_36 e
example : tests check_e2af3ded93f5_36 =
    [.referred, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《重庆市禁毒条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612865fef424d3
原文节选
第五十二条（节选）　从事香桂油生产、经营的企业或者个人未向当地公安机关备案，相关企业未建立相应的生产、储存、运输、销售等制度的，由公安机关责令限期改正。
分句明示条件·完整前件与指定办理分支
-/
def check_ed1e06f43f4a_52 : Rule :=
  ⟨"从事香桂油生产、经营的企业或者个人未向当地公安机关备案，相关企业未建立相应的生产、储存、运输、销售等制度的", "由公安机关责令限期改正", .assignment⟩
theorem rule_ed1e06f43f4a_52 (e : Evidence) :
    applyRule check_ed1e06f43f4a_52 e = result check_ed1e06f43f4a_52.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_ed1e06f43f4a_52.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_ed1e06f43f4a_52.response = .yes :=
  triggered_iff check_ed1e06f43f4a_52 e
example : tests check_ed1e06f43f4a_52 =
    [.assigned, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《重庆市职工权益保障条例》
https://flk.npc.gov.cn/detail?id=ff808181842c261c01842d4e953205e5
原文节选
第二十六条（节选）　逾期未处理的，不再追究该违章责任。
分句明示条件·完整前件与排除分支
-/
def check_a8a6f7291199_26 : Rule :=
  ⟨"逾期未处理的", "不再追究该违章责任", .exclusion⟩
theorem rule_a8a6f7291199_26 (e : Evidence) :
    applyRule check_a8a6f7291199_26 e = result check_a8a6f7291199_26.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_a8a6f7291199_26.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_a8a6f7291199_26.response = .yes :=
  triggered_iff check_a8a6f7291199_26 e
example : tests check_a8a6f7291199_26 =
    [.excluded, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《重庆市职工权益保障条例》
https://flk.npc.gov.cn/detail?id=ff808181842c261c01842d4e953205e5
原文节选
第四十七条（节选）　用人单位对履行集体协商职责，参与民主决策、民主管理、民主监督，或者依法保障自身权益的职工打击报复的，由人力资源和社会保障行政部门责令改正，并由用人单位补发减少的劳动报酬；
分句明示条件·完整前件与指定办理分支
-/
def check_a8a6f7291199_47 : Rule :=
  ⟨"用人单位对履行集体协商职责，参与民主决策、民主管理、民主监督，或者依法保障自身权益的职工打击报复的", "由人力资源和社会保障行政部门责令改正，并由用人单位补发减少的劳动报酬", .assignment⟩
theorem rule_a8a6f7291199_47 (e : Evidence) :
    applyRule check_a8a6f7291199_47 e = result check_a8a6f7291199_47.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_a8a6f7291199_47.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_a8a6f7291199_47.response = .yes :=
  triggered_iff check_a8a6f7291199_47 e
example : tests check_a8a6f7291199_47 =
    [.assigned, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《重庆市蚕种管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128696d962809
原文节选
第四十四条（节选）　当事人对行政处罚决定不服的，可依法申请行政复议或者提起行政诉讼。
分句明示条件·完整前件与可选分支
-/
def check_bc4b0a915e8e_44 : Rule :=
  ⟨"当事人对行政处罚决定不服的", "可依法申请行政复议或者提起行政诉讼", .option⟩
theorem rule_bc4b0a915e8e_44 (e : Evidence) :
    applyRule check_bc4b0a915e8e_44 e = result check_bc4b0a915e8e_44.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_bc4b0a915e8e_44.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_bc4b0a915e8e_44.response = .yes :=
  triggered_iff check_bc4b0a915e8e_44 e
example : tests check_bc4b0a915e8e_44 =
    [.possible, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《重庆市见义勇为人员奖励和保护条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f880178e92a539f2f61
原文节选
第三十四条（节选）　因见义勇为造成第三人人身伤害或者财产损失的，由见义勇为基金依法给予适当经济补助。
分句明示条件·完整前件与指定办理分支
-/
def check_96d0ed89e8f3_34 : Rule :=
  ⟨"因见义勇为造成第三人人身伤害或者财产损失的", "由见义勇为基金依法给予适当经济补助", .assignment⟩
theorem rule_96d0ed89e8f3_34 (e : Evidence) :
    applyRule check_96d0ed89e8f3_34 e = result check_96d0ed89e8f3_34.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_96d0ed89e8f3_34.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_96d0ed89e8f3_34.response = .yes :=
  triggered_iff check_96d0ed89e8f3_34 e
example : tests check_96d0ed89e8f3_34 =
    [.assigned, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《重庆市规范性文件管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f396019d7523ab185b37
原文节选
第二条（节选）　法律、法规和国家有关规定对规范性文件管理另有规定的，适用其规定。
分句明示条件·完整前件与适用依据分支
-/
def check_4b078fa4f571_2 : Rule :=
  ⟨"法律、法规和国家有关规定对规范性文件管理另有规定的", "适用其规定", .referral⟩
theorem rule_4b078fa4f571_2 (e : Evidence) :
    applyRule check_4b078fa4f571_2 e = result check_4b078fa4f571_2.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_4b078fa4f571_2.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_4b078fa4f571_2.response = .yes :=
  triggered_iff check_4b078fa4f571_2 e
example : tests check_4b078fa4f571_2 =
    [.referred, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《重庆市计量监督管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebb6354020aab
原文节选
第四十五条（节选）　当事人对具体行政行为不服的，可依法申请行政复议或者向人民法院提起行政诉讼；
分句明示条件·完整前件与可选分支
-/
def check_450c84cac489_45 : Rule :=
  ⟨"当事人对具体行政行为不服的", "可依法申请行政复议或者向人民法院提起行政诉讼", .option⟩
theorem rule_450c84cac489_45 (e : Evidence) :
    applyRule check_450c84cac489_45 e = result check_450c84cac489_45.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_450c84cac489_45.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_450c84cac489_45.response = .yes :=
  triggered_iff check_450c84cac489_45 e
example : tests check_450c84cac489_45 =
    [.possible, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《重庆市道路交通安全条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128670ced25d0
原文节选
第六十二条（节选）　因案情需要，对交通事故当事人的生理状况、精神状况、伤残程度、人体损伤程度、尸体、未知名尸体人身识别、财产损失、车辆及其行驶速度、痕迹、物品以及现场的道路状况等进行检验、鉴定的，由公安机关交通管理部门委托具备资格的鉴定机构进行。
分句明示条件·完整前件与指定办理分支
-/
def check_01e10a361e8c_62 : Rule :=
  ⟨"因案情需要，对交通事故当事人的生理状况、精神状况、伤残程度、人体损伤程度、尸体、未知名尸体人身识别、财产损失、车辆及其行驶速度、痕迹、物品以及现场的道路状况等进行检验、鉴定的", "由公安机关交通管理部门委托具备资格的鉴定机构进行", .assignment⟩
theorem rule_01e10a361e8c_62 (e : Evidence) :
    applyRule check_01e10a361e8c_62 e = result check_01e10a361e8c_62.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_01e10a361e8c_62.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_01e10a361e8c_62.response = .yes :=
  triggered_iff check_01e10a361e8c_62 e
example : tests check_01e10a361e8c_62 =
    [.assigned, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《重庆市野生动物保护规定》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab8019fff2bd2e3309d
原文节选
第二十三条（节选）　野生动物及其制品的种类、名称等需要作出技术认（鉴）定的，由市、区县（自治县）野生动物保护主管部门组织专家或者委托技术机构提出认（鉴）定意见。
分句明示条件·完整前件与指定办理分支
-/
def check_697194218e5e_23 : Rule :=
  ⟨"野生动物及其制品的种类、名称等需要作出技术认（鉴）定的", "由市、区县（自治县）野生动物保护主管部门组织专家或者委托技术机构提出认（鉴）定意见", .assignment⟩
theorem rule_697194218e5e_23 (e : Evidence) :
    applyRule check_697194218e5e_23 e = result check_697194218e5e_23.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_697194218e5e_23.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_697194218e5e_23.response = .yes :=
  triggered_iff check_697194218e5e_23 e
example : tests check_697194218e5e_23 =
    [.assigned, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《重庆市预防未成年人犯罪条例》
https://flk.npc.gov.cn/detail?id=ff8081819fad3f6e019ff47326b03423
原文节选
第四十条（节选）　未成年人实施刑法规定的行为、因不满法定刑事责任年龄不予刑事处罚的，经专门教育指导委员会评估同意，教育行政部门会同公安机关可以决定对其进行专门矫治教育。
分句明示条件·完整前件与可选分支
-/
def check_da9d7d22325c_40 : Rule :=
  ⟨"未成年人实施刑法规定的行为、因不满法定刑事责任年龄不予刑事处罚的", "经专门教育指导委员会评估同意，教育行政部门会同公安机关可以决定对其进行专门矫治教育", .option⟩
theorem rule_da9d7d22325c_40 (e : Evidence) :
    applyRule check_da9d7d22325c_40 e = result check_da9d7d22325c_40.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_da9d7d22325c_40.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_da9d7d22325c_40.response = .yes :=
  triggered_iff check_da9d7d22325c_40 e
example : tests check_da9d7d22325c_40 =
    [.possible, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《重庆市预防未成年人犯罪条例》
https://flk.npc.gov.cn/detail?id=ff8081819fad3f6e019ff47326b03423
原文节选
第四十二条（节选）　对涉及刑事案件的未成年人进行教育，其法定代理人以外的成年亲属或者教师、辅导员、村（居）民委员会、社会工作服务机构等参与有利于感化、挽救未成年人的，公安机关、人民检察院、人民法院应当邀请其参加有关活动。
分句明示条件·完整前件与应办分支
-/
def check_da9d7d22325c_42 : Rule :=
  ⟨"对涉及刑事案件的未成年人进行教育，其法定代理人以外的成年亲属或者教师、辅导员、村（居）民委员会、社会工作服务机构等参与有利于感化、挽救未成年人的", "公安机关、人民检察院、人民法院应当邀请其参加有关活动", .duty⟩
theorem rule_da9d7d22325c_42 (e : Evidence) :
    applyRule check_da9d7d22325c_42 e = result check_da9d7d22325c_42.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_da9d7d22325c_42.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_da9d7d22325c_42.response = .yes :=
  triggered_iff check_da9d7d22325c_42 e
example : tests check_da9d7d22325c_42 =
    [.required, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

end LocalLaw.Supplement

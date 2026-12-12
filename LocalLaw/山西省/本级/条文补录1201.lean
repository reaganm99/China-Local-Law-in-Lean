import LocalLaw.Procedure

/- 定义依次保存核对方式、义务词前的原文、程序限定和行为。前文为空时主体须从上下文确定。
先按完整条文核对主体、适用条件、例外及义务是否已到履行时点。done 只记录行为本身。
时间要求按原文核实，不能把“及时”换算成固定天数。定期和每年按本次选定的一个周期核对。
书面、如实、会同、公开及指定依据分别取证。免费和无偿仅就是否收费核对，未知金额保留待核。
引文止于逗号时只核对该段，后续要求未在此展开。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Procedure

/- 《山西省乡镇人民代表大会工作条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601941a9e20c973ff
原文节选
第二十一条（节选）　提名人应当如实介绍所提名的候选人的情况。
如实提供
-/
def check_adb3eff7335a_21 : Rule := ⟨.truthful, "提名人", "如实", "介绍所提名的候选人的情况"⟩
theorem rule_adb3eff7335a_21 (e : Evidence) :
    review check_adb3eff7335a_21 e = .complete ↔ fulfilled check_adb3eff7335a_21 e :=
  complete_iff check_adb3eff7335a_21 e
example : tests check_adb3eff7335a_21 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《山西省乡镇人民代表大会工作条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601941a9e20c973ff
原文节选
第五十条（节选）　乡镇人民代表大会代表应当按时出席乡镇人民代表大会会议，
按时办理
-/
def check_adb3eff7335a_50 : Rule := ⟨.time, "乡镇人民代表大会代表", "按时", "出席乡镇人民代表大会会议"⟩
theorem rule_adb3eff7335a_50 (e : Evidence) :
    review check_adb3eff7335a_50 e = .complete ↔ fulfilled check_adb3eff7335a_50 e :=
  complete_iff check_adb3eff7335a_50 e
example : tests check_adb3eff7335a_50 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《山西省人工影响天气管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f093101941a979b7465f5
原文节选
第二十一条（节选）　人工影响天气作业地气象台站应当及时提供实施人工影响天气作业所需的气象探测、情报和预报等资料，
及时办理
-/
def check_996a88de39fe_21 : Rule := ⟨.time, "人工影响天气作业地气象台站", "及时", "提供实施人工影响天气作业所需的气象探测、情报和预报等资料"⟩
theorem rule_996a88de39fe_21 (e : Evidence) :
    review check_996a88de39fe_21 e = .complete ↔ fulfilled check_996a88de39fe_21 e :=
  complete_iff check_996a88de39fe_21 e
example : tests check_996a88de39fe_21 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《山西省人民代表大会常务委员会议事规则》
https://flk.npc.gov.cn/detail?id=ff8081818bd2739d018bdc99d9e3396d
原文节选
第十六条（节选）　分组会议审议过程中有重大意见分歧或者其他重要情况的，召集人应当及时向常务委员会秘书长报告。
及时办理
-/
def check_b7c33371cae0_16 : Rule := ⟨.time, "分组会议审议过程中有重大意见分歧或者其他重要情况的，召集人", "及时", "向常务委员会秘书长报告"⟩
theorem rule_b7c33371cae0_16 (e : Evidence) :
    review check_b7c33371cae0_16 e = .complete ↔ fulfilled check_b7c33371cae0_16 e :=
  complete_iff check_b7c33371cae0_16 e
example : tests check_b7c33371cae0_16 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《山西省人民代表大会常务委员会议事规则》
https://flk.npc.gov.cn/detail?id=ff8081818bd2739d018bdc99d9e3396d
原文节选
第五十三条（节选）　常务委员会通过的决议、决定、任免名单，应当及时通过省主要新闻媒体予以公布。
及时办理
-/
def check_b7c33371cae0_53 : Rule := ⟨.time, "常务委员会通过的决议、决定、任免名单，", "及时", "通过省主要新闻媒体予以公布"⟩
theorem rule_b7c33371cae0_53 (e : Evidence) :
    review check_b7c33371cae0_53 e = .complete ↔ fulfilled check_b7c33371cae0_53 e :=
  complete_iff check_b7c33371cae0_53 e
example : tests check_b7c33371cae0_53 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《山西省人民防空工程建设条例》
https://flk.npc.gov.cn/detail?id=ff8080816ea719d7016eb015382f408e
原文节选
第十条（节选）　使用人民防空工程的单位和个人，应当按照国家和省的有关规定对人民防空工程进行维护管理，
依指定依据办理
-/
def check_ca579b765dad_10 : Rule := ⟨.basis, "使用人民防空工程的单位和个人，", "按照国家和省的有关规定", "对人民防空工程进行维护管理"⟩
theorem rule_ca579b765dad_10 (e : Evidence) :
    review check_ca579b765dad_10 e = .complete ↔ fulfilled check_ca579b765dad_10 e :=
  complete_iff check_ca579b765dad_10 e
example : tests check_ca579b765dad_10 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《山西省企业工资集体协商条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612802a194443f
原文节选
第三十条（节选）　工资集体合同履行情况应当每年向职工（代表）大会报告，
逐年办理
-/
def check_fa111cf5f5b2_30 : Rule := ⟨.period, "工资集体合同履行情况", "每年", "向职工（代表）大会报告"⟩
theorem rule_fa111cf5f5b2_30 (e : Evidence) :
    review check_fa111cf5f5b2_30 e = .complete ↔ fulfilled check_fa111cf5f5b2_30 e :=
  complete_iff check_fa111cf5f5b2_30 e
example : tests check_fa111cf5f5b2_30 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《山西省企业投资项目承诺制规定》
https://flk.npc.gov.cn/detail?id=ff80808172b5fee80172b6f2f8bb011f
原文节选
第十五条（节选）　企业应当按时通过省投资项目在线审批监管平台如实报送项目开工、建设进度、竣工等有关信息。
按时办理
-/
def check_b55ef44ffe1b_15 : Rule := ⟨.time, "企业", "按时", "通过省投资项目在线审批监管平台如实报送项目开工、建设进度、竣工等有关信息"⟩
theorem rule_b55ef44ffe1b_15 (e : Evidence) :
    review check_b55ef44ffe1b_15 e = .complete ↔ fulfilled check_b55ef44ffe1b_15 e :=
  complete_iff check_b55ef44ffe1b_15 e
example : tests check_b55ef44ffe1b_15 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《山西省体育设施条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127fd016a3e02
原文节选
第十七条（节选）　体育设施管理单位应当定期保养、维修体育设施，
周期办理
-/
def check_abbdf6758f1d_17 : Rule := ⟨.period, "体育设施管理单位", "定期", "保养、维修体育设施"⟩
theorem rule_abbdf6758f1d_17 (e : Evidence) :
    review check_abbdf6758f1d_17 e = .complete ↔ fulfilled check_abbdf6758f1d_17 e :=
  complete_iff check_abbdf6758f1d_17 e
example : tests check_abbdf6758f1d_17 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《山西省供热管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b44c019e814e6586141e
原文节选
第三十八条（节选）　热用户室内自有供热设施由热用户负责维修、养护，发生异常、泄漏等故障的，热用户应当及时维修并自行承担相关费用；
及时办理
-/
def check_e238e6cd1021_38 : Rule := ⟨.time, "热用户室内自有供热设施由热用户负责维修、养护，发生异常、泄漏等故障的，热用户", "及时", "维修并自行承担相关费用"⟩
theorem rule_e238e6cd1021_38 (e : Evidence) :
    review check_e238e6cd1021_38 e = .complete ↔ fulfilled check_e238e6cd1021_38 e :=
  complete_iff check_e238e6cd1021_38 e
example : tests check_e238e6cd1021_38 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《山西省信息化促进条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127edfb642dbd
原文节选
第四十二条（节选）　能源、交通、金融等领域涉及国计民生的重要信息系统和电信网、广播电视网、互联网等基础信息网络，以及航空航天、油气管网、电力系统、水利枢纽、城市设施等重要领域工业控制系统的运营、使用单位，应当按照国家有关规定进行信息安全检查和风险评估，
依指定依据办理
-/
def check_5116096802ad_42 : Rule := ⟨.basis, "能源、交通、金融等领域涉及国计民生的重要信息系统和电信网、广播电视网、互联网等基础信息网络，以及航空航天、油气管网、电力系统、水利枢纽、城市设施等重要领域工业控制系统的运营、使用单位，", "按照国家有关规定", "进行信息安全检查和风险评估"⟩
theorem rule_5116096802ad_42 (e : Evidence) :
    review check_5116096802ad_42 e = .complete ↔ fulfilled check_5116096802ad_42 e :=
  complete_iff check_5116096802ad_42 e
example : tests check_5116096802ad_42 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《山西省农产品质量安全条例》
https://flk.npc.gov.cn/detail?id=ff8081818bd266a3018bdca351ab4430
原文节选
第十四条（节选）　农药、肥料和农用薄膜等农业投入品的生产者、经营者和使用者应当及时回收并妥善处置包装物、废弃物。
及时办理
-/
def check_9d0126ff3feb_14 : Rule := ⟨.time, "农药、肥料和农用薄膜等农业投入品的生产者、经营者和使用者", "及时", "回收并妥善处置包装物、废弃物"⟩
theorem rule_9d0126ff3feb_14 (e : Evidence) :
    review check_9d0126ff3feb_14 e = .complete ↔ fulfilled check_9d0126ff3feb_14 e :=
  complete_iff check_9d0126ff3feb_14 e
example : tests check_9d0126ff3feb_14 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《山西省农产品质量安全条例》
https://flk.npc.gov.cn/detail?id=ff8081818bd266a3018bdca351ab4430
原文节选
第二十五条（节选）　经检测不符合农产品质量安全标准的农产品，应当及时采取管控措施，
及时办理
-/
def check_9d0126ff3feb_25 : Rule := ⟨.time, "经检测不符合农产品质量安全标准的农产品，", "及时", "采取管控措施"⟩
theorem rule_9d0126ff3feb_25 (e : Evidence) :
    review check_9d0126ff3feb_25 e = .complete ↔ fulfilled check_9d0126ff3feb_25 e :=
  complete_iff check_9d0126ff3feb_25 e
example : tests check_9d0126ff3feb_25 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《山西省农产品质量安全条例》
https://flk.npc.gov.cn/detail?id=ff8081818bd266a3018bdca351ab4430
原文节选
第二十七条（节选）　畜禽及其产品、属于农业转基因生物的农产品，应当按照有关规定进行标识。
依指定依据办理
-/
def check_9d0126ff3feb_27 : Rule := ⟨.basis, "畜禽及其产品、属于农业转基因生物的农产品，", "按照有关规定", "进行标识"⟩
theorem rule_9d0126ff3feb_27 (e : Evidence) :
    review check_9d0126ff3feb_27 e = .complete ↔ fulfilled check_9d0126ff3feb_27 e :=
  complete_iff check_9d0126ff3feb_27 e
example : tests check_9d0126ff3feb_27 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《山西省农产品质量安全条例》
https://flk.npc.gov.cn/detail?id=ff8081818bd266a3018bdca351ab4430
原文节选
第三十一条（节选）　农产品生产者发现其生产的农产品不符合农产品质量安全标准，存在危害人体健康和生命安全危险的，应当立即通知销售者停止销售，
立即办理
-/
def check_9d0126ff3feb_31 : Rule := ⟨.time, "农产品生产者发现其生产的农产品不符合农产品质量安全标准，存在危害人体健康和生命安全危险的，", "立即", "通知销售者停止销售"⟩
theorem rule_9d0126ff3feb_31 (e : Evidence) :
    review check_9d0126ff3feb_31 e = .complete ↔ fulfilled check_9d0126ff3feb_31 e :=
  complete_iff check_9d0126ff3feb_31 e
example : tests check_9d0126ff3feb_31 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《山西省农产品质量安全条例》
https://flk.npc.gov.cn/detail?id=ff8081818bd266a3018bdca351ab4430
原文节选
第三十七条（节选）　农产品生产经营者应当立即采取措施，
立即办理
-/
def check_9d0126ff3feb_37 : Rule := ⟨.time, "农产品生产经营者", "立即", "采取措施"⟩
theorem rule_9d0126ff3feb_37 (e : Evidence) :
    review check_9d0126ff3feb_37 e = .complete ↔ fulfilled check_9d0126ff3feb_37 e :=
  complete_iff check_9d0126ff3feb_37 e
example : tests check_9d0126ff3feb_37 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《山西省农民工权益保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161285e9b3a1dd0
原文节选
第三十四条（节选）　用人单位解除或者终止与农民工签订的劳动合同，符合经济补偿条件的，应当依照国家有关规定给予相应的经济补偿。
依指定依据办理
-/
def check_18d161dd8ce5_34 : Rule := ⟨.basis, "用人单位解除或者终止与农民工签订的劳动合同，符合经济补偿条件的，", "依照国家有关规定", "给予相应的经济补偿"⟩
theorem rule_18d161dd8ce5_34 (e : Evidence) :
    review check_18d161dd8ce5_34 e = .complete ↔ fulfilled check_18d161dd8ce5_34 e :=
  complete_iff check_18d161dd8ce5_34 e
example : tests check_18d161dd8ce5_34 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《山西省创新驱动高质量发展条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f8801780fef7c482abb
原文节选
第二十条（节选）　对在科技成果转化中做出重大贡献的单位和个人，省人民政府应当按照国家和省的规定给予奖励。
依指定依据办理
-/
def check_2a89dd8dc4c4_20 : Rule := ⟨.basis, "对在科技成果转化中做出重大贡献的单位和个人，省人民政府", "按照国家和省的规定", "给予奖励"⟩
theorem rule_2a89dd8dc4c4_20 (e : Evidence) :
    review check_2a89dd8dc4c4_20 e = .complete ↔ fulfilled check_2a89dd8dc4c4_20 e :=
  complete_iff check_2a89dd8dc4c4_20 e
example : tests check_2a89dd8dc4c4_20 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《山西省各级人民代表大会常务委员会监督司法工作办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281058bd50b8
原文节选
第六条（节选）　司法机关对监督中发现问题的整改情况，应当及时向各级人民代表大会内务司法委员会或者常务委员会有关工作机构反馈。
及时办理
-/
def check_2645c4bd67ee_6 : Rule := ⟨.time, "司法机关对监督中发现问题的整改情况，", "及时", "向各级人民代表大会内务司法委员会或者常务委员会有关工作机构反馈"⟩
theorem rule_2645c4bd67ee_6 (e : Evidence) :
    review check_2645c4bd67ee_6 e = .complete ↔ fulfilled check_2645c4bd67ee_6 e :=
  complete_iff check_2645c4bd67ee_6 e
example : tests check_2645c4bd67ee_6 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《山西省各级人民代表大会选举实施细则》
https://flk.npc.gov.cn/detail?id=ff80818197ef4d950197f843f3292346
原文节选
第六十四条（节选）　主持选举的机构发现有破坏选举的行为或者收到对破坏选举行为的举报，应当及时依法调查处理；
及时办理
-/
def check_4d4f4eb0ccae_64 : Rule := ⟨.time, "主持选举的机构发现有破坏选举的行为或者收到对破坏选举行为的举报，", "及时", "依法调查处理"⟩
theorem rule_4d4f4eb0ccae_64 (e : Evidence) :
    review check_4d4f4eb0ccae_64 e = .complete ↔ fulfilled check_4d4f4eb0ccae_64 e :=
  complete_iff check_4d4f4eb0ccae_64 e
example : tests check_4d4f4eb0ccae_64 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《山西省国有土地上房屋征收与补偿条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e2a1392193
原文节选
第三十四条（节选）　设区的市房地产主管部门应当定期向社会公布房地产价格评估机构的资质及其信用情况。
周期办理
-/
def check_26b4a3b2de48_34 : Rule := ⟨.period, "设区的市房地产主管部门", "定期", "向社会公布房地产价格评估机构的资质及其信用情况"⟩
theorem rule_26b4a3b2de48_34 (e : Evidence) :
    review check_26b4a3b2de48_34 e = .complete ↔ fulfilled check_26b4a3b2de48_34 e :=
  complete_iff check_26b4a3b2de48_34 e
example : tests check_26b4a3b2de48_34 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《山西省土壤污染防治条例》
https://flk.npc.gov.cn/detail?id=ff80808172b5fee80172df2c1a661385
原文节选
第六条（节选）　省人民政府生态环境主管部门应当会同市场监督管理部门制定土壤环境监测和土壤污染状况调查、风险评估、风险管控、修复等方面的技术规范。
会同办理
-/
def check_a3f3f8843a0e_6 : Rule := ⟨.joint, "省人民政府生态环境主管部门", "会同市场监督管理部门", "制定土壤环境监测和土壤污染状况调查、风险评估、风险管控、修复等方面的技术规范"⟩
theorem rule_a3f3f8843a0e_6 (e : Evidence) :
    review check_a3f3f8843a0e_6 e = .complete ↔ fulfilled check_a3f3f8843a0e_6 e :=
  complete_iff check_a3f3f8843a0e_6 e
example : tests check_a3f3f8843a0e_6 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《山西省土壤污染防治条例》
https://flk.npc.gov.cn/detail?id=ff80808172b5fee80172df2c1a661385
原文节选
第二十一条（节选）　农业投入品生产者、销售者和使用者应当及时回收农业投入品的包装废弃物、农用薄膜和过期报废农药，
及时办理
-/
def check_a3f3f8843a0e_21 : Rule := ⟨.time, "农业投入品生产者、销售者和使用者", "及时", "回收农业投入品的包装废弃物、农用薄膜和过期报废农药"⟩
theorem rule_a3f3f8843a0e_21 (e : Evidence) :
    review check_a3f3f8843a0e_21 e = .complete ↔ fulfilled check_a3f3f8843a0e_21 e :=
  complete_iff check_a3f3f8843a0e_21 e
example : tests check_a3f3f8843a0e_21 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《山西省土壤污染防治条例》
https://flk.npc.gov.cn/detail?id=ff80808172b5fee80172df2c1a661385
原文节选
第二十四条（节选）　生态环境主管部门应当会同农业农村、水行政主管部门加强农田灌溉用水水质管理，
会同办理
-/
def check_a3f3f8843a0e_24 : Rule := ⟨.joint, "生态环境主管部门", "会同农业农村、水行政主管部门", "加强农田灌溉用水水质管理"⟩
theorem rule_a3f3f8843a0e_24 (e : Evidence) :
    review check_a3f3f8843a0e_24 e = .complete ↔ fulfilled check_a3f3f8843a0e_24 e :=
  complete_iff check_a3f3f8843a0e_24 e
example : tests check_a3f3f8843a0e_24 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《山西省土壤污染防治条例》
https://flk.npc.gov.cn/detail?id=ff80808172b5fee80172df2c1a661385
原文节选
第二十六条（节选）　未利用地、复垦土地等拟开垦为耕地的，县级以上人民政府农业农村主管部门应当会同生态环境、自然资源主管部门开展土壤污染状况调查，
会同办理
-/
def check_a3f3f8843a0e_26 : Rule := ⟨.joint, "未利用地、复垦土地等拟开垦为耕地的，县级以上人民政府农业农村主管部门", "会同生态环境、自然资源主管部门", "开展土壤污染状况调查"⟩
theorem rule_a3f3f8843a0e_26 (e : Evidence) :
    review check_a3f3f8843a0e_26 e = .complete ↔ fulfilled check_a3f3f8843a0e_26 e :=
  complete_iff check_a3f3f8843a0e_26 e
example : tests check_a3f3f8843a0e_26 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《山西省土壤污染防治条例》
https://flk.npc.gov.cn/detail?id=ff80808172b5fee80172df2c1a661385
原文节选
第三十条（节选）　对暂不开发利用或者现阶段不具备修复条件的污染地块，所在地县级人民政府自然资源主管部门应当会同生态环境、住房和城乡建设等主管部门组织划定管控区域，
会同办理
-/
def check_a3f3f8843a0e_30 : Rule := ⟨.joint, "对暂不开发利用或者现阶段不具备修复条件的污染地块，所在地县级人民政府自然资源主管部门", "会同生态环境、住房和城乡建设等主管部门", "组织划定管控区域"⟩
theorem rule_a3f3f8843a0e_30 (e : Evidence) :
    review check_a3f3f8843a0e_30 e = .complete ↔ fulfilled check_a3f3f8843a0e_30 e :=
  complete_iff check_a3f3f8843a0e_30 e
example : tests check_a3f3f8843a0e_30 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《山西省地质灾害防治条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161287141342f58
原文节选
第十七条（节选）　县级以上人民政府以及地质灾害易发区的乡（镇）人民政府、街道办事处，应当按照国家规定组织编制突发性地质灾害应急预案，
依指定依据办理
-/
def check_97375abc40cf_17 : Rule := ⟨.basis, "县级以上人民政府以及地质灾害易发区的乡（镇）人民政府、街道办事处，", "按照国家规定", "组织编制突发性地质灾害应急预案"⟩
theorem rule_97375abc40cf_17 (e : Evidence) :
    review check_97375abc40cf_17 e = .complete ↔ fulfilled check_97375abc40cf_17 e :=
  complete_iff check_97375abc40cf_17 e
example : tests check_97375abc40cf_17 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《山西省地质灾害防治条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161287141342f58
原文节选
第二十一条（节选）　地质灾害险情、灾情得到控制或者消除后，县级以上人民政府应当及时组织有关部门和专家分析地质灾害发生的原因，
及时办理
-/
def check_97375abc40cf_21 : Rule := ⟨.time, "地质灾害险情、灾情得到控制或者消除后，县级以上人民政府", "及时", "组织有关部门和专家分析地质灾害发生的原因"⟩
theorem rule_97375abc40cf_21 (e : Evidence) :
    review check_97375abc40cf_21 e = .complete ↔ fulfilled check_97375abc40cf_21 e :=
  complete_iff check_97375abc40cf_21 e
example : tests check_97375abc40cf_21 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《山西省地质灾害防治条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161287141342f58
原文节选
第二十二条（节选）　实施露天开采的，矿山企业应当及时清除废弃矿渣，
及时办理
-/
def check_97375abc40cf_22 : Rule := ⟨.time, "实施露天开采的，矿山企业", "及时", "清除废弃矿渣"⟩
theorem rule_97375abc40cf_22 (e : Evidence) :
    review check_97375abc40cf_22 e = .complete ↔ fulfilled check_97375abc40cf_22 e :=
  complete_iff check_97375abc40cf_22 e
example : tests check_97375abc40cf_22 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《山西省地质灾害防治条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161287141342f58
原文节选
第二十四条（节选）　地质灾害治理治理工程应当按照国家规定实行项目法人制、招标投标制和工程监理制。
依指定依据办理
-/
def check_97375abc40cf_24 : Rule := ⟨.basis, "地质灾害治理治理工程", "按照国家规定", "实行项目法人制、招标投标制和工程监理制"⟩
theorem rule_97375abc40cf_24 (e : Evidence) :
    review check_97375abc40cf_24 e = .complete ↔ fulfilled check_97375abc40cf_24 e :=
  complete_iff check_97375abc40cf_24 e
example : tests check_97375abc40cf_24 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《山西省城乡垃圾管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24da9e018ccd42158b0587
原文节选
第四十条（节选）　乡（镇）人民政府、村民委员会应当定期组织村民开展公共区域卫生整治和公益卫生活动，
周期办理
-/
def check_87fdbc05e6f0_40 : Rule := ⟨.period, "乡（镇）人民政府、村民委员会", "定期", "组织村民开展公共区域卫生整治和公益卫生活动"⟩
theorem rule_87fdbc05e6f0_40 (e : Evidence) :
    review check_87fdbc05e6f0_40 e = .complete ↔ fulfilled check_87fdbc05e6f0_40 e :=
  complete_iff check_87fdbc05e6f0_40 e
example : tests check_87fdbc05e6f0_40 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《山西省城乡居民补充养老保险条例》
https://flk.npc.gov.cn/detail?id=ff808081777d0c940177cdb8638d4ff6
原文节选
第十八条（节选）　社会保险经办机构应当按时足额支付补充养老保险待遇。
按时办理
-/
def check_215eb8c8f34a_18 : Rule := ⟨.time, "社会保险经办机构", "按时", "足额支付补充养老保险待遇"⟩
theorem rule_215eb8c8f34a_18 (e : Evidence) :
    review check_215eb8c8f34a_18 e = .complete ↔ fulfilled check_215eb8c8f34a_18 e :=
  complete_iff check_215eb8c8f34a_18 e
example : tests check_215eb8c8f34a_18 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《山西省城乡环境综合治理条例》
https://flk.npc.gov.cn/detail?id=ff8080817486163e01748ab5805703b7
原文节选
第二十六条（节选）　城乡环境综合治理主管部门应当会同相关部门加强对乡村非正规垃圾堆放点的排查整治。
会同办理
-/
def check_6a364033d690_26 : Rule := ⟨.joint, "城乡环境综合治理主管部门", "会同相关部门", "加强对乡村非正规垃圾堆放点的排查整治"⟩
theorem rule_6a364033d690_26 (e : Evidence) :
    review check_6a364033d690_26 e = .complete ↔ fulfilled check_6a364033d690_26 e :=
  complete_iff check_6a364033d690_26 e
example : tests check_6a364033d690_26 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《山西省城乡环境综合治理条例》
https://flk.npc.gov.cn/detail?id=ff8080817486163e01748ab5805703b7
原文节选
第三十三条（节选）　城镇干线道路临街建筑外墙面应当定期清洗、粉刷。
周期办理
-/
def check_6a364033d690_33 : Rule := ⟨.period, "城镇干线道路临街建筑外墙面", "定期", "清洗、粉刷"⟩
theorem rule_6a364033d690_33 (e : Evidence) :
    review check_6a364033d690_33 e = .complete ↔ fulfilled check_6a364033d690_33 e :=
  complete_iff check_6a364033d690_33 e
example : tests check_6a364033d690_33 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《山西省城乡环境综合治理条例》
https://flk.npc.gov.cn/detail?id=ff8080817486163e01748ab5805703b7
原文节选
第五十三条（节选）　县级以上人民政府及有关部门对新闻媒体反映、曝光的问题，应当及时处理和反馈。
及时办理
-/
def check_6a364033d690_53 : Rule := ⟨.time, "县级以上人民政府及有关部门对新闻媒体反映、曝光的问题，", "及时", "处理和反馈"⟩
theorem rule_6a364033d690_53 (e : Evidence) :
    review check_6a364033d690_53 e = .complete ↔ fulfilled check_6a364033d690_53 e :=
  complete_iff check_6a364033d690_53 e
example : tests check_6a364033d690_53 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《山西省城市房地产交易管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f9b0543a6e
原文节选
第二十三条（节选）　房地产交易当事人，应当如实申报成交价格，
如实提供
-/
def check_f9c337ff9d6b_23 : Rule := ⟨.truthful, "房地产交易当事人，", "如实", "申报成交价格"⟩
theorem rule_f9c337ff9d6b_23 (e : Evidence) :
    review check_f9c337ff9d6b_23 e = .complete ↔ fulfilled check_f9c337ff9d6b_23 e :=
  complete_iff check_f9c337ff9d6b_23 e
example : tests check_f9c337ff9d6b_23 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《山西省城市房地产交易管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f9b0543a6e
原文节选
第三十条（节选）　以已经出租的房屋设定抵押权的，抵押人应当书面通知承租人。
书面方式
-/
def check_f9c337ff9d6b_30 : Rule := ⟨.written, "以已经出租的房屋设定抵押权的，抵押人", "书面", "通知承租人"⟩
theorem rule_f9c337ff9d6b_30 (e : Evidence) :
    review check_f9c337ff9d6b_30 e = .complete ↔ fulfilled check_f9c337ff9d6b_30 e :=
  complete_iff check_f9c337ff9d6b_30 e
example : tests check_f9c337ff9d6b_30 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《山西省大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d0173f01d85a83e67
原文节选
第十七条（节选）　省人民政府生态环境主管部门对重点区域、重点行业和排污单位存在突出大气污染问题或者发生重大大气环境违法案件应当按照有关规定进行重点督查，
依指定依据办理
-/
def check_224eedd27f0b_17 : Rule := ⟨.basis, "省人民政府生态环境主管部门对重点区域、重点行业和排污单位存在突出大气污染问题或者发生重大大气环境违法案件", "按照有关规定", "进行重点督查"⟩
theorem rule_224eedd27f0b_17 (e : Evidence) :
    review check_224eedd27f0b_17 e = .complete ↔ fulfilled check_224eedd27f0b_17 e :=
  complete_iff check_224eedd27f0b_17 e
example : tests check_224eedd27f0b_17 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《山西省女职工劳动保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127ff47034084
原文节选
第六条（节选）　用人单位与女职工订立劳动合同或者聘用合同时，应当书面告知其工作过程中可能产生的职业危害及其后果、职业防护措施和本单位女职工劳动保护制度。
书面方式
-/
def check_3dd6d638f74d_6 : Rule := ⟨.written, "用人单位与女职工订立劳动合同或者聘用合同时，", "书面", "告知其工作过程中可能产生的职业危害及其后果、职业防护措施和本单位女职工劳动保护制度"⟩
theorem rule_3dd6d638f74d_6 (e : Evidence) :
    review check_3dd6d638f74d_6 e = .complete ↔ fulfilled check_3dd6d638f74d_6 e :=
  complete_iff check_3dd6d638f74d_6 e
example : tests check_3dd6d638f74d_6 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《山西省女职工劳动保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127ff47034084
原文节选
第八条（节选）　用人单位应当每年至少为女职工安排一次妇科检查；
逐年办理
-/
def check_3dd6d638f74d_8 : Rule := ⟨.period, "用人单位", "每年", "至少为女职工安排一次妇科检查"⟩
theorem rule_3dd6d638f74d_8 (e : Evidence) :
    review check_3dd6d638f74d_8 e = .complete ↔ fulfilled check_3dd6d638f74d_8 e :=
  complete_iff check_3dd6d638f74d_8 e
example : tests check_3dd6d638f74d_8 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《山西省学校安全条例》
https://flk.npc.gov.cn/detail?id=ff80818199614e1101997eee35b85ac5
原文节选
第四十五条（节选）　接到报告的部门应当及时依法处理。
及时办理
-/
def check_e27fb7a7b4a1_45 : Rule := ⟨.time, "接到报告的部门", "及时", "依法处理"⟩
theorem rule_e27fb7a7b4a1_45 (e : Evidence) :
    review check_e27fb7a7b4a1_45 e = .complete ↔ fulfilled check_e27fb7a7b4a1_45 e :=
  complete_iff check_e27fb7a7b4a1_45 e
example : tests check_e27fb7a7b4a1_45 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《山西省安全生产条例》
https://flk.npc.gov.cn/detail?id=ff80818186024e9601860fc1742e412c
原文节选
第六条（节选）　各级人民政府以及街道办事处、开发区、保税区、风景区等的安全生产委员会，应当定期分析安全生产形势，
周期办理
-/
def check_d5ea0dcba52e_6 : Rule := ⟨.period, "各级人民政府以及街道办事处、开发区、保税区、风景区等的安全生产委员会，", "定期", "分析安全生产形势"⟩
theorem rule_d5ea0dcba52e_6 (e : Evidence) :
    review check_d5ea0dcba52e_6 e = .complete ↔ fulfilled check_d5ea0dcba52e_6 e :=
  complete_iff check_d5ea0dcba52e_6 e
example : tests check_d5ea0dcba52e_6 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《山西省安全生产条例》
https://flk.npc.gov.cn/detail?id=ff80818186024e9601860fc1742e412c
原文节选
第十三条（节选）　生产经营单位的主要负责人应当每年依法向职工代表大会或者职工大会报告本单位的安全生产工作以及个人安全生产履职情况，
逐年办理
-/
def check_d5ea0dcba52e_13 : Rule := ⟨.period, "生产经营单位的主要负责人", "每年", "依法向职工代表大会或者职工大会报告本单位的安全生产工作以及个人安全生产履职情况"⟩
theorem rule_d5ea0dcba52e_13 (e : Evidence) :
    review check_d5ea0dcba52e_13 e = .complete ↔ fulfilled check_d5ea0dcba52e_13 e :=
  complete_iff check_d5ea0dcba52e_13 e
example : tests check_d5ea0dcba52e_13 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《山西省安全生产条例》
https://flk.npc.gov.cn/detail?id=ff80818186024e9601860fc1742e412c
原文节选
第二十一条（节选）　安全风险分级管控和隐患排查治理情况应当及时向从业人员通报。
及时办理
-/
def check_d5ea0dcba52e_21 : Rule := ⟨.time, "安全风险分级管控和隐患排查治理情况", "及时", "向从业人员通报"⟩
theorem rule_d5ea0dcba52e_21 (e : Evidence) :
    review check_d5ea0dcba52e_21 e = .complete ↔ fulfilled check_d5ea0dcba52e_21 e :=
  complete_iff check_d5ea0dcba52e_21 e
example : tests check_d5ea0dcba52e_21 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《山西省安全生产条例》
https://flk.npc.gov.cn/detail?id=ff80818186024e9601860fc1742e412c
原文节选
第四十四条（节选）　冶金、有色、建材、机械、轻工等行业生产经营单位燃气系统应当按照有关规定设置可靠切断装置，
依指定依据办理
-/
def check_d5ea0dcba52e_44 : Rule := ⟨.basis, "冶金、有色、建材、机械、轻工等行业生产经营单位燃气系统", "按照有关规定", "设置可靠切断装置"⟩
theorem rule_d5ea0dcba52e_44 (e : Evidence) :
    review check_d5ea0dcba52e_44 e = .complete ↔ fulfilled check_d5ea0dcba52e_44 e :=
  complete_iff check_d5ea0dcba52e_44 e
example : tests check_d5ea0dcba52e_44 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《山西省安全生产条例》
https://flk.npc.gov.cn/detail?id=ff80818186024e9601860fc1742e412c
原文节选
第五十三条（节选）　接到报告的人员应当及时予以处理。
及时办理
-/
def check_d5ea0dcba52e_53 : Rule := ⟨.time, "接到报告的人员", "及时", "予以处理"⟩
theorem rule_d5ea0dcba52e_53 (e : Evidence) :
    review check_d5ea0dcba52e_53 e = .complete ↔ fulfilled check_d5ea0dcba52e_53 e :=
  complete_iff check_d5ea0dcba52e_53 e
example : tests check_d5ea0dcba52e_53 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《山西省实施《中华人民共和国义务教育法》办法》
https://flk.npc.gov.cn/detail?id=ff80808177e75f8801788b4710e83f09
原文节选
第三十九条（节选）　学校应当定期向教职工、学生公开学校的教育教学决策、财务收支等重大事项。
周期办理
-/
def check_2a9cad52974b_39 : Rule := ⟨.period, "学校", "定期", "向教职工、学生公开学校的教育教学决策、财务收支等重大事项"⟩
theorem rule_2a9cad52974b_39 (e : Evidence) :
    review check_2a9cad52974b_39 e = .complete ↔ fulfilled check_2a9cad52974b_39 e :=
  complete_iff check_2a9cad52974b_39 e
example : tests check_2a9cad52974b_39 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《山西省实施《中华人民共和国农业技术推广法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819f12c6b4019f49fec1867a76
原文节选
第三十条（节选）　省人民政府人力资源和社会保障部门应当会同同级农业技术推广部门制定政策，
会同办理
-/
def check_fee73ff7866d_30 : Rule := ⟨.joint, "省人民政府人力资源和社会保障部门", "会同同级农业技术推广部门", "制定政策"⟩
theorem rule_fee73ff7866d_30 (e : Evidence) :
    review check_fee73ff7866d_30 e = .complete ↔ fulfilled check_fee73ff7866d_30 e :=
  complete_iff check_fee73ff7866d_30 e
example : tests check_fee73ff7866d_30 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《山西省实施《中华人民共和国农村土地承包法》办法》
https://flk.npc.gov.cn/detail?id=ff80818199614e1101997e829f585561
原文节选
第十九条（节选）　组织代耕前，发包方应当书面告知承包方，
书面方式
-/
def check_75338733373c_19 : Rule := ⟨.written, "组织代耕前，发包方", "书面", "告知承包方"⟩
theorem rule_75338733373c_19 (e : Evidence) :
    review check_75338733373c_19 e = .complete ↔ fulfilled check_75338733373c_19 e :=
  complete_iff check_75338733373c_19 e
example : tests check_75338733373c_19 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《山西省实施《中华人民共和国国防动员法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280197da4318
原文节选
第十六条（节选）　国防动员潜力统计调查工作人员，应当如实收集、报送统计调查资料，
如实提供
-/
def check_c3ed34ecc74f_16 : Rule := ⟨.truthful, "国防动员潜力统计调查工作人员，", "如实", "收集、报送统计调查资料"⟩
theorem rule_c3ed34ecc74f_16 (e : Evidence) :
    review check_c3ed34ecc74f_16 e = .complete ↔ fulfilled check_c3ed34ecc74f_16 e :=
  complete_iff check_c3ed34ecc74f_16 e
example : tests check_c3ed34ecc74f_16 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《山西省实施《中华人民共和国土地管理法》办法》
https://flk.npc.gov.cn/detail?id=ff8081818f19d70e018f847252957562
原文节选
第三十五条（节选）　设区的市、县（市、区）人民政府应当按照国家规定安排建设用地指标，
依指定依据办理
-/
def check_d2a70db78af1_35 : Rule := ⟨.basis, "设区的市、县（市、区）人民政府", "按照国家规定", "安排建设用地指标"⟩
theorem rule_d2a70db78af1_35 (e : Evidence) :
    review check_d2a70db78af1_35 e = .complete ↔ fulfilled check_d2a70db78af1_35 e :=
  complete_iff check_d2a70db78af1_35 e
example : tests check_d2a70db78af1_35 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《山西省实施《中华人民共和国工会法》办法》
https://flk.npc.gov.cn/detail?id=ff80818189b5c3300189d350909a4a16
原文节选
第三十条（节选）　企业、事业单位、社会组织发生伤亡事故和其他严重危害职工安全和健康的问题，工会应当及时向上一级工会报告，
及时办理
-/
def check_d71271ee31c6_30 : Rule := ⟨.time, "企业、事业单位、社会组织发生伤亡事故和其他严重危害职工安全和健康的问题，工会", "及时", "向上一级工会报告"⟩
theorem rule_d71271ee31c6_30 (e : Evidence) :
    review check_d71271ee31c6_30 e = .complete ↔ fulfilled check_d71271ee31c6_30 e :=
  complete_iff check_d71271ee31c6_30 e
example : tests check_d71271ee31c6_30 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《山西省实施《中华人民共和国工会法》办法》
https://flk.npc.gov.cn/detail?id=ff80818189b5c3300189d350909a4a16
原文节选
第三十五条（节选）　工会应当会同用人单位开展职工思想政治引领、职业教育和岗位培训等工作，
会同办理
-/
def check_d71271ee31c6_35 : Rule := ⟨.joint, "工会", "会同用人单位", "开展职工思想政治引领、职业教育和岗位培训等工作"⟩
theorem rule_d71271ee31c6_35 (e : Evidence) :
    review check_d71271ee31c6_35 e = .complete ↔ fulfilled check_d71271ee31c6_35 e :=
  complete_iff check_d71271ee31c6_35 e
example : tests check_d71271ee31c6_35 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《山西省实施《中华人民共和国道路交通安全法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161287b643237a1
原文节选
第二十五条（节选）　道路经营或者管理单位应当定期排查道路安全隐患，
周期办理
-/
def check_4729a5747ba5_25 : Rule := ⟨.period, "道路经营或者管理单位", "定期", "排查道路安全隐患"⟩
theorem rule_4729a5747ba5_25 (e : Evidence) :
    review check_4729a5747ba5_25 e = .complete ↔ fulfilled check_4729a5747ba5_25 e :=
  complete_iff check_4729a5747ba5_25 e
example : tests check_4729a5747ba5_25 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《山西省实施《中华人民共和国道路交通安全法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161287b643237a1
原文节选
第五十一条（节选）　公安机关交通管理部门接到交通事故报警后，应当立即派交通警察赶赴现场，
立即办理
-/
def check_4729a5747ba5_51 : Rule := ⟨.time, "公安机关交通管理部门接到交通事故报警后，", "立即", "派交通警察赶赴现场"⟩
theorem rule_4729a5747ba5_51 (e : Evidence) :
    review check_4729a5747ba5_51 e = .complete ↔ fulfilled check_4729a5747ba5_51 e :=
  complete_iff check_4729a5747ba5_51 e
example : tests check_4729a5747ba5_51 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《山西省家庭教育促进条例》
https://flk.npc.gov.cn/detail?id=2c90e5b965c6ae130165e572c4130095
原文节选
第二十五条（节选）　未成年人在幼儿园、中小学、中等职业学校有不良行为的，学校应当及时制止并告知其父母或者其他监护人，
及时办理
-/
def check_0ca0daf1bf8e_25 : Rule := ⟨.time, "未成年人在幼儿园、中小学、中等职业学校有不良行为的，学校", "及时", "制止并告知其父母或者其他监护人"⟩
theorem rule_0ca0daf1bf8e_25 (e : Evidence) :
    review check_0ca0daf1bf8e_25 e = .complete ↔ fulfilled check_0ca0daf1bf8e_25 e :=
  complete_iff check_0ca0daf1bf8e_25 e
example : tests check_0ca0daf1bf8e_25 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《山西省家庭暴力预防和处置办法》
https://flk.npc.gov.cn/detail?id=ff80808177e75f88017858da49bd7907
原文节选
第十六条（节选）　居民委员会、村民委员会发现加害人再次实施家庭暴力的,应当及时报告公安机关,由公安机关依法处理。
及时办理
-/
def check_81c2dab4fc19_16 : Rule := ⟨.time, "居民委员会、村民委员会发现加害人再次实施家庭暴力的,", "及时", "报告公安机关,由公安机关依法处理"⟩
theorem rule_81c2dab4fc19_16 (e : Evidence) :
    review check_81c2dab4fc19_16 e = .complete ↔ fulfilled check_81c2dab4fc19_16 e :=
  complete_iff check_81c2dab4fc19_16 e
example : tests check_81c2dab4fc19_16 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《山西省家庭暴力预防和处置办法》
https://flk.npc.gov.cn/detail?id=ff80808177e75f88017858da49bd7907
原文节选
第十七条（节选）　接到加害人违反人身安全保护令的报案后,公安机关应当及时出警处置,并向人民法院通报。
及时办理
-/
def check_81c2dab4fc19_17 : Rule := ⟨.time, "接到加害人违反人身安全保护令的报案后,公安机关", "及时", "出警处置,并向人民法院通报"⟩
theorem rule_81c2dab4fc19_17 (e : Evidence) :
    review check_81c2dab4fc19_17 e = .complete ↔ fulfilled check_81c2dab4fc19_17 e :=
  complete_iff check_81c2dab4fc19_17 e
example : tests check_81c2dab4fc19_17 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《山西省家庭暴力预防和处置办法》
https://flk.npc.gov.cn/detail?id=ff80808177e75f88017858da49bd7907
原文节选
第十八条（节选）　居民委员会、村民委员会、加害人和受害人所在单位发现加害人违反人身安全保护令的,应当及时向人民法院报告或者向公安机关报案。
及时办理
-/
def check_81c2dab4fc19_18 : Rule := ⟨.time, "居民委员会、村民委员会、加害人和受害人所在单位发现加害人违反人身安全保护令的,", "及时", "向人民法院报告或者向公安机关报案"⟩
theorem rule_81c2dab4fc19_18 (e : Evidence) :
    review check_81c2dab4fc19_18 e = .complete ↔ fulfilled check_81c2dab4fc19_18 e :=
  complete_iff check_81c2dab4fc19_18 e
example : tests check_81c2dab4fc19_18 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《山西省平安建设条例》
https://flk.npc.gov.cn/detail?id=ff8081818a1cb546018a5f776d331b28
原文节选
第三十三条（节选）　各级妇女联合会应当会同有关国家机关建立健全婚姻家庭纠纷预防化解机制，
会同办理
-/
def check_2398f0b83a2f_33 : Rule := ⟨.joint, "各级妇女联合会", "会同有关国家机关", "建立健全婚姻家庭纠纷预防化解机制"⟩
theorem rule_2398f0b83a2f_33 (e : Evidence) :
    review check_2398f0b83a2f_33 e = .complete ↔ fulfilled check_2398f0b83a2f_33 e :=
  complete_iff check_2398f0b83a2f_33 e
example : tests check_2398f0b83a2f_33 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《山西省平遥古城保护条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016ad82b6ef50de6
原文节选
第二十六条（节选）　省、市、县人民政府应当定期研究、解决古城传承利用方面的重大问题，
周期办理
-/
def check_5b7b12dccc7e_26 : Rule := ⟨.period, "省、市、县人民政府", "定期", "研究、解决古城传承利用方面的重大问题"⟩
theorem rule_5b7b12dccc7e_26 (e : Evidence) :
    review check_5b7b12dccc7e_26 e = .complete ↔ fulfilled check_5b7b12dccc7e_26 e :=
  complete_iff check_5b7b12dccc7e_26 e
example : tests check_5b7b12dccc7e_26 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《山西省建筑市场管理条例》
https://flk.npc.gov.cn/detail?id=ff80818191d62db001920413fa5007d9
原文节选
第四十三条（节选）　县级以上人民政府住房和城乡建设主管部门在依法处理串通投标等扰乱建筑市场秩序的违法行为中，发现涉嫌犯罪线索的，应当及时移送公安机关。
及时办理
-/
def check_b7b396a2af4b_43 : Rule := ⟨.time, "县级以上人民政府住房和城乡建设主管部门在依法处理串通投标等扰乱建筑市场秩序的违法行为中，发现涉嫌犯罪线索的，", "及时", "移送公安机关"⟩
theorem rule_b7b396a2af4b_43 (e : Evidence) :
    review check_b7b396a2af4b_43 e = .complete ↔ fulfilled check_b7b396a2af4b_43 e :=
  complete_iff check_b7b396a2af4b_43 e
example : tests check_b7b396a2af4b_43 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《山西省文物保护条例》
https://flk.npc.gov.cn/detail?id=ff80818197ef4c3f0197f890bb952553
原文节选
第五十五条（节选）　承担文物安全直接责任的单位和个人，应当定期开展安全检查，
周期办理
-/
def check_b8ccdbd0218a_55 : Rule := ⟨.period, "承担文物安全直接责任的单位和个人，", "定期", "开展安全检查"⟩
theorem rule_b8ccdbd0218a_55 (e : Evidence) :
    review check_b8ccdbd0218a_55 e = .complete ↔ fulfilled check_b8ccdbd0218a_55 e :=
  complete_iff check_b8ccdbd0218a_55 e
example : tests check_b8ccdbd0218a_55 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《山西省文物保护条例》
https://flk.npc.gov.cn/detail?id=ff80818197ef4c3f0197f890bb952553
原文节选
第五十六条（节选）　县级以上人民政府文物行政部门应当向社会公开投诉举报电话、信箱、电子邮件地址等，
社会公开
-/
def check_b8ccdbd0218a_56 : Rule := ⟨.publicNotice, "县级以上人民政府文物行政部门", "向社会", "公开投诉举报电话、信箱、电子邮件地址等"⟩
theorem rule_b8ccdbd0218a_56 (e : Evidence) :
    review check_b8ccdbd0218a_56 e = .complete ↔ fulfilled check_b8ccdbd0218a_56 e :=
  complete_iff check_b8ccdbd0218a_56 e
example : tests check_b8ccdbd0218a_56 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《山西省旅游发展促进条例》
https://flk.npc.gov.cn/detail?id=ff80818191d62db00192042cf66408bc
原文节选
第四十四条（节选）　县级以上人民政府文化和旅游主管部门应当按照有关规定建立旅游经营者信用评价机制，
依指定依据办理
-/
def check_42fac611b41c_44 : Rule := ⟨.basis, "县级以上人民政府文化和旅游主管部门", "按照有关规定", "建立旅游经营者信用评价机制"⟩
theorem rule_42fac611b41c_44 (e : Evidence) :
    review check_42fac611b41c_44 e = .complete ↔ fulfilled check_42fac611b41c_44 e :=
  complete_iff check_42fac611b41c_44 e
example : tests check_42fac611b41c_44 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《山西省无线电管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282fd977735c
原文节选
第十二条（节选）　无线电频率使用者应当每年向作出许可决定的无线电管理机构报送上一年度无线电频率使用情况，
逐年办理
-/
def check_86d81edf253f_12 : Rule := ⟨.period, "无线电频率使用者", "每年", "向作出许可决定的无线电管理机构报送上一年度无线电频率使用情况"⟩
theorem rule_86d81edf253f_12 (e : Evidence) :
    review check_86d81edf253f_12 e = .complete ↔ fulfilled check_86d81edf253f_12 e :=
  complete_iff check_86d81edf253f_12 e
example : tests check_86d81edf253f_12 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《山西省无线电管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282fd977735c
原文节选
第三十四条（节选）　无线电管理机构应当定期对无线电频率、无线电台（站）的使用情况进行监督检查，
周期办理
-/
def check_86d81edf253f_34 : Rule := ⟨.period, "无线电管理机构", "定期", "对无线电频率、无线电台（站）的使用情况进行监督检查"⟩
theorem rule_86d81edf253f_34 (e : Evidence) :
    review check_86d81edf253f_34 e = .complete ↔ fulfilled check_86d81edf253f_34 e :=
  complete_iff check_86d81edf253f_34 e
example : tests check_86d81edf253f_34 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《山西省未成年人保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819014ec3f0190391b03a52919
原文节选
第二十条（节选）　学校、幼儿园应当定期进行风险隐患排查，
周期办理
-/
def check_cb49d8ffcad8_20 : Rule := ⟨.period, "学校、幼儿园", "定期", "进行风险隐患排查"⟩
theorem rule_cb49d8ffcad8_20 (e : Evidence) :
    review check_cb49d8ffcad8_20 e = .complete ↔ fulfilled check_cb49d8ffcad8_20 e :=
  complete_iff check_cb49d8ffcad8_20 e
example : tests check_cb49d8ffcad8_20 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《山西省档案管理条例》
https://flk.npc.gov.cn/detail?id=ff80818187c29620018831cf01dc253c
原文节选
第十条（节选）　内设机构或者工作职能发生重大变化的，应当及时修订档案分类方案、文件材料归档范围和档案保管期限表，
及时办理
-/
def check_41982529919a_10 : Rule := ⟨.time, "内设机构或者工作职能发生重大变化的，", "及时", "修订档案分类方案、文件材料归档范围和档案保管期限表"⟩
theorem rule_41982529919a_10 (e : Evidence) :
    review check_41982529919a_10 e = .complete ↔ fulfilled check_41982529919a_10 e :=
  complete_iff check_41982529919a_10 e
example : tests check_41982529919a_10 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《山西省档案管理条例》
https://flk.npc.gov.cn/detail?id=ff80818187c29620018831cf01dc253c
原文节选
第十七条（节选）　对受损、易损档案应当及时修复、复制或者作其他技术处理。
及时办理
-/
def check_41982529919a_17 : Rule := ⟨.time, "对受损、易损档案", "及时", "修复、复制或者作其他技术处理"⟩
theorem rule_41982529919a_17 (e : Evidence) :
    review check_41982529919a_17 e = .complete ↔ fulfilled check_41982529919a_17 e :=
  complete_iff check_41982529919a_17 e
example : tests check_41982529919a_17 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《山西省档案管理条例》
https://flk.npc.gov.cn/detail?id=ff80818187c29620018831cf01dc253c
原文节选
第三十二条（节选）　县级以上档案主管部门应当向社会公开受理投诉举报的电话、信箱、电子邮件地址等，
社会公开
-/
def check_41982529919a_32 : Rule := ⟨.publicNotice, "县级以上档案主管部门", "向社会", "公开受理投诉举报的电话、信箱、电子邮件地址等"⟩
theorem rule_41982529919a_32 (e : Evidence) :
    review check_41982529919a_32 e = .complete ↔ fulfilled check_41982529919a_32 e :=
  complete_iff check_41982529919a_32 e
example : tests check_41982529919a_32 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《山西省气候资源开发利用和保护条例》
https://flk.npc.gov.cn/detail?id=ff808081774c72b3017766d414401145
原文节选
第十二条（节选）　建设气候资源监测站应当按照国家有关规定报省气象主管机构审查同意。
依指定依据办理
-/
def check_8722c52b9c5c_12 : Rule := ⟨.basis, "建设气候资源监测站", "按照国家有关规定", "报省气象主管机构审查同意"⟩
theorem rule_8722c52b9c5c_12 (e : Evidence) :
    review check_8722c52b9c5c_12 e = .complete ↔ fulfilled check_8722c52b9c5c_12 e :=
  complete_iff check_8722c52b9c5c_12 e
example : tests check_8722c52b9c5c_12 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《山西省气象条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612815045055af
原文节选
第十三条（节选）　无线电管理机构应当按照有关规定提供和保护气象专用频率。
依指定依据办理
-/
def check_01531b6967f5_13 : Rule := ⟨.basis, "无线电管理机构", "按照有关规定", "提供和保护气象专用频率"⟩
theorem rule_01531b6967f5_13 (e : Evidence) :
    review check_01531b6967f5_13 e = .complete ↔ fulfilled check_01531b6967f5_13 e :=
  complete_iff check_01531b6967f5_13 e
example : tests check_01531b6967f5_13 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《山西省气象条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612815045055af
原文节选
第十七条（节选）　县级以上气象主管部门所属的气象台站对可能影响当地的大风、寒潮、霜冻、冰雹和暴雨（雪）等灾害性天气，应当及时报告当地人民政府，
及时办理
-/
def check_01531b6967f5_17 : Rule := ⟨.time, "县级以上气象主管部门所属的气象台站对可能影响当地的大风、寒潮、霜冻、冰雹和暴雨（雪）等灾害性天气，", "及时", "报告当地人民政府"⟩
theorem rule_01531b6967f5_17 (e : Evidence) :
    review check_01531b6967f5_17 e = .complete ↔ fulfilled check_01531b6967f5_17 e :=
  complete_iff check_01531b6967f5_17 e
example : tests check_01531b6967f5_17 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《山西省气象条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612815045055af
原文节选
第十八条（节选）　气象灾害发生后，当地人民政府和有关主管部门应当及时采取抢救措施，
及时办理
-/
def check_01531b6967f5_18 : Rule := ⟨.time, "气象灾害发生后，当地人民政府和有关主管部门", "及时", "采取抢救措施"⟩
theorem rule_01531b6967f5_18 (e : Evidence) :
    review check_01531b6967f5_18 e = .complete ↔ fulfilled check_01531b6967f5_18 e :=
  complete_iff check_01531b6967f5_18 e
example : tests check_01531b6967f5_18 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《山西省气象灾害防御条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f8e0a53988
原文节选
第二十条（节选）　县级以上人民政府指定的广播、电视、报纸、网站等媒体和通信运营单位，应当及时向社会播发当地气象主管机构所属的气象台（站）提供的适时灾害性天气警报、预警信号。
及时办理
-/
def check_19e7972f0834_20 : Rule := ⟨.time, "县级以上人民政府指定的广播、电视、报纸、网站等媒体和通信运营单位，", "及时", "向社会播发当地气象主管机构所属的气象台（站）提供的适时灾害性天气警报、预警信号"⟩
theorem rule_19e7972f0834_20 (e : Evidence) :
    review check_19e7972f0834_20 e = .complete ↔ fulfilled check_19e7972f0834_20 e :=
  complete_iff check_19e7972f0834_20 e
example : tests check_19e7972f0834_20 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《山西省水污染防治条例》
https://flk.npc.gov.cn/detail?id=ff80808172b5f6e30172f88a10281cd9
原文节选
第四十八条（节选）　县级以上人民政府水行政、生态环境、住房和城乡建设、卫生健康等部门，应当定期公布饮用水水源、水质等信息。
周期办理
-/
def check_13905b1b4cad_48 : Rule := ⟨.period, "县级以上人民政府水行政、生态环境、住房和城乡建设、卫生健康等部门，", "定期", "公布饮用水水源、水质等信息"⟩
theorem rule_13905b1b4cad_48 (e : Evidence) :
    review check_13905b1b4cad_48 e = .complete ↔ fulfilled check_13905b1b4cad_48 e :=
  complete_iff check_13905b1b4cad_48 e
example : tests check_13905b1b4cad_48 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《山西省河道管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818a1cb709018a630a77e4529e
原文节选
第二十二条（节选）　山区河道有山体滑坡、崩岸、泥石流等自然灾害的河段，水行政主管部门应当会同自然资源、交通运输等部门加强监测。
会同办理
-/
def check_5fd285067b00_22 : Rule := ⟨.joint, "山区河道有山体滑坡、崩岸、泥石流等自然灾害的河段，水行政主管部门", "会同自然资源、交通运输等部门", "加强监测"⟩
theorem rule_5fd285067b00_22 (e : Evidence) :
    review check_5fd285067b00_22 e = .complete ↔ fulfilled check_5fd285067b00_22 e :=
  complete_iff check_5fd285067b00_22 e
example : tests check_5fd285067b00_22 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《山西省法律援助条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601941a91794273a6
原文节选
第三十二条（节选）　依法设立的法律援助基金会接受社会组织和个人的捐助，捐助资金的使用情况应当定期向社会公开，
周期办理
-/
def check_5b0efa5aada2_32 : Rule := ⟨.period, "依法设立的法律援助基金会接受社会组织和个人的捐助，捐助资金的使用情况", "定期", "向社会公开"⟩
theorem rule_5b0efa5aada2_32 (e : Evidence) :
    review check_5b0efa5aada2_32 e = .complete ↔ fulfilled check_5b0efa5aada2_32 e :=
  complete_iff check_5b0efa5aada2_32 e
example : tests check_5b0efa5aada2_32 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《山西省消防条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760196adf5aba039f1
原文节选
第十条（节选）　对在消防工作中作出突出贡献的单位和个人，应当按照国家和省有关规定给予表彰和奖励。
依指定依据办理
-/
def check_926a84e4ae54_10 : Rule := ⟨.basis, "对在消防工作中作出突出贡献的单位和个人，", "按照国家和省有关规定", "给予表彰和奖励"⟩
theorem rule_926a84e4ae54_10 (e : Evidence) :
    review check_926a84e4ae54_10 e = .complete ↔ fulfilled check_926a84e4ae54_10 e :=
  complete_iff check_926a84e4ae54_10 e
example : tests check_926a84e4ae54_10 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《山西省消防条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760196adf5aba039f1
原文节选
第三十三条（节选）　供电企业发现超负荷用电、违规拉线接电或者其他危害用电安全可能引发火灾事故的行为，应当及时予以制止。
及时办理
-/
def check_926a84e4ae54_33 : Rule := ⟨.time, "供电企业发现超负荷用电、违规拉线接电或者其他危害用电安全可能引发火灾事故的行为，", "及时", "予以制止"⟩
theorem rule_926a84e4ae54_33 (e : Evidence) :
    review check_926a84e4ae54_33 e = .complete ↔ fulfilled check_926a84e4ae54_33 e :=
  complete_iff check_926a84e4ae54_33 e
example : tests check_926a84e4ae54_33 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《山西省消防条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760196adf5aba039f1
原文节选
第三十六条（节选）　容易造成群死群伤火灾的人员密集场所、易燃易爆单位和高层、地下公共建筑等火灾高危单位，应当按照国家规定参加火灾公众责任保险。
依指定依据办理
-/
def check_926a84e4ae54_36 : Rule := ⟨.basis, "容易造成群死群伤火灾的人员密集场所、易燃易爆单位和高层、地下公共建筑等火灾高危单位，", "按照国家规定", "参加火灾公众责任保险"⟩
theorem rule_926a84e4ae54_36 (e : Evidence) :
    review check_926a84e4ae54_36 e = .complete ↔ fulfilled check_926a84e4ae54_36 e :=
  complete_iff check_926a84e4ae54_36 e
example : tests check_926a84e4ae54_36 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《山西省消防条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760196adf5aba039f1
原文节选
第五十条（节选）　国家综合性消防救援队、专职消防队接到火警，必须立即赶赴火灾现场，
立即办理
-/
def check_926a84e4ae54_50 : Rule := ⟨.time, "国家综合性消防救援队、专职消防队接到火警，", "立即", "赶赴火灾现场"⟩
theorem rule_926a84e4ae54_50 (e : Evidence) :
    review check_926a84e4ae54_50 e = .complete ↔ fulfilled check_926a84e4ae54_50 e :=
  complete_iff check_926a84e4ae54_50 e
example : tests check_926a84e4ae54_50 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《山西省消防条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760196adf5aba039f1
原文节选
第五十七条（节选）　消防救援机构和其他负有消防安全监督管理职责的部门应当向社会公开消防监督检查的结果；
社会公开
-/
def check_926a84e4ae54_57 : Rule := ⟨.publicNotice, "消防救援机构和其他负有消防安全监督管理职责的部门", "向社会", "公开消防监督检查的结果"⟩
theorem rule_926a84e4ae54_57 (e : Evidence) :
    review check_926a84e4ae54_57 e = .complete ↔ fulfilled check_926a84e4ae54_57 e :=
  complete_iff check_926a84e4ae54_57 e
example : tests check_926a84e4ae54_57 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《山西省燃气管理条例》
https://flk.npc.gov.cn/detail?id=ff80818180adcc8a0180df819f3770d0
原文节选
第四十五条（节选）　燃气经营企业接到报告后，应当及时进行处置，
及时办理
-/
def check_4af4c06e380b_45 : Rule := ⟨.time, "燃气经营企业接到报告后，", "及时", "进行处置"⟩
theorem rule_4af4c06e380b_45 (e : Evidence) :
    review check_4af4c06e380b_45 e = .complete ↔ fulfilled check_4af4c06e380b_45 e :=
  complete_iff check_4af4c06e380b_45 e
example : tests check_4af4c06e380b_45 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《山西省物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819c46f9bb019cb1b1dd3e5694
原文节选
第二十一条（节选）　物业管理委员会履职情况、成员的基本信息、业主代表的物业费交纳情况，应当每年在物业服务区域内显著位置公示。
逐年办理
-/
def check_17b1f4937134_21 : Rule := ⟨.period, "物业管理委员会履职情况、成员的基本信息、业主代表的物业费交纳情况，", "每年", "在物业服务区域内显著位置公示"⟩
theorem rule_17b1f4937134_21 (e : Evidence) :
    review check_17b1f4937134_21 e = .complete ↔ fulfilled check_17b1f4937134_21 e :=
  complete_iff check_17b1f4937134_21 e
example : tests check_17b1f4937134_21 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《山西省生态环境保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819c46fcc5019cb18ff32b6bb1
原文节选
第三十条（节选）　县级以上人民政府应当每年向本级人民代表大会或者人民代表大会常务委员会报告生态环境状况和生态环境保护目标完成情况，
逐年办理
-/
def check_56943767deaf_30 : Rule := ⟨.period, "县级以上人民政府", "每年", "向本级人民代表大会或者人民代表大会常务委员会报告生态环境状况和生态环境保护目标完成情况"⟩
theorem rule_56943767deaf_30 (e : Evidence) :
    review check_56943767deaf_30 e = .complete ↔ fulfilled check_56943767deaf_30 e :=
  complete_iff check_56943767deaf_30 e
example : tests check_56943767deaf_30 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《山西省电力设施保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e34db5224e
原文节选
第十三条（节选）　电力设施建设项目规划确定后，电力设施建设单位应当及时通知电力管理部门，
及时办理
-/
def check_4992678c1e0e_13 : Rule := ⟨.time, "电力设施建设项目规划确定后，电力设施建设单位", "及时", "通知电力管理部门"⟩
theorem rule_4992678c1e0e_13 (e : Evidence) :
    review check_4992678c1e0e_13 e = .complete ↔ fulfilled check_4992678c1e0e_13 e :=
  complete_iff check_4992678c1e0e_13 e
example : tests check_4992678c1e0e_13 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《山西省知识产权保护工作条例》
https://flk.npc.gov.cn/detail?id=ff8081817b338e72017b37d6a1290827
原文节选
第三十二条（节选）　展会主办单位或者承办单位发现参展产品涉嫌侵权，参展方无法在限定时间内证明未侵权的，展会主办单位或者承办单位应当及时要求参展方撤下参展产品，
及时办理
-/
def check_89a4654f3225_32 : Rule := ⟨.time, "展会主办单位或者承办单位发现参展产品涉嫌侵权，参展方无法在限定时间内证明未侵权的，展会主办单位或者承办单位", "及时", "要求参展方撤下参展产品"⟩
theorem rule_89a4654f3225_32 (e : Evidence) :
    review check_89a4654f3225_32 e = .complete ↔ fulfilled check_89a4654f3225_32 e :=
  complete_iff check_89a4654f3225_32 e
example : tests check_89a4654f3225_32 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《山西省矿产资源管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612815006955aa
原文节选
第三十四条（节选）　采矿权人应当按时将矿产资源开发利用及矿产储量变动情况、地质灾害防治情况及采矿权使用费、采矿权价款和矿产资源补偿费的缴纳情况，
按时办理
-/
def check_d758c040305c_34 : Rule := ⟨.time, "采矿权人", "按时", "将矿产资源开发利用及矿产储量变动情况、地质灾害防治情况及采矿权使用费、采矿权价款和矿产资源补偿费的缴纳情况"⟩
theorem rule_d758c040305c_34 (e : Evidence) :
    review check_d758c040305c_34 e = .complete ↔ fulfilled check_d758c040305c_34 e :=
  complete_iff check_d758c040305c_34 e
example : tests check_d758c040305c_34 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《山西省禁牧轮牧休牧条例》
https://flk.npc.gov.cn/detail?id=ff80818186024df301860fca3f835863
原文节选
第八条（节选）　县级人民政府应当及时向社会公布禁牧区、轮牧区和休牧区，
及时办理
-/
def check_7b8bf3112d48_8 : Rule := ⟨.time, "县级人民政府", "及时", "向社会公布禁牧区、轮牧区和休牧区"⟩
theorem rule_7b8bf3112d48_8 (e : Evidence) :
    review check_7b8bf3112d48_8 e = .complete ↔ fulfilled check_7b8bf3112d48_8 e :=
  complete_iff check_7b8bf3112d48_8 e
example : tests check_7b8bf3112d48_8 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《山西省禁牧轮牧休牧条例》
https://flk.npc.gov.cn/detail?id=ff80818186024df301860fca3f835863
原文节选
第十九条（节选）　对接到的举报，应当及时核实处理。
及时办理
-/
def check_7b8bf3112d48_19 : Rule := ⟨.time, "对接到的举报，", "及时", "核实处理"⟩
theorem rule_7b8bf3112d48_19 (e : Evidence) :
    review check_7b8bf3112d48_19 e = .complete ↔ fulfilled check_7b8bf3112d48_19 e :=
  complete_iff check_7b8bf3112d48_19 e
example : tests check_7b8bf3112d48_19 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《山西省突发事件应对条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f5767f35ab
原文节选
第三十五条（节选）　一般、较大突发事件可能演化为重大、特别重大突发事件，或者本级人民政府认为难以应对的，应当及时报告上一级人民政府，
及时办理
-/
def check_3b529a425401_35 : Rule := ⟨.time, "一般、较大突发事件可能演化为重大、特别重大突发事件，或者本级人民政府认为难以应对的，", "及时", "报告上一级人民政府"⟩
theorem rule_3b529a425401_35 (e : Evidence) :
    review check_3b529a425401_35 e = .complete ↔ fulfilled check_3b529a425401_35 e :=
  complete_iff check_3b529a425401_35 e
example : tests check_3b529a425401_35 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《山西省粮食安全保障条例》
https://flk.npc.gov.cn/detail?id=ff80818199614c1a01997aae628445b5
原文节选
第三十九条（节选）　粮食应急状态消除后，启动粮食应急预案的人民政府应当及时终止实施应急处置措施，
及时办理
-/
def check_1921ee1cca1e_39 : Rule := ⟨.time, "粮食应急状态消除后，启动粮食应急预案的人民政府", "及时", "终止实施应急处置措施"⟩
theorem rule_1921ee1cca1e_39 (e : Evidence) :
    review check_1921ee1cca1e_39 e = .complete ↔ fulfilled check_1921ee1cca1e_39 e :=
  complete_iff check_1921ee1cca1e_39 e
example : tests check_1921ee1cca1e_39 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《山西省统计条例》
https://flk.npc.gov.cn/detail?id=ff808181799df6140179b1ebdd9e328d
原文节选
第二十六条（节选）　县级以上人民政府统计机构实施监督检查时，有关单位和个人应当如实反映情况，
如实提供
-/
def check_53e5fc70fc1e_26 : Rule := ⟨.truthful, "县级以上人民政府统计机构实施监督检查时，有关单位和个人", "如实", "反映情况"⟩
theorem rule_53e5fc70fc1e_26 (e : Evidence) :
    review check_53e5fc70fc1e_26 e = .complete ↔ fulfilled check_53e5fc70fc1e_26 e :=
  complete_iff check_53e5fc70fc1e_26 e
example : tests check_53e5fc70fc1e_26 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《山西省计算机信息系统安全保护条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0192f4f91f2e38de
原文节选
第二十二条（节选）　计算机信息系统发生危害国家安全、社会秩序、公共利益等突发事件时，运营、使用单位应当及时向公安机关或者国家安全机关报告，
及时办理
-/
def check_8412fa87a1a9_22 : Rule := ⟨.time, "计算机信息系统发生危害国家安全、社会秩序、公共利益等突发事件时，运营、使用单位", "及时", "向公安机关或者国家安全机关报告"⟩
theorem rule_8412fa87a1a9_22 (e : Evidence) :
    review check_8412fa87a1a9_22 e = .complete ↔ fulfilled check_8412fa87a1a9_22 e :=
  complete_iff check_8412fa87a1a9_22 e
example : tests check_8412fa87a1a9_22 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《山西省邮政条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612815d2e9569a
原文节选
第三十四条（节选）　邮政企业、快递企业应当按照国家有关规定向省邮政管理机构上报有关经营情况和资料。
依指定依据办理
-/
def check_0a109722ec7b_34 : Rule := ⟨.basis, "邮政企业、快递企业", "按照国家有关规定", "向省邮政管理机构上报有关经营情况和资料"⟩
theorem rule_0a109722ec7b_34 (e : Evidence) :
    review check_0a109722ec7b_34 e = .complete ↔ fulfilled check_0a109722ec7b_34 e :=
  complete_iff check_0a109722ec7b_34 e
example : tests check_0a109722ec7b_34 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《山西省预算审查监督条例》
https://flk.npc.gov.cn/detail?id=ff8081817dc68c03017dc7675f5b04ab
原文节选
第二十四条（节选）　县级以上人民代表大会常务委员会对预算执行情况报告、专项工作报告的审议意见，本级人民政府应当及时研究处理，
及时办理
-/
def check_b4b156ea0d40_24 : Rule := ⟨.time, "县级以上人民代表大会常务委员会对预算执行情况报告、专项工作报告的审议意见，本级人民政府", "及时", "研究处理"⟩
theorem rule_b4b156ea0d40_24 (e : Evidence) :
    review check_b4b156ea0d40_24 e = .complete ↔ fulfilled check_b4b156ea0d40_24 e :=
  complete_iff check_b4b156ea0d40_24 e
example : tests check_b4b156ea0d40_24 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《山西省预防未成年人犯罪条例》
https://flk.npc.gov.cn/detail?id=ff808181a0bc9b0a01a12f8564fc5be0
原文节选
第十三条（节选）　法治副校长应当每年在任职学校承担或者组织落实不少于四课时、以法治实践教育为主的法治教育。
逐年办理
-/
def check_e2e5ce352c7f_13 : Rule := ⟨.period, "法治副校长", "每年", "在任职学校承担或者组织落实不少于四课时、以法治实践教育为主的法治教育"⟩
theorem rule_e2e5ce352c7f_13 (e : Evidence) :
    review check_e2e5ce352c7f_13 e = .complete ↔ fulfilled check_e2e5ce352c7f_13 e :=
  complete_iff check_e2e5ce352c7f_13 e
example : tests check_e2e5ce352c7f_13 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《山西省风景名胜区条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127fa41363b07
原文节选
第三十四条（节选）　工程竣工后，施工单位应当及时清理现场，
及时办理
-/
def check_3b799e172a21_34 : Rule := ⟨.time, "工程竣工后，施工单位", "及时", "清理现场"⟩
theorem rule_3b799e172a21_34 (e : Evidence) :
    review check_3b799e172a21_34 e = .complete ↔ fulfilled check_3b799e172a21_34 e :=
  complete_iff check_3b799e172a21_34 e
example : tests check_3b799e172a21_34 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《山西省食品小作坊小经营店小摊点管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817cea66e8017d029181675468
原文节选
第十四条（节选）　食品小作坊、小经营店和小摊点的从业人员应当每年进行健康检查，
逐年办理
-/
def check_e87f9fb5337d_14 : Rule := ⟨.period, "食品小作坊、小经营店和小摊点的从业人员", "每年", "进行健康检查"⟩
theorem rule_e87f9fb5337d_14 (e : Evidence) :
    review check_e87f9fb5337d_14 e = .complete ↔ fulfilled check_e87f9fb5337d_14 e :=
  complete_iff check_e87f9fb5337d_14 e
example : tests check_e87f9fb5337d_14 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《山西省高速公路管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601941a86f66f7311
原文节选
第十一条（节选）　发现高速公路出现坍塌、坑漕、水毁、隆起等损毁，交通信号灯、交通标志、交通标线等交通设施损毁、灭失或者有影响交通安全的障碍物的，应当及时设置警示标志，
及时办理
-/
def check_bc3d1024eb4a_11 : Rule := ⟨.time, "发现高速公路出现坍塌、坑漕、水毁、隆起等损毁，交通信号灯、交通标志、交通标线等交通设施损毁、灭失或者有影响交通安全的障碍物的，", "及时", "设置警示标志"⟩
theorem rule_bc3d1024eb4a_11 (e : Evidence) :
    review check_bc3d1024eb4a_11 e = .complete ↔ fulfilled check_bc3d1024eb4a_11 e :=
  complete_iff check_bc3d1024eb4a_11 e
example : tests check_bc3d1024eb4a_11 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《山西省高速公路管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601941a86f66f7311
原文节选
第三十四条（节选）　造成高速公路路产损坏的单位和个人，应当及时报告省高速公路综合行政执法机构并接受调查处理。
及时办理
-/
def check_bc3d1024eb4a_34 : Rule := ⟨.time, "造成高速公路路产损坏的单位和个人，", "及时", "报告省高速公路综合行政执法机构并接受调查处理"⟩
theorem rule_bc3d1024eb4a_34 (e : Evidence) :
    review check_bc3d1024eb4a_34 e = .complete ↔ fulfilled check_bc3d1024eb4a_34 e :=
  complete_iff check_bc3d1024eb4a_34 e
example : tests check_bc3d1024eb4a_34 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《山西省高速公路管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601941a86f66f7311
原文节选
第四十七条（节选）　高速公路出现损毁、恶劣气象条件或者重大交通事故等严重影响车辆安全通行的情形时，高速公路经营者、省高速公路综合行政执法机构和省公安机关交通管理部门应当及时相互通报，
及时办理
-/
def check_bc3d1024eb4a_47 : Rule := ⟨.time, "高速公路出现损毁、恶劣气象条件或者重大交通事故等严重影响车辆安全通行的情形时，高速公路经营者、省高速公路综合行政执法机构和省公安机关交通管理部门", "及时", "相互通报"⟩
theorem rule_bc3d1024eb4a_47 (e : Evidence) :
    review check_bc3d1024eb4a_47 e = .complete ↔ fulfilled check_bc3d1024eb4a_47 e :=
  complete_iff check_bc3d1024eb4a_47 e
example : tests check_bc3d1024eb4a_47 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement

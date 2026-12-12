import LocalLaw.Procedure

/- 定义依次保存核对方式、义务词前的原文、程序限定和行为。前文为空时主体须从上下文确定。
先按完整条文核对主体、适用条件、例外及义务是否已到履行时点。done 只记录行为本身。
时间要求按原文核实，不能把“及时”换算成固定天数。定期和每年按本次选定的一个周期核对。
书面、如实、会同、公开及指定依据分别取证。免费和无偿仅就是否收费核对，未知金额保留待核。
引文止于逗号时只核对该段，后续要求未在此展开。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Procedure

/- 《福州市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b019666ba2eb74c11
原文节选
第五十条（节选）　法规公布后，法规文本以及草案的说明、审议结果报告等，应当及时在常务委员会公报和福州人大网、《福州日报》上刊载，
及时办理
-/
def check_9a18f0e06cd7_50 : Rule := ⟨.time, "法规公布后，法规文本以及草案的说明、审议结果报告等，", "及时", "在常务委员会公报和福州人大网、《福州日报》上刊载"⟩
theorem rule_9a18f0e06cd7_50 (e : Evidence) :
    review check_9a18f0e06cd7_50 e = .complete ↔ fulfilled check_9a18f0e06cd7_50 e :=
  complete_iff check_9a18f0e06cd7_50 e
example : tests check_9a18f0e06cd7_50 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《福州市人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=ff8081818793d8520187bca3d44752c4
原文节选
第六十五条（节选）　市人民代表大会通过的报告、地方性法规、决定、决议以及选举结果等，应当及时在常务委员会公报、福州人大网站和福州日报等主要媒体上刊载。
及时办理
-/
def check_89354d4785b3_65 : Rule := ⟨.time, "市人民代表大会通过的报告、地方性法规、决定、决议以及选举结果等，", "及时", "在常务委员会公报、福州人大网站和福州日报等主要媒体上刊载"⟩
theorem rule_89354d4785b3_65 (e : Evidence) :
    review check_89354d4785b3_65 e = .complete ↔ fulfilled check_89354d4785b3_65 e :=
  complete_iff check_89354d4785b3_65 e
example : tests check_89354d4785b3_65 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《福州市人民防空警报设施管理办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161286465a72356
原文节选
第五条（节选）　市、县（市）人民防空主管部门应当会同规划行政主管部门编制本行政区域警报设施建设规划，
会同办理
-/
def check_1e290012bfb2_5 : Rule := ⟨.joint, "市、县（市）人民防空主管部门", "会同规划行政主管部门", "编制本行政区域警报设施建设规划"⟩
theorem rule_1e290012bfb2_5 (e : Evidence) :
    review check_1e290012bfb2_5 e = .complete ↔ fulfilled check_1e290012bfb2_5 e :=
  complete_iff check_1e290012bfb2_5 e
example : tests check_1e290012bfb2_5 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《福州市全域治水条例》
https://flk.npc.gov.cn/detail?id=ff8081818e750bc6018f0a3a7cf06f6a
原文节选
第十五条（节选）　水利工程产权所有者或者管理者应当定期进行水利工程安全巡查，
周期办理
-/
def check_7b43cc60864e_15 : Rule := ⟨.period, "水利工程产权所有者或者管理者", "定期", "进行水利工程安全巡查"⟩
theorem rule_7b43cc60864e_15 (e : Evidence) :
    review check_7b43cc60864e_15 e = .complete ↔ fulfilled check_7b43cc60864e_15 e :=
  complete_iff check_7b43cc60864e_15 e
example : tests check_7b43cc60864e_15 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《福州市全域治水条例》
https://flk.npc.gov.cn/detail?id=ff8081818e750bc6018f0a3a7cf06f6a
原文节选
第二十二条（节选）　旱情解除后，应当立即停止截水行为、拆除截水设施，
立即办理
-/
def check_7b43cc60864e_22 : Rule := ⟨.time, "旱情解除后，", "立即", "停止截水行为、拆除截水设施"⟩
theorem rule_7b43cc60864e_22 (e : Evidence) :
    review check_7b43cc60864e_22 e = .complete ↔ fulfilled check_7b43cc60864e_22 e :=
  complete_iff check_7b43cc60864e_22 e
example : tests check_7b43cc60864e_22 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《福州市全域治水条例》
https://flk.npc.gov.cn/detail?id=ff8081818e750bc6018f0a3a7cf06f6a
原文节选
第三十六条（节选）　海事管理机构应当会同其他有关部门加强对该水域危险化学品运输的监管。
会同办理
-/
def check_7b43cc60864e_36 : Rule := ⟨.joint, "海事管理机构", "会同其他有关部门", "加强对该水域危险化学品运输的监管"⟩
theorem rule_7b43cc60864e_36 (e : Evidence) :
    review check_7b43cc60864e_36 e = .complete ↔ fulfilled check_7b43cc60864e_36 e :=
  complete_iff check_7b43cc60864e_36 e
example : tests check_7b43cc60864e_36 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《福州市古树名木保护管理办法》
https://flk.npc.gov.cn/detail?id=ff8081818c24df58018c67bc129369c9
原文节选
第九条（节选）　市人民政府应当按照相关规定对保护古树名木成绩显著的单位或者个人，
依指定依据办理
-/
def check_b3096f3b2d62_9 : Rule := ⟨.basis, "市人民政府", "按照相关规定", "对保护古树名木成绩显著的单位或者个人"⟩
theorem rule_b3096f3b2d62_9 (e : Evidence) :
    review check_b3096f3b2d62_9 e = .complete ↔ fulfilled check_b3096f3b2d62_9 e :=
  complete_iff check_b3096f3b2d62_9 e
example : tests check_b3096f3b2d62_9 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《福州市古树名木保护管理办法》
https://flk.npc.gov.cn/detail?id=ff8081818c24df58018c67bc129369c9
原文节选
第十九条（节选）　古树名木主管部门接到养护责任人报告，应当及时组织现场调查、查明情况、分析原因。
及时办理
-/
def check_b3096f3b2d62_19 : Rule := ⟨.time, "古树名木主管部门接到养护责任人报告，", "及时", "组织现场调查、查明情况、分析原因"⟩
theorem rule_b3096f3b2d62_19 (e : Evidence) :
    review check_b3096f3b2d62_19 e = .complete ↔ fulfilled check_b3096f3b2d62_19 e :=
  complete_iff check_b3096f3b2d62_19 e
example : tests check_b3096f3b2d62_19 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《福州市城市公园管理办法》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612864a98b239a
原文节选
第七条（节选）　市园林绿化主管部门应当会同市城乡规划、国土资源行政主管部门划定公园建设规划预留用地绿线，
会同办理
-/
def check_db2744900f6b_7 : Rule := ⟨.joint, "市园林绿化主管部门", "会同市城乡规划、国土资源行政主管部门", "划定公园建设规划预留用地绿线"⟩
theorem rule_db2744900f6b_7 (e : Evidence) :
    review check_db2744900f6b_7 e = .complete ↔ fulfilled check_db2744900f6b_7 e :=
  complete_iff check_db2744900f6b_7 e
example : tests check_db2744900f6b_7 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《福州市城市公园管理办法》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612864a98b239a
原文节选
第十九条（节选）　在公园内组织开展大型群众性文体活动的，活动组织者应当按照有关规定报公安机关批准。
依指定依据办理
-/
def check_db2744900f6b_19 : Rule := ⟨.basis, "在公园内组织开展大型群众性文体活动的，活动组织者", "按照有关规定", "报公安机关批准"⟩
theorem rule_db2744900f6b_19 (e : Evidence) :
    review check_db2744900f6b_19 e = .complete ↔ fulfilled check_db2744900f6b_19 e :=
  complete_iff check_db2744900f6b_19 e
example : tests check_db2744900f6b_19 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《福州市城市养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818b2884d0018b4237592e5f15
原文节选
第八条（节选）　市城市管理部门应当向社会公布投诉举报方式。
社会公开
-/
def check_a9d12d9a9870_8 : Rule := ⟨.publicNotice, "市城市管理部门", "向社会", "公布投诉举报方式"⟩
theorem rule_a9d12d9a9870_8 (e : Evidence) :
    review check_a9d12d9a9870_8 e = .complete ↔ fulfilled check_a9d12d9a9870_8 e :=
  complete_iff check_a9d12d9a9870_8 e
example : tests check_a9d12d9a9870_8 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《福州市城市养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818b2884d0018b4237592e5f15
原文节选
第二十三条（节选）　从事犬只饲养、经营、收容、救助等活动的单位和个人，发现犬只感染或者疑似感染狂犬病等疫病的，应当立即向所在地农业农村部门或者动物疫病预防控制机构报告，
立即办理
-/
def check_a9d12d9a9870_23 : Rule := ⟨.time, "从事犬只饲养、经营、收容、救助等活动的单位和个人，发现犬只感染或者疑似感染狂犬病等疫病的，", "立即", "向所在地农业农村部门或者动物疫病预防控制机构报告"⟩
theorem rule_a9d12d9a9870_23 (e : Evidence) :
    review check_a9d12d9a9870_23 e = .complete ↔ fulfilled check_a9d12d9a9870_23 e :=
  complete_iff check_a9d12d9a9870_23 e
example : tests check_a9d12d9a9870_23 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《福州市城市养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818b2884d0018b4237592e5f15
原文节选
第三十条（节选）　犬只伤害他人的，养犬人应当立即将伤者送至医疗机构诊治，
立即办理
-/
def check_a9d12d9a9870_30 : Rule := ⟨.time, "犬只伤害他人的，养犬人", "立即", "将伤者送至医疗机构诊治"⟩
theorem rule_a9d12d9a9870_30 (e : Evidence) :
    review check_a9d12d9a9870_30 e = .complete ↔ fulfilled check_a9d12d9a9870_30 e :=
  complete_iff check_a9d12d9a9870_30 e
example : tests check_a9d12d9a9870_30 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《福州市城市排水设施建设与管理办法》
https://flk.npc.gov.cn/detail?id=ff808181a1440cda01a18002f3430f6b
原文节选
第十八条（节选）　因意外事故致使有毒、有害或易燃、易爆的污水、污物流入城市公共排水设施的，应当立即报告排水设施行政主管部门，
立即办理
-/
def check_148c18c0bd02_18 : Rule := ⟨.time, "因意外事故致使有毒、有害或易燃、易爆的污水、污物流入城市公共排水设施的，", "立即", "报告排水设施行政主管部门"⟩
theorem rule_148c18c0bd02_18 (e : Evidence) :
    review check_148c18c0bd02_18 e = .complete ↔ fulfilled check_148c18c0bd02_18 e :=
  complete_iff check_148c18c0bd02_18 e
example : tests check_148c18c0bd02_18 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《福州市大气污染防治办法》
https://flk.npc.gov.cn/detail?id=ff808181a144173201a17ffed1be471b
原文节选
第二十七条（节选）　公共交通营运车辆应当定期更换符合要求的机动车污染控制装置。
周期办理
-/
def check_d6b2df6b6a33_27 : Rule := ⟨.period, "公共交通营运车辆", "定期", "更换符合要求的机动车污染控制装置"⟩
theorem rule_d6b2df6b6a33_27 (e : Evidence) :
    review check_d6b2df6b6a33_27 e = .complete ↔ fulfilled check_d6b2df6b6a33_27 e :=
  complete_iff check_d6b2df6b6a33_27 e
example : tests check_d6b2df6b6a33_27 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《福州市广播电视设施建设与管理若干规定》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161286370282279
原文节选
第十三条（节选）　用户应当按时缴纳维护收视费。
按时办理
-/
def check_30e244866e2f_13 : Rule := ⟨.time, "用户", "按时", "缴纳维护收视费"⟩
theorem rule_30e244866e2f_13 (e : Evidence) :
    review check_30e244866e2f_13 e = .complete ↔ fulfilled check_30e244866e2f_13 e :=
  complete_iff check_30e244866e2f_13 e
example : tests check_30e244866e2f_13 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《福州市户外广告设置管理办法》
https://flk.npc.gov.cn/detail?id=ff80818179faa812017a2df58c6642fe
原文节选
第三十一条（节选）　在橙色、红色气象灾害预警信号期间，设置人应当及时对户外广告设施进行安全检查，
及时办理
-/
def check_b3f0046e0a4e_31 : Rule := ⟨.time, "在橙色、红色气象灾害预警信号期间，设置人", "及时", "对户外广告设施进行安全检查"⟩
theorem rule_b3f0046e0a4e_31 (e : Evidence) :
    review check_b3f0046e0a4e_31 e = .complete ↔ fulfilled check_b3f0046e0a4e_31 e :=
  complete_iff check_b3f0046e0a4e_31 e
example : tests check_b3f0046e0a4e_31 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《福州市户外广告设置管理办法》
https://flk.npc.gov.cn/detail?id=ff80818179faa812017a2df58c6642fe
原文节选
第三十二条（节选）　经安全检测不合格的，设置人应当立即整修或者拆除。
立即办理
-/
def check_b3f0046e0a4e_32 : Rule := ⟨.time, "经安全检测不合格的，设置人", "立即", "整修或者拆除"⟩
theorem rule_b3f0046e0a4e_32 (e : Evidence) :
    review check_b3f0046e0a4e_32 e = .complete ↔ fulfilled check_b3f0046e0a4e_32 e :=
  complete_iff check_b3f0046e0a4e_32 e
example : tests check_b3f0046e0a4e_32 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《福州市摩崖石刻保护规定》
https://flk.npc.gov.cn/detail?id=ff808181927f09310193f7e0e83054ab
原文节选
第十七条（节选）　在巡查中，发现摩崖石刻存在开裂、风化、渗水等情形的，应当及时采取抢救性保护措施。
及时办理
-/
def check_f727615c6232_17 : Rule := ⟨.time, "在巡查中，发现摩崖石刻存在开裂、风化、渗水等情形的，", "及时", "采取抢救性保护措施"⟩
theorem rule_f727615c6232_17 (e : Evidence) :
    review check_f727615c6232_17 e = .complete ↔ fulfilled check_f727615c6232_17 e :=
  complete_iff check_f727615c6232_17 e
example : tests check_f727615c6232_17 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《福州市摩崖石刻保护规定》
https://flk.npc.gov.cn/detail?id=ff808181927f09310193f7e0e83054ab
原文节选
第二十四条（节选）　摩崖石刻因自然因素造成其所在山体开裂、剥落，或者出现危及摩崖石刻本体安全的危岩体等情况时，摩崖石刻所在地县（市、区）人民政府应当及时组织开展抢救性保护。
及时办理
-/
def check_f727615c6232_24 : Rule := ⟨.time, "摩崖石刻因自然因素造成其所在山体开裂、剥落，或者出现危及摩崖石刻本体安全的危岩体等情况时，摩崖石刻所在地县（市、区）人民政府", "及时", "组织开展抢救性保护"⟩
theorem rule_f727615c6232_24 (e : Evidence) :
    review check_f727615c6232_24 e = .complete ↔ fulfilled check_f727615c6232_24 e :=
  complete_iff check_f727615c6232_24 e
example : tests check_f727615c6232_24 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《福州市气象灾害防御重点单位管理办法》
https://flk.npc.gov.cn/detail?id=ff8081819e48b493019ed54f0c020db2
原文节选
第六条（节选）　市、县（市、区）气象主管机构应当会同应急管理部门组织专家对重点单位建议名单进行评审。
会同办理
-/
def check_f0340ce2a788_6 : Rule := ⟨.joint, "市、县（市、区）气象主管机构", "会同应急管理部门", "组织专家对重点单位建议名单进行评审"⟩
theorem rule_f0340ce2a788_6 (e : Evidence) :
    review check_f0340ce2a788_6 e = .complete ↔ fulfilled check_f0340ce2a788_6 e :=
  complete_iff check_f0340ce2a788_6 e
example : tests check_f0340ce2a788_6 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《福州市水工程管理条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440bbc01a180040d210e69
原文节选
第二十条（节选）　市、县（市）区水行政主管部门及其有关单位应当定期对水工程安全运行状况进行检查，
周期办理
-/
def check_2a1923a44b40_20 : Rule := ⟨.period, "市、县（市）区水行政主管部门及其有关单位", "定期", "对水工程安全运行状况进行检查"⟩
theorem rule_2a1923a44b40_20 (e : Evidence) :
    review check_2a1923a44b40_20 e = .complete ↔ fulfilled check_2a1923a44b40_20 e :=
  complete_iff check_2a1923a44b40_20 e
example : tests check_2a1923a44b40_20 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《福州市海上丝绸之路史迹保护条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb64fa831301654605741902ea
原文节选
第二十一条（节选）　不属于文物或者历史建筑的非国有海丝史迹有损毁危险的，所在地县（市、区）人民政府应当及时组织修缮，
及时办理
-/
def check_04200050cec4_21 : Rule := ⟨.time, "不属于文物或者历史建筑的非国有海丝史迹有损毁危险的，所在地县（市、区）人民政府", "及时", "组织修缮"⟩
theorem rule_04200050cec4_21 (e : Evidence) :
    review check_04200050cec4_21 e = .complete ↔ fulfilled check_04200050cec4_21 e :=
  complete_iff check_04200050cec4_21 e
example : tests check_04200050cec4_21 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《福州市海上交通安全管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819150458d01916f1005c64dfb
原文节选
第三十二条（节选）　船舶所有人、经营人或者管理人对航行中失去控制或者遇有沉没危险的船舶，应当立即采取措施驶离或者拖离航道。
立即办理
-/
def check_229fb5a4feb6_32 : Rule := ⟨.time, "船舶所有人、经营人或者管理人对航行中失去控制或者遇有沉没危险的船舶，", "立即", "采取措施驶离或者拖离航道"⟩
theorem rule_229fb5a4feb6_32 (e : Evidence) :
    review check_229fb5a4feb6_32 e = .complete ↔ fulfilled check_229fb5a4feb6_32 e :=
  complete_iff check_229fb5a4feb6_32 e
example : tests check_229fb5a4feb6_32 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《福州市海上交通安全管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819150458d01916f1005c64dfb
原文节选
第四十二条（节选）　航标发生位移、损坏、灭失的，航标维护单位或者专用航标的所有人应当及时采取措施，
及时办理
-/
def check_229fb5a4feb6_42 : Rule := ⟨.time, "航标发生位移、损坏、灭失的，航标维护单位或者专用航标的所有人", "及时", "采取措施"⟩
theorem rule_229fb5a4feb6_42 (e : Evidence) :
    review check_229fb5a4feb6_42 e = .complete ↔ fulfilled check_229fb5a4feb6_42 e :=
  complete_iff check_229fb5a4feb6_42 e
example : tests check_229fb5a4feb6_42 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《福州市海上交通安全管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819150458d01916f1005c64dfb
原文节选
第四十六条（节选）　海警、海洋与渔业等有关单位对依法扣押的船舶，应当及时采取措施保障被扣押船舶的安全，
及时办理
-/
def check_229fb5a4feb6_46 : Rule := ⟨.time, "海警、海洋与渔业等有关单位对依法扣押的船舶，", "及时", "采取措施保障被扣押船舶的安全"⟩
theorem rule_229fb5a4feb6_46 (e : Evidence) :
    review check_229fb5a4feb6_46 e = .complete ↔ fulfilled check_229fb5a4feb6_46 e :=
  complete_iff check_229fb5a4feb6_46 e
example : tests check_229fb5a4feb6_46 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《福州市消防条例》
https://flk.npc.gov.cn/detail?id=ff808181927f09310193f7ef9c8c5601
原文节选
第三十条（节选）　在开展农村电网改造时，应当及时更换、改造老化的电气线路和设备，
及时办理
-/
def check_31bbeea1599a_30 : Rule := ⟨.time, "在开展农村电网改造时，", "及时", "更换、改造老化的电气线路和设备"⟩
theorem rule_31bbeea1599a_30 (e : Evidence) :
    review check_31bbeea1599a_30 e = .complete ↔ fulfilled check_31bbeea1599a_30 e :=
  complete_iff check_31bbeea1599a_30 e
example : tests check_31bbeea1599a_30 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《福州市消防条例》
https://flk.npc.gov.cn/detail?id=ff808181927f09310193f7ef9c8c5601
原文节选
第三十二条（节选）　历史文化街区、城市轨道交通、核电站等重要单位，应当按照国家和省的规定建立单位专职消防队。
依指定依据办理
-/
def check_31bbeea1599a_32 : Rule := ⟨.basis, "历史文化街区、城市轨道交通、核电站等重要单位，", "按照国家和省的规定", "建立单位专职消防队"⟩
theorem rule_31bbeea1599a_32 (e : Evidence) :
    review check_31bbeea1599a_32 e = .complete ↔ fulfilled check_31bbeea1599a_32 e :=
  complete_iff check_31bbeea1599a_32 e
example : tests check_31bbeea1599a_32 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《福州市烟花爆竹销售和燃放管理办法》
https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016dfb3c7aec030c
原文节选
第八条（节选）　在重大庆典活动和其他节日期间，需要举办焰火晚会或者其他大型焰火燃放活动的，应当依照有关规定报批后由市、县（市、区）人民政府予以公告。
依指定依据办理
-/
def check_4e10b88741b1_8 : Rule := ⟨.basis, "在重大庆典活动和其他节日期间，需要举办焰火晚会或者其他大型焰火燃放活动的，", "依照有关规定", "报批后由市、县（市、区）人民政府予以公告"⟩
theorem rule_4e10b88741b1_8 (e : Evidence) :
    review check_4e10b88741b1_8 e = .complete ↔ fulfilled check_4e10b88741b1_8 e :=
  complete_iff check_4e10b88741b1_8 e
example : tests check_4e10b88741b1_8 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《福州市物业管理若干规定》
https://flk.npc.gov.cn/detail?id=ff808181971b83ab01979fdff379088c
原文节选
第十四条（节选）　业主委员会由业主大会选举产生，业主委员会每届任期三至五年，业主委员会应当每年至少向业主大会报告一次工作。
逐年办理
-/
def check_e2cc5eec283e_14 : Rule := ⟨.period, "业主委员会由业主大会选举产生，业主委员会每届任期三至五年，业主委员会", "每年", "至少向业主大会报告一次工作"⟩
theorem rule_e2cc5eec283e_14 (e : Evidence) :
    review check_e2cc5eec283e_14 e = .complete ↔ fulfilled check_e2cc5eec283e_14 e :=
  complete_iff check_e2cc5eec283e_14 e
example : tests check_e2cc5eec283e_14 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《福州市结核病防治条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f6b0b13718
原文节选
第八条（节选）　卡介苗接种发生差错事故或者严重异常反应时，接种单位应当及时采取措施进行抢救和治疗，
及时办理
-/
def check_e0c2c02e092c_8 : Rule := ⟨.time, "卡介苗接种发生差错事故或者严重异常反应时，接种单位", "及时", "采取措施进行抢救和治疗"⟩
theorem rule_e0c2c02e092c_8 (e : Evidence) :
    review check_e0c2c02e092c_8 e = .complete ↔ fulfilled check_e0c2c02e092c_8 e :=
  complete_iff check_e0c2c02e092c_8 e
example : tests check_e0c2c02e092c_8 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《福州市老年教育促进规定》
https://flk.npc.gov.cn/detail?id=ff8081819db9d932019db9e8d4f700c4
原文节选
第十二条（节选）　老年教育机构应当向社会公布招生计划和招生简章，
社会公开
-/
def check_d7bf4fdee09a_12 : Rule := ⟨.publicNotice, "老年教育机构", "向社会", "公布招生计划和招生简章"⟩
theorem rule_d7bf4fdee09a_12 (e : Evidence) :
    review check_d7bf4fdee09a_12 e = .complete ↔ fulfilled check_d7bf4fdee09a_12 e :=
  complete_iff check_d7bf4fdee09a_12 e
example : tests check_d7bf4fdee09a_12 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《福州市轨道交通条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f4b9a834d9
原文节选
第四十四条（节选）　因节假日、大型群众活动等原因导致客流量上升的，轨道交通运营单位应当及时采取措施，
及时办理
-/
def check_c1c8ed7b74ac_44 : Rule := ⟨.time, "因节假日、大型群众活动等原因导致客流量上升的，轨道交通运营单位", "及时", "采取措施"⟩
theorem rule_c1c8ed7b74ac_44 (e : Evidence) :
    review check_c1c8ed7b74ac_44 e = .complete ↔ fulfilled check_c1c8ed7b74ac_44 e :=
  complete_iff check_c1c8ed7b74ac_44 e
example : tests check_c1c8ed7b74ac_44 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《福州市闽菜技艺文化保护规定》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281e864a5fe0
原文节选
第八条（节选）　市、县（市、区）商务行政主管部门应当会同文化、旅游、人力资源等行政主管部门加强闽菜技艺文化宣传，
会同办理
-/
def check_00618cc66b09_8 : Rule := ⟨.joint, "市、县（市、区）商务行政主管部门", "会同文化、旅游、人力资源等行政主管部门", "加强闽菜技艺文化宣传"⟩
theorem rule_00618cc66b09_8 (e : Evidence) :
    review check_00618cc66b09_8 e = .complete ↔ fulfilled check_00618cc66b09_8 e :=
  complete_iff check_00618cc66b09_8 e
example : tests check_00618cc66b09_8 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《福州市除四害条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f9b7d03a77
原文节选
第十三条（节选）　乡(镇)人民政府应当按照国家有关规定建设、改造公共厕所，
依指定依据办理
-/
def check_d4bce5fd1a53_13 : Rule := ⟨.basis, "乡(镇)人民政府", "按照国家有关规定", "建设、改造公共厕所"⟩
theorem rule_d4bce5fd1a53_13 (e : Evidence) :
    review check_d4bce5fd1a53_13 e = .complete ↔ fulfilled check_d4bce5fd1a53_13 e :=
  complete_iff check_d4bce5fd1a53_13 e
example : tests check_d4bce5fd1a53_13 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《福州市预防和查处窃电行为条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f9c1853a83
原文节选
第七条（节选）　用户发现用电计量装置损坏、丢失或者发生故障的，应当及时告知供电企业，
及时办理
-/
def check_3bb53ac0bd19_7 : Rule := ⟨.time, "用户发现用电计量装置损坏、丢失或者发生故障的，", "及时", "告知供电企业"⟩
theorem rule_3bb53ac0bd19_7 (e : Evidence) :
    review check_3bb53ac0bd19_7 e = .complete ↔ fulfilled check_3bb53ac0bd19_7 e :=
  complete_iff check_3bb53ac0bd19_7 e
example : tests check_3bb53ac0bd19_7 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《福州市风景名胜区管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127fe71f13f9a
原文节选
第十五条（节选）　工程结束后应当及时清理场地，
及时办理
-/
def check_f0449ff03fe0_15 : Rule := ⟨.time, "工程结束后", "及时", "清理场地"⟩
theorem rule_f0449ff03fe0_15 (e : Evidence) :
    review check_f0449ff03fe0_15 e = .complete ↔ fulfilled check_f0449ff03fe0_15 e :=
  complete_iff check_f0449ff03fe0_15 e
example : tests check_f0449ff03fe0_15 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《福州长乐国际机场保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127ed8d152d48
原文节选
第十三条（节选）　在机场净空障碍物限制面之外、距机场跑道中心15公里范围内，修建高于155米的建筑物或者设施，城乡规划行政主管部门在办理审批手续前应当书面征求机场管理机构的意见，
书面方式
-/
def check_e74110da441e_13 : Rule := ⟨.written, "在机场净空障碍物限制面之外、距机场跑道中心15公里范围内，修建高于155米的建筑物或者设施，城乡规划行政主管部门在办理审批手续前", "书面", "征求机场管理机构的意见"⟩
theorem rule_e74110da441e_13 (e : Evidence) :
    review check_e74110da441e_13 e = .complete ↔ fulfilled check_e74110da441e_13 e :=
  complete_iff check_e74110da441e_13 e
example : tests check_e74110da441e_13 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《福州长乐国际机场保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127ed8d152d48
原文节选
第十四条（节选）　因特殊情况确需修建的，城乡规划行政主管部门在审批前应当书面征求机场管理机构的意见，
书面方式
-/
def check_e74110da441e_14 : Rule := ⟨.written, "因特殊情况确需修建的，城乡规划行政主管部门在审批前", "书面", "征求机场管理机构的意见"⟩
theorem rule_e74110da441e_14 (e : Evidence) :
    review check_e74110da441e_14 e = .complete ↔ fulfilled check_e74110da441e_14 e :=
  complete_iff check_e74110da441e_14 e
example : tests check_e74110da441e_14 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement

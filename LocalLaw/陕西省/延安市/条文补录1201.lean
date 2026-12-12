import LocalLaw.Procedure

/- 定义依次保存核对方式、义务词前的原文、程序限定和行为。前文为空时主体须从上下文确定。
先按完整条文核对主体、适用条件、例外及义务是否已到履行时点。done 只记录行为本身。
时间要求按原文核实，不能把“及时”换算成固定天数。定期和每年按本次选定的一个周期核对。
书面、如实、会同、公开及指定依据分别取证。免费和无偿仅就是否收费核对，未知金额保留待核。
引文止于逗号时只核对该段，后续要求未在此展开。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Procedure

/- 《延安市地方立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0931019348b2f7c77c10
原文节选
第四十六条（节选）　修改情况应当及时向常务委员会会议报告。
及时办理
-/
def check_eda75d09a9c1_46 : Rule := ⟨.time, "修改情况", "及时", "向常务委员会会议报告"⟩
theorem rule_eda75d09a9c1_46 (e : Evidence) :
    review check_eda75d09a9c1_46 e = .complete ↔ fulfilled check_eda75d09a9c1_46 e :=
  complete_iff check_eda75d09a9c1_46 e
example : tests check_eda75d09a9c1_46 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《延安市地方立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0931019348b2f7c77c10
原文节选
第四十七条（节选）　法规公布后，法规文本以及法规草案的说明、审议结果的报告等，应当及时在市人民代表大会常务委员会公报和中国人大网、陕西人大网、延安人大网、延安日报等媒体上刊登。
及时办理
-/
def check_eda75d09a9c1_47 : Rule := ⟨.time, "法规公布后，法规文本以及法规草案的说明、审议结果的报告等，", "及时", "在市人民代表大会常务委员会公报和中国人大网、陕西人大网、延安人大网、延安日报等媒体上刊登"⟩
theorem rule_eda75d09a9c1_47 (e : Evidence) :
    review check_eda75d09a9c1_47 e = .complete ↔ fulfilled check_eda75d09a9c1_47 e :=
  complete_iff check_eda75d09a9c1_47 e
example : tests check_eda75d09a9c1_47 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《延安市城市市容市貌管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819fad31e2019fd67114ea38de
原文节选
第二十条（节选）　经批准临时占用道路、广场等公共场地举办活动的，举办单位应当及时清除废弃物，
及时办理
-/
def check_acb4bdf41d93_20 : Rule := ⟨.time, "经批准临时占用道路、广场等公共场地举办活动的，举办单位", "及时", "清除废弃物"⟩
theorem rule_acb4bdf41d93_20 (e : Evidence) :
    review check_acb4bdf41d93_20 e = .complete ↔ fulfilled check_acb4bdf41d93_20 e :=
  complete_iff check_acb4bdf41d93_20 e
example : tests check_acb4bdf41d93_20 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《延安市城市市容市貌管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819fad31e2019fd67114ea38de
原文节选
第五十二条（节选）　工程竣工后，应当及时拆除工地围挡等临时设施，
及时办理
-/
def check_acb4bdf41d93_52 : Rule := ⟨.time, "工程竣工后，", "及时", "拆除工地围挡等临时设施"⟩
theorem rule_acb4bdf41d93_52 (e : Evidence) :
    review check_acb4bdf41d93_52 e = .complete ↔ fulfilled check_acb4bdf41d93_52 e :=
  complete_iff check_acb4bdf41d93_52 e
example : tests check_acb4bdf41d93_52 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《延安市宝塔山保护条例》
https://flk.npc.gov.cn/detail?id=ff808181927f093101943ac790ef4cb0
原文节选
第八条（节选）　有关部门接到报告后应当及时依法处理。
及时办理
-/
def check_f598022aefb8_8 : Rule := ⟨.time, "有关部门接到报告后", "及时", "依法处理"⟩
theorem rule_f598022aefb8_8 (e : Evidence) :
    review check_f598022aefb8_8 e = .complete ↔ fulfilled check_f598022aefb8_8 e :=
  complete_iff check_f598022aefb8_8 e
example : tests check_f598022aefb8_8 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《延安市实施《陕西省延安革命旧址保护条例》办法》
https://flk.npc.gov.cn/detail?id=ff808081752b7d4301760984b8263b7b
原文节选
第九条（节选）　市、县（市、区）人民政府应当每年向同级人民代表大会常务委员会报告革命旧址保护工作。
逐年办理
-/
def check_424ec1f04578_9 : Rule := ⟨.period, "市、县（市、区）人民政府", "每年", "向同级人民代表大会常务委员会报告革命旧址保护工作"⟩
theorem rule_424ec1f04578_9 (e : Evidence) :
    review check_424ec1f04578_9 e = .complete ↔ fulfilled check_424ec1f04578_9 e :=
  complete_iff check_424ec1f04578_9 e
example : tests check_424ec1f04578_9 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《延安市实施《陕西省延安革命旧址保护条例》办法》
https://flk.npc.gov.cn/detail?id=ff808081752b7d4301760984b8263b7b
原文节选
第十五条（节选）　市、县（市、区）人民政府应当及时将有重要价值的革命旧址核定公布或者申报为相应级别的文物保护单位。
及时办理
-/
def check_424ec1f04578_15 : Rule := ⟨.time, "市、县（市、区）人民政府", "及时", "将有重要价值的革命旧址核定公布或者申报为相应级别的文物保护单位"⟩
theorem rule_424ec1f04578_15 (e : Evidence) :
    review check_424ec1f04578_15 e = .complete ↔ fulfilled check_424ec1f04578_15 e :=
  complete_iff check_424ec1f04578_15 e
example : tests check_424ec1f04578_15 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《延安市延河流域水污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819fad3f6e019fd6714bc5357d
原文节选
第二十一条（节选）　对造成或者可能造成严重污染的设施设备，应当及时依法查封、暂扣。
及时办理
-/
def check_58458c5574c3_21 : Rule := ⟨.time, "对造成或者可能造成严重污染的设施设备，", "及时", "依法查封、暂扣"⟩
theorem rule_58458c5574c3_21 (e : Evidence) :
    review check_58458c5574c3_21 e = .complete ↔ fulfilled check_58458c5574c3_21 e :=
  complete_iff check_58458c5574c3_21 e
example : tests check_58458c5574c3_21 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《延安市延河流域水污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819fad3f6e019fd6714bc5357d
原文节选
第三十三条（节选）　县（区）农业农村主管部门应当会同财政、生态环境主管部门制定农业废弃物回收奖励办法，
会同办理
-/
def check_58458c5574c3_33 : Rule := ⟨.joint, "县（区）农业农村主管部门", "会同财政、生态环境主管部门", "制定农业废弃物回收奖励办法"⟩
theorem rule_58458c5574c3_33 (e : Evidence) :
    review check_58458c5574c3_33 e = .complete ↔ fulfilled check_58458c5574c3_33 e :=
  complete_iff check_58458c5574c3_33 e
example : tests check_58458c5574c3_33 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《延安市行政审批中介服务规定》
https://flk.npc.gov.cn/detail?id=ff80818199e72c4f019a342651284118
原文节选
第八条（节选）　中介服务机构应当向社会公开中介服务的条件、流程、办理时限、收费标准、投诉方式等信息；
社会公开
-/
def check_46148f3ee559_8 : Rule := ⟨.publicNotice, "中介服务机构", "向社会", "公开中介服务的条件、流程、办理时限、收费标准、投诉方式等信息"⟩
theorem rule_46148f3ee559_8 (e : Evidence) :
    review check_46148f3ee559_8 e = .complete ↔ fulfilled check_46148f3ee559_8 e :=
  complete_iff check_46148f3ee559_8 e
example : tests check_46148f3ee559_8 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《延安市集中供热条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601943ac6708b509c
原文节选
第三十条（节选）　因供热设施故障或者突发事件导致停热的，供热企业应当立即通知受影响区域的用户并组织抢修，
立即办理
-/
def check_670cafe70ca9_30 : Rule := ⟨.time, "因供热设施故障或者突发事件导致停热的，供热企业", "立即", "通知受影响区域的用户并组织抢修"⟩
theorem rule_670cafe70ca9_30 (e : Evidence) :
    review check_670cafe70ca9_30 e = .complete ↔ fulfilled check_670cafe70ca9_30 e :=
  complete_iff check_670cafe70ca9_30 e
example : tests check_670cafe70ca9_30 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《延安市集中供热条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601943ac6708b509c
原文节选
第三十一条（节选）　供热设施发生异常、泄漏等故障时，应当及时向供热设施管理单位或者供热企业报修，
及时办理
-/
def check_670cafe70ca9_31 : Rule := ⟨.time, "供热设施发生异常、泄漏等故障时，", "及时", "向供热设施管理单位或者供热企业报修"⟩
theorem rule_670cafe70ca9_31 (e : Evidence) :
    review check_670cafe70ca9_31 e = .complete ↔ fulfilled check_670cafe70ca9_31 e :=
  complete_iff check_670cafe70ca9_31 e
example : tests check_670cafe70ca9_31 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《延安市非物质文化遗产条例》
https://flk.npc.gov.cn/detail?id=ff8081817fa7f2c0017faa0837be05be
原文节选
第三十条（节选）　市、县（市、区）文化主管部门应当会同有关部门建立非物质文化遗产代表性项目审查保护制度，
会同办理
-/
def check_1a8d9de1585a_30 : Rule := ⟨.joint, "市、县（市、区）文化主管部门", "会同有关部门", "建立非物质文化遗产代表性项目审查保护制度"⟩
theorem rule_1a8d9de1585a_30 (e : Evidence) :
    review check_1a8d9de1585a_30 e = .complete ↔ fulfilled check_1a8d9de1585a_30 e :=
  complete_iff check_1a8d9de1585a_30 e
example : tests check_1a8d9de1585a_30 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《延安市非物质文化遗产条例》
https://flk.npc.gov.cn/detail?id=ff8081817fa7f2c0017faa0837be05be
原文节选
第三十九条（节选）　对在非物质文化遗产保护工作中做出显著贡献的个人和组织应当按照有关规定予以表彰奖励。
依指定依据办理
-/
def check_1a8d9de1585a_39 : Rule := ⟨.basis, "对在非物质文化遗产保护工作中做出显著贡献的个人和组织", "按照有关规定", "予以表彰奖励"⟩
theorem rule_1a8d9de1585a_39 (e : Evidence) :
    review check_1a8d9de1585a_39 e = .complete ↔ fulfilled check_1a8d9de1585a_39 e :=
  complete_iff check_1a8d9de1585a_39 e
example : tests check_1a8d9de1585a_39 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement

import LocalLaw.Procedure

/- 定义依次保存核对方式、义务词前的原文、程序限定和行为。前文为空时主体须从上下文确定。
先按完整条文核对主体、适用条件、例外及义务是否已到履行时点。done 只记录行为本身。
时间要求按原文核实，不能把“及时”换算成固定天数。定期和每年按本次选定的一个周期核对。
书面、如实、会同、公开及指定依据分别取证。免费和无偿仅就是否收费核对，未知金额保留待核。
引文止于逗号时只核对该段，后续要求未在此展开。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Procedure

/- 《青海省专利促进与保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819dba1254019dbe30df340eb1
原文节选
第三十三条（节选）　国有资产占有单位发生合并、分立、上市、改制、清算、投资、转让、质押等经济行为，涉及专利资产作价的，应当按照国家有关规定进行专利资产评估。
依指定依据办理
-/
def check_aeb4c8f906f4_33 : Rule := ⟨.basis, "国有资产占有单位发生合并、分立、上市、改制、清算、投资、转让、质押等经济行为，涉及专利资产作价的，", "按照国家有关规定", "进行专利资产评估"⟩
theorem rule_aeb4c8f906f4_33 (e : Evidence) :
    review check_aeb4c8f906f4_33 e = .complete ↔ fulfilled check_aeb4c8f906f4_33 e :=
  complete_iff check_aeb4c8f906f4_33 e
example : tests check_aeb4c8f906f4_33 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《青海省中医药条例》
https://flk.npc.gov.cn/detail?id=ff80818180e0a5d0018104c9a63767de
原文节选
第十八条（节选）　中医养生保健机构应当按照国家有关规定提供中医养生保健服务，
依指定依据办理
-/
def check_2856aecad94c_18 : Rule := ⟨.basis, "中医养生保健机构", "按照国家有关规定", "提供中医养生保健服务"⟩
theorem rule_2856aecad94c_18 (e : Evidence) :
    review check_2856aecad94c_18 e = .complete ↔ fulfilled check_2856aecad94c_18 e :=
  complete_iff check_2856aecad94c_18 e
example : tests check_2856aecad94c_18 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《青海省乡、民族乡、镇人民代表大会工作条例》
https://flk.npc.gov.cn/detail?id=ff8080817321d556017332e1f24a0f63
原文节选
第十七条（节选）　提名人应当如实介绍所提名的候选人的情况。
如实提供
-/
def check_9b97a36c3f65_17 : Rule := ⟨.truthful, "提名人", "如实", "介绍所提名的候选人的情况"⟩
theorem rule_9b97a36c3f65_17 (e : Evidence) :
    review check_9b97a36c3f65_17 e = .complete ↔ fulfilled check_9b97a36c3f65_17 e :=
  complete_iff check_9b97a36c3f65_17 e
example : tests check_9b97a36c3f65_17 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《青海省人民代表大会代表履职管理办法（试行）》
https://flk.npc.gov.cn/detail?id=2c90e5bb64fa831301658a1f30780e20
原文节选
第五条（节选）　省人大代表接到参加活动通知，无特殊情况，应当按时全程参加。
按时办理
-/
def check_a595edca2ff9_5 : Rule := ⟨.time, "省人大代表接到参加活动通知，无特殊情况，", "按时", "全程参加"⟩
theorem rule_a595edca2ff9_5 (e : Evidence) :
    review check_a595edca2ff9_5 e = .complete ↔ fulfilled check_a595edca2ff9_5 e :=
  complete_iff check_a595edca2ff9_5 e
example : tests check_a595edca2ff9_5 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《青海省人民代表大会代表履职管理办法（试行）》
https://flk.npc.gov.cn/detail?id=2c90e5bb64fa831301658a1f30780e20
原文节选
第十一条（节选）　省人大代表应当每年12月前向原选举单位提交书面述职报告。
逐年办理
-/
def check_a595edca2ff9_11 : Rule := ⟨.period, "省人大代表", "每年", "12月前向原选举单位提交书面述职报告"⟩
theorem rule_a595edca2ff9_11 (e : Evidence) :
    review check_a595edca2ff9_11 e = .complete ↔ fulfilled check_a595edca2ff9_11 e :=
  complete_iff check_a595edca2ff9_11 e
example : tests check_a595edca2ff9_11 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《青海省人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff8081818d736ac1018d87d3e7c61656
原文节选
第五十条（节选）　省人民代表大会有关专门委员会和常务委员会有关工作机构应当及时组织研究，
及时办理
-/
def check_e847b4816944_50 : Rule := ⟨.time, "省人民代表大会有关专门委员会和常务委员会有关工作机构", "及时", "组织研究"⟩
theorem rule_e847b4816944_50 (e : Evidence) :
    review check_e847b4816944_50 e = .complete ↔ fulfilled check_e847b4816944_50 e :=
  complete_iff check_e847b4816944_50 e
example : tests check_e847b4816944_50 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《青海省人民代表大会常务委员会工作条例》
https://flk.npc.gov.cn/detail?id=ff80818188c8b06b01893f3eb5cf7e2b
原文节选
第十一条（节选）　有关办理情况应当及时向常务委员会报告。
及时办理
-/
def check_07c7abefa00e_11 : Rule := ⟨.time, "有关办理情况", "及时", "向常务委员会报告"⟩
theorem rule_07c7abefa00e_11 (e : Evidence) :
    review check_07c7abefa00e_11 e = .complete ↔ fulfilled check_07c7abefa00e_11 e :=
  complete_iff check_07c7abefa00e_11 e
example : tests check_07c7abefa00e_11 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《青海省人民代表大会常务委员会工作条例》
https://flk.npc.gov.cn/detail?id=ff80818188c8b06b01893f3eb5cf7e2b
原文节选
第十二条（节选）　常务委员会开展监督工作的情况，应当依照《中华人民共和国各级人民代表大会常务委员会监督法》的相关规定向省人民代表大会报告，
依指定依据办理
-/
def check_07c7abefa00e_12 : Rule := ⟨.basis, "常务委员会开展监督工作的情况，", "依照《中华人民共和国各级人民代表大会常务委员会监督法》的相关规定", "向省人民代表大会报告"⟩
theorem rule_07c7abefa00e_12 (e : Evidence) :
    review check_07c7abefa00e_12 e = .complete ↔ fulfilled check_07c7abefa00e_12 e :=
  complete_iff check_07c7abefa00e_12 e
example : tests check_07c7abefa00e_12 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《青海省人民代表大会常务委员会讨论决定重大事项的规定》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128930bd749a4
原文节选
第八条（节选）　有关的国家机关、单位和个人应当如实反映情况和提供必要的资料。
如实提供
-/
def check_cd7700c51e5c_8 : Rule := ⟨.truthful, "有关的国家机关、单位和个人", "如实", "反映情况和提供必要的资料"⟩
theorem rule_cd7700c51e5c_8 (e : Evidence) :
    review check_cd7700c51e5c_8 e = .complete ↔ fulfilled check_cd7700c51e5c_8 e :=
  complete_iff check_cd7700c51e5c_8 e
example : tests check_cd7700c51e5c_8 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《青海省人民代表大会常务委员会议事规则》
https://flk.npc.gov.cn/detail?id=ff8081819228918701926f5dbbc170a4
原文节选
第十三条（节选）　分组会议审议过程中有重大意见分歧或者其他重要情况的，召集人应当及时向秘书长报告。
及时办理
-/
def check_e2000a668a9f_13 : Rule := ⟨.time, "分组会议审议过程中有重大意见分歧或者其他重要情况的，召集人", "及时", "向秘书长报告"⟩
theorem rule_e2000a668a9f_13 (e : Evidence) :
    review check_e2000a668a9f_13 e = .complete ↔ fulfilled check_e2000a668a9f_13 e :=
  complete_iff check_e2000a668a9f_13 e
example : tests check_e2000a668a9f_13 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《青海省人民代表大会常务委员会议事规则》
https://flk.npc.gov.cn/detail?id=ff8081819228918701926f5dbbc170a4
原文节选
第四十条（节选）　专题询问中提出的意见交由有关机关研究处理，有关机关应当及时向常务委员会提交研究处理情况报告。
及时办理
-/
def check_e2000a668a9f_40 : Rule := ⟨.time, "专题询问中提出的意见交由有关机关研究处理，有关机关", "及时", "向常务委员会提交研究处理情况报告"⟩
theorem rule_e2000a668a9f_40 (e : Evidence) :
    review check_e2000a668a9f_40 e = .complete ↔ fulfilled check_e2000a668a9f_40 e :=
  complete_iff check_e2000a668a9f_40 e
example : tests check_e2000a668a9f_40 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《青海省人民代表大会常务委员会议事规则》
https://flk.npc.gov.cn/detail?id=ff8081819228918701926f5dbbc170a4
原文节选
第五十二条（节选）　常务委员会会议通过的地方性法规、决议、决定、人事任免事项等，应当及时在常务委员会公报和青海人大网、《青海日报》等主要媒体上刊载，
及时办理
-/
def check_e2000a668a9f_52 : Rule := ⟨.time, "常务委员会会议通过的地方性法规、决议、决定、人事任免事项等，", "及时", "在常务委员会公报和青海人大网、《青海日报》等主要媒体上刊载"⟩
theorem rule_e2000a668a9f_52 (e : Evidence) :
    review check_e2000a668a9f_52 e = .complete ↔ fulfilled check_e2000a668a9f_52 e :=
  complete_iff check_e2000a668a9f_52 e
example : tests check_e2000a668a9f_52 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《青海省人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=ff80818194a5cf2901959303145c626e
原文节选
第三十六条（节选）　有关的专门委员会的审查意见应当及时印发会议。
及时办理
-/
def check_b84ce2eb02a2_36 : Rule := ⟨.time, "有关的专门委员会的审查意见", "及时", "印发会议"⟩
theorem rule_b84ce2eb02a2_36 (e : Evidence) :
    review check_b84ce2eb02a2_36 e = .complete ↔ fulfilled check_b84ce2eb02a2_36 e :=
  complete_iff check_b84ce2eb02a2_36 e
example : tests check_b84ce2eb02a2_36 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《青海省人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=ff80818194a5cf2901959303145c626e
原文节选
第六十七条（节选）　省人民代表大会通过的地方性法规、决议、决定，发布的公告以及地方性法规草案的说明、审议结果报告等，应当及时在《青海省人民代表大会汇刊》、青海人大网和《青海日报》上刊载。
及时办理
-/
def check_b84ce2eb02a2_67 : Rule := ⟨.time, "省人民代表大会通过的地方性法规、决议、决定，发布的公告以及地方性法规草案的说明、审议结果报告等，", "及时", "在《青海省人民代表大会汇刊》、青海人大网和《青海日报》上刊载"⟩
theorem rule_b84ce2eb02a2_67 (e : Evidence) :
    review check_b84ce2eb02a2_67 e = .complete ↔ fulfilled check_b84ce2eb02a2_67 e :=
  complete_iff check_b84ce2eb02a2_67 e
example : tests check_b84ce2eb02a2_67 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《青海省人民调解工作条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127fe01143f19
原文节选
第三十六条（节选）　发现人民调解员违反自愿原则,强迫当事人达成调解协议的,应当及时向当地司法行政机关或者人民调解委员会提出纠正建议。
及时办理
-/
def check_b40bb51e2733_36 : Rule := ⟨.time, "发现人民调解员违反自愿原则,强迫当事人达成调解协议的,", "及时", "向当地司法行政机关或者人民调解委员会提出纠正建议"⟩
theorem rule_b40bb51e2733_36 (e : Evidence) :
    review check_b40bb51e2733_36 e = .complete ↔ fulfilled check_b40bb51e2733_36 e :=
  complete_iff check_b40bb51e2733_36 e
example : tests check_b40bb51e2733_36 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《青海省优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff8081817b39d32a017b3d3cb86b0222
原文节选
第五十二条（节选）　制定与市场主体生产经营活动密切相关的规章、行政规范性文件，应当按照国务院规定进行公平竞争审查。
依指定依据办理
-/
def check_b0874dab98fa_52 : Rule := ⟨.basis, "制定与市场主体生产经营活动密切相关的规章、行政规范性文件，", "按照国务院规定", "进行公平竞争审查"⟩
theorem rule_b0874dab98fa_52 (e : Evidence) :
    review check_b0874dab98fa_52 e = .complete ↔ fulfilled check_b0874dab98fa_52 e :=
  complete_iff check_b0874dab98fa_52 e
example : tests check_b0874dab98fa_52 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《青海省公路路政条例》
https://flk.npc.gov.cn/detail?id=ff808181927f093101943ae5084b4dfc
原文节选
第十二条（节选）　施工作业完毕，应当及时清除公路上的障碍物，
及时办理
-/
def check_15f3f914075c_12 : Rule := ⟨.time, "施工作业完毕，", "及时", "清除公路上的障碍物"⟩
theorem rule_15f3f914075c_12 (e : Evidence) :
    review check_15f3f914075c_12 e = .complete ↔ fulfilled check_15f3f914075c_12 e :=
  complete_iff check_15f3f914075c_12 e
example : tests check_15f3f914075c_12 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《青海省公路路政条例》
https://flk.npc.gov.cn/detail?id=ff808181927f093101943ae5084b4dfc
原文节选
第二十二条（节选）　因交通事故或者其他原因造成公路路产损坏、路面污染的责任者，应当及时报告交通运输主管部门及其所属的交通运输综合行政执法机构，
及时办理
-/
def check_15f3f914075c_22 : Rule := ⟨.time, "因交通事故或者其他原因造成公路路产损坏、路面污染的责任者，", "及时", "报告交通运输主管部门及其所属的交通运输综合行政执法机构"⟩
theorem rule_15f3f914075c_22 (e : Evidence) :
    review check_15f3f914075c_22 e = .complete ↔ fulfilled check_15f3f914075c_22 e :=
  complete_iff check_15f3f914075c_22 e
example : tests check_15f3f914075c_22 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《青海省动物防疫条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72c4f0199f0f6a3492078
原文节选
第十四条（节选）　动物疫病强制免疫质量未达到国家规定要求的，县级人民政府农业农村主管部门和乡（镇）人民政府、街道办事处应当及时组织实施补充免疫接种。
及时办理
-/
def check_00325e101a4f_14 : Rule := ⟨.time, "动物疫病强制免疫质量未达到国家规定要求的，县级人民政府农业农村主管部门和乡（镇）人民政府、街道办事处", "及时", "组织实施补充免疫接种"⟩
theorem rule_00325e101a4f_14 (e : Evidence) :
    review check_00325e101a4f_14 e = .complete ↔ fulfilled check_00325e101a4f_14 e :=
  complete_iff check_00325e101a4f_14 e
example : tests check_00325e101a4f_14 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《青海省劳动保障监察条例》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d01741063653960fa
原文节选
第十四条（节选）　人力资源社会保障部门对不属于本部门管辖的举报投诉，应当及时告知举报投诉人向有管辖权的行政部门举报投诉。
及时办理
-/
def check_8f6298c8bfef_14 : Rule := ⟨.time, "人力资源社会保障部门对不属于本部门管辖的举报投诉，", "及时", "告知举报投诉人向有管辖权的行政部门举报投诉"⟩
theorem rule_8f6298c8bfef_14 (e : Evidence) :
    review check_8f6298c8bfef_14 e = .complete ↔ fulfilled check_8f6298c8bfef_14 e :=
  complete_iff check_8f6298c8bfef_14 e
example : tests check_8f6298c8bfef_14 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《青海省反家庭暴力条例》
https://flk.npc.gov.cn/detail?id=ff8081818d170a71018d1a9d79110ae5
原文节选
第二十五条（节选）　接到临时庇护请求的相关部门和单位应当及时将受害人安置到临时庇护场所或者提供应急庇护救助服务。
及时办理
-/
def check_a22419e101fd_25 : Rule := ⟨.time, "接到临时庇护请求的相关部门和单位", "及时", "将受害人安置到临时庇护场所或者提供应急庇护救助服务"⟩
theorem rule_a22419e101fd_25 (e : Evidence) :
    review check_a22419e101fd_25 e = .complete ↔ fulfilled check_a22419e101fd_25 e :=
  complete_iff check_a22419e101fd_25 e
example : tests check_a22419e101fd_25 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《青海省反家庭暴力条例》
https://flk.npc.gov.cn/detail?id=ff8081818d170a71018d1a9d79110ae5
原文节选
第三十一条（节选）　公安机关接到报案后，应当及时出警处置，
及时办理
-/
def check_a22419e101fd_31 : Rule := ⟨.time, "公安机关接到报案后，", "及时", "出警处置"⟩
theorem rule_a22419e101fd_31 (e : Evidence) :
    review check_a22419e101fd_31 e = .complete ↔ fulfilled check_a22419e101fd_31 e :=
  complete_iff check_a22419e101fd_31 e
example : tests check_a22419e101fd_31 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《青海省司法鉴定条例》
https://flk.npc.gov.cn/detail?id=ff8081817e8f9846017e9a6721d972e2
原文节选
第二十九条（节选）　司法鉴定机构收到司法鉴定委托书和鉴定材料后，应当依照有关规定进行审查，
依指定依据办理
-/
def check_10e746c3e530_29 : Rule := ⟨.basis, "司法鉴定机构收到司法鉴定委托书和鉴定材料后，", "依照有关规定", "进行审查"⟩
theorem rule_10e746c3e530_29 (e : Evidence) :
    review check_10e746c3e530_29 e = .complete ↔ fulfilled check_10e746c3e530_29 e :=
  complete_iff check_10e746c3e530_29 e
example : tests check_10e746c3e530_29 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《青海省司法鉴定条例》
https://flk.npc.gov.cn/detail?id=ff8081817e8f9846017e9a6721d972e2
原文节选
第四十六条（节选）　省、设区的市和自治州人民政府司法行政部门对公民、法人或者其他组织投诉、举报司法鉴定机构或者司法鉴定人的,应当及时进行调查处理，
及时办理
-/
def check_10e746c3e530_46 : Rule := ⟨.time, "省、设区的市和自治州人民政府司法行政部门对公民、法人或者其他组织投诉、举报司法鉴定机构或者司法鉴定人的,", "及时", "进行调查处理"⟩
theorem rule_10e746c3e530_46 (e : Evidence) :
    review check_10e746c3e530_46 e = .complete ↔ fulfilled check_10e746c3e530_46 e :=
  complete_iff check_10e746c3e530_46 e
example : tests check_10e746c3e530_46 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《青海省国家生态文明高地建设条例》
https://flk.npc.gov.cn/detail?id=ff808181905e6a0c019071327f8d2570
原文节选
第十五条（节选）　省人民政府应当按照国家有关规定建立完善生态环境监测体系，
依指定依据办理
-/
def check_725980c6b219_15 : Rule := ⟨.basis, "省人民政府", "按照国家有关规定", "建立完善生态环境监测体系"⟩
theorem rule_725980c6b219_15 (e : Evidence) :
    review check_725980c6b219_15 e = .complete ↔ fulfilled check_725980c6b219_15 e :=
  complete_iff check_725980c6b219_15 e
example : tests check_725980c6b219_15 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《青海省城市房地产管理条例》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d0174101a43ca5d06
原文节选
第二十一条（节选）　因国家建设需要，将已设定抵押权的房地产列入拆迁范围的，抵押人应当及时书面通知抵押权人。
及时办理
-/
def check_fbe7b8f32a14_21 : Rule := ⟨.time, "因国家建设需要，将已设定抵押权的房地产列入拆迁范围的，抵押人", "及时", "书面通知抵押权人"⟩
theorem rule_fbe7b8f32a14_21 (e : Evidence) :
    review check_fbe7b8f32a14_21 e = .complete ↔ fulfilled check_fbe7b8f32a14_21 e :=
  complete_iff check_fbe7b8f32a14_21 e
example : tests check_fbe7b8f32a14_21 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《青海省大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff808081736ba7420174106dfc305d20
原文节选
第十九条（节选）　生态环境主管部门发现重点排污单位的大气污染物排放自动监测设备传输数据异常，应当及时进行调查。
及时办理
-/
def check_938f4dc14bcd_19 : Rule := ⟨.time, "生态环境主管部门发现重点排污单位的大气污染物排放自动监测设备传输数据异常，", "及时", "进行调查"⟩
theorem rule_938f4dc14bcd_19 (e : Evidence) :
    review check_938f4dc14bcd_19 e = .complete ↔ fulfilled check_938f4dc14bcd_19 e :=
  complete_iff check_938f4dc14bcd_19 e
example : tests check_938f4dc14bcd_19 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《青海省大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff808081736ba7420174106dfc305d20
原文节选
第二十一条（节选）　在大气环境受到严重污染，可能危害人体健康和安全的紧急情况时，当地人民政府应当立即通报本行政区域内单位和居民，
立即办理
-/
def check_938f4dc14bcd_21 : Rule := ⟨.time, "在大气环境受到严重污染，可能危害人体健康和安全的紧急情况时，当地人民政府", "立即", "通报本行政区域内单位和居民"⟩
theorem rule_938f4dc14bcd_21 (e : Evidence) :
    review check_938f4dc14bcd_21 e = .complete ↔ fulfilled check_938f4dc14bcd_21 e :=
  complete_iff check_938f4dc14bcd_21 e
example : tests check_938f4dc14bcd_21 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《青海省安全生产条例》
https://flk.npc.gov.cn/detail?id=ff8081818e750aac018ef454e16a2d51
原文节选
第五十七条（节选）　发生生产安全事故，县级以上人民政府应当按照有关规定组织事故调查组开展事故调查。
依指定依据办理
-/
def check_4a0c77326696_57 : Rule := ⟨.basis, "发生生产安全事故，县级以上人民政府", "按照有关规定", "组织事故调查组开展事故调查"⟩
theorem rule_4a0c77326696_57 (e : Evidence) :
    review check_4a0c77326696_57 e = .complete ↔ fulfilled check_4a0c77326696_57 e :=
  complete_iff check_4a0c77326696_57 e
example : tests check_4a0c77326696_57 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《青海省宗教事务条例》
https://flk.npc.gov.cn/detail?id=ff8081817b39d32a017b3d3644560203
原文节选
第六十三条（节选）　现金收入应当及时存入单位银行结算账户，
及时办理
-/
def check_f3c20823b84a_63 : Rule := ⟨.time, "现金收入", "及时", "存入单位银行结算账户"⟩
theorem rule_f3c20823b84a_63 (e : Evidence) :
    review check_f3c20823b84a_63 e = .complete ↔ fulfilled check_f3c20823b84a_63 e :=
  complete_iff check_f3c20823b84a_63 e
example : tests check_f3c20823b84a_63 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《青海省实施《中华人民共和国全国人民代表大会和地方各级人民代表大会代表法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a0475c5b417567
原文节选
第三十七条（节选）　如果因为是现行犯被拘留，执行拘留的机关应当立即向该级人民代表大会主席团或者常务委员会报告。
立即办理
-/
def check_934efe060df5_37 : Rule := ⟨.time, "如果因为是现行犯被拘留，执行拘留的机关", "立即", "向该级人民代表大会主席团或者常务委员会报告"⟩
theorem rule_934efe060df5_37 (e : Evidence) :
    review check_934efe060df5_37 e = .complete ↔ fulfilled check_934efe060df5_37 e :=
  complete_iff check_934efe060df5_37 e
example : tests check_934efe060df5_37 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《青海省实施《中华人民共和国全国人民代表大会和地方各级人民代表大会代表法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a0475c5b417567
原文节选
第四十五条（节选）　县级以上的地方各级人民代表大会常务委员会，各级人民政府及其所属各部门、监察委员会、人民法院、人民检察院，应当及时向本级人民代表大会代表通报工作情况，
及时办理
-/
def check_934efe060df5_45 : Rule := ⟨.time, "县级以上的地方各级人民代表大会常务委员会，各级人民政府及其所属各部门、监察委员会、人民法院、人民检察院，", "及时", "向本级人民代表大会代表通报工作情况"⟩
theorem rule_934efe060df5_45 (e : Evidence) :
    review check_934efe060df5_45 e = .complete ↔ fulfilled check_934efe060df5_45 e :=
  complete_iff check_934efe060df5_45 e
example : tests check_934efe060df5_45 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《青海省实施《中华人民共和国全国人民代表大会和地方各级人民代表大会选举法》细则》
https://flk.npc.gov.cn/detail?id=ff80808177e75f880178f39edabc3b13
原文节选
第九条（节选）　选举委员会应当及时公布选举信息。
及时办理
-/
def check_3f133be2ef77_9 : Rule := ⟨.time, "选举委员会", "及时", "公布选举信息"⟩
theorem rule_3f133be2ef77_9 (e : Evidence) :
    review check_3f133be2ef77_9 e = .complete ↔ fulfilled check_3f133be2ef77_9 e :=
  complete_iff check_3f133be2ef77_9 e
example : tests check_3f133be2ef77_9 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《青海省实施《中华人民共和国全国人民代表大会和地方各级人民代表大会选举法》细则》
https://flk.npc.gov.cn/detail?id=ff80808177e75f880178f39edabc3b13
原文节选
第六十七条（节选）　主持选举的机构发现有破坏选举的行为或者收到破坏选举行为的举报，应当及时依法调查处理；
及时办理
-/
def check_3f133be2ef77_67 : Rule := ⟨.time, "主持选举的机构发现有破坏选举的行为或者收到破坏选举行为的举报，", "及时", "依法调查处理"⟩
theorem rule_3f133be2ef77_67 (e : Evidence) :
    review check_3f133be2ef77_67 e = .complete ↔ fulfilled check_3f133be2ef77_67 e :=
  complete_iff check_3f133be2ef77_67 e
example : tests check_3f133be2ef77_67 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《青海省实施《中华人民共和国各级人民代表大会常务委员会监督法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612801427942b7
原文节选
第三十八条（节选）　人民政府及其有关部门、人民法院和人民检察院的负责人应当当场答复询问；
当场办理
-/
def check_29cdf146ee94_38 : Rule := ⟨.time, "人民政府及其有关部门、人民法院和人民检察院的负责人", "当场", "答复询问"⟩
theorem rule_29cdf146ee94_38 (e : Evidence) :
    review check_29cdf146ee94_38 e = .complete ↔ fulfilled check_29cdf146ee94_38 e :=
  complete_iff check_29cdf146ee94_38 e
example : tests check_29cdf146ee94_38 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《青海省实施《中华人民共和国大气污染防治法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161285d6c7d1ca3
原文节选
第十二条（节选）　在限期治理期间应当定期向环境保护行政主管部门报告治理进度，
周期办理
-/
def check_3bce4ed058a1_12 : Rule := ⟨.period, "在限期治理期间", "定期", "向环境保护行政主管部门报告治理进度"⟩
theorem rule_3bce4ed058a1_12 (e : Evidence) :
    review check_3bce4ed058a1_12 e = .complete ↔ fulfilled check_3bce4ed058a1_12 e :=
  complete_iff check_3bce4ed058a1_12 e
example : tests check_3bce4ed058a1_12 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《青海省实施《中华人民共和国工会法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a047538ed6334e
原文节选
第二十条（节选）　工会应当会同有关部门指导企业、事业单位、社会组织落实职工代表大会和其他民主管理制度，
会同办理
-/
def check_caa763980188_20 : Rule := ⟨.joint, "工会", "会同有关部门", "指导企业、事业单位、社会组织落实职工代表大会和其他民主管理制度"⟩
theorem rule_caa763980188_20 (e : Evidence) :
    review check_caa763980188_20 e = .complete ↔ fulfilled check_caa763980188_20 e :=
  complete_iff check_caa763980188_20 e
example : tests check_caa763980188_20 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《青海省实施《中华人民共和国工会法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a047538ed6334e
原文节选
第二十六条（节选）　不予解决的，工会应当立即向上级工会报告。
立即办理
-/
def check_caa763980188_26 : Rule := ⟨.time, "不予解决的，工会", "立即", "向上级工会报告"⟩
theorem rule_caa763980188_26 (e : Evidence) :
    review check_caa763980188_26 e = .complete ↔ fulfilled check_caa763980188_26 e :=
  complete_iff check_caa763980188_26 e
example : tests check_caa763980188_26 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《青海省实施《中华人民共和国工会法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a047538ed6334e
原文节选
第四十五条（节选）　各级工会经费审查委员会应当定期向同级工会会员大会或者会员代表大会负责并报告工作；
周期办理
-/
def check_caa763980188_45 : Rule := ⟨.period, "各级工会经费审查委员会", "定期", "向同级工会会员大会或者会员代表大会负责并报告工作"⟩
theorem rule_caa763980188_45 (e : Evidence) :
    review check_caa763980188_45 e = .complete ↔ fulfilled check_caa763980188_45 e :=
  complete_iff check_caa763980188_45 e
example : tests check_caa763980188_45 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《青海省实施《中华人民共和国归侨侨眷权益保护法》办法》
https://flk.npc.gov.cn/detail?id=ff808181927f127601943aee38bc51e8
原文节选
第十二条（节选）　国家建设依法征收、征用土地，需要拆迁归侨、侨眷私有房屋的，拆迁单位应当按照国家有关规定给予相应补偿和妥善安置。
依指定依据办理
-/
def check_34be0b939556_12 : Rule := ⟨.basis, "国家建设依法征收、征用土地，需要拆迁归侨、侨眷私有房屋的，拆迁单位", "按照国家有关规定", "给予相应补偿和妥善安置"⟩
theorem rule_34be0b939556_12 (e : Evidence) :
    review check_34be0b939556_12 e = .complete ↔ fulfilled check_34be0b939556_12 e :=
  complete_iff check_34be0b939556_12 e
example : tests check_34be0b939556_12 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《青海省实施《中华人民共和国文物保护法》办法》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d01741078b50361b9
原文节选
第七条（节选）　文物行政部门应当及时向社会发布文物保护信息。
及时办理
-/
def check_b050fcd417b2_7 : Rule := ⟨.time, "文物行政部门", "及时", "向社会发布文物保护信息"⟩
theorem rule_b050fcd417b2_7 (e : Evidence) :
    review check_b050fcd417b2_7 e = .complete ↔ fulfilled check_b050fcd417b2_7 e :=
  complete_iff check_b050fcd417b2_7 e
example : tests check_b050fcd417b2_7 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《青海省实施《中华人民共和国文物保护法》办法》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d01741078b50361b9
原文节选
第十九条（节选）　国有不可移动文物的所有人、管理人或者使用人，应当按照国家有关规定建立健全各项管理制度，
依指定依据办理
-/
def check_b050fcd417b2_19 : Rule := ⟨.basis, "国有不可移动文物的所有人、管理人或者使用人，", "按照国家有关规定", "建立健全各项管理制度"⟩
theorem rule_b050fcd417b2_19 (e : Evidence) :
    review check_b050fcd417b2_19 e = .complete ↔ fulfilled check_b050fcd417b2_19 e :=
  complete_iff check_b050fcd417b2_19 e
example : tests check_b050fcd417b2_19 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《青海省实施《中华人民共和国文物保护法》办法》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d01741078b50361b9
原文节选
第四十八条（节选）　国有博物馆、纪念馆等文物收藏单位应当依照国家规定向社会开放。
依指定依据办理
-/
def check_b050fcd417b2_48 : Rule := ⟨.basis, "国有博物馆、纪念馆等文物收藏单位", "依照国家规定", "向社会开放"⟩
theorem rule_b050fcd417b2_48 (e : Evidence) :
    review check_b050fcd417b2_48 e = .complete ↔ fulfilled check_b050fcd417b2_48 e :=
  complete_iff check_b050fcd417b2_48 e
example : tests check_b050fcd417b2_48 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《青海省实施《中华人民共和国村民委员会组织法》办法》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d0174108d741062a7
原文节选
第二十八条（节选）　村民委员会对村民提出的询问应当及时予以答复。
及时办理
-/
def check_655de84c6799_28 : Rule := ⟨.time, "村民委员会对村民提出的询问", "及时", "予以答复"⟩
theorem rule_655de84c6799_28 (e : Evidence) :
    review check_655de84c6799_28 e = .complete ↔ fulfilled check_655de84c6799_28 e :=
  complete_iff check_655de84c6799_28 e
example : tests check_655de84c6799_28 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《青海省实施《中华人民共和国村民委员会组织法》办法》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d0174108d741062a7
原文节选
第三十七条（节选）　村务监督委员会对村民委员会成员以及由村民或者村集体承担误工补贴的聘用人员的民主评议，应当每年至少进行一次。
逐年办理
-/
def check_655de84c6799_37 : Rule := ⟨.period, "村务监督委员会对村民委员会成员以及由村民或者村集体承担误工补贴的聘用人员的民主评议，", "每年", "至少进行一次"⟩
theorem rule_655de84c6799_37 (e : Evidence) :
    review check_655de84c6799_37 e = .complete ↔ fulfilled check_655de84c6799_37 e :=
  complete_iff check_655de84c6799_37 e
example : tests check_655de84c6799_37 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《青海省实施《中华人民共和国母婴保健法》办法》
https://flk.npc.gov.cn/detail?id=ff808181927f127601943af2f509522c
原文节选
第五条（节选）　新闻媒体对母婴保健事业的公益性广告，应当无偿播放或者刊载。
无偿办理
-/
def check_6fb228e6e27c_5 : Rule := ⟨.free, "新闻媒体对母婴保健事业的公益性广告，", "无偿", "播放或者刊载"⟩
theorem rule_6fb228e6e27c_5 (e : Evidence) :
    review check_6fb228e6e27c_5 e = .complete ↔ fulfilled check_6fb228e6e27c_5 e :=
  complete_iff check_6fb228e6e27c_5 e
example : tests check_6fb228e6e27c_5 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《青海省实施《中华人民共和国水土保持法》办法》
https://flk.npc.gov.cn/detail?id=ff808081736ba74201741000aedc583b
原文节选
第二十一条（节选）　生产建设活动结束后，应当及时在取土场、开挖面和存放地的裸露土地上植树种草、恢复植被，
及时办理
-/
def check_c2d07e3a94ca_21 : Rule := ⟨.time, "生产建设活动结束后，", "及时", "在取土场、开挖面和存放地的裸露土地上植树种草、恢复植被"⟩
theorem rule_c2d07e3a94ca_21 (e : Evidence) :
    review check_c2d07e3a94ca_21 e = .complete ↔ fulfilled check_c2d07e3a94ca_21 e :=
  complete_iff check_c2d07e3a94ca_21 e
example : tests check_c2d07e3a94ca_21 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《青海省实施《中华人民共和国水法》办法》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d01740ff7b2245b72
原文节选
第二十一条（节选）　水量水质监测结果应当按照有关规定向社会公布。
依指定依据办理
-/
def check_df3cae04d503_21 : Rule := ⟨.basis, "水量水质监测结果", "按照有关规定", "向社会公布"⟩
theorem rule_df3cae04d503_21 (e : Evidence) :
    review check_df3cae04d503_21 e = .complete ↔ fulfilled check_df3cae04d503_21 e :=
  complete_iff check_df3cae04d503_21 e
example : tests check_df3cae04d503_21 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《青海省实施《中华人民共和国测绘法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161285e53361d88
原文节选
第十三条（节选）　基础测绘成果实行定期更新，基础地理信息系统必须及时补充现势资料。
及时办理
-/
def check_21a7bf31c675_13 : Rule := ⟨.time, "基础测绘成果实行定期更新，基础地理信息系统", "及时", "补充现势资料"⟩
theorem rule_21a7bf31c675_13 (e : Evidence) :
    review check_21a7bf31c675_13 e = .complete ↔ fulfilled check_21a7bf31c675_13 e :=
  complete_iff check_21a7bf31c675_13 e
example : tests check_21a7bf31c675_13 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《青海省实施《中华人民共和国测绘法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161285e53361d88
原文节选
第十九条（节选）　从事敷设和更新城镇地下管线的建设单位，应当及时进行竣工测绘，
及时办理
-/
def check_21a7bf31c675_19 : Rule := ⟨.time, "从事敷设和更新城镇地下管线的建设单位，", "及时", "进行竣工测绘"⟩
theorem rule_21a7bf31c675_19 (e : Evidence) :
    review check_21a7bf31c675_19 e = .complete ↔ fulfilled check_21a7bf31c675_19 e :=
  complete_iff check_21a7bf31c675_19 e
example : tests check_21a7bf31c675_19 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《青海省实施《中华人民共和国测绘法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161285e53361d88
原文节选
第二十八条（节选）　使用涉密测绘成果的单位和个人，应当按照国家有关规定办理审批手续。
依指定依据办理
-/
def check_21a7bf31c675_28 : Rule := ⟨.basis, "使用涉密测绘成果的单位和个人，", "按照国家有关规定", "办理审批手续"⟩
theorem rule_21a7bf31c675_28 (e : Evidence) :
    review check_21a7bf31c675_28 e = .complete ↔ fulfilled check_21a7bf31c675_28 e :=
  complete_iff check_21a7bf31c675_28 e
example : tests check_21a7bf31c675_28 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《青海省实施《中华人民共和国矿山安全法》办法》
https://flk.npc.gov.cn/detail?id=ff8081818d736e08018d87cfbd0273b1
原文节选
第十条（节选）　井下采掘作业，应当按照作业规程的规定管理顶邦。
依指定依据办理
-/
def check_92ee84967417_10 : Rule := ⟨.basis, "井下采掘作业，", "按照作业规程的规定", "管理顶邦"⟩
theorem rule_92ee84967417_10 (e : Evidence) :
    review check_92ee84967417_10 e = .complete ↔ fulfilled check_92ee84967417_10 e :=
  complete_iff check_92ee84967417_10 e
example : tests check_92ee84967417_10 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《青海省实施《中华人民共和国矿山安全法》办法》
https://flk.npc.gov.cn/detail?id=ff8081818d736e08018d87cfbd0273b1
原文节选
第二十九条（节选）　发生矿山事故，矿山企业应当立即组织现场抢救，
立即办理
-/
def check_92ee84967417_29 : Rule := ⟨.time, "发生矿山事故，矿山企业", "立即", "组织现场抢救"⟩
theorem rule_92ee84967417_29 (e : Evidence) :
    review check_92ee84967417_29 e = .complete ↔ fulfilled check_92ee84967417_29 e :=
  complete_iff check_92ee84967417_29 e
example : tests check_92ee84967417_29 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《青海省实施《中华人民共和国红十字会法》办法》
https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016e1a7e6c700a73
原文节选
第八条（节选）　县级以上人民政府对在红十字事业中做出突出贡献的单位和个人，应当依照有关规定给予表彰奖励。
依指定依据办理
-/
def check_47495c5b81e5_8 : Rule := ⟨.basis, "县级以上人民政府对在红十字事业中做出突出贡献的单位和个人，", "依照有关规定", "给予表彰奖励"⟩
theorem rule_47495c5b81e5_8 (e : Evidence) :
    review check_47495c5b81e5_8 e = .complete ↔ fulfilled check_47495c5b81e5_8 e :=
  complete_iff check_47495c5b81e5_8 e
example : tests check_47495c5b81e5_8 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《青海省实施《中华人民共和国红十字会法》办法》
https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016e1a7e6c700a73
原文节选
第十九条（节选）　对红十字会开展人道主义救助活动的公告、通报、公益广告和公益活动，应当无偿播放或者登载。
无偿办理
-/
def check_47495c5b81e5_19 : Rule := ⟨.free, "对红十字会开展人道主义救助活动的公告、通报、公益广告和公益活动，", "无偿", "播放或者登载"⟩
theorem rule_47495c5b81e5_19 (e : Evidence) :
    review check_47495c5b81e5_19 e = .complete ↔ fulfilled check_47495c5b81e5_19 e :=
  complete_iff check_47495c5b81e5_19 e
example : tests check_47495c5b81e5_19 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《青海省实施《中华人民共和国道路交通安全法》办法》
https://flk.npc.gov.cn/detail?id=ff8081817e8f99c0017e9a5fda465d21
原文节选
第四十七条（节选）　造成人身伤亡的，车辆驾驶人应当立即抢救受伤人员，
立即办理
-/
def check_066e86fbdc3a_47 : Rule := ⟨.time, "造成人身伤亡的，车辆驾驶人", "立即", "抢救受伤人员"⟩
theorem rule_066e86fbdc3a_47 (e : Evidence) :
    review check_066e86fbdc3a_47 e = .complete ↔ fulfilled check_066e86fbdc3a_47 e :=
  complete_iff check_066e86fbdc3a_47 e
example : tests check_066e86fbdc3a_47 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《青海省实施《中华人民共和国道路交通安全法》办法》
https://flk.npc.gov.cn/detail?id=ff8081817e8f99c0017e9a5fda465d21
原文节选
第四十八条（节选）　公安机关交通管理部门接到交通事故报警后，应当立即派交通警察赶赴现场，
立即办理
-/
def check_066e86fbdc3a_48 : Rule := ⟨.time, "公安机关交通管理部门接到交通事故报警后，", "立即", "派交通警察赶赴现场"⟩
theorem rule_066e86fbdc3a_48 (e : Evidence) :
    review check_066e86fbdc3a_48 e = .complete ↔ fulfilled check_066e86fbdc3a_48 e :=
  complete_iff check_066e86fbdc3a_48 e
example : tests check_066e86fbdc3a_48 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《青海省实施《中华人民共和国道路交通安全法》办法》
https://flk.npc.gov.cn/detail?id=ff8081817e8f99c0017e9a5fda465d21
原文节选
第五十四条（节选）　发现有交通事故逃逸嫌疑的车辆，应当立即报告公安机关。
立即办理
-/
def check_066e86fbdc3a_54 : Rule := ⟨.time, "发现有交通事故逃逸嫌疑的车辆，", "立即", "报告公安机关"⟩
theorem rule_066e86fbdc3a_54 (e : Evidence) :
    review check_066e86fbdc3a_54 e = .complete ↔ fulfilled check_066e86fbdc3a_54 e :=
  complete_iff check_066e86fbdc3a_54 e
example : tests check_066e86fbdc3a_54 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《青海省实施《中华人民共和国野生动物保护法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128653b43241f
原文节选
第十二条（节选）　任何单位和个人发现伤病、饥饿、受困、迷途的野生动物应当及时报告、送交当地野生动物管理部门，
及时办理
-/
def check_af9bf155eacf_12 : Rule := ⟨.time, "任何单位和个人发现伤病、饥饿、受困、迷途的野生动物", "及时", "报告、送交当地野生动物管理部门"⟩
theorem rule_af9bf155eacf_12 (e : Evidence) :
    review check_af9bf155eacf_12 e = .complete ↔ fulfilled check_af9bf155eacf_12 e :=
  complete_iff check_af9bf155eacf_12 e
example : tests check_af9bf155eacf_12 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《青海省家庭教育促进条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601963d657ce4360c
原文节选
第二十九条（节选）　学校发现未成年学生严重违反校规校纪的，应当及时制止、管教，
及时办理
-/
def check_640598eb8fb8_29 : Rule := ⟨.time, "学校发现未成年学生严重违反校规校纪的，", "及时", "制止、管教"⟩
theorem rule_640598eb8fb8_29 (e : Evidence) :
    review check_640598eb8fb8_29 e = .complete ↔ fulfilled check_640598eb8fb8_29 e :=
  complete_iff check_640598eb8fb8_29 e
example : tests check_640598eb8fb8_29 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《青海省家庭教育促进条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601963d657ce4360c
原文节选
第四十四条（节选）　图书馆、博物馆、文化馆、纪念馆、美术馆、科技馆、体育场馆、青少年宫、儿童活动中心等公共文化服务机构和爱国主义教育基地每年应当定期开展公益性家庭教育宣传、家庭教育指导服务和实践活动，
周期办理
-/
def check_640598eb8fb8_44 : Rule := ⟨.period, "图书馆、博物馆、文化馆、纪念馆、美术馆、科技馆、体育场馆、青少年宫、儿童活动中心等公共文化服务机构和爱国主义教育基地每年", "定期", "开展公益性家庭教育宣传、家庭教育指导服务和实践活动"⟩
theorem rule_640598eb8fb8_44 (e : Evidence) :
    review check_640598eb8fb8_44 e = .complete ↔ fulfilled check_640598eb8fb8_44 e :=
  complete_iff check_640598eb8fb8_44 e
example : tests check_640598eb8fb8_44 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《青海省循环经济促进条例》
https://flk.npc.gov.cn/detail?id=ff8081817ddb134a017ddc31baa103b2
原文节选
第九条（节选）　省、市（州）人民政府发展改革主管部门应当会同生态环境等有关部门编制本行政区域循环经济发展规划，
会同办理
-/
def check_a8790f13aa39_9 : Rule := ⟨.joint, "省、市（州）人民政府发展改革主管部门", "会同生态环境等有关部门", "编制本行政区域循环经济发展规划"⟩
theorem rule_a8790f13aa39_9 (e : Evidence) :
    review check_a8790f13aa39_9 e = .complete ↔ fulfilled check_a8790f13aa39_9 e :=
  complete_iff check_a8790f13aa39_9 e
example : tests check_a8790f13aa39_9 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《青海省户外广告管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161285edfe21e12
原文节选
第二十条（节选）　户外广告的经营者或者发布者，应当定期对其设置的户外广告进行检查、维修和维护，
周期办理
-/
def check_0466b24a3275_20 : Rule := ⟨.period, "户外广告的经营者或者发布者，", "定期", "对其设置的户外广告进行检查、维修和维护"⟩
theorem rule_0466b24a3275_20 (e : Evidence) :
    review check_0466b24a3275_20 e = .complete ↔ fulfilled check_0466b24a3275_20 e :=
  complete_iff check_0466b24a3275_20 e
example : tests check_0466b24a3275_20 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《青海省旅游条例》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d0174104506475f86
原文节选
第四十四条（节选）　突发事件或者旅游安全事故发生后，旅游经营者及旅游从业人员应当立即采取救援和处置措施，
立即办理
-/
def check_6b7d01b36648_44 : Rule := ⟨.time, "突发事件或者旅游安全事故发生后，旅游经营者及旅游从业人员", "立即", "采取救援和处置措施"⟩
theorem rule_6b7d01b36648_44 (e : Evidence) :
    review check_6b7d01b36648_44 e = .complete ↔ fulfilled check_6b7d01b36648_44 e :=
  complete_iff check_6b7d01b36648_44 e
example : tests check_6b7d01b36648_44 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《青海省未成年人保护条例》
https://flk.npc.gov.cn/detail?id=ff808181971b83ab0197779f03c5533b
原文节选
第九条（节选）　国家机关、村（居）民委员会、密切接触未成年人的单位及其工作人员，在工作中发现未成年人身心健康受到侵害、疑似受到侵害或者面临其他危险情形的，应当立即向公安、民政、教育行政等有关部门报告。
立即办理
-/
def check_d6fcc620bbf9_9 : Rule := ⟨.time, "国家机关、村（居）民委员会、密切接触未成年人的单位及其工作人员，在工作中发现未成年人身心健康受到侵害、疑似受到侵害或者面临其他危险情形的，", "立即", "向公安、民政、教育行政等有关部门报告"⟩
theorem rule_d6fcc620bbf9_9 (e : Evidence) :
    review check_d6fcc620bbf9_9 e = .complete ↔ fulfilled check_d6fcc620bbf9_9 e :=
  complete_iff check_d6fcc620bbf9_9 e
example : tests check_d6fcc620bbf9_9 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《青海省未成年人保护条例》
https://flk.npc.gov.cn/detail?id=ff808181971b83ab0197779f03c5533b
原文节选
第二十二条（节选）　学校、幼儿园发现未成年人遭受性侵害、性骚扰的，应当立即制止并采取相关保护措施，
立即办理
-/
def check_d6fcc620bbf9_22 : Rule := ⟨.time, "学校、幼儿园发现未成年人遭受性侵害、性骚扰的，", "立即", "制止并采取相关保护措施"⟩
theorem rule_d6fcc620bbf9_22 (e : Evidence) :
    review check_d6fcc620bbf9_22 e = .complete ↔ fulfilled check_d6fcc620bbf9_22 e :=
  complete_iff check_d6fcc620bbf9_22 e
example : tests check_d6fcc620bbf9_22 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《青海省村民委员会选举办法》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d017410d02a1264ca
原文节选
第八条（节选）　村民选举委员会成员名单应当及时公布并报乡（镇）人民政府村民委员会选举工作指导机构备案。
及时办理
-/
def check_a93a589f7836_8 : Rule := ⟨.time, "村民选举委员会成员名单", "及时", "公布并报乡（镇）人民政府村民委员会选举工作指导机构备案"⟩
theorem rule_a93a589f7836_8 (e : Evidence) :
    review check_a93a589f7836_8 e = .complete ↔ fulfilled check_a93a589f7836_8 e :=
  complete_iff check_a93a589f7836_8 e
example : tests check_a93a589f7836_8 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《青海省档案条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd494019b2672ab60090e
原文节选
第二十六条（节选）　档案馆应当按照国家相关规定开展数字档案馆建设。
依指定依据办理
-/
def check_fe9300b3a859_26 : Rule := ⟨.basis, "档案馆", "按照国家相关规定", "开展数字档案馆建设"⟩
theorem rule_fe9300b3a859_26 (e : Evidence) :
    review check_fe9300b3a859_26 e = .complete ↔ fulfilled check_fe9300b3a859_26 e :=
  complete_iff check_fe9300b3a859_26 e
example : tests check_fe9300b3a859_26 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《青海省民用机场管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb6a291f86016b92e75643280c
原文节选
第二十条（节选）　民用航空管理部门、运输机场所在地县级以上人民政府，应当按照国家规定制定运输机场突发事件应急预案，
依指定依据办理
-/
def check_a87929740bc3_20 : Rule := ⟨.basis, "民用航空管理部门、运输机场所在地县级以上人民政府，", "按照国家规定", "制定运输机场突发事件应急预案"⟩
theorem rule_a87929740bc3_20 (e : Evidence) :
    review check_a87929740bc3_20 e = .complete ↔ fulfilled check_a87929740bc3_20 e :=
  complete_iff check_a87929740bc3_20 e
example : tests check_a87929740bc3_20 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《青海省民用机场管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb6a291f86016b92e75643280c
原文节选
第三十八条（节选）　运输机场所在地县级以上人民政府有关部门审批净空保护区域内的建设项目，应当书面征求民用航空管理部门的意见。
书面方式
-/
def check_a87929740bc3_38 : Rule := ⟨.written, "运输机场所在地县级以上人民政府有关部门审批净空保护区域内的建设项目，", "书面", "征求民用航空管理部门的意见"⟩
theorem rule_a87929740bc3_38 (e : Evidence) :
    review check_a87929740bc3_38 e = .complete ↔ fulfilled check_a87929740bc3_38 e :=
  complete_iff check_a87929740bc3_38 e
example : tests check_a87929740bc3_38 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《青海省民用机场管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb6a291f86016b92e75643280c
原文节选
第四十二条（节选）　机场管理机构应当定期对机场净空状况进行巡查，
周期办理
-/
def check_a87929740bc3_42 : Rule := ⟨.period, "机场管理机构", "定期", "对机场净空状况进行巡查"⟩
theorem rule_a87929740bc3_42 (e : Evidence) :
    review check_a87929740bc3_42 e = .complete ↔ fulfilled check_a87929740bc3_42 e :=
  complete_iff check_a87929740bc3_42 e
example : tests check_a87929740bc3_42 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《青海省气象条例》
https://flk.npc.gov.cn/detail?id=ff8081818d170a71018d1b4cb6920eb5
原文节选
第六条（节选）　气象主管机构应当会同有关行政管理部门加强气象标准化建设与监督工作，
会同办理
-/
def check_88d50fc3e043_6 : Rule := ⟨.joint, "气象主管机构", "会同有关行政管理部门", "加强气象标准化建设与监督工作"⟩
theorem rule_88d50fc3e043_6 (e : Evidence) :
    review check_88d50fc3e043_6 e = .complete ↔ fulfilled check_88d50fc3e043_6 e :=
  complete_iff check_88d50fc3e043_6 e
example : tests check_88d50fc3e043_6 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《青海省气象灾害防御条例》
https://flk.npc.gov.cn/detail?id=ff808081736ba742017410b0c5cd5fb2
原文节选
第十九条（节选）　各级人民政府以及水利、自然资源等有关部门和单位应当定期检查河道、水库、堤防等防洪设施运行情况，
周期办理
-/
def check_6da46b3c6fbf_19 : Rule := ⟨.period, "各级人民政府以及水利、自然资源等有关部门和单位", "定期", "检查河道、水库、堤防等防洪设施运行情况"⟩
theorem rule_6da46b3c6fbf_19 (e : Evidence) :
    review check_6da46b3c6fbf_19 e = .complete ↔ fulfilled check_6da46b3c6fbf_19 e :=
  complete_iff check_6da46b3c6fbf_19 e
example : tests check_6da46b3c6fbf_19 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《青海省气象灾害防御条例》
https://flk.npc.gov.cn/detail?id=ff808081736ba742017410b0c5cd5fb2
原文节选
第三十五条（节选）　县级以上气象主管机构所属的气象台站应当及时向本级人民政府及其有关部门报告灾害性天气预报、警报和气象灾害预警信息。
及时办理
-/
def check_6da46b3c6fbf_35 : Rule := ⟨.time, "县级以上气象主管机构所属的气象台站", "及时", "向本级人民政府及其有关部门报告灾害性天气预报、警报和气象灾害预警信息"⟩
theorem rule_6da46b3c6fbf_35 (e : Evidence) :
    review check_6da46b3c6fbf_35 e = .complete ↔ fulfilled check_6da46b3c6fbf_35 e :=
  complete_iff check_6da46b3c6fbf_35 e
example : tests check_6da46b3c6fbf_35 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《青海省水利工程管理条例》
https://flk.npc.gov.cn/detail?id=ff808181905e6b3e019071392f6124cc
原文节选
第二十一条（节选）　水利工程所有者、经营者或者管理单位应当按照国家有关规定对水利工程开展安全鉴定，
依指定依据办理
-/
def check_a5ccae2ed23d_21 : Rule := ⟨.basis, "水利工程所有者、经营者或者管理单位", "按照国家有关规定", "对水利工程开展安全鉴定"⟩
theorem rule_a5ccae2ed23d_21 (e : Evidence) :
    review check_a5ccae2ed23d_21 e = .complete ↔ fulfilled check_a5ccae2ed23d_21 e :=
  complete_iff check_a5ccae2ed23d_21 e
example : tests check_a5ccae2ed23d_21 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《青海省消防条例》
https://flk.npc.gov.cn/detail?id=ff8081817cbae2b2017cbb9fbfef07c1
原文节选
第九条（节选）　各级人民政府及其有关部门、单位对在消防工作中作出贡献的单位和个人，应当按照有关规定予以表彰、奖励。
依指定依据办理
-/
def check_355d2b53d59e_9 : Rule := ⟨.basis, "各级人民政府及其有关部门、单位对在消防工作中作出贡献的单位和个人，", "按照有关规定", "予以表彰、奖励"⟩
theorem rule_355d2b53d59e_9 (e : Evidence) :
    review check_355d2b53d59e_9 e = .complete ↔ fulfilled check_355d2b53d59e_9 e :=
  complete_iff check_355d2b53d59e_9 e
example : tests check_355d2b53d59e_9 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《青海省消防条例》
https://flk.npc.gov.cn/detail?id=ff8081817cbae2b2017cbb9fbfef07c1
原文节选
第四十九条（节选）　消防救援机构接到报警后必须立即赶赴火灾现场，
立即办理
-/
def check_355d2b53d59e_49 : Rule := ⟨.time, "消防救援机构接到报警后", "立即", "赶赴火灾现场"⟩
theorem rule_355d2b53d59e_49 (e : Evidence) :
    review check_355d2b53d59e_49 e = .complete ↔ fulfilled check_355d2b53d59e_49 e :=
  complete_iff check_355d2b53d59e_49 e
example : tests check_355d2b53d59e_49 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《青海省消防条例》
https://flk.npc.gov.cn/detail?id=ff8081817cbae2b2017cbb9fbfef07c1
原文节选
第五十四条（节选）　对因参加扑救火灾或者应急救援受伤、致残或者死亡的人员，县级以上人民政府或者有关单位应当依照国家有关规定给予医疗、抚恤；
依指定依据办理
-/
def check_355d2b53d59e_54 : Rule := ⟨.basis, "对因参加扑救火灾或者应急救援受伤、致残或者死亡的人员，县级以上人民政府或者有关单位", "依照国家有关规定", "给予医疗、抚恤"⟩
theorem rule_355d2b53d59e_54 (e : Evidence) :
    review check_355d2b53d59e_54 e = .complete ↔ fulfilled check_355d2b53d59e_54 e :=
  complete_iff check_355d2b53d59e_54 e
example : tests check_355d2b53d59e_54 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《青海省涉及国家安全事项的建设项目管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818b6b80c1018b6ec77061089e
原文节选
第十六条（节选）　相关部门应当及时将涉及国家安全事项的建设项目转让、租借、管理、使用等信息通报国家安全机关。
及时办理
-/
def check_74002ef5e9ea_16 : Rule := ⟨.time, "相关部门", "及时", "将涉及国家安全事项的建设项目转让、租借、管理、使用等信息通报国家安全机关"⟩
theorem rule_74002ef5e9ea_16 (e : Evidence) :
    review check_74002ef5e9ea_16 e = .complete ↔ fulfilled check_74002ef5e9ea_16 e :=
  complete_iff check_74002ef5e9ea_16 e
example : tests check_74002ef5e9ea_16 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《青海省涉及国家安全事项的建设项目管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818b6b80c1018b6ec77061089e
原文节选
第二十二条（节选）　任何公民和组织发现涉及国家安全事项的建设项目建设、使用中存在危害国家安全的行为，应当及时向国家安全机关举报。
及时办理
-/
def check_74002ef5e9ea_22 : Rule := ⟨.time, "任何公民和组织发现涉及国家安全事项的建设项目建设、使用中存在危害国家安全的行为，", "及时", "向国家安全机关举报"⟩
theorem rule_74002ef5e9ea_22 (e : Evidence) :
    review check_74002ef5e9ea_22 e = .complete ↔ fulfilled check_74002ef5e9ea_22 e :=
  complete_iff check_74002ef5e9ea_22 e
example : tests check_74002ef5e9ea_22 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《青海省湟水流域水污染防治条例》
https://flk.npc.gov.cn/detail?id=ff808181905e6b3e01907141dccb2552
原文节选
第二十一条（节选）　直接向湟水流域水体排放应税污染物的企业事业单位和其他生产经营者为环境保护税的纳税人，应当依照《中华人民共和国环境保护税法》规定缴纳环境保护税。
依指定依据办理
-/
def check_886bc59cec07_21 : Rule := ⟨.basis, "直接向湟水流域水体排放应税污染物的企业事业单位和其他生产经营者为环境保护税的纳税人，", "依照《中华人民共和国环境保护税法》规定", "缴纳环境保护税"⟩
theorem rule_886bc59cec07_21 (e : Evidence) :
    review check_886bc59cec07_21 e = .complete ↔ fulfilled check_886bc59cec07_21 e :=
  complete_iff check_886bc59cec07_21 e
example : tests check_886bc59cec07_21 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《青海省湿地保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a0474b5def73e0
原文节选
第四十条（节选）　接到举报或者控告的部门应当及时核实、处理，
及时办理
-/
def check_5b2da4494e73_40 : Rule := ⟨.time, "接到举报或者控告的部门", "及时", "核实、处理"⟩
theorem rule_5b2da4494e73_40 (e : Evidence) :
    review check_5b2da4494e73_40 e = .complete ↔ fulfilled check_5b2da4494e73_40 e :=
  complete_iff check_5b2da4494e73_40 e
example : tests check_5b2da4494e73_40 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《青海省物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697249019bd91ed316572e
原文节选
第七十三条（节选）　物业存在安全隐患，危及公共利益及他人合法权益时，责任人应当及时维修养护，
及时办理
-/
def check_e5747f0801cf_73 : Rule := ⟨.time, "物业存在安全隐患，危及公共利益及他人合法权益时，责任人", "及时", "维修养护"⟩
theorem rule_e5747f0801cf_73 (e : Evidence) :
    review check_e5747f0801cf_73 e = .complete ↔ fulfilled check_e5747f0801cf_73 e :=
  complete_iff check_e5747f0801cf_73 e
example : tests check_e5747f0801cf_73 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《青海省生态环境保护条例》
https://flk.npc.gov.cn/detail?id=ff80818180e0a5d0018104c19d8a67b4
原文节选
第二十五条（节选）　县级以上人民政府应当每年向本级人民代表大会或者人民代表大会常务委员会报告环境状况和环境保护目标完成情况；
逐年办理
-/
def check_d11045ed66cf_25 : Rule := ⟨.period, "县级以上人民政府", "每年", "向本级人民代表大会或者人民代表大会常务委员会报告环境状况和环境保护目标完成情况"⟩
theorem rule_d11045ed66cf_25 (e : Evidence) :
    review check_d11045ed66cf_25 e = .complete ↔ fulfilled check_d11045ed66cf_25 e :=
  complete_iff check_d11045ed66cf_25 e
example : tests check_d11045ed66cf_25 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《青海省生态环境保护条例》
https://flk.npc.gov.cn/detail?id=ff80818180e0a5d0018104c19d8a67b4
原文节选
第五十五条（节选）　产生危险废物的单位应当按照国家有关规定制定危险废物管理计划，
依指定依据办理
-/
def check_d11045ed66cf_55 : Rule := ⟨.basis, "产生危险废物的单位", "按照国家有关规定", "制定危险废物管理计划"⟩
theorem rule_d11045ed66cf_55 (e : Evidence) :
    review check_d11045ed66cf_55 e = .complete ↔ fulfilled check_d11045ed66cf_55 e :=
  complete_iff check_d11045ed66cf_55 e
example : tests check_d11045ed66cf_55 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《青海省矿产资源管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebb2317b47a04
原文节选
第二十二条（节选）　探矿权人应当按照国家有关规定向省人民政府地质矿产主管部门汇交地质勘查报告和其他有价值的勘查资料。
依指定依据办理
-/
def check_06a1ef19c08b_22 : Rule := ⟨.basis, "探矿权人", "按照国家有关规定", "向省人民政府地质矿产主管部门汇交地质勘查报告和其他有价值的勘查资料"⟩
theorem rule_06a1ef19c08b_22 (e : Evidence) :
    review check_06a1ef19c08b_22 e = .complete ↔ fulfilled check_06a1ef19c08b_22 e :=
  complete_iff check_06a1ef19c08b_22 e
example : tests check_06a1ef19c08b_22 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《青海省矿产资源管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebb2317b47a04
原文节选
第五十一条（节选）　因矿业活动造成地质环境破坏或诱发地质灾害的，矿业权人应当及时采取必要的措施进行整治，
及时办理
-/
def check_06a1ef19c08b_51 : Rule := ⟨.time, "因矿业活动造成地质环境破坏或诱发地质灾害的，矿业权人", "及时", "采取必要的措施进行整治"⟩
theorem rule_06a1ef19c08b_51 (e : Evidence) :
    review check_06a1ef19c08b_51 e = .complete ↔ fulfilled check_06a1ef19c08b_51 e :=
  complete_iff check_06a1ef19c08b_51 e
example : tests check_06a1ef19c08b_51 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《青海省禁毒条例》
https://flk.npc.gov.cn/detail?id=ff8081817a389105017a3d1ba0640719
原文节选
第四十三条（节选）　乡（镇）人民政府、街道办事处收到通知后，应当立即对生活不能自理人员进行妥善安置，
立即办理
-/
def check_dc3f6704bba5_43 : Rule := ⟨.time, "乡（镇）人民政府、街道办事处收到通知后，", "立即", "对生活不能自理人员进行妥善安置"⟩
theorem rule_dc3f6704bba5_43 (e : Evidence) :
    review check_dc3f6704bba5_43 e = .complete ↔ fulfilled check_dc3f6704bba5_43 e :=
  complete_iff check_dc3f6704bba5_43 e
example : tests check_dc3f6704bba5_43 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《青海省科学技术普及条例》
https://flk.npc.gov.cn/detail?id=ff808081736ba7420174104efb8f5c25
原文节选
第十七条（节选）　自然资源、农业农村、林业草原、卫生健康、文化和旅游、生态环境、气象、地震、消防救援机构等部门或者单位有关科技知识的展览室（厅）等场所，应当定期举办对外开放日，
周期办理
-/
def check_1c0ae4883950_17 : Rule := ⟨.period, "自然资源、农业农村、林业草原、卫生健康、文化和旅游、生态环境、气象、地震、消防救援机构等部门或者单位有关科技知识的展览室（厅）等场所，", "定期", "举办对外开放日"⟩
theorem rule_1c0ae4883950_17 (e : Evidence) :
    review check_1c0ae4883950_17 e = .complete ↔ fulfilled check_1c0ae4883950_17 e :=
  complete_iff check_1c0ae4883950_17 e
example : tests check_1c0ae4883950_17 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《青海省统计条例》
https://flk.npc.gov.cn/detail?id=ff808181989c88400198a2a62d1a4cdf
原文节选
第五条（节选）　企业事业单位和其他组织应当按照国家有关规定配备专职或者兼职统计人员，
依指定依据办理
-/
def check_2cfdc4feda78_5 : Rule := ⟨.basis, "企业事业单位和其他组织", "按照国家有关规定", "配备专职或者兼职统计人员"⟩
theorem rule_2cfdc4feda78_5 (e : Evidence) :
    review check_2cfdc4feda78_5 e = .complete ↔ fulfilled check_2cfdc4feda78_5 e :=
  complete_iff check_2cfdc4feda78_5 e
example : tests check_2cfdc4feda78_5 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《青海省统计条例》
https://flk.npc.gov.cn/detail?id=ff808181989c88400198a2a62d1a4cdf
原文节选
第十六条（节选）　地方统计调查项目及其统计调查制度应当按照国家有关规定进行审批，
依指定依据办理
-/
def check_2cfdc4feda78_16 : Rule := ⟨.basis, "地方统计调查项目及其统计调查制度", "按照国家有关规定", "进行审批"⟩
theorem rule_2cfdc4feda78_16 (e : Evidence) :
    review check_2cfdc4feda78_16 e = .complete ↔ fulfilled check_2cfdc4feda78_16 e :=
  complete_iff check_2cfdc4feda78_16 e
example : tests check_2cfdc4feda78_16 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《青海省邮政条例》
https://flk.npc.gov.cn/detail?id=ff808181857bc62f01859b05b0173da1
原文节选
第二十条（节选）　邮政企业应当按照国家规定的期限提供免费查询服务，
依指定依据办理
-/
def check_66dc5d6ff3a0_20 : Rule := ⟨.basis, "邮政企业", "按照国家规定的期限", "提供免费查询服务"⟩
theorem rule_66dc5d6ff3a0_20 (e : Evidence) :
    review check_66dc5d6ff3a0_20 e = .complete ↔ fulfilled check_66dc5d6ff3a0_20 e :=
  complete_iff check_66dc5d6ff3a0_20 e
example : tests check_66dc5d6ff3a0_20 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《青海省邮政条例》
https://flk.npc.gov.cn/detail?id=ff808181857bc62f01859b05b0173da1
原文节选
第三十三条（节选）　邮政企业、快递企业应当及时完整地录入并提供邮政通信与信息安全监督管理相关工作数据。
及时办理
-/
def check_66dc5d6ff3a0_33 : Rule := ⟨.time, "邮政企业、快递企业", "及时", "完整地录入并提供邮政通信与信息安全监督管理相关工作数据"⟩
theorem rule_66dc5d6ff3a0_33 (e : Evidence) :
    review check_66dc5d6ff3a0_33 e = .complete ↔ fulfilled check_66dc5d6ff3a0_33 e :=
  complete_iff check_66dc5d6ff3a0_33 e
example : tests check_66dc5d6ff3a0_33 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《青海省防震减灾条例》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d017410ae72026385
原文节选
第十一条（节选）　坝高一百米以上或者库容五亿立方米以上的大型水库和受地震破坏后可能引发严重次生灾害的油气田、矿山、石油化工等重大建设工程的建设单位，应当按照国家规定建设专用地震监测台网并保持运行。
依指定依据办理
-/
def check_53400582515a_11 : Rule := ⟨.basis, "坝高一百米以上或者库容五亿立方米以上的大型水库和受地震破坏后可能引发严重次生灾害的油气田、矿山、石油化工等重大建设工程的建设单位，", "按照国家规定", "建设专用地震监测台网并保持运行"⟩
theorem rule_53400582515a_11 (e : Evidence) :
    review check_53400582515a_11 e = .complete ↔ fulfilled check_53400582515a_11 e :=
  complete_iff check_53400582515a_11 e
example : tests check_53400582515a_11 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《青海省防震减灾条例》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d017410ae72026385
原文节选
第十六条（节选）　报纸、广播、电视、互联网、移动通信等媒体或者单位，应当及时刊播县级以上地震工作主管部门确定的地震烈度速报信息和其他震情信息。
及时办理
-/
def check_53400582515a_16 : Rule := ⟨.time, "报纸、广播、电视、互联网、移动通信等媒体或者单位，", "及时", "刊播县级以上地震工作主管部门确定的地震烈度速报信息和其他震情信息"⟩
theorem rule_53400582515a_16 (e : Evidence) :
    review check_53400582515a_16 e = .complete ↔ fulfilled check_53400582515a_16 e :=
  complete_iff check_53400582515a_16 e
example : tests check_53400582515a_16 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《青海省非物质文化遗产条例》
https://flk.npc.gov.cn/detail?id=ff8081817cbae2b2017cbb9c8e5207aa
原文节选
第十六条（节选）　对通过调查或者其他途径发现的濒临消失的非物质文化遗产项目，县级人民政府文化和旅游主管部门应当立即实施抢救性保存措施，
立即办理
-/
def check_5c83bb455641_16 : Rule := ⟨.time, "对通过调查或者其他途径发现的濒临消失的非物质文化遗产项目，县级人民政府文化和旅游主管部门", "立即", "实施抢救性保存措施"⟩
theorem rule_5c83bb455641_16 (e : Evidence) :
    review check_5c83bb455641_16 e = .complete ↔ fulfilled check_5c83bb455641_16 e :=
  complete_iff check_5c83bb455641_16 e
example : tests check_5c83bb455641_16 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《青海省非物质文化遗产条例》
https://flk.npc.gov.cn/detail?id=ff8081817cbae2b2017cbb9c8e5207aa
原文节选
第二十八条（节选）　代表性项目失传或者不能以活态形式存续的，县级以上人民政府文化和旅游主管部门应当及时组织记录该项目的核心内容和独到技艺，
及时办理
-/
def check_5c83bb455641_28 : Rule := ⟨.time, "代表性项目失传或者不能以活态形式存续的，县级以上人民政府文化和旅游主管部门", "及时", "组织记录该项目的核心内容和独到技艺"⟩
theorem rule_5c83bb455641_28 (e : Evidence) :
    review check_5c83bb455641_28 e = .complete ↔ fulfilled check_5c83bb455641_28 e :=
  complete_iff check_5c83bb455641_28 e
example : tests check_5c83bb455641_28 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《青海省预算审查监督条例》
https://flk.npc.gov.cn/detail?id=ff8081817ddb134a017ddc1ce114030c
原文节选
第十六条（节选）　本级人民政府财政部门应当及时反馈研究处理情况。
及时办理
-/
def check_0da8de37db15_16 : Rule := ⟨.time, "本级人民政府财政部门", "及时", "反馈研究处理情况"⟩
theorem rule_0da8de37db15_16 (e : Evidence) :
    review check_0da8de37db15_16 e = .complete ↔ fulfilled check_0da8de37db15_16 e :=
  complete_iff check_0da8de37db15_16 e
example : tests check_0da8de37db15_16 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《青海省预算审查监督条例》
https://flk.npc.gov.cn/detail?id=ff8081817ddb134a017ddc1ce114030c
原文节选
第三十条（节选）　预算执行中出台重要的增加财政收入或者支出的政策措施或者预算收支结构发生重大变化的情况，政府财政部门应当及时向本级人民代表大会财政经济委员会通报。
及时办理
-/
def check_0da8de37db15_30 : Rule := ⟨.time, "预算执行中出台重要的增加财政收入或者支出的政策措施或者预算收支结构发生重大变化的情况，政府财政部门", "及时", "向本级人民代表大会财政经济委员会通报"⟩
theorem rule_0da8de37db15_30 (e : Evidence) :
    review check_0da8de37db15_30 e = .complete ↔ fulfilled check_0da8de37db15_30 e :=
  complete_iff check_0da8de37db15_30 e
example : tests check_0da8de37db15_30 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《青海省食品生产加工小作坊和食品摊贩管理条例》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d017410a2027c633c
原文节选
第二十一条（节选）　申请办理食品摊贩登记卡应当如实提供经营食品品种和身份证、有效健康证明、住址、联系方式等信息。
如实提供
-/
def check_356f829d330f_21 : Rule := ⟨.truthful, "申请办理食品摊贩登记卡", "如实", "提供经营食品品种和身份证、有效健康证明、住址、联系方式等信息"⟩
theorem rule_356f829d330f_21 (e : Evidence) :
    review check_356f829d330f_21 e = .complete ↔ fulfilled check_356f829d330f_21 e :=
  complete_iff check_356f829d330f_21 e
example : tests check_356f829d330f_21 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《青海省高原美丽城镇建设促进条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd40176880e4f4405a0
原文节选
第二十六条（节选）　省人民政府住房和城乡建设主管部门应当会同有关部门建立健全建筑垃圾减量化和资源化利用工作机制，
会同办理
-/
def check_c25e3eea7ada_26 : Rule := ⟨.joint, "省人民政府住房和城乡建设主管部门", "会同有关部门", "建立健全建筑垃圾减量化和资源化利用工作机制"⟩
theorem rule_c25e3eea7ada_26 (e : Evidence) :
    review check_c25e3eea7ada_26 e = .complete ↔ fulfilled check_c25e3eea7ada_26 e :=
  complete_iff check_c25e3eea7ada_26 e
example : tests check_c25e3eea7ada_26 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《青海省高速公路条例》
https://flk.npc.gov.cn/detail?id=ff8080816f21a161016f319044e61557
原文节选
第十四条（节选）　高速公路经营者应当按照国家和省有关规定做好高速公路绿化和用地范围水土保持工作。
依指定依据办理
-/
def check_32250ed8d37c_14 : Rule := ⟨.basis, "高速公路经营者", "按照国家和省有关规定", "做好高速公路绿化和用地范围水土保持工作"⟩
theorem rule_32250ed8d37c_14 (e : Evidence) :
    review check_32250ed8d37c_14 e = .complete ↔ fulfilled check_32250ed8d37c_14 e :=
  complete_iff check_32250ed8d37c_14 e
example : tests check_32250ed8d37c_14 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《青海省高速公路条例》
https://flk.npc.gov.cn/detail?id=ff8080816f21a161016f319044e61557
原文节选
第二十二条（节选）　发现高速公路及其附属设施损毁等安全通行隐患的，应当立即设置警示标志和安全防护设施，
立即办理
-/
def check_32250ed8d37c_22 : Rule := ⟨.time, "发现高速公路及其附属设施损毁等安全通行隐患的，", "立即", "设置警示标志和安全防护设施"⟩
theorem rule_32250ed8d37c_22 (e : Evidence) :
    review check_32250ed8d37c_22 e = .complete ↔ fulfilled check_32250ed8d37c_22 e :=
  complete_iff check_32250ed8d37c_22 e
example : tests check_32250ed8d37c_22 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《青海省高速公路条例》
https://flk.npc.gov.cn/detail?id=ff8080816f21a161016f319044e61557
原文节选
第二十四条（节选）　高速公路经批准调整为城市道路的，高速公路经营者应当及时向调整路段的所在地市（州）人民政府办理该路段的管理和养护移交手续，
及时办理
-/
def check_32250ed8d37c_24 : Rule := ⟨.time, "高速公路经批准调整为城市道路的，高速公路经营者", "及时", "向调整路段的所在地市（州）人民政府办理该路段的管理和养护移交手续"⟩
theorem rule_32250ed8d37c_24 (e : Evidence) :
    review check_32250ed8d37c_24 e = .complete ↔ fulfilled check_32250ed8d37c_24 e :=
  complete_iff check_32250ed8d37c_24 e
example : tests check_32250ed8d37c_24 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《青海省高速公路条例》
https://flk.npc.gov.cn/detail?id=ff8080816f21a161016f319044e61557
原文节选
第三十八条（节选）　封闭高速公路的情形消除后应当及时开通高速公路并发布信息。
及时办理
-/
def check_32250ed8d37c_38 : Rule := ⟨.time, "封闭高速公路的情形消除后", "及时", "开通高速公路并发布信息"⟩
theorem rule_32250ed8d37c_38 (e : Evidence) :
    review check_32250ed8d37c_38 e = .complete ↔ fulfilled check_32250ed8d37c_38 e :=
  complete_iff check_32250ed8d37c_38 e
example : tests check_32250ed8d37c_38 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《青海省高速公路条例》
https://flk.npc.gov.cn/detail?id=ff8080816f21a161016f319044e61557
原文节选
第四十六条（节选）　高速公路入口应当按照国家规定设置检测设备，
依指定依据办理
-/
def check_32250ed8d37c_46 : Rule := ⟨.basis, "高速公路入口", "按照国家规定", "设置检测设备"⟩
theorem rule_32250ed8d37c_46 (e : Evidence) :
    review check_32250ed8d37c_46 e = .complete ↔ fulfilled check_32250ed8d37c_46 e :=
  complete_iff check_32250ed8d37c_46 e
example : tests check_32250ed8d37c_46 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement

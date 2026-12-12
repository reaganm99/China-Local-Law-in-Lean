import LocalLaw.Procedure

/- 定义依次保存核对方式、义务词前的原文、程序限定和行为。前文为空时主体须从上下文确定。
先按完整条文核对主体、适用条件、例外及义务是否已到履行时点。done 只记录行为本身。
时间要求按原文核实，不能把“及时”换算成固定天数。定期和每年按本次选定的一个周期核对。
书面、如实、会同、公开及指定依据分别取证。免费和无偿仅就是否收费核对，未知金额保留待核。
引文止于逗号时只核对该段，后续要求未在此展开。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Procedure

/- 《《湖南省水上交通安全条例（通过稿）》》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612828b67c6b83
原文节选
第八条（节选）　船舶应当按照有关规定配备消防、救生、通信设施设备和船舶自动识别系统，
依指定依据办理
-/
def check_2916068213cd_8 : Rule := ⟨.basis, "船舶", "按照有关规定", "配备消防、救生、通信设施设备和船舶自动识别系统"⟩
theorem rule_2916068213cd_8 (e : Evidence) :
    review check_2916068213cd_8 e = .complete ↔ fulfilled check_2916068213cd_8 e :=
  complete_iff check_2916068213cd_8 e
example : tests check_2916068213cd_8 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《《湖南省水上交通安全条例（通过稿）》》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612828b67c6b83
原文节选
第十八条（节选）　在建和已建的拦、跨通航水域建筑物、构筑物，其建设单位或者管理单位应当按照国家规定设置防撞设施、助航标志。
依指定依据办理
-/
def check_2916068213cd_18 : Rule := ⟨.basis, "在建和已建的拦、跨通航水域建筑物、构筑物，其建设单位或者管理单位", "按照国家规定", "设置防撞设施、助航标志"⟩
theorem rule_2916068213cd_18 (e : Evidence) :
    review check_2916068213cd_18 e = .complete ↔ fulfilled check_2916068213cd_18 e :=
  complete_iff check_2916068213cd_18 e
example : tests check_2916068213cd_18 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《中国（湖南）自由贸易试验区条例》
https://flk.npc.gov.cn/detail?id=ff8081817e5815dc017e767ffe7c311c
原文节选
第十六条（节选）　有监管职责的单位应当及时主动提供信息，
及时办理
-/
def check_d2f6b02d9abf_16 : Rule := ⟨.time, "有监管职责的单位", "及时", "主动提供信息"⟩
theorem rule_d2f6b02d9abf_16 (e : Evidence) :
    review check_d2f6b02d9abf_16 e = .complete ↔ fulfilled check_d2f6b02d9abf_16 e :=
  complete_iff check_d2f6b02d9abf_16 e
example : tests check_d2f6b02d9abf_16 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《湖南省中小学校幼儿园规划建设条例》
https://flk.npc.gov.cn/detail?id=ff8081817f3b9178017f909e0d906182
原文节选
第四条（节选）　设区的市、县（市）人民政府教育部门应当会同规划部门组织编制中小学校、幼儿园布局专项规划，
会同办理
-/
def check_a8312104dc2c_4 : Rule := ⟨.joint, "设区的市、县（市）人民政府教育部门", "会同规划部门", "组织编制中小学校、幼儿园布局专项规划"⟩
theorem rule_a8312104dc2c_4 (e : Evidence) :
    review check_a8312104dc2c_4 e = .complete ↔ fulfilled check_a8312104dc2c_4 e :=
  complete_iff check_a8312104dc2c_4 e
example : tests check_a8312104dc2c_4 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《湖南省中小学校幼儿园规划建设条例》
https://flk.npc.gov.cn/detail?id=ff8081817f3b9178017f909e0d906182
原文节选
第九条（节选）　详细规划涉及需要预留或者调整中小学校、幼儿园建设用地的，报同级人民政府审批前，应当书面征求教育部门的意见。
书面方式
-/
def check_a8312104dc2c_9 : Rule := ⟨.written, "详细规划涉及需要预留或者调整中小学校、幼儿园建设用地的，报同级人民政府审批前，", "书面", "征求教育部门的意见"⟩
theorem rule_a8312104dc2c_9 (e : Evidence) :
    review check_a8312104dc2c_9 e = .complete ↔ fulfilled check_a8312104dc2c_9 e :=
  complete_iff check_a8312104dc2c_9 e
example : tests check_a8312104dc2c_9 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《湖南省乡村公路条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281f923e610b
原文节选
第十二条（节选）　乡村公路因严重自然灾害或者其他突发事件中断或者严重损坏，县级人民政府、乡级人民政府应当及时组织修复。
及时办理
-/
def check_d40ee9839b61_12 : Rule := ⟨.time, "乡村公路因严重自然灾害或者其他突发事件中断或者严重损坏，县级人民政府、乡级人民政府", "及时", "组织修复"⟩
theorem rule_d40ee9839b61_12 (e : Evidence) :
    review check_d40ee9839b61_12 e = .complete ↔ fulfilled check_d40ee9839b61_12 e :=
  complete_iff check_d40ee9839b61_12 e
example : tests check_d40ee9839b61_12 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《湖南省乡镇人民代表大会工作条例》
https://flk.npc.gov.cn/detail?id=ff808181844230ec01851a52f15c5ce4
原文节选
第十八条（节选）　提名人应当如实介绍所提名的候选人情况。
如实提供
-/
def check_42ec4a660a56_18 : Rule := ⟨.truthful, "提名人", "如实", "介绍所提名的候选人情况"⟩
theorem rule_42ec4a660a56_18 (e : Evidence) :
    review check_42ec4a660a56_18 e = .complete ↔ fulfilled check_42ec4a660a56_18 e :=
  complete_iff check_42ec4a660a56_18 e
example : tests check_42ec4a660a56_18 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《湖南省乡镇人民代表大会工作条例》
https://flk.npc.gov.cn/detail?id=ff808181844230ec01851a52f15c5ce4
原文节选
第四十条（节选）　乡镇人民代表大会代表资格审查委员会组成人员出现缺额时应当及时进行补充。
及时办理
-/
def check_42ec4a660a56_40 : Rule := ⟨.time, "乡镇人民代表大会代表资格审查委员会组成人员出现缺额时", "及时", "进行补充"⟩
theorem rule_42ec4a660a56_40 (e : Evidence) :
    review check_42ec4a660a56_40 e = .complete ↔ fulfilled check_42ec4a660a56_40 e :=
  complete_iff check_42ec4a660a56_40 e
example : tests check_42ec4a660a56_40 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《湖南省乡镇财政管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612817d2f5586e
原文节选
第三十四条（节选）　乡镇人民政府对外投资、处置资产、使用大额资金以及实施其他重大财政经济业务事项，应当按照行政程序规定进行决策。
依指定依据办理
-/
def check_a3165bd450e6_34 : Rule := ⟨.basis, "乡镇人民政府对外投资、处置资产、使用大额资金以及实施其他重大财政经济业务事项，", "按照行政程序规定", "进行决策"⟩
theorem rule_a3165bd450e6_34 (e : Evidence) :
    review check_a3165bd450e6_34 e = .complete ↔ fulfilled check_a3165bd450e6_34 e :=
  complete_iff check_a3165bd450e6_34 e
example : tests check_a3165bd450e6_34 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《湖南省人力资源市场条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760196a4bfed8a17f1
原文节选
第十二条（节选）　求职者求职应当如实提供个人基本情况，
如实提供
-/
def check_06004adb6b71_12 : Rule := ⟨.truthful, "求职者求职", "如实", "提供个人基本情况"⟩
theorem rule_06004adb6b71_12 (e : Evidence) :
    review check_06004adb6b71_12 e = .complete ↔ fulfilled check_06004adb6b71_12 e :=
  complete_iff check_06004adb6b71_12 e
example : tests check_06004adb6b71_12 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《湖南省人民代表大会代表建议、批评和意见工作条例》
https://flk.npc.gov.cn/detail?id=ff80818188d322d50189068fe8a7447b
原文节选
第十七条（节选）　已经解决或者确因客观情况发生变化未能解决的，应当及时书面告知代表，
及时办理
-/
def check_78973d791531_17 : Rule := ⟨.time, "已经解决或者确因客观情况发生变化未能解决的，", "及时", "书面告知代表"⟩
theorem rule_78973d791531_17 (e : Evidence) :
    review check_78973d791531_17 e = .complete ↔ fulfilled check_78973d791531_17 e :=
  complete_iff check_78973d791531_17 e
example : tests check_78973d791531_17 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《湖南省人民代表大会常务委员会讨论、决定重大事项的规定》
https://flk.npc.gov.cn/detail?id=ff808181971b83ab0197e4229e5a35ac
原文节选
第四条（节选）　省人大常委会讨论、决定重大事项的情况，应当每年向省人民代表大会报告，
逐年办理
-/
def check_89b11d5aa2ba_4 : Rule := ⟨.period, "省人大常委会讨论、决定重大事项的情况，", "每年", "向省人民代表大会报告"⟩
theorem rule_89b11d5aa2ba_4 (e : Evidence) :
    review check_89b11d5aa2ba_4 e = .complete ↔ fulfilled check_89b11d5aa2ba_4 e :=
  complete_iff check_89b11d5aa2ba_4 e
example : tests check_89b11d5aa2ba_4 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《湖南省人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=ff808181927f12760193f26411414c8a
原文节选
第四十三条（节选）　省人民代表大会会议选举，应当当场公布候选人的得票数，
当场办理
-/
def check_af71b7de1f3a_43 : Rule := ⟨.time, "省人民代表大会会议选举，", "当场", "公布候选人的得票数"⟩
theorem rule_af71b7de1f3a_43 (e : Evidence) :
    review check_af71b7de1f3a_43 e = .complete ↔ fulfilled check_af71b7de1f3a_43 e :=
  complete_iff check_af71b7de1f3a_43 e
example : tests check_af71b7de1f3a_43 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《湖南省企业工资集体协商条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128188817593e
原文节选
第二十八条（节选）　在工资集体协商会议召开五个工作日前，协商双方应当如实向对方提供协商方案以及与协商方案相关的信息和资料。
如实提供
-/
def check_89b834292f78_28 : Rule := ⟨.truthful, "在工资集体协商会议召开五个工作日前，协商双方", "如实", "向对方提供协商方案以及与协商方案相关的信息和资料"⟩
theorem rule_89b834292f78_28 (e : Evidence) :
    review check_89b834292f78_28 e = .complete ↔ fulfilled check_89b834292f78_28 e :=
  complete_iff check_89b834292f78_28 e
example : tests check_89b834292f78_28 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《湖南省体育后备人才培养条例》
https://flk.npc.gov.cn/detail?id=ff8081818d1708e0018d1fc9edc42607
原文节选
第十八条（节选）　省、设区的市（自治州）人民政府体育行政部门应当会同同级教育行政部门建立体育后备人才数据库，
会同办理
-/
def check_0014102361e9_18 : Rule := ⟨.joint, "省、设区的市（自治州）人民政府体育行政部门", "会同同级教育行政部门", "建立体育后备人才数据库"⟩
theorem rule_0014102361e9_18 (e : Evidence) :
    review check_0014102361e9_18 e = .complete ↔ fulfilled check_0014102361e9_18 e :=
  complete_iff check_0014102361e9_18 e
example : tests check_0014102361e9_18 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《湖南省体育经营活动管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612877065f34f3
原文节选
第六条（节选）　举办攀登山峰活动、举办健身气功活动及设立站点、开办武术学校、开办少年儿童体育学校，应当按照国家规定办理审批手续。
依指定依据办理
-/
def check_673dbdadd69f_6 : Rule := ⟨.basis, "举办攀登山峰活动、举办健身气功活动及设立站点、开办武术学校、开办少年儿童体育学校，", "按照国家规定", "办理审批手续"⟩
theorem rule_673dbdadd69f_6 (e : Evidence) :
    review check_673dbdadd69f_6 e = .complete ↔ fulfilled check_673dbdadd69f_6 e :=
  complete_iff check_673dbdadd69f_6 e
example : tests check_673dbdadd69f_6 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《湖南省体育经营活动管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612877065f34f3
原文节选
第十条（节选）　发布体育竞赛、体育表演经营活动的广告，应当按照国家有关广告管理的规定办理审批手续。
依指定依据办理
-/
def check_673dbdadd69f_10 : Rule := ⟨.basis, "发布体育竞赛、体育表演经营活动的广告，", "按照国家有关广告管理的规定", "办理审批手续"⟩
theorem rule_673dbdadd69f_10 (e : Evidence) :
    review check_673dbdadd69f_10 e = .complete ↔ fulfilled check_673dbdadd69f_10 e :=
  complete_iff check_673dbdadd69f_10 e
example : tests check_673dbdadd69f_10 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《湖南省促进农机装备高质量发展若干规定》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f588019d4d52877b5b63
原文节选
第十二条（节选）　省人民政府农业农村部门应当会同数据部门建立农机装备信息化管理平台和信息共享机制，
会同办理
-/
def check_3e930aa49a6e_12 : Rule := ⟨.joint, "省人民政府农业农村部门", "会同数据部门", "建立农机装备信息化管理平台和信息共享机制"⟩
theorem rule_3e930aa49a6e_12 (e : Evidence) :
    review check_3e930aa49a6e_12 e = .complete ↔ fulfilled check_3e930aa49a6e_12 e :=
  complete_iff check_3e930aa49a6e_12 e
example : tests check_3e930aa49a6e_12 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《湖南省促进金融支持科技型中小企业创新发展若干规定》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01961433cb5c4fe7
原文节选
第十条（节选）　省人民政府应当及时制定尽职免责的实施细则和负面清单。
及时办理
-/
def check_1e4949aef3e2_10 : Rule := ⟨.time, "省人民政府", "及时", "制定尽职免责的实施细则和负面清单"⟩
theorem rule_1e4949aef3e2_10 (e : Evidence) :
    review check_1e4949aef3e2_10 e = .complete ↔ fulfilled check_1e4949aef3e2_10 e :=
  complete_iff check_1e4949aef3e2_10 e
example : tests check_1e4949aef3e2_10 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《湖南省农业环境保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612888b8ad3fce
原文节选
第二十九条（节选）　发生农业环境污染事故，造成污染事故的单位或者个人必须立即采取措施处理，
立即办理
-/
def check_0da9261f43f9_29 : Rule := ⟨.time, "发生农业环境污染事故，造成污染事故的单位或者个人", "立即", "采取措施处理"⟩
theorem rule_0da9261f43f9_29 (e : Evidence) :
    review check_0da9261f43f9_29 e = .complete ↔ fulfilled check_0da9261f43f9_29 e :=
  complete_iff check_0da9261f43f9_29 e
example : tests check_0da9261f43f9_29 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《湖南省南岳衡山风景名胜区保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a05c04d1172318
原文节选
第四条（节选）　南岳区人民政府负责南岳衡山风景名胜区的保护和管理工作，应当每年向南岳区人民代表大会或者其常务委员会和衡阳市人民政府报告风景名胜区的保护和管理工作情况。
逐年办理
-/
def check_2190882a59d1_4 : Rule := ⟨.period, "南岳区人民政府负责南岳衡山风景名胜区的保护和管理工作，", "每年", "向南岳区人民代表大会或者其常务委员会和衡阳市人民政府报告风景名胜区的保护和管理工作情况"⟩
theorem rule_2190882a59d1_4 (e : Evidence) :
    review check_2190882a59d1_4 e = .complete ↔ fulfilled check_2190882a59d1_4 e :=
  complete_iff check_2190882a59d1_4 e
example : tests check_2190882a59d1_4 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《湖南省南岳衡山风景名胜区保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a05c04d1172318
原文节选
第二十一条（节选）　南岳衡山风景名胜区内的建设项目，在规划选址阶段应当按照有关规定进行环境影响评价和地质灾害评估，
依指定依据办理
-/
def check_2190882a59d1_21 : Rule := ⟨.basis, "南岳衡山风景名胜区内的建设项目，在规划选址阶段", "按照有关规定", "进行环境影响评价和地质灾害评估"⟩
theorem rule_2190882a59d1_21 (e : Evidence) :
    review check_2190882a59d1_21 e = .complete ↔ fulfilled check_2190882a59d1_21 e :=
  complete_iff check_2190882a59d1_21 e
example : tests check_2190882a59d1_21 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《湖南省县级以上人民代表大会常务委员会监督条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd63e019b0c5813d95798
原文节选
第四十一条（节选）　跟踪检查的情况应当及时向主任会议报告。
及时办理
-/
def check_937e2cef25da_41 : Rule := ⟨.time, "跟踪检查的情况", "及时", "向主任会议报告"⟩
theorem rule_937e2cef25da_41 (e : Evidence) :
    review check_937e2cef25da_41 e = .complete ↔ fulfilled check_937e2cef25da_41 e :=
  complete_iff check_937e2cef25da_41 e
example : tests check_937e2cef25da_41 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《湖南省县级以下人民代表大会代表直接选举细则》
https://flk.npc.gov.cn/detail?id=ff8081817bc2fb63017bc30fc8fa00a2
原文节选
第七条（节选）　选举委员会应当及时公布选民名单、选举日期、代表候选人名单、当选代表名单等选举信息。
及时办理
-/
def check_27397d0c188a_7 : Rule := ⟨.time, "选举委员会", "及时", "公布选民名单、选举日期、代表候选人名单、当选代表名单等选举信息"⟩
theorem rule_27397d0c188a_7 (e : Evidence) :
    review check_27397d0c188a_7 e = .complete ↔ fulfilled check_27397d0c188a_7 e :=
  complete_iff check_27397d0c188a_7 e
example : tests check_27397d0c188a_7 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《湖南省县级以下人民代表大会代表直接选举细则》
https://flk.npc.gov.cn/detail?id=ff8081817bc2fb63017bc30fc8fa00a2
原文节选
第四十九条（节选）　选举委员会发现有破坏选举的行为或者收到对破坏选举行为的举报，应当及时依法调查处理；
及时办理
-/
def check_27397d0c188a_49 : Rule := ⟨.time, "选举委员会发现有破坏选举的行为或者收到对破坏选举行为的举报，", "及时", "依法调查处理"⟩
theorem rule_27397d0c188a_49 (e : Evidence) :
    review check_27397d0c188a_49 e = .complete ↔ fulfilled check_27397d0c188a_49 e :=
  complete_iff check_27397d0c188a_49 e
example : tests check_27397d0c188a_49 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《湖南省噪声污染防治若干规定》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a05bef426d67c3
原文节选
第二十条（节选）　管理区域内发生违反噪声污染防治法律、法规规定和管理规约约定行为，干扰他人正常生活、工作和学习的，村（居）民委员会、业主委员会、物业服务人应当及时劝阻、调解；
及时办理
-/
def check_6363cb16537e_20 : Rule := ⟨.time, "管理区域内发生违反噪声污染防治法律、法规规定和管理规约约定行为，干扰他人正常生活、工作和学习的，村（居）民委员会、业主委员会、物业服务人", "及时", "劝阻、调解"⟩
theorem rule_6363cb16537e_20 (e : Evidence) :
    review check_6363cb16537e_20 e = .complete ↔ fulfilled check_6363cb16537e_20 e :=
  complete_iff check_6363cb16537e_20 e
example : tests check_6363cb16537e_20 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《湖南省土地利用总体规划条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612880e1383a53
原文节选
第二十一条（节选）　建设项目占用土地，涉及农用地转为建设用地的，必须按照《土地管理法》第四十四条的规定办理农用地转用审批手续。
依指定依据办理
-/
def check_7d17c1adf523_21 : Rule := ⟨.basis, "建设项目占用土地，涉及农用地转为建设用地的，", "按照《土地管理法》第四十四条的规定", "办理农用地转用审批手续"⟩
theorem rule_7d17c1adf523_21 (e : Evidence) :
    review check_7d17c1adf523_21 e = .complete ↔ fulfilled check_7d17c1adf523_21 e :=
  complete_iff check_7d17c1adf523_21 e
example : tests check_7d17c1adf523_21 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《湖南省土地监察条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612880f67a3a61
原文节选
第十七条（节选）　对发生在本行政区域内无管辖权的案件，应当及时向有管辖权的上级土地管理部门报告。
及时办理
-/
def check_5139f0d95453_17 : Rule := ⟨.time, "对发生在本行政区域内无管辖权的案件，", "及时", "向有管辖权的上级土地管理部门报告"⟩
theorem rule_5139f0d95453_17 (e : Evidence) :
    review check_5139f0d95453_17 e = .complete ↔ fulfilled check_5139f0d95453_17 e :=
  complete_iff check_5139f0d95453_17 e
example : tests check_5139f0d95453_17 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《湖南省土地监察条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612880f67a3a61
原文节选
第二十条（节选）　对立案查处的土地违法案件的当事人，土地管理部门应当及时发出通知书，
及时办理
-/
def check_5139f0d95453_20 : Rule := ⟨.time, "对立案查处的土地违法案件的当事人，土地管理部门", "及时", "发出通知书"⟩
theorem rule_5139f0d95453_20 (e : Evidence) :
    review check_5139f0d95453_20 e = .complete ↔ fulfilled check_5139f0d95453_20 e :=
  complete_iff check_5139f0d95453_20 e
example : tests check_5139f0d95453_20 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《湖南省地方金融监督管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818225750b018280b114a41882
原文节选
第十一条（节选）　地方金融组织应当按照国家和本省有关规定开展金融业务，
依指定依据办理
-/
def check_3267d4dc36fb_11 : Rule := ⟨.basis, "地方金融组织", "按照国家和本省有关规定", "开展金融业务"⟩
theorem rule_3267d4dc36fb_11 (e : Evidence) :
    review check_3267d4dc36fb_11 e = .complete ↔ fulfilled check_3267d4dc36fb_11 e :=
  complete_iff check_3267d4dc36fb_11 e
example : tests check_3267d4dc36fb_11 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《湖南省地质环境保护条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb681ce128016836dcd7220982
原文节选
第十六条（节选）　探矿权人在矿产资源勘查活动结束后，矿产资源所在地县级人民政府地质环境主管部门应当及时督促探矿权人对遗留的钻孔、探井、探槽、巷道等进行回填、封闭，
及时办理
-/
def check_d18d4c4b1a83_16 : Rule := ⟨.time, "探矿权人在矿产资源勘查活动结束后，矿产资源所在地县级人民政府地质环境主管部门", "及时", "督促探矿权人对遗留的钻孔、探井、探槽、巷道等进行回填、封闭"⟩
theorem rule_d18d4c4b1a83_16 (e : Evidence) :
    review check_d18d4c4b1a83_16 e = .complete ↔ fulfilled check_d18d4c4b1a83_16 e :=
  complete_iff check_d18d4c4b1a83_16 e
example : tests check_d18d4c4b1a83_16 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《湖南省城市综合管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24df58018c84eecb3930cd
原文节选
第二十七条（节选）　城市供水、排水、供气、电力、通信等管线权属单位应当及时报送专项管线信息。
及时办理
-/
def check_c80f74b9c063_27 : Rule := ⟨.time, "城市供水、排水、供气、电力、通信等管线权属单位", "及时", "报送专项管线信息"⟩
theorem rule_c80f74b9c063_27 (e : Evidence) :
    review check_c80f74b9c063_27 e = .complete ↔ fulfilled check_c80f74b9c063_27 e :=
  complete_iff check_c80f74b9c063_27 e
example : tests check_c80f74b9c063_27 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《湖南省城镇蔬菜基地管理条例》
https://flk.npc.gov.cn/detail?id=ff808081736ba7420173c2e69f6a2778
原文节选
第九条（节选）　乡、镇、村非居民住宅建设使用蔬菜基地，用地单位应当按照土地管理法律、法规的规定办理有关手续，
依指定依据办理
-/
def check_5265bac1856e_9 : Rule := ⟨.basis, "乡、镇、村非居民住宅建设使用蔬菜基地，用地单位", "按照土地管理法律、法规的规定", "办理有关手续"⟩
theorem rule_5265bac1856e_9 (e : Evidence) :
    review check_5265bac1856e_9 e = .complete ↔ fulfilled check_5265bac1856e_9 e :=
  complete_iff check_5265bac1856e_9 e
example : tests check_5265bac1856e_9 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《湖南省基本农田保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612880e74f3a58
原文节选
第十七条（节选）　县级人民政府农业行政主管部门应当会同土地行政主管部门按照国家有关规定，
会同办理
-/
def check_4dcc74973216_17 : Rule := ⟨.joint, "县级人民政府农业行政主管部门", "会同土地行政主管部门", "按照国家有关规定"⟩
theorem rule_4dcc74973216_17 (e : Evidence) :
    review check_4dcc74973216_17 e = .complete ↔ fulfilled check_4dcc74973216_17 e :=
  complete_iff check_4dcc74973216_17 e
example : tests check_4dcc74973216_17 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《湖南省外来物种管理条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd4017693950f2817d4
原文节选
第十三条（节选）　省人民政府农业农村、林业、卫生健康等行政主管部门应当定期组织对外来物种的种类、分布、传入途径、危害、损失等情况进行调查，
周期办理
-/
def check_a23e6517915b_13 : Rule := ⟨.period, "省人民政府农业农村、林业、卫生健康等行政主管部门", "定期", "组织对外来物种的种类、分布、传入途径、危害、损失等情况进行调查"⟩
theorem rule_a23e6517915b_13 (e : Evidence) :
    review check_a23e6517915b_13 e = .complete ↔ fulfilled check_a23e6517915b_13 e :=
  complete_iff check_a23e6517915b_13 e
example : tests check_a23e6517915b_13 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《湖南省外来物种管理条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd4017693950f2817d4
原文节选
第二十四条（节选）　对一类、二类外来物种及其后代，应当按照国家有关规定进行标记或者标识。
依指定依据办理
-/
def check_a23e6517915b_24 : Rule := ⟨.basis, "对一类、二类外来物种及其后代，", "按照国家有关规定", "进行标记或者标识"⟩
theorem rule_a23e6517915b_24 (e : Evidence) :
    review check_a23e6517915b_24 e = .complete ↔ fulfilled check_a23e6517915b_24 e :=
  complete_iff check_a23e6517915b_24 e
example : tests check_a23e6517915b_24 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《湖南省外来物种管理条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd4017693950f2817d4
原文节选
第二十五条（节选）　一类、二类外来物种发生逃逸、扩散、外泄的，引入者、生产经营者应当立即向当地农业农村、林业或者卫生健康等相关行政主管部门报告，
立即办理
-/
def check_a23e6517915b_25 : Rule := ⟨.time, "一类、二类外来物种发生逃逸、扩散、外泄的，引入者、生产经营者", "立即", "向当地农业农村、林业或者卫生健康等相关行政主管部门报告"⟩
theorem rule_a23e6517915b_25 (e : Evidence) :
    review check_a23e6517915b_25 e = .complete ↔ fulfilled check_a23e6517915b_25 e :=
  complete_iff check_a23e6517915b_25 e
example : tests check_a23e6517915b_25 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《湖南省大中型水库移民条例》
https://flk.npc.gov.cn/detail?id=ff8081817b9fa4e9017baaea56020eeb
原文节选
第九条（节选）　没有成立项目法人的大中型水库，项目主管部门应当会同移民区和移民安置区县级以上人民政府编制移民安置规划大纲，
会同办理
-/
def check_154248f7cd84_9 : Rule := ⟨.joint, "没有成立项目法人的大中型水库，项目主管部门", "会同移民区和移民安置区县级以上人民政府", "编制移民安置规划大纲"⟩
theorem rule_154248f7cd84_9 (e : Evidence) :
    review check_154248f7cd84_9 e = .complete ↔ fulfilled check_154248f7cd84_9 e :=
  complete_iff check_154248f7cd84_9 e
example : tests check_154248f7cd84_9 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《湖南省大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a05bf559e459cb
原文节选
第八条（节选）　省人民政府发展和改革主管部门应当会同有关主管部门制定煤炭消费总量中长期控制目标，
会同办理
-/
def check_f247cf0f2efd_8 : Rule := ⟨.joint, "省人民政府发展和改革主管部门", "会同有关主管部门", "制定煤炭消费总量中长期控制目标"⟩
theorem rule_f247cf0f2efd_8 (e : Evidence) :
    review check_f247cf0f2efd_8 e = .complete ↔ fulfilled check_f247cf0f2efd_8 e :=
  complete_iff check_f247cf0f2efd_8 e
example : tests check_f247cf0f2efd_8 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《湖南省大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a05bf559e459cb
原文节选
第三十条（节选）　未达到国家大气环境质量标准的设区的市（自治州）、县（市、区）人民政府应当及时编制大气环境质量限期达标规划，
及时办理
-/
def check_f247cf0f2efd_30 : Rule := ⟨.time, "未达到国家大气环境质量标准的设区的市（自治州）、县（市、区）人民政府", "及时", "编制大气环境质量限期达标规划"⟩
theorem rule_f247cf0f2efd_30 (e : Evidence) :
    review check_f247cf0f2efd_30 e = .complete ↔ fulfilled check_f247cf0f2efd_30 e :=
  complete_iff check_f247cf0f2efd_30 e
example : tests check_f247cf0f2efd_30 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《湖南省学校学生人身伤害事故预防和处理条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba64fa82060165adff50071160
原文节选
第十六条（节选）　教职工发现学生遭受侵害或者可能遭受侵害时，应当及时采取告诫、制止或者救护等措施，
及时办理
-/
def check_9d2f422ff47c_16 : Rule := ⟨.time, "教职工发现学生遭受侵害或者可能遭受侵害时，", "及时", "采取告诫、制止或者救护等措施"⟩
theorem rule_9d2f422ff47c_16 (e : Evidence) :
    review check_9d2f422ff47c_16 e = .complete ↔ fulfilled check_9d2f422ff47c_16 e :=
  complete_iff check_9d2f422ff47c_16 e
example : tests check_9d2f422ff47c_16 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《湖南省学校学生人身伤害事故预防和处理条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba64fa82060165adff50071160
原文节选
第十七条（节选）　学生父母或者其他监护人应当书面告知学校学生存在的特异体质、特定疾病或者异常心理状况等身心健康情况。
书面方式
-/
def check_9d2f422ff47c_17 : Rule := ⟨.written, "学生父母或者其他监护人", "书面", "告知学校学生存在的特异体质、特定疾病或者异常心理状况等身心健康情况"⟩
theorem rule_9d2f422ff47c_17 (e : Evidence) :
    review check_9d2f422ff47c_17 e = .complete ↔ fulfilled check_9d2f422ff47c_17 e :=
  complete_iff check_9d2f422ff47c_17 e
example : tests check_9d2f422ff47c_17 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《湖南省学校学生人身伤害事故预防和处理条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba64fa82060165adff50071160
原文节选
第十九条（节选）　不符合强制性标准的，学校举办者应当及时维修、改造或者更换。
及时办理
-/
def check_9d2f422ff47c_19 : Rule := ⟨.time, "不符合强制性标准的，学校举办者", "及时", "维修、改造或者更换"⟩
theorem rule_9d2f422ff47c_19 (e : Evidence) :
    review check_9d2f422ff47c_19 e = .complete ↔ fulfilled check_9d2f422ff47c_19 e :=
  complete_iff check_9d2f422ff47c_19 e
example : tests check_9d2f422ff47c_19 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《湖南省学校学生人身伤害事故预防和处理条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba64fa82060165adff50071160
原文节选
第二十三条（节选）　对涉嫌违法犯罪的校园欺凌行为，应当及时向公安机关报案。
及时办理
-/
def check_9d2f422ff47c_23 : Rule := ⟨.time, "对涉嫌违法犯罪的校园欺凌行为，", "及时", "向公安机关报案"⟩
theorem rule_9d2f422ff47c_23 (e : Evidence) :
    review check_9d2f422ff47c_23 e = .complete ↔ fulfilled check_9d2f422ff47c_23 e :=
  complete_iff check_9d2f422ff47c_23 e
example : tests check_9d2f422ff47c_23 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《湖南省学校学生人身伤害事故预防和处理条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba64fa82060165adff50071160
原文节选
第三十二条（节选）　教育教学期间发生学生人身伤害事故的，学校应当及时采取措施救护，
及时办理
-/
def check_9d2f422ff47c_32 : Rule := ⟨.time, "教育教学期间发生学生人身伤害事故的，学校", "及时", "采取措施救护"⟩
theorem rule_9d2f422ff47c_32 (e : Evidence) :
    review check_9d2f422ff47c_32 e = .complete ↔ fulfilled check_9d2f422ff47c_32 e :=
  complete_iff check_9d2f422ff47c_32 e
example : tests check_9d2f422ff47c_32 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《湖南省学校学生人身伤害事故预防和处理条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba64fa82060165adff50071160
原文节选
第三十四条（节选）　对出现情绪失控、有过激行为的学生、学生父母或者其他监护人、代理人，应当及时稳定其情绪，
及时办理
-/
def check_9d2f422ff47c_34 : Rule := ⟨.time, "对出现情绪失控、有过激行为的学生、学生父母或者其他监护人、代理人，", "及时", "稳定其情绪"⟩
theorem rule_9d2f422ff47c_34 (e : Evidence) :
    review check_9d2f422ff47c_34 e = .complete ↔ fulfilled check_9d2f422ff47c_34 e :=
  complete_iff check_9d2f422ff47c_34 e
example : tests check_9d2f422ff47c_34 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《湖南省学校学生人身伤害事故预防和处理条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba64fa82060165adff50071160
原文节选
第四十一条（节选）　学生人身伤害事故引发社会治安问题，影响学校正常教育教学秩序的，公安机关接到报案后应当立即组织警力赶赴现场，
立即办理
-/
def check_9d2f422ff47c_41 : Rule := ⟨.time, "学生人身伤害事故引发社会治安问题，影响学校正常教育教学秩序的，公安机关接到报案后", "立即", "组织警力赶赴现场"⟩
theorem rule_9d2f422ff47c_41 (e : Evidence) :
    review check_9d2f422ff47c_41 e = .complete ↔ fulfilled check_9d2f422ff47c_41 e :=
  complete_iff check_9d2f422ff47c_41 e
example : tests check_9d2f422ff47c_41 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《湖南省实施《中华人民共和国中小企业促进法》办法》
https://flk.npc.gov.cn/detail?id=ff808081752b7d430176b16bcea13d49
原文节选
第三十一条（节选）　县级以上人民政府及其有关部门制定市场准入、产业发展、招商引资、环境保护、安全生产、招标投标、政府采购、经营行为规范、资质标准等涉及中小企业生产经营活动的政策措施，应当按照国家和省有关规定进行公平竞争审查，
依指定依据办理
-/
def check_9df1f1e7481e_31 : Rule := ⟨.basis, "县级以上人民政府及其有关部门制定市场准入、产业发展、招商引资、环境保护、安全生产、招标投标、政府采购、经营行为规范、资质标准等涉及中小企业生产经营活动的政策措施，", "按照国家和省有关规定", "进行公平竞争审查"⟩
theorem rule_9df1f1e7481e_31 (e : Evidence) :
    review check_9df1f1e7481e_31 e = .complete ↔ fulfilled check_9df1f1e7481e_31 e :=
  complete_iff check_9df1f1e7481e_31 e
example : tests check_9df1f1e7481e_31 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《湖南省实施《中华人民共和国义务教育法》办法》
https://flk.npc.gov.cn/detail?id=ff80818181d821ec0181f6ab24f95e57
原文节选
第二十七条（节选）　学校依法收取费用，应当书面告知监护人收费理由和依据。
书面方式
-/
def check_86fa7b368847_27 : Rule := ⟨.written, "学校依法收取费用，", "书面", "告知监护人收费理由和依据"⟩
theorem rule_86fa7b368847_27 (e : Evidence) :
    review check_86fa7b368847_27 e = .complete ↔ fulfilled check_86fa7b368847_27 e :=
  complete_iff check_86fa7b368847_27 e
example : tests check_86fa7b368847_27 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《湖南省实施《中华人民共和国人民防空法》办法》
https://flk.npc.gov.cn/detail?id=ff80808175265dd401769364f51015c0
原文节选
第二十四条（节选）　人防工程的维护管理经费应当按照国家和省人民政府的有关规定予以保障和执行。
依指定依据办理
-/
def check_e41c11b29d9b_24 : Rule := ⟨.basis, "人防工程的维护管理经费", "按照国家和省人民政府的有关规定", "予以保障和执行"⟩
theorem rule_e41c11b29d9b_24 (e : Evidence) :
    review check_e41c11b29d9b_24 e = .complete ↔ fulfilled check_e41c11b29d9b_24 e :=
  complete_iff check_e41c11b29d9b_24 e
example : tests check_e41c11b29d9b_24 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《湖南省实施《中华人民共和国会计法》办法》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0193f26410d44a91
原文节选
第二十三条（节选）　委托人委托代理记账机构代理记账，应当及时向代理记账机构提供合法、真实、完整的原始凭证和其他相关资料；
及时办理
-/
def check_a645d43621d8_23 : Rule := ⟨.time, "委托人委托代理记账机构代理记账，", "及时", "向代理记账机构提供合法、真实、完整的原始凭证和其他相关资料"⟩
theorem rule_a645d43621d8_23 (e : Evidence) :
    review check_a645d43621d8_23 e = .complete ↔ fulfilled check_a645d43621d8_23 e :=
  complete_iff check_a645d43621d8_23 e
example : tests check_a645d43621d8_23 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《湖南省实施《中华人民共和国促进科技成果转化法》办法》
https://flk.npc.gov.cn/detail?id=ff8080816f135f46016f1c12547a0d90
原文节选
第十条（节选）　省人民政府人力资源和社会保障部门应当会同有关部门建立健全科技人员分类评价制度，
会同办理
-/
def check_47414119b925_10 : Rule := ⟨.joint, "省人民政府人力资源和社会保障部门", "会同有关部门", "建立健全科技人员分类评价制度"⟩
theorem rule_47414119b925_10 (e : Evidence) :
    review check_47414119b925_10 e = .complete ↔ fulfilled check_47414119b925_10 e :=
  complete_iff check_47414119b925_10 e
example : tests check_47414119b925_10 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《湖南省实施《中华人民共和国公共文化服务保障法》办法》
https://flk.npc.gov.cn/detail?id=ff80808175265dd4017688d923850828
原文节选
第三条（节选）　设区的市、自治州和县级人民政府应当向社会公布本行政区域的公共文化服务目录和公共文化服务体系建设实施方案。
社会公开
-/
def check_09ac27ab7732_3 : Rule := ⟨.publicNotice, "设区的市、自治州和县级人民政府", "向社会", "公布本行政区域的公共文化服务目录和公共文化服务体系建设实施方案"⟩
theorem rule_09ac27ab7732_3 (e : Evidence) :
    review check_09ac27ab7732_3 e = .complete ↔ fulfilled check_09ac27ab7732_3 e :=
  complete_iff check_09ac27ab7732_3 e
example : tests check_09ac27ab7732_3 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《湖南省实施《中华人民共和国公共文化服务保障法》办法》
https://flk.npc.gov.cn/detail?id=ff80808175265dd4017688d923850828
原文节选
第五条（节选）　乡镇（街道）、村（社区）综合性文化服务中心应当按照国家和本省有关规定配备工作人员。
依指定依据办理
-/
def check_09ac27ab7732_5 : Rule := ⟨.basis, "乡镇（街道）、村（社区）综合性文化服务中心", "按照国家和本省有关规定", "配备工作人员"⟩
theorem rule_09ac27ab7732_5 (e : Evidence) :
    review check_09ac27ab7732_5 e = .complete ↔ fulfilled check_09ac27ab7732_5 e :=
  complete_iff check_09ac27ab7732_5 e
example : tests check_09ac27ab7732_5 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《湖南省实施《中华人民共和国公路法》办法》
https://flk.npc.gov.cn/detail?id=ff808081752b7d430176b19ff0513ec8
原文节选
第五条（节选）　对依法批准的公路建设用地，县级以上人民政府应当及时核发土地使用权证书。
及时办理
-/
def check_34628f8b2e6d_5 : Rule := ⟨.time, "对依法批准的公路建设用地，县级以上人民政府", "及时", "核发土地使用权证书"⟩
theorem rule_34628f8b2e6d_5 (e : Evidence) :
    review check_34628f8b2e6d_5 e = .complete ↔ fulfilled check_34628f8b2e6d_5 e :=
  complete_iff check_34628f8b2e6d_5 e
example : tests check_34628f8b2e6d_5 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《湖南省实施《中华人民共和国公路法》办法》
https://flk.npc.gov.cn/detail?id=ff808081752b7d430176b19ff0513ec8
原文节选
第十五条（节选）　对毁损的公路及其桥梁，公路管理机构应当及时组织抢修，
及时办理
-/
def check_34628f8b2e6d_15 : Rule := ⟨.time, "对毁损的公路及其桥梁，公路管理机构", "及时", "组织抢修"⟩
theorem rule_34628f8b2e6d_15 (e : Evidence) :
    review check_34628f8b2e6d_15 e = .complete ↔ fulfilled check_34628f8b2e6d_15 e :=
  complete_iff check_34628f8b2e6d_15 e
example : tests check_34628f8b2e6d_15 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《湖南省实施《中华人民共和国农村土地承包法》办法》
https://flk.npc.gov.cn/detail?id=ff8081817bc08d43017bc2f50bcc010f
原文节选
第二十四条（节选）　发包方与承包方应当按照本办法第八条的规定签订书面承包合同；
依指定依据办理
-/
def check_48c22238d545_24 : Rule := ⟨.basis, "发包方与承包方", "按照本办法第八条的规定", "签订书面承包合同"⟩
theorem rule_48c22238d545_24 (e : Evidence) :
    review check_48c22238d545_24 e = .complete ↔ fulfilled check_48c22238d545_24 e :=
  complete_iff check_48c22238d545_24 e
example : tests check_48c22238d545_24 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《湖南省实施《中华人民共和国固体废物污染环境防治法》办法》
https://flk.npc.gov.cn/detail?id=ff808081752b7d430176891db9d61740
原文节选
第九条（节选）　对病死或者死因不明的畜禽尸体应当按照法律、法规的相关规定进行无害化处置。
依指定依据办理
-/
def check_fc4674586c53_9 : Rule := ⟨.basis, "对病死或者死因不明的畜禽尸体", "按照法律、法规的相关规定", "进行无害化处置"⟩
theorem rule_fc4674586c53_9 (e : Evidence) :
    review check_fc4674586c53_9 e = .complete ↔ fulfilled check_fc4674586c53_9 e :=
  complete_iff check_fc4674586c53_9 e
example : tests check_fc4674586c53_9 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《湖南省实施《中华人民共和国固体废物污染环境防治法》办法》
https://flk.npc.gov.cn/detail?id=ff808081752b7d430176891db9d61740
原文节选
第二十三条（节选）　不具备集中处置医疗废物条件的农村，医疗卫生机构应当按照国家的规定处置其产生的医疗废物。
依指定依据办理
-/
def check_fc4674586c53_23 : Rule := ⟨.basis, "不具备集中处置医疗废物条件的农村，医疗卫生机构", "按照国家的规定", "处置其产生的医疗废物"⟩
theorem rule_fc4674586c53_23 (e : Evidence) :
    review check_fc4674586c53_23 e = .complete ↔ fulfilled check_fc4674586c53_23 e :=
  complete_iff check_fc4674586c53_23 e
example : tests check_fc4674586c53_23 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《湖南省实施《中华人民共和国国防教育法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281967135a3e
原文节选
第十四条（节选）　国家机关、社会团体应当每年至少集中开展一次国防教育活动。
逐年办理
-/
def check_6a3d19fac669_14 : Rule := ⟨.period, "国家机关、社会团体", "每年", "至少集中开展一次国防教育活动"⟩
theorem rule_6a3d19fac669_14 (e : Evidence) :
    review check_6a3d19fac669_14 e = .complete ↔ fulfilled check_6a3d19fac669_14 e :=
  complete_iff check_6a3d19fac669_14 e
example : tests check_6a3d19fac669_14 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《湖南省实施《中华人民共和国国防教育法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281967135a3e
原文节选
第十五条（节选）　企业事业单位应当每年至少集中开展一次国防教育活动；
逐年办理
-/
def check_6a3d19fac669_15 : Rule := ⟨.period, "企业事业单位", "每年", "至少集中开展一次国防教育活动"⟩
theorem rule_6a3d19fac669_15 (e : Evidence) :
    review check_6a3d19fac669_15 e = .complete ↔ fulfilled check_6a3d19fac669_15 e :=
  complete_iff check_6a3d19fac669_15 e
example : tests check_6a3d19fac669_15 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《湖南省实施《中华人民共和国土地管理法》办法》
https://flk.npc.gov.cn/detail?id=ff8081817f26b5f7017f29a5b8ea241e
原文节选
第二十八条（节选）　征收土地预公告发布之日起一年内，设区的市（自治州）、县（市）人民政府应当依照《中华人民共和国土地管理法》第四十六条的规定向有批准权的人民政府申请征收土地。
依指定依据办理
-/
def check_291b9d3cfd4d_28 : Rule := ⟨.basis, "征收土地预公告发布之日起一年内，设区的市（自治州）、县（市）人民政府", "依照《中华人民共和国土地管理法》第四十六条的规定", "向有批准权的人民政府申请征收土地"⟩
theorem rule_291b9d3cfd4d_28 (e : Evidence) :
    review check_291b9d3cfd4d_28 e = .complete ↔ fulfilled check_291b9d3cfd4d_28 e :=
  complete_iff check_291b9d3cfd4d_28 e
example : tests check_291b9d3cfd4d_28 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《湖南省实施《中华人民共和国土壤污染防治法》办法》
https://flk.npc.gov.cn/detail?id=ff80808172b5f6e30172bb0d47bb035e
原文节选
第二十一条（节选）　土壤污染状况调查表明污染物含量超过土壤污染风险管控标准的建设用地地块，土壤污染责任人、土地使用权人应当按照有关规定进行土壤污染风险评估，
依指定依据办理
-/
def check_08778ddacb4f_21 : Rule := ⟨.basis, "土壤污染状况调查表明污染物含量超过土壤污染风险管控标准的建设用地地块，土壤污染责任人、土地使用权人", "按照有关规定", "进行土壤污染风险评估"⟩
theorem rule_08778ddacb4f_21 (e : Evidence) :
    review check_08778ddacb4f_21 e = .complete ↔ fulfilled check_08778ddacb4f_21 e :=
  complete_iff check_08778ddacb4f_21 e
example : tests check_08778ddacb4f_21 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《湖南省实施《中华人民共和国城乡规划法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612815a75f566a
原文节选
第四十一条（节选）　城市、县人民政府应当每年向本级人民代表大会常务委员会和上一级人民政府专项报告规划年度实施计划的实施情况。
逐年办理
-/
def check_b1c5fb2e22f5_41 : Rule := ⟨.period, "城市、县人民政府", "每年", "向本级人民代表大会常务委员会和上一级人民政府专项报告规划年度实施计划的实施情况"⟩
theorem rule_b1c5fb2e22f5_41 (e : Evidence) :
    review check_b1c5fb2e22f5_41 e = .complete ↔ fulfilled check_b1c5fb2e22f5_41 e :=
  complete_iff check_b1c5fb2e22f5_41 e
example : tests check_b1c5fb2e22f5_41 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《湖南省实施《中华人民共和国妇女权益保障法》办法》
https://flk.npc.gov.cn/detail?id=ff808181987f0d790198823f768a0c3f
原文节选
第七条（节选）　文化娱乐场所的经营者，宾馆、旅馆等提供住宿服务的场所经营者以及房屋出租人发现场所内有性侵、拐卖、绑架妇女和对妇女实施暴力等侵害妇女权益的违法犯罪行为的，应当及时向公安机关报告，
及时办理
-/
def check_e1ec24e0b964_7 : Rule := ⟨.time, "文化娱乐场所的经营者，宾馆、旅馆等提供住宿服务的场所经营者以及房屋出租人发现场所内有性侵、拐卖、绑架妇女和对妇女实施暴力等侵害妇女权益的违法犯罪行为的，", "及时", "向公安机关报告"⟩
theorem rule_e1ec24e0b964_7 (e : Evidence) :
    review check_e1ec24e0b964_7 e = .complete ↔ fulfilled check_e1ec24e0b964_7 e :=
  complete_iff check_e1ec24e0b964_7 e
example : tests check_e1ec24e0b964_7 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《湖南省实施《中华人民共和国就业促进法》办法》
https://flk.npc.gov.cn/detail?id=ff8081817bc08c03017bc2e5e4f700c3
原文节选
第二十六条（节选）　公共就业服务机构应当定期举办招聘会，
周期办理
-/
def check_af64e3cfc67c_26 : Rule := ⟨.period, "公共就业服务机构", "定期", "举办招聘会"⟩
theorem rule_af64e3cfc67c_26 (e : Evidence) :
    review check_af64e3cfc67c_26 e = .complete ↔ fulfilled check_af64e3cfc67c_26 e :=
  complete_iff check_af64e3cfc67c_26 e
example : tests check_af64e3cfc67c_26 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《湖南省实施《中华人民共和国招标投标法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161286e88522cc1
原文节选
第二十九条（节选）　省人民政府发展和改革部门应当会同有关行政部门建立评标专家库。
会同办理
-/
def check_4067b4996b07_29 : Rule := ⟨.joint, "省人民政府发展和改革部门", "会同有关行政部门", "建立评标专家库"⟩
theorem rule_4067b4996b07_29 (e : Evidence) :
    review check_4067b4996b07_29 e = .complete ↔ fulfilled check_4067b4996b07_29 e :=
  complete_iff check_4067b4996b07_29 e
example : tests check_4067b4996b07_29 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《湖南省实施《中华人民共和国未成年人保护法》若干规定》
https://flk.npc.gov.cn/detail?id=ff8081818fe2c50201900b2f6192165d
原文节选
第三十一条（节选）　对遭受性侵害未成年人，应当及时进行心理干预并开展后续跟踪。
及时办理
-/
def check_b35fcc6b4aaa_31 : Rule := ⟨.time, "对遭受性侵害未成年人，", "及时", "进行心理干预并开展后续跟踪"⟩
theorem rule_b35fcc6b4aaa_31 (e : Evidence) :
    review check_b35fcc6b4aaa_31 e = .complete ↔ fulfilled check_b35fcc6b4aaa_31 e :=
  complete_iff check_b35fcc6b4aaa_31 e
example : tests check_b35fcc6b4aaa_31 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《湖南省实施《中华人民共和国民办教育促进法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280dc6854e35
原文节选
第十四条（节选）　新建、扩建民办学校，人民政府应当按照公益事业用地及建设的有关规定给予优惠。
依指定依据办理
-/
def check_72f84cd5052d_14 : Rule := ⟨.basis, "新建、扩建民办学校，人民政府", "按照公益事业用地及建设的有关规定", "给予优惠"⟩
theorem rule_72f84cd5052d_14 (e : Evidence) :
    review check_72f84cd5052d_14 e = .complete ↔ fulfilled check_72f84cd5052d_14 e :=
  complete_iff check_72f84cd5052d_14 e
example : tests check_72f84cd5052d_14 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《湖南省实施《中华人民共和国气象法》办法》
https://flk.npc.gov.cn/detail?id=ff8081817b63b895017b778b4d147f43
原文节选
第十六条（节选）　人民政府应当及时组织实施气象灾害防御预案，
及时办理
-/
def check_33a8cb61dc35_16 : Rule := ⟨.time, "人民政府", "及时", "组织实施气象灾害防御预案"⟩
theorem rule_33a8cb61dc35_16 (e : Evidence) :
    review check_33a8cb61dc35_16 e = .complete ↔ fulfilled check_33a8cb61dc35_16 e :=
  complete_iff check_33a8cb61dc35_16 e
example : tests check_33a8cb61dc35_16 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《湖南省实施《中华人民共和国气象法》办法》
https://flk.npc.gov.cn/detail?id=ff8081817b63b895017b778b4d147f43
原文节选
第十七条（节选）　气象灾害发生后，当地气象主管机构应当及时进行灾情调查，
及时办理
-/
def check_33a8cb61dc35_17 : Rule := ⟨.time, "气象灾害发生后，当地气象主管机构", "及时", "进行灾情调查"⟩
theorem rule_33a8cb61dc35_17 (e : Evidence) :
    review check_33a8cb61dc35_17 e = .complete ↔ fulfilled check_33a8cb61dc35_17 e :=
  complete_iff check_33a8cb61dc35_17 e
example : tests check_33a8cb61dc35_17 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《湖南省实施《中华人民共和国气象法》办法》
https://flk.npc.gov.cn/detail?id=ff8081817b63b895017b778b4d147f43
原文节选
第二十三条（节选）　防雷工程应当按照国家有关规定进行设计审核。
依指定依据办理
-/
def check_33a8cb61dc35_23 : Rule := ⟨.basis, "防雷工程", "按照国家有关规定", "进行设计审核"⟩
theorem rule_33a8cb61dc35_23 (e : Evidence) :
    review check_33a8cb61dc35_23 e = .complete ↔ fulfilled check_33a8cb61dc35_23 e :=
  complete_iff check_33a8cb61dc35_23 e
example : tests check_33a8cb61dc35_23 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《湖南省实施《中华人民共和国水法》办法》
https://flk.npc.gov.cn/detail?id=ff80818188c8adb8018906a2f75b4585
原文节选
第十条（节选）　发现重点污染物排放总量超过控制指标的，或者水质未达到水域使用功能对水质要求的，应当及时报告相关人民政府采取治理措施，
及时办理
-/
def check_85db4955626b_10 : Rule := ⟨.time, "发现重点污染物排放总量超过控制指标的，或者水质未达到水域使用功能对水质要求的，", "及时", "报告相关人民政府采取治理措施"⟩
theorem rule_85db4955626b_10 (e : Evidence) :
    review check_85db4955626b_10 e = .complete ↔ fulfilled check_85db4955626b_10 e :=
  complete_iff check_85db4955626b_10 e
example : tests check_85db4955626b_10 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《湖南省实施《中华人民共和国消防法》办法》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0193f2640fad4a86
原文节选
第三十五条（节选）　供电企业应当定期对供电设施、电气线路进行检测，
周期办理
-/
def check_043552042f00_35 : Rule := ⟨.period, "供电企业", "定期", "对供电设施、电气线路进行检测"⟩
theorem rule_043552042f00_35 (e : Evidence) :
    review check_043552042f00_35 e = .complete ↔ fulfilled check_043552042f00_35 e :=
  complete_iff check_043552042f00_35 e
example : tests check_043552042f00_35 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《湖南省实施《中华人民共和国消防法》办法》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0193f2640fad4a86
原文节选
第四十五条（节选）　接到报告的人民政府应当及时核实情况，
及时办理
-/
def check_043552042f00_45 : Rule := ⟨.time, "接到报告的人民政府", "及时", "核实情况"⟩
theorem rule_043552042f00_45 (e : Evidence) :
    review check_043552042f00_45 e = .complete ↔ fulfilled check_043552042f00_45 e :=
  complete_iff check_043552042f00_45 e
example : tests check_043552042f00_45 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《湖南省实施《中华人民共和国消防法》办法》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0193f2640fad4a86
原文节选
第五十四条（节选）　国家综合性消防救援队、专职消防队实行二十四小时值勤，接到报警后应当立即赶赴现场。
立即办理
-/
def check_043552042f00_54 : Rule := ⟨.time, "国家综合性消防救援队、专职消防队实行二十四小时值勤，接到报警后", "立即", "赶赴现场"⟩
theorem rule_043552042f00_54 (e : Evidence) :
    review check_043552042f00_54 e = .complete ↔ fulfilled check_043552042f00_54 e :=
  complete_iff check_043552042f00_54 e
example : tests check_043552042f00_54 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《湖南省实施《中华人民共和国港口法》办法》
https://flk.npc.gov.cn/detail?id=ff808181927f09310193f264125d3ae4
原文节选
第八条（节选）　港口设施的征收、拆迁，应当按照国家和省有关规定给予港口设施所有人或者经营人补偿；
依指定依据办理
-/
def check_45418695b22d_8 : Rule := ⟨.basis, "港口设施的征收、拆迁，", "按照国家和省有关规定", "给予港口设施所有人或者经营人补偿"⟩
theorem rule_45418695b22d_8 (e : Evidence) :
    review check_45418695b22d_8 e = .complete ↔ fulfilled check_45418695b22d_8 e :=
  complete_iff check_45418695b22d_8 e
example : tests check_45418695b22d_8 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《湖南省实施《中华人民共和国港口法》办法》
https://flk.npc.gov.cn/detail?id=ff808181927f09310193f264125d3ae4
原文节选
第三十条（节选）　港口的新建、改建、扩建和技术改造，应当按照国家有关规定进行港口建设项目安全预评价、安全验收评价。
依指定依据办理
-/
def check_45418695b22d_30 : Rule := ⟨.basis, "港口的新建、改建、扩建和技术改造，", "按照国家有关规定", "进行港口建设项目安全预评价、安全验收评价"⟩
theorem rule_45418695b22d_30 (e : Evidence) :
    review check_45418695b22d_30 e = .complete ↔ fulfilled check_45418695b22d_30 e :=
  complete_iff check_45418695b22d_30 e
example : tests check_45418695b22d_30 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《湖南省实施《中华人民共和国港口法》办法》
https://flk.npc.gov.cn/detail?id=ff808181927f09310193f264125d3ae4
原文节选
第三十四条（节选）　港口行政事业性收费由各级港口管理机构负责执收，缴费义务人必须按时足额缴纳。
按时办理
-/
def check_45418695b22d_34 : Rule := ⟨.time, "港口行政事业性收费由各级港口管理机构负责执收，缴费义务人", "按时", "足额缴纳"⟩
theorem rule_45418695b22d_34 (e : Evidence) :
    review check_45418695b22d_34 e = .complete ↔ fulfilled check_45418695b22d_34 e :=
  complete_iff check_45418695b22d_34 e
example : tests check_45418695b22d_34 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《湖南省实施《中华人民共和国献血法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612819cf545ab7
原文节选
第二十七条（节选）　医疗机构临床用血，应当按照国家规定对血液进行核查，
依指定依据办理
-/
def check_47a5c4ea0190_27 : Rule := ⟨.basis, "医疗机构临床用血，", "按照国家规定", "对血液进行核查"⟩
theorem rule_47a5c4ea0190_27 (e : Evidence) :
    review check_47a5c4ea0190_27 e = .complete ↔ fulfilled check_47a5c4ea0190_27 e :=
  complete_iff check_47a5c4ea0190_27 e
example : tests check_47a5c4ea0190_27 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《湖南省实施《中华人民共和国突发事件应对法》办法》
https://flk.npc.gov.cn/detail?id=ff80808175265dd40176938f6b721774
原文节选
第十八条（节选）　有关单位应当定期检查报警装置，
周期办理
-/
def check_29affa43c86a_18 : Rule := ⟨.period, "有关单位", "定期", "检查报警装置"⟩
theorem rule_29affa43c86a_18 (e : Evidence) :
    review check_29affa43c86a_18 e = .complete ↔ fulfilled check_29affa43c86a_18 e :=
  complete_iff check_29affa43c86a_18 e
example : tests check_29affa43c86a_18 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《湖南省实施《中华人民共和国红十字会法》办法》
https://flk.npc.gov.cn/detail?id=ff80818189e35e490189fbe203782b4d
原文节选
第九条（节选）　红十字会财产的收入和使用情况，应当及时向社会公布，
及时办理
-/
def check_d16895b023b7_9 : Rule := ⟨.time, "红十字会财产的收入和使用情况，", "及时", "向社会公布"⟩
theorem rule_d16895b023b7_9 (e : Evidence) :
    review check_d16895b023b7_9 e = .complete ↔ fulfilled check_d16895b023b7_9 e :=
  complete_iff check_d16895b023b7_9 e
example : tests check_d16895b023b7_9 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《湖南省实施《中华人民共和国老年人权益保障法》办法》
https://flk.npc.gov.cn/detail?id=ff8081817bc08c03017bc2edaf4a00eb
原文节选
第九条（节选）　村民委员会、居民委员会、老年人组织和老年人所属单位发现对老年人实施家庭暴力的，应当及时报告公安机关，
及时办理
-/
def check_7771e2965c12_9 : Rule := ⟨.time, "村民委员会、居民委员会、老年人组织和老年人所属单位发现对老年人实施家庭暴力的，", "及时", "报告公安机关"⟩
theorem rule_7771e2965c12_9 (e : Evidence) :
    review check_7771e2965c12_9 e = .complete ↔ fulfilled check_7771e2965c12_9 e :=
  complete_iff check_7771e2965c12_9 e
example : tests check_7771e2965c12_9 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《湖南省实施《中华人民共和国节约能源法》办法》
https://flk.npc.gov.cn/detail?id=ff808081752b7d430176b1a288383ef1
原文节选
第七条（节选）　省人民政府管理节能工作的部门应当会同有关部门对生产过程中耗能高的产品制定单位产品能耗限额，
会同办理
-/
def check_4c35e58240bc_7 : Rule := ⟨.joint, "省人民政府管理节能工作的部门", "会同有关部门", "对生产过程中耗能高的产品制定单位产品能耗限额"⟩
theorem rule_4c35e58240bc_7 (e : Evidence) :
    review check_4c35e58240bc_7 e = .complete ↔ fulfilled check_4c35e58240bc_7 e :=
  complete_iff check_4c35e58240bc_7 e
example : tests check_4c35e58240bc_7 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《湖南省实施《中华人民共和国道路交通安全法》办法》
https://flk.npc.gov.cn/detail?id=ff80808175265dd40176b17278082f91
原文节选
第二十条（节选）　遇自然灾害、事故、施工等影响车辆通行安全的情形，道路经营管理单位应当及时采取措施进行处置，
及时办理
-/
def check_bd2f37a387fe_20 : Rule := ⟨.time, "遇自然灾害、事故、施工等影响车辆通行安全的情形，道路经营管理单位", "及时", "采取措施进行处置"⟩
theorem rule_bd2f37a387fe_20 (e : Evidence) :
    review check_bd2f37a387fe_20 e = .complete ↔ fulfilled check_bd2f37a387fe_20 e :=
  complete_iff check_bd2f37a387fe_20 e
example : tests check_bd2f37a387fe_20 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《湖南省实施《中华人民共和国道路交通安全法》办法》
https://flk.npc.gov.cn/detail?id=ff80808175265dd40176b17278082f91
原文节选
第三十七条（节选）　所采取的交通管制措施需高速公路管理机构配合的，公安机关交通管理部门应当及时通报高速公路管理机构，
及时办理
-/
def check_bd2f37a387fe_37 : Rule := ⟨.time, "所采取的交通管制措施需高速公路管理机构配合的，公安机关交通管理部门", "及时", "通报高速公路管理机构"⟩
theorem rule_bd2f37a387fe_37 (e : Evidence) :
    review check_bd2f37a387fe_37 e = .complete ↔ fulfilled check_bd2f37a387fe_37 e :=
  complete_iff check_bd2f37a387fe_37 e
example : tests check_bd2f37a387fe_37 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《湖南省实施《中华人民共和国防洪法》办法》
https://flk.npc.gov.cn/detail?id=ff8081817bbfc866017bc02d337d0484
原文节选
第十八条（节选）　在汛期，水库预报水位超过防汛限制水位决定泄洪前，水库经营管理机构必须及时向有关人民政府和防汛指挥机构通报汛情，
及时办理
-/
def check_ec2268f15ef2_18 : Rule := ⟨.time, "在汛期，水库预报水位超过防汛限制水位决定泄洪前，水库经营管理机构", "及时", "向有关人民政府和防汛指挥机构通报汛情"⟩
theorem rule_ec2268f15ef2_18 (e : Evidence) :
    review check_ec2268f15ef2_18 e = .complete ↔ fulfilled check_ec2268f15ef2_18 e :=
  complete_iff check_ec2268f15ef2_18 e
example : tests check_ec2268f15ef2_18 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《湖南省实施《中华人民共和国非物质文化遗产法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e6d4e325fa
原文节选
第十九条（节选）　对实行区域性整体保护的特定区域，县级以上人民政府城乡规划主管部门应当会同文化主管部门组织制定专项保护规划，
会同办理
-/
def check_026da5afed9f_19 : Rule := ⟨.joint, "对实行区域性整体保护的特定区域，县级以上人民政府城乡规划主管部门", "会同文化主管部门", "组织制定专项保护规划"⟩
theorem rule_026da5afed9f_19 (e : Evidence) :
    review check_026da5afed9f_19 e = .complete ↔ fulfilled check_026da5afed9f_19 e :=
  complete_iff check_026da5afed9f_19 e
example : tests check_026da5afed9f_19 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《湖南省实施《中华人民共和国预防未成年人犯罪法》办法》
https://flk.npc.gov.cn/detail?id=ff8081817bc2fb63017bc301f412003e
原文节选
第八条（节选）　未成年人的父母或者其他监护人和学校发现未成年人有不良行为，应当及时制止和纠正。
及时办理
-/
def check_edab4d55ca21_8 : Rule := ⟨.time, "未成年人的父母或者其他监护人和学校发现未成年人有不良行为，", "及时", "制止和纠正"⟩
theorem rule_edab4d55ca21_8 (e : Evidence) :
    review check_edab4d55ca21_8 e = .complete ↔ fulfilled check_edab4d55ca21_8 e :=
  complete_iff check_edab4d55ca21_8 e
example : tests check_edab4d55ca21_8 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《湖南省实施《中华人民共和国高等教育法》办法》
https://flk.npc.gov.cn/detail?id=ff808081752b7d430176b67a7e1d43ce
原文节选
第八条（节选）　高等学校设置和调整学科、专业，应当按照国家规定组织同行专家进行评审。
依指定依据办理
-/
def check_d743c0f69e36_8 : Rule := ⟨.basis, "高等学校设置和调整学科、专业，", "按照国家规定", "组织同行专家进行评审"⟩
theorem rule_d743c0f69e36_8 (e : Evidence) :
    review check_d743c0f69e36_8 e = .complete ↔ fulfilled check_d743c0f69e36_8 e :=
  complete_iff check_d743c0f69e36_8 e
example : tests check_d743c0f69e36_8 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《湖南省审计监督条例》
https://flk.npc.gov.cn/detail?id=ff80818188d322d501890693bbc64491
原文节选
第二十四条（节选）　审计机关在审计过程中，发现被审计单位报送的社会会计中介机构出具的证明文件有不实或者有违法问题的，应当依照法律、法规和国家有关规定对被审计单位和社会会计中介机构作出处理。
依指定依据办理
-/
def check_eea4adf1c38c_24 : Rule := ⟨.basis, "审计机关在审计过程中，发现被审计单位报送的社会会计中介机构出具的证明文件有不实或者有违法问题的，", "依照法律、法规和国家有关规定", "对被审计单位和社会会计中介机构作出处理"⟩
theorem rule_eea4adf1c38c_24 (e : Evidence) :
    review check_eea4adf1c38c_24 e = .complete ↔ fulfilled check_eea4adf1c38c_24 e :=
  complete_iff check_eea4adf1c38c_24 e
example : tests check_eea4adf1c38c_24 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《湖南省崀山风景名胜区保护条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d43017693742bcd23df
原文节选
第十三条（节选）　对景区内的扶夷江和其他水体，应当及时清理、疏浚，
及时办理
-/
def check_a7a7aa1d3ac1_13 : Rule := ⟨.time, "对景区内的扶夷江和其他水体，", "及时", "清理、疏浚"⟩
theorem rule_a7a7aa1d3ac1_13 (e : Evidence) :
    review check_a7a7aa1d3ac1_13 e = .complete ↔ fulfilled check_a7a7aa1d3ac1_13 e :=
  complete_iff check_a7a7aa1d3ac1_13 e
example : tests check_a7a7aa1d3ac1_13 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《湖南省崀山风景名胜区保护条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d43017693742bcd23df
原文节选
第二十三条（节选）　工程竣工后，应当及时清理施工场地，
及时办理
-/
def check_a7a7aa1d3ac1_23 : Rule := ⟨.time, "工程竣工后，", "及时", "清理施工场地"⟩
theorem rule_a7a7aa1d3ac1_23 (e : Evidence) :
    review check_a7a7aa1d3ac1_23 e = .complete ↔ fulfilled check_a7a7aa1d3ac1_23 e :=
  complete_iff check_a7a7aa1d3ac1_23 e
example : tests check_a7a7aa1d3ac1_23 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《湖南省建筑市场管理条例》
https://flk.npc.gov.cn/detail?id=ff80818188d322d50189069b23b644c8
原文节选
第十条（节选）　取得工程建设资质等级证书的单位或者个人，应当按照省住房和城乡建设行政管理部门规定的期限申请资质延续；
依指定依据办理
-/
def check_67368b9b6757_10 : Rule := ⟨.basis, "取得工程建设资质等级证书的单位或者个人，", "按照省住房和城乡建设行政管理部门规定的期限", "申请资质延续"⟩
theorem rule_67368b9b6757_10 (e : Evidence) :
    review check_67368b9b6757_10 e = .complete ↔ fulfilled check_67368b9b6757_10 e :=
  complete_iff check_67368b9b6757_10 e
example : tests check_67368b9b6757_10 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《湖南省建设工程勘察设计管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128816b993aa7
原文节选
第三十五条（节选）　勘察单位在勘察活动中发现文物或者有开采价值的矿藏，应当及时报告当地人民政府的有关部门。
及时办理
-/
def check_3a45e4edce13_35 : Rule := ⟨.time, "勘察单位在勘察活动中发现文物或者有开采价值的矿藏，", "及时", "报告当地人民政府的有关部门"⟩
theorem rule_3a45e4edce13_35 (e : Evidence) :
    review check_3a45e4edce13_35 e = .complete ↔ fulfilled check_3a45e4edce13_35 e :=
  complete_iff check_3a45e4edce13_35 e
example : tests check_3a45e4edce13_35 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《湖南省建设工程监理条例》
https://flk.npc.gov.cn/detail?id=ff80818188c8b06b0189069c100353b1
原文节选
第八条（节选）　外国监理单位来湘承接监理业务，应当按照国家有关规定办理手续。
依指定依据办理
-/
def check_abcd02e455d4_8 : Rule := ⟨.basis, "外国监理单位来湘承接监理业务，", "按照国家有关规定", "办理手续"⟩
theorem rule_abcd02e455d4_8 (e : Evidence) :
    review check_abcd02e455d4_8 e = .complete ↔ fulfilled check_abcd02e455d4_8 e :=
  complete_iff check_abcd02e455d4_8 e
example : tests check_abcd02e455d4_8 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《湖南省建设工程监理条例》
https://flk.npc.gov.cn/detail?id=ff80818188c8b06b0189069c100353b1
原文节选
第二十一条（节选）　建设工程监理必须依照国家和省有关规定实行招标投标制度。
依指定依据办理
-/
def check_abcd02e455d4_21 : Rule := ⟨.basis, "建设工程监理", "依照国家和省有关规定", "实行招标投标制度"⟩
theorem rule_abcd02e455d4_21 (e : Evidence) :
    review check_abcd02e455d4_21 e = .complete ↔ fulfilled check_abcd02e455d4_21 e :=
  complete_iff check_abcd02e455d4_21 e
example : tests check_abcd02e455d4_21 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《湖南省建设工程质量和安全生产管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128307b3f7403
原文节选
第三十六条（节选）　物业管理单位对违法装修行为，应当及时予以劝阻，
及时办理
-/
def check_c7d028f60503_36 : Rule := ⟨.time, "物业管理单位对违法装修行为，", "及时", "予以劝阻"⟩
theorem rule_c7d028f60503_36 (e : Evidence) :
    review check_c7d028f60503_36 e = .complete ↔ fulfilled check_c7d028f60503_36 e :=
  complete_iff check_c7d028f60503_36 e
example : tests check_c7d028f60503_36 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《湖南省开发区条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0931019490a55f4c41ab
原文节选
第二十四条（节选）　省人民政府发展和改革部门应当会同有关部门按照职责分工加大对经济综合实力强、产业特色明显、发展质量高的开发区在规划面积、项目资金等方面的支持力度，
会同办理
-/
def check_119c4f63454a_24 : Rule := ⟨.joint, "省人民政府发展和改革部门", "会同有关部门", "按照职责分工加大对经济综合实力强、产业特色明显、发展质量高的开发区在规划面积、项目资金等方面的支持力度"⟩
theorem rule_119c4f63454a_24 (e : Evidence) :
    review check_119c4f63454a_24 e = .complete ↔ fulfilled check_119c4f63454a_24 e :=
  complete_iff check_119c4f63454a_24 e
example : tests check_119c4f63454a_24 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《湖南省散居少数民族工作条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a05bfaba8e59fb
原文节选
第二十八条（节选）　有关国家机关对散居少数民族公民的控告和申诉，应当及时调查处理。
及时办理
-/
def check_1f3a8252a692_28 : Rule := ⟨.time, "有关国家机关对散居少数民族公民的控告和申诉，", "及时", "调查处理"⟩
theorem rule_1f3a8252a692_28 (e : Evidence) :
    review check_1f3a8252a692_28 e = .complete ↔ fulfilled check_1f3a8252a692_28 e :=
  complete_iff check_1f3a8252a692_28 e
example : tests check_1f3a8252a692_28 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《湖南省数字经济促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819014e99a01905dca64ee31ff
原文节选
第十三条（节选）　县级以上人民政府农业农村部门应当会同有关部门推进物联网、云计算、大数据、北斗应用、人工智能、区块链等数字技术在农业生产、经营、管理、服务等方面的创新应用，
会同办理
-/
def check_c2d46740049a_13 : Rule := ⟨.joint, "县级以上人民政府农业农村部门", "会同有关部门", "推进物联网、云计算、大数据、北斗应用、人工智能、区块链等数字技术在农业生产、经营、管理、服务等方面的创新应用"⟩
theorem rule_c2d46740049a_13 (e : Evidence) :
    review check_c2d46740049a_13 e = .complete ↔ fulfilled check_c2d46740049a_13 e :=
  complete_iff check_c2d46740049a_13 e
example : tests check_c2d46740049a_13 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《湖南省新型墙体材料推广应用条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd40176b1b41adc31ca
原文节选
第十四条（节选）　各级人民政府财政拨款或者补贴的建筑项目和国家投资的生产性项目，应当按照国家规定使用新型墙体材料。
依指定依据办理
-/
def check_3c67da2c6372_14 : Rule := ⟨.basis, "各级人民政府财政拨款或者补贴的建筑项目和国家投资的生产性项目，", "按照国家规定", "使用新型墙体材料"⟩
theorem rule_3c67da2c6372_14 (e : Evidence) :
    review check_3c67da2c6372_14 e = .complete ↔ fulfilled check_3c67da2c6372_14 e :=
  complete_iff check_3c67da2c6372_14 e
example : tests check_3c67da2c6372_14 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《湖南省林产品质量安全条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d4301769377192e240f
原文节选
第二十一条（节选）　收到报告的机关应当及时采取措施并报上一级人民政府和有关部门。
及时办理
-/
def check_476285bee129_21 : Rule := ⟨.time, "收到报告的机关", "及时", "采取措施并报上一级人民政府和有关部门"⟩
theorem rule_476285bee129_21 (e : Evidence) :
    review check_476285bee129_21 e = .complete ↔ fulfilled check_476285bee129_21 e :=
  complete_iff check_476285bee129_21 e
example : tests check_476285bee129_21 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《湖南省档案条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd494019afbb4b260509e
原文节选
第十条（节选）　对不符合移交标准的档案，应当书面告知整改要求。
书面方式
-/
def check_8a4430e6e9e7_10 : Rule := ⟨.written, "对不符合移交标准的档案，", "书面", "告知整改要求"⟩
theorem rule_8a4430e6e9e7_10 (e : Evidence) :
    review check_8a4430e6e9e7_10 e = .complete ↔ fulfilled check_8a4430e6e9e7_10 e :=
  complete_iff check_8a4430e6e9e7_10 e
example : tests check_8a4430e6e9e7_10 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《湖南省档案条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd494019afbb4b260509e
原文节选
第二十四条（节选）　档案馆和机关、团体、企业事业单位以及其他组织应当按照国家有关规定开展传统载体档案数字化工作，
依指定依据办理
-/
def check_8a4430e6e9e7_24 : Rule := ⟨.basis, "档案馆和机关、团体、企业事业单位以及其他组织", "按照国家有关规定", "开展传统载体档案数字化工作"⟩
theorem rule_8a4430e6e9e7_24 (e : Evidence) :
    review check_8a4430e6e9e7_24 e = .complete ↔ fulfilled check_8a4430e6e9e7_24 e :=
  complete_iff check_8a4430e6e9e7_24 e
example : tests check_8a4430e6e9e7_24 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《湖南省森林公园条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd40176937d14391691
原文节选
第十条（节选）　林业主管部门应当会同有关部门组织论证，
会同办理
-/
def check_38973eedc423_10 : Rule := ⟨.joint, "林业主管部门", "会同有关部门", "组织论证"⟩
theorem rule_38973eedc423_10 (e : Evidence) :
    review check_38973eedc423_10 e = .complete ↔ fulfilled check_38973eedc423_10 e :=
  complete_iff check_38973eedc423_10 e
example : tests check_38973eedc423_10 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《湖南省森林防火若干规定》
https://flk.npc.gov.cn/detail?id=2c90e5bb681ce128016855db33810e02
原文节选
第十八条（节选）　景区景点经营单位应当及时组织清扫枯枝落叶等可燃物，
及时办理
-/
def check_fed5621a1f4d_18 : Rule := ⟨.time, "景区景点经营单位", "及时", "组织清扫枯枝落叶等可燃物"⟩
theorem rule_fed5621a1f4d_18 (e : Evidence) :
    review check_fed5621a1f4d_18 e = .complete ↔ fulfilled check_fed5621a1f4d_18 e :=
  complete_iff check_fed5621a1f4d_18 e
example : tests check_fed5621a1f4d_18 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《湖南省植物保护条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd40176939d11351844
原文节选
第十七条（节选）　对已经入侵的外来农业有害生物，县级以上人民政府农业农村主管部门应当及时组织查清发生区域，
及时办理
-/
def check_3b05063f65c1_17 : Rule := ⟨.time, "对已经入侵的外来农业有害生物，县级以上人民政府农业农村主管部门", "及时", "组织查清发生区域"⟩
theorem rule_3b05063f65c1_17 (e : Evidence) :
    review check_3b05063f65c1_17 e = .complete ↔ fulfilled check_3b05063f65c1_17 e :=
  complete_iff check_3b05063f65c1_17 e
example : tests check_3b05063f65c1_17 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《湖南省武陵源世界自然遗产保护条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d430176939a094e2582
原文节选
第二十四条（节选）　保护区和建设区内的固定废物应当及时收集、运出和处置。
及时办理
-/
def check_74947b0dd3d5_24 : Rule := ⟨.time, "保护区和建设区内的固定废物", "及时", "收集、运出和处置"⟩
theorem rule_74947b0dd3d5_24 (e : Evidence) :
    review check_74947b0dd3d5_24 e = .complete ↔ fulfilled check_74947b0dd3d5_24 e :=
  complete_iff check_74947b0dd3d5_24 e
example : tests check_74947b0dd3d5_24 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《湖南省民用运输机场管理条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d430176b19d8e983ea8
原文节选
第六条（节选）　在机场地区范围外机场总体规划范围内进行工程项目建设的，机场所在地县级以上人民政府城乡规划主管部门在规划许可前，应当书面征求机场管理机构的意见。
书面方式
-/
def check_98fe292538e0_6 : Rule := ⟨.written, "在机场地区范围外机场总体规划范围内进行工程项目建设的，机场所在地县级以上人民政府城乡规划主管部门在规划许可前，", "书面", "征求机场管理机构的意见"⟩
theorem rule_98fe292538e0_6 (e : Evidence) :
    review check_98fe292538e0_6 e = .complete ↔ fulfilled check_98fe292538e0_6 e :=
  complete_iff check_98fe292538e0_6 e
example : tests check_98fe292538e0_6 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《湖南省民用运输机场管理条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d430176b19d8e983ea8
原文节选
第二十九条（节选）　县级以上人民政府城乡规划主管部门审批机场净空保护区域内的建设项目，应当书面征求地区民用航空管理机构和机场管理机构的意见。
书面方式
-/
def check_98fe292538e0_29 : Rule := ⟨.written, "县级以上人民政府城乡规划主管部门审批机场净空保护区域内的建设项目，", "书面", "征求地区民用航空管理机构和机场管理机构的意见"⟩
theorem rule_98fe292538e0_29 (e : Evidence) :
    review check_98fe292538e0_29 e = .complete ↔ fulfilled check_98fe292538e0_29 e :=
  complete_iff check_98fe292538e0_29 e
example : tests check_98fe292538e0_29 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《湖南省民用运输机场管理条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d430176b19d8e983ea8
原文节选
第三十一条（节选）　机场管理机构应当定期检查机场净空状况；
周期办理
-/
def check_98fe292538e0_31 : Rule := ⟨.period, "机场管理机构", "定期", "检查机场净空状况"⟩
theorem rule_98fe292538e0_31 (e : Evidence) :
    review check_98fe292538e0_31 e = .complete ↔ fulfilled check_98fe292538e0_31 e :=
  complete_iff check_98fe292538e0_31 e
example : tests check_98fe292538e0_31 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《湖南省气象灾害防御条例》
https://flk.npc.gov.cn/detail?id=ff808181844230ec0185298815bb7fd8
原文节选
第九条（节选）　暴雨灾害易发区域县级人民政府、有关部门和单位应当定期开展各种排水设施检查，
周期办理
-/
def check_079f02ecaa64_9 : Rule := ⟨.period, "暴雨灾害易发区域县级人民政府、有关部门和单位", "定期", "开展各种排水设施检查"⟩
theorem rule_079f02ecaa64_9 (e : Evidence) :
    review check_079f02ecaa64_9 e = .complete ↔ fulfilled check_079f02ecaa64_9 e :=
  complete_iff check_079f02ecaa64_9 e
example : tests check_079f02ecaa64_9 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《湖南省水利工程管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817b53bcc1017b5880d97309af
原文节选
第七条（节选）　对在水利工程管理、保护中做出突出贡献的单位和个人，县级以上人民政府及其有关部门应当按照国家有关规定予以表彰和奖励。
依指定依据办理
-/
def check_d4af416641b6_7 : Rule := ⟨.basis, "对在水利工程管理、保护中做出突出贡献的单位和个人，县级以上人民政府及其有关部门", "按照国家有关规定", "予以表彰和奖励"⟩
theorem rule_d4af416641b6_7 (e : Evidence) :
    review check_d4af416641b6_7 e = .complete ↔ fulfilled check_d4af416641b6_7 e :=
  complete_iff check_d4af416641b6_7 e
example : tests check_d4af416641b6_7 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《湖南省水利工程管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817b53bcc1017b5880d97309af
原文节选
第十四条（节选）　水利工程所有者或者管理者应当按照国家有关规定对水利工程进行安全鉴定，
依指定依据办理
-/
def check_d4af416641b6_14 : Rule := ⟨.basis, "水利工程所有者或者管理者", "按照国家有关规定", "对水利工程进行安全鉴定"⟩
theorem rule_d4af416641b6_14 (e : Evidence) :
    review check_d4af416641b6_14 e = .complete ↔ fulfilled check_d4af416641b6_14 e :=
  complete_iff check_d4af416641b6_14 e
example : tests check_d4af416641b6_14 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《湖南省水污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a05be7d71c5921
原文节选
第十三条（节选）　设区的市（自治州）人民政府生态环境主管部门及其派出机构应当会同有关部门对废水接入城镇污水集中处理设施的工业企业开展专项评估；
会同办理
-/
def check_dae270e2313d_13 : Rule := ⟨.joint, "设区的市（自治州）人民政府生态环境主管部门及其派出机构", "会同有关部门", "对废水接入城镇污水集中处理设施的工业企业开展专项评估"⟩
theorem rule_dae270e2313d_13 (e : Evidence) :
    review check_dae270e2313d_13 e = .complete ↔ fulfilled check_dae270e2313d_13 e :=
  complete_iff check_dae270e2313d_13 e
example : tests check_dae270e2313d_13 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《湖南省水污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a05be7d71c5921
原文节选
第二十三条（节选）　省、设区的市（自治州）人民政府生态环境主管部门应当会同农业农村部门开展种植业面源污染重点区域水质监测。
会同办理
-/
def check_dae270e2313d_23 : Rule := ⟨.joint, "省、设区的市（自治州）人民政府生态环境主管部门", "会同农业农村部门", "开展种植业面源污染重点区域水质监测"⟩
theorem rule_dae270e2313d_23 (e : Evidence) :
    review check_dae270e2313d_23 e = .complete ↔ fulfilled check_dae270e2313d_23 e :=
  complete_iff check_dae270e2313d_23 e
example : tests check_dae270e2313d_23 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《湖南省水污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a05be7d71c5921
原文节选
第三十三条（节选）　发生蓝藻水华的地区，县级人民政府应当及时组织蓝藻打捞和无害化处置。
及时办理
-/
def check_dae270e2313d_33 : Rule := ⟨.time, "发生蓝藻水华的地区，县级人民政府", "及时", "组织蓝藻打捞和无害化处置"⟩
theorem rule_dae270e2313d_33 (e : Evidence) :
    review check_dae270e2313d_33 e = .complete ↔ fulfilled check_dae270e2313d_33 e :=
  complete_iff check_dae270e2313d_33 e
example : tests check_dae270e2313d_33 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《湖南省洞庭湖区水利管理条例》
https://flk.npc.gov.cn/detail?id=ff80818188d322d50189069fe5fd44f1
原文节选
第九条（节选）　洞庭湖区县（市、区）人民政府水行政主管部门应当会同农业农村管理部门划定农田灌溉区，
会同办理
-/
def check_ef5783cf724e_9 : Rule := ⟨.joint, "洞庭湖区县（市、区）人民政府水行政主管部门", "会同农业农村管理部门", "划定农田灌溉区"⟩
theorem rule_ef5783cf724e_9 (e : Evidence) :
    review check_ef5783cf724e_9 e = .complete ↔ fulfilled check_ef5783cf724e_9 e :=
  complete_iff check_ef5783cf724e_9 e
example : tests check_ef5783cf724e_9 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《湖南省洞庭湖区水利管理条例》
https://flk.npc.gov.cn/detail?id=ff80818188d322d50189069fe5fd44f1
原文节选
第十五条（节选）　省、洞庭湖区设区的市和县（市、区）人民政府水行政主管部门应当会同有关行政管理部门加强对采砂的管理，
会同办理
-/
def check_ef5783cf724e_15 : Rule := ⟨.joint, "省、洞庭湖区设区的市和县（市、区）人民政府水行政主管部门", "会同有关行政管理部门", "加强对采砂的管理"⟩
theorem rule_ef5783cf724e_15 (e : Evidence) :
    review check_ef5783cf724e_15 e = .complete ↔ fulfilled check_ef5783cf724e_15 e :=
  complete_iff check_ef5783cf724e_15 e
example : tests check_ef5783cf724e_15 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《湖南省测绘地理信息条例》
https://flk.npc.gov.cn/detail?id=ff8081818d736e08018dcafead855f2c
原文节选
第六条（节选）　城市相对独立的平面坐标系统是本地区测绘活动的公共资源，应当按照当地人民政府的规定向社会开放使用。
依指定依据办理
-/
def check_9f50402cc913_6 : Rule := ⟨.basis, "城市相对独立的平面坐标系统是本地区测绘活动的公共资源，", "按照当地人民政府的规定", "向社会开放使用"⟩
theorem rule_9f50402cc913_6 (e : Evidence) :
    review check_9f50402cc913_6 e = .complete ↔ fulfilled check_9f50402cc913_6 e :=
  complete_iff check_9f50402cc913_6 e
example : tests check_9f50402cc913_6 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《湖南省测绘地理信息条例》
https://flk.npc.gov.cn/detail?id=ff8081818d736e08018dcafead855f2c
原文节选
第十五条（节选）　省人民政府自然资源主管部门应当会同住房城乡建设、水利、国防动员等有关部门制定统一的多测合一技术标准和工作规则，
会同办理
-/
def check_9f50402cc913_15 : Rule := ⟨.joint, "省人民政府自然资源主管部门", "会同住房城乡建设、水利、国防动员等有关部门", "制定统一的多测合一技术标准和工作规则"⟩
theorem rule_9f50402cc913_15 (e : Evidence) :
    review check_9f50402cc913_15 e = .complete ↔ fulfilled check_9f50402cc913_15 e :=
  complete_iff check_9f50402cc913_15 e
example : tests check_9f50402cc913_15 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《湖南省消费者权益保护条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd40176b1b17d0631ac
原文节选
第二十四条（节选）　经营者发现其提供的商品或者服务存在严重缺陷，可能对人身或者财产安全造成危害的，应当立即停止销售或者提供服务，
立即办理
-/
def check_9719d3949c56_24 : Rule := ⟨.time, "经营者发现其提供的商品或者服务存在严重缺陷，可能对人身或者财产安全造成危害的，", "立即", "停止销售或者提供服务"⟩
theorem rule_9719d3949c56_24 (e : Evidence) :
    review check_9719d3949c56_24 e = .complete ↔ fulfilled check_9719d3949c56_24 e :=
  complete_iff check_9719d3949c56_24 e
example : tests check_9719d3949c56_24 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《湖南省消费者权益保护条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd40176b1b17d0631ac
原文节选
第四十四条（节选）　因经营者的原因需要返工、重作的，经营者应当免费返工、重作。
免费办理
-/
def check_9719d3949c56_44 : Rule := ⟨.free, "因经营者的原因需要返工、重作的，经营者", "免费", "返工、重作"⟩
theorem rule_9719d3949c56_44 (e : Evidence) :
    review check_9719d3949c56_44 e = .complete ↔ fulfilled check_9719d3949c56_44 e :=
  complete_iff check_9719d3949c56_44 e
example : tests check_9719d3949c56_44 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《湖南省消费者权益保护条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd40176b1b17d0631ac
原文节选
第五十一条（节选）　各级人民法院应当及时审理消费争议案件，
及时办理
-/
def check_9719d3949c56_51 : Rule := ⟨.time, "各级人民法院", "及时", "审理消费争议案件"⟩
theorem rule_9719d3949c56_51 (e : Evidence) :
    review check_9719d3949c56_51 e = .complete ↔ fulfilled check_9719d3949c56_51 e :=
  complete_iff check_9719d3949c56_51 e
example : tests check_9719d3949c56_51 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《湖南省湘江保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612812f8dc537f
原文节选
第九条（节选）　省人民政府、湘江流域设区的市和湘江干流沿岸县（市、区）人民政府应当定期向同级人大常委会报告湘江保护工作情况，
周期办理
-/
def check_e44140fc931c_9 : Rule := ⟨.period, "省人民政府、湘江流域设区的市和湘江干流沿岸县（市、区）人民政府", "定期", "向同级人大常委会报告湘江保护工作情况"⟩
theorem rule_e44140fc931c_9 (e : Evidence) :
    review check_e44140fc931c_9 e = .complete ↔ fulfilled check_e44140fc931c_9 e :=
  complete_iff check_e44140fc931c_9 e
example : tests check_e44140fc931c_9 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《湖南省湘江保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612812f8dc537f
原文节选
第五十一条（节选）　省人民政府水行政主管部门应当会同交通运输等部门编制湘江干流和跨设区的市通航支流的岸线利用规划，
会同办理
-/
def check_e44140fc931c_51 : Rule := ⟨.joint, "省人民政府水行政主管部门", "会同交通运输等部门", "编制湘江干流和跨设区的市通航支流的岸线利用规划"⟩
theorem rule_e44140fc931c_51 (e : Evidence) :
    review check_e44140fc931c_51 e = .complete ↔ fulfilled check_e44140fc931c_51 e :=
  complete_iff check_e44140fc931c_51 e
example : tests check_e44140fc931c_51 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《湖南省湘江保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612812f8dc537f
原文节选
第五十四条（节选）　在湘江流域通航水域进行施工、作业的单位，施工、作业完成后，应当及时清除遗留物，
及时办理
-/
def check_e44140fc931c_54 : Rule := ⟨.time, "在湘江流域通航水域进行施工、作业的单位，施工、作业完成后，", "及时", "清除遗留物"⟩
theorem rule_e44140fc931c_54 (e : Evidence) :
    review check_e44140fc931c_54 e = .complete ↔ fulfilled check_e44140fc931c_54 e :=
  complete_iff check_e44140fc931c_54 e
example : tests check_e44140fc931c_54 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《湖南省燃气管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817bbfc9f2017bc01de01c00b5
原文节选
第七条（节选）　燃气工程建设项目应当按照国家规定进行安全评价和环境影响评价。
依指定依据办理
-/
def check_f34796336f02_7 : Rule := ⟨.basis, "燃气工程建设项目", "按照国家规定", "进行安全评价和环境影响评价"⟩
theorem rule_f34796336f02_7 (e : Evidence) :
    review check_f34796336f02_7 e = .complete ↔ fulfilled check_f34796336f02_7 e :=
  complete_iff check_f34796336f02_7 e
example : tests check_f34796336f02_7 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《湖南省爱国卫生条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760193f2640fb54c6a
原文节选
第十五条（节选）　乡（镇）人民政府、街道办事处、居（村）民委员会应当定期组织辖区内的单位和个人进行杀灭老鼠、苍蝇、蚊子、蟑螂等病媒生物的活动，
周期办理
-/
def check_e37cac71110d_15 : Rule := ⟨.period, "乡（镇）人民政府、街道办事处、居（村）民委员会", "定期", "组织辖区内的单位和个人进行杀灭老鼠、苍蝇、蚊子、蟑螂等病媒生物的活动"⟩
theorem rule_e37cac71110d_15 (e : Evidence) :
    review check_e37cac71110d_15 e = .complete ↔ fulfilled check_e37cac71110d_15 e :=
  complete_iff check_e37cac71110d_15 e
example : tests check_e37cac71110d_15 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《湖南省爱国卫生条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760193f2640fb54c6a
原文节选
第十九条（节选）　县级以上人民政府爱卫会对于单位和个人的举报，应当及时受理并督促有关部门依法处理。
及时办理
-/
def check_e37cac71110d_19 : Rule := ⟨.time, "县级以上人民政府爱卫会对于单位和个人的举报，", "及时", "受理并督促有关部门依法处理"⟩
theorem rule_e37cac71110d_19 (e : Evidence) :
    review check_e37cac71110d_19 e = .complete ↔ fulfilled check_e37cac71110d_19 e :=
  complete_iff check_e37cac71110d_19 e
example : tests check_e37cac71110d_19 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《湖南省物业管理条例》
https://flk.npc.gov.cn/detail?id=ff80818181d821ec0181f6c525be6071
原文节选
第六十四条（节选）　街道办事处或乡镇人民政府应当及时召集县（市、区）人民政府物业管理行政主管部门、公安派出所、司法所、居（村）民委员会、物业服务企业等单位和业主委员会、业主代表参与协调解决物业管理活动中的矛盾纠纷。
及时办理
-/
def check_f6cb45b649f8_64 : Rule := ⟨.time, "街道办事处或乡镇人民政府", "及时", "召集县（市、区）人民政府物业管理行政主管部门、公安派出所、司法所、居（村）民委员会、物业服务企业等单位和业主委员会、业主代表参与协调解决物业管理活动中的矛盾纠纷"⟩
theorem rule_f6cb45b649f8_64 (e : Evidence) :
    review check_f6cb45b649f8_64 e = .complete ↔ fulfilled check_f6cb45b649f8_64 e :=
  complete_iff check_f6cb45b649f8_64 e
example : tests check_f6cb45b649f8_64 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《湖南省环境保护条例》
https://flk.npc.gov.cn/detail?id=ff80818198a7ecd40198cbe1dc275e38
原文节选
第二十九条（节选）　对督察发现的违法行为，应当及时督促有关人民政府依法处理，
及时办理
-/
def check_42e9a6b7bb1e_29 : Rule := ⟨.time, "对督察发现的违法行为，", "及时", "督促有关人民政府依法处理"⟩
theorem rule_42e9a6b7bb1e_29 (e : Evidence) :
    review check_42e9a6b7bb1e_29 e = .complete ↔ fulfilled check_42e9a6b7bb1e_29 e :=
  complete_iff check_42e9a6b7bb1e_29 e
example : tests check_42e9a6b7bb1e_29 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《湖南省环境保护条例》
https://flk.npc.gov.cn/detail?id=ff80818198a7ecd40198cbe1dc275e38
原文节选
第三十九条（节选）　对重大环境事件的发生和处理情况，县级以上人民政府应当及时向本级人民代表大会常务委员会报告，
及时办理
-/
def check_42e9a6b7bb1e_39 : Rule := ⟨.time, "对重大环境事件的发生和处理情况，县级以上人民政府", "及时", "向本级人民代表大会常务委员会报告"⟩
theorem rule_42e9a6b7bb1e_39 (e : Evidence) :
    review check_42e9a6b7bb1e_39 e = .complete ↔ fulfilled check_42e9a6b7bb1e_39 e :=
  complete_iff check_42e9a6b7bb1e_39 e
example : tests check_42e9a6b7bb1e_39 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《湖南省现场救护条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d430176b14762893c0b
原文节选
第八条（节选）　县级以上人民政府卫生健康行政部门、红十字会应当定期组织开展现场救护基本知识与技能师资培训。
周期办理
-/
def check_8d908d3a1c8b_8 : Rule := ⟨.period, "县级以上人民政府卫生健康行政部门、红十字会", "定期", "组织开展现场救护基本知识与技能师资培训"⟩
theorem rule_8d908d3a1c8b_8 (e : Evidence) :
    review check_8d908d3a1c8b_8 e = .complete ↔ fulfilled check_8d908d3a1c8b_8 e :=
  complete_iff check_8d908d3a1c8b_8 e
example : tests check_8d908d3a1c8b_8 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《湖南省电力设施保护和供用电秩序维护条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161288df6304452
原文节选
第三十一条（节选）　用户发现用电计量装置发生故障、损坏或者丢失，应当及时告知供电企业；
及时办理
-/
def check_bde946273f03_31 : Rule := ⟨.time, "用户发现用电计量装置发生故障、损坏或者丢失，", "及时", "告知供电企业"⟩
theorem rule_bde946273f03_31 (e : Evidence) :
    review check_bde946273f03_31 e = .complete ↔ fulfilled check_bde946273f03_31 e :=
  complete_iff check_bde946273f03_31 e
example : tests check_bde946273f03_31 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《湖南省矛盾纠纷多元预防化解条例》
https://flk.npc.gov.cn/detail?id=ff8081819998eb470199cd248eb052e3
原文节选
第二十三条（节选）　有关单位收到建议后应当及时处理并书面反馈。
及时办理
-/
def check_5972eb4140d5_23 : Rule := ⟨.time, "有关单位收到建议后", "及时", "处理并书面反馈"⟩
theorem rule_5972eb4140d5_23 (e : Evidence) :
    review check_5972eb4140d5_23 e = .complete ↔ fulfilled check_5972eb4140d5_23 e :=
  complete_iff check_5972eb4140d5_23 e
example : tests check_5972eb4140d5_23 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《湖南省矛盾纠纷多元预防化解条例》
https://flk.npc.gov.cn/detail?id=ff8081819998eb470199cd248eb052e3
原文节选
第三十一条（节选）　采用口头协议方式的，调解员应当如实记录协议内容，
如实提供
-/
def check_5972eb4140d5_31 : Rule := ⟨.truthful, "采用口头协议方式的，调解员", "如实", "记录协议内容"⟩
theorem rule_5972eb4140d5_31 (e : Evidence) :
    review check_5972eb4140d5_31 e = .complete ↔ fulfilled check_5972eb4140d5_31 e :=
  complete_iff check_5972eb4140d5_31 e
example : tests check_5972eb4140d5_31 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《湖南省矿产资源管理条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd40176b197d5ea308b
原文节选
第三十三条（节选）　探矿权人、采矿权人应当按照省人民政府地质矿产主管部门的规定提交年度报告。
依指定依据办理
-/
def check_f909db27834b_33 : Rule := ⟨.basis, "探矿权人、采矿权人", "按照省人民政府地质矿产主管部门的规定", "提交年度报告"⟩
theorem rule_f909db27834b_33 (e : Evidence) :
    review check_f909db27834b_33 e = .complete ↔ fulfilled check_f909db27834b_33 e :=
  complete_iff check_f909db27834b_33 e
example : tests check_f909db27834b_33 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《湖南省社会信用条例》
https://flk.npc.gov.cn/detail?id=ff8081818160c15201816524c9f322f1
原文节选
第十九条（节选）　省人民政府社会信用工作主管部门应当向社会公布公共信用信息查询应用目录。
社会公开
-/
def check_891491d45673_19 : Rule := ⟨.publicNotice, "省人民政府社会信用工作主管部门", "向社会", "公布公共信用信息查询应用目录"⟩
theorem rule_891491d45673_19 (e : Evidence) :
    review check_891491d45673_19 e = .complete ↔ fulfilled check_891491d45673_19 e :=
  complete_iff check_891491d45673_19 e
example : tests check_891491d45673_19 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement

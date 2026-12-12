import LocalLaw.Procedure

/- 定义依次保存核对方式、义务词前的原文、程序限定和行为。前文为空时主体须从上下文确定。
先按完整条文核对主体、适用条件、例外及义务是否已到履行时点。done 只记录行为本身。
时间要求按原文核实，不能把“及时”换算成固定天数。定期和每年按本次选定的一个周期核对。
书面、如实、会同、公开及指定依据分别取证。免费和无偿仅就是否收费核对，未知金额保留待核。
引文止于逗号时只核对该段，后续要求未在此展开。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Procedure

/- 《大连东北亚国际物流中心建设促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24e05b018c61d82e672869
原文节选
第十四条（节选）　市人民政府市场监督管理主管部门应当会同交通运输、商务等主管部门指导物流企业开展标准化建设工作。
会同办理
-/
def check_a847682e649c_14 : Rule := ⟨.joint, "市人民政府市场监督管理主管部门", "会同交通运输、商务等主管部门", "指导物流企业开展标准化建设工作"⟩
theorem rule_a847682e649c_14 (e : Evidence) :
    review check_a847682e649c_14 e = .complete ↔ fulfilled check_a847682e649c_14 e :=
  complete_iff check_a847682e649c_14 e
example : tests check_a847682e649c_14 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《大连太平湾合作创新区条例》
https://flk.npc.gov.cn/detail?id=ff80818188c8adb801894468b6d83722
原文节选
第二十七条（节选）　市人民政府审计主管部门应当按照有关规定对管委会进行审计监督。
依指定依据办理
-/
def check_45c98f39f27d_27 : Rule := ⟨.basis, "市人民政府审计主管部门", "按照有关规定", "对管委会进行审计监督"⟩
theorem rule_45c98f39f27d_27 (e : Evidence) :
    review check_45c98f39f27d_27 e = .complete ↔ fulfilled check_45c98f39f27d_27 e :=
  complete_iff check_45c98f39f27d_27 e
example : tests check_45c98f39f27d_27 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《大连市人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=ff8081818f958fb8018fa57d7d986c57
原文节选
第四十一条（节选）　有关的专门委员会的审查意见应当及时印发会议。
及时办理
-/
def check_212099df0f53_41 : Rule := ⟨.time, "有关的专门委员会的审查意见", "及时", "印发会议"⟩
theorem rule_212099df0f53_41 (e : Evidence) :
    review check_212099df0f53_41 e = .complete ↔ fulfilled check_212099df0f53_41 e :=
  complete_iff check_212099df0f53_41 e
example : tests check_212099df0f53_41 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《大连市人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=ff8081818f958fb8018fa57d7d986c57
原文节选
第四十五条（节选）　提名人应当如实介绍所提名的候选人的情况，
如实提供
-/
def check_212099df0f53_45 : Rule := ⟨.truthful, "提名人", "如实", "介绍所提名的候选人的情况"⟩
theorem rule_212099df0f53_45 (e : Evidence) :
    review check_212099df0f53_45 e = .complete ↔ fulfilled check_212099df0f53_45 e :=
  complete_iff check_212099df0f53_45 e
example : tests check_212099df0f53_45 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《大连市人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=ff8081818f958fb8018fa57d7d986c57
原文节选
第六十九条（节选）　市人民代表大会通过的决议、决定和发布的公告，应当及时在大连日报、大连人大网站等媒体上发布，
及时办理
-/
def check_212099df0f53_69 : Rule := ⟨.time, "市人民代表大会通过的决议、决定和发布的公告，", "及时", "在大连日报、大连人大网站等媒体上发布"⟩
theorem rule_212099df0f53_69 (e : Evidence) :
    review check_212099df0f53_69 e = .complete ↔ fulfilled check_212099df0f53_69 e :=
  complete_iff check_212099df0f53_69 e
example : tests check_212099df0f53_69 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《大连市住房公积金管理若干规定》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612802180543aa
原文节选
第二十三条（节选）　被检查单位应当如实反映情况，
如实提供
-/
def check_13fe8609b061_23 : Rule := ⟨.truthful, "被检查单位", "如实", "反映情况"⟩
theorem rule_13fe8609b061_23 (e : Evidence) :
    review check_13fe8609b061_23 e = .complete ↔ fulfilled check_13fe8609b061_23 e :=
  complete_iff check_13fe8609b061_23 e
example : tests check_13fe8609b061_23 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《大连市体育经营活动管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817b2df293017b2e90988d0197
原文节选
第十条（节选）　在本市举办冠以行政区域名称或者同义名称的各类经营性综合运动会、单项体育竞赛和面向社会的其他体育竞赛，应当按照法律、法规的规定办理相关手续。
依指定依据办理
-/
def check_94c101192deb_10 : Rule := ⟨.basis, "在本市举办冠以行政区域名称或者同义名称的各类经营性综合运动会、单项体育竞赛和面向社会的其他体育竞赛，", "按照法律、法规的规定", "办理相关手续"⟩
theorem rule_94c101192deb_10 (e : Evidence) :
    review check_94c101192deb_10 e = .complete ↔ fulfilled check_94c101192deb_10 e :=
  complete_iff check_94c101192deb_10 e
example : tests check_94c101192deb_10 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《大连市体育经营活动管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817b2df293017b2e90988d0197
原文节选
第十一条（节选）　从事体育彩票、广告、商业赞助、信息咨询和经纪等体育经营活动，应当按照法律、法规的规定办理相关手续。
依指定依据办理
-/
def check_94c101192deb_11 : Rule := ⟨.basis, "从事体育彩票、广告、商业赞助、信息咨询和经纪等体育经营活动，", "按照法律、法规的规定", "办理相关手续"⟩
theorem rule_94c101192deb_11 (e : Evidence) :
    review check_94c101192deb_11 e = .complete ↔ fulfilled check_94c101192deb_11 e :=
  complete_iff check_94c101192deb_11 e
example : tests check_94c101192deb_11 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《大连市供水用水条例》
https://flk.npc.gov.cn/detail?id=ff8081817b14a0ad017b2e82e54833b5
原文节选
第十九条（节选）　卫生健康主管部门应当按照国家有关规定对供水水质进行监测，
依指定依据办理
-/
def check_eebe28fada6e_19 : Rule := ⟨.basis, "卫生健康主管部门", "按照国家有关规定", "对供水水质进行监测"⟩
theorem rule_eebe28fada6e_19 (e : Evidence) :
    review check_eebe28fada6e_19 e = .complete ↔ fulfilled check_eebe28fada6e_19 e :=
  complete_iff check_eebe28fada6e_19 e
example : tests check_eebe28fada6e_19 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《大连市供热用热条例》
https://flk.npc.gov.cn/detail?id=ff808181927f093101932ad0c9b00be8
原文节选
第十七条（节选）　发生其他突发性故障，应当及时进行抢修。
及时办理
-/
def check_374104cb7bb5_17 : Rule := ⟨.time, "发生其他突发性故障，", "及时", "进行抢修"⟩
theorem rule_374104cb7bb5_17 (e : Evidence) :
    review check_374104cb7bb5_17 e = .complete ↔ fulfilled check_374104cb7bb5_17 e :=
  complete_iff check_374104cb7bb5_17 e
example : tests check_374104cb7bb5_17 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《大连市供热用热条例》
https://flk.npc.gov.cn/detail?id=ff808181927f093101932ad0c9b00be8
原文节选
第二十六条（节选）　用户应当及时向供热单位交纳用热费用。
及时办理
-/
def check_374104cb7bb5_26 : Rule := ⟨.time, "用户", "及时", "向供热单位交纳用热费用"⟩
theorem rule_374104cb7bb5_26 (e : Evidence) :
    review check_374104cb7bb5_26 e = .complete ↔ fulfilled check_374104cb7bb5_26 e :=
  complete_iff check_374104cb7bb5_26 e
example : tests check_374104cb7bb5_26 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《大连市医疗纠纷预防和处理条例》
https://flk.npc.gov.cn/detail?id=ff80818182ee3ce70182fd065fb82bef
原文节选
第十条（节选）　对患者就诊疗行为提出的疑问，应当及时核实、自查，
及时办理
-/
def check_f52d7f10f5c5_10 : Rule := ⟨.time, "对患者就诊疗行为提出的疑问，", "及时", "核实、自查"⟩
theorem rule_f52d7f10f5c5_10 (e : Evidence) :
    review check_f52d7f10f5c5_10 e = .complete ↔ fulfilled check_f52d7f10f5c5_10 e :=
  complete_iff check_f52d7f10f5c5_10 e
example : tests check_f52d7f10f5c5_10 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《大连市历史文化名城保护条例》
https://flk.npc.gov.cn/detail?id=ff80808176d83e4a0176dfa58cd40a19
原文节选
第五十二条（节选）　对单位或者个人投诉、举报的破坏历史文化名城的行为，应当及时进行核实、处理和反馈。
及时办理
-/
def check_2028b2c6187d_52 : Rule := ⟨.time, "对单位或者个人投诉、举报的破坏历史文化名城的行为，", "及时", "进行核实、处理和反馈"⟩
theorem rule_2028b2c6187d_52 (e : Evidence) :
    review check_2028b2c6187d_52 e = .complete ↔ fulfilled check_2028b2c6187d_52 e :=
  complete_iff check_2028b2c6187d_52 e
example : tests check_2028b2c6187d_52 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《大连市商品交易市场管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127fa1a163ade
原文节选
第十六条（节选）　对于定量检测与快速定性检测不合格的食用农产品，市场开办者应当及时报告工商行政管理部门处理。
及时办理
-/
def check_ba7d9dd75abb_16 : Rule := ⟨.time, "对于定量检测与快速定性检测不合格的食用农产品，市场开办者", "及时", "报告工商行政管理部门处理"⟩
theorem rule_ba7d9dd75abb_16 (e : Evidence) :
    review check_ba7d9dd75abb_16 e = .complete ↔ fulfilled check_ba7d9dd75abb_16 e :=
  complete_iff check_ba7d9dd75abb_16 e
example : tests check_ba7d9dd75abb_16 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《大连市国土空间规划条例》
https://flk.npc.gov.cn/detail?id=ff80808176d83e4a0176df9fe3ce09da
原文节选
第十一条（节选）　组织编制单位应当及时通过公共媒体向社会公布经依法批准的国土空间规划，
及时办理
-/
def check_a10de80f26eb_11 : Rule := ⟨.time, "组织编制单位", "及时", "通过公共媒体向社会公布经依法批准的国土空间规划"⟩
theorem rule_a10de80f26eb_11 (e : Evidence) :
    review check_a10de80f26eb_11 e = .complete ↔ fulfilled check_a10de80f26eb_11 e :=
  complete_iff check_a10de80f26eb_11 e
example : tests check_a10de80f26eb_11 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《大连市城市商业网点规划建设管理条例》
https://flk.npc.gov.cn/detail?id=ff80818181d821ec01821a8a24957e31
原文节选
第十条（节选）　配套建设的商业网点产权人和使用人，应当按照城市规划布局要求和房屋管理有关规定管理和使用房屋，
依指定依据办理
-/
def check_fbce7f0e6a3a_10 : Rule := ⟨.basis, "配套建设的商业网点产权人和使用人，", "按照城市规划布局要求和房屋管理有关规定", "管理和使用房屋"⟩
theorem rule_fbce7f0e6a3a_10 (e : Evidence) :
    review check_fbce7f0e6a3a_10 e = .complete ↔ fulfilled check_fbce7f0e6a3a_10 e :=
  complete_iff check_fbce7f0e6a3a_10 e
example : tests check_fbce7f0e6a3a_10 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《大连市城市市容管理条例》
https://flk.npc.gov.cn/detail?id=ff80808171e9e18101727e145f617cf8
原文节选
第二十九条（节选）　建设工程竣工后，应当及时拆除工地围挡等临时设施，
及时办理
-/
def check_9298c057eda6_29 : Rule := ⟨.time, "建设工程竣工后，", "及时", "拆除工地围挡等临时设施"⟩
theorem rule_9298c057eda6_29 (e : Evidence) :
    review check_9298c057eda6_29 e = .complete ↔ fulfilled check_9298c057eda6_29 e :=
  complete_iff check_9298c057eda6_29 e
example : tests check_9298c057eda6_29 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《大连市城市市容管理条例》
https://flk.npc.gov.cn/detail?id=ff80808171e9e18101727e145f617cf8
原文节选
第三十八条（节选）　区（市）县城市市容主管部门对本行政区域内擅自粘贴、刻画的文字、图案以及擅自悬挂的宣传品，应当及时组织清除。
及时办理
-/
def check_9298c057eda6_38 : Rule := ⟨.time, "区（市）县城市市容主管部门对本行政区域内擅自粘贴、刻画的文字、图案以及擅自悬挂的宣传品，", "及时", "组织清除"⟩
theorem rule_9298c057eda6_38 (e : Evidence) :
    review check_9298c057eda6_38 e = .complete ↔ fulfilled check_9298c057eda6_38 e :=
  complete_iff check_9298c057eda6_38 e
example : tests check_9298c057eda6_38 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《大连市城市市政设施管理条例》
https://flk.npc.gov.cn/detail?id=ff80808171e9e18101727e0f8ae07cad
原文节选
第十五条（节选）　对申请移交市政设施管理机构实行专业管修并符合交接条件的市政设施，市政设施管理机构应当及时办理交接手续。
及时办理
-/
def check_ab2ca66d99b5_15 : Rule := ⟨.time, "对申请移交市政设施管理机构实行专业管修并符合交接条件的市政设施，市政设施管理机构", "及时", "办理交接手续"⟩
theorem rule_ab2ca66d99b5_15 (e : Evidence) :
    review check_ab2ca66d99b5_15 e = .complete ↔ fulfilled check_ab2ca66d99b5_15 e :=
  complete_iff check_ab2ca66d99b5_15 e
example : tests check_ab2ca66d99b5_15 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《大连市城市环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff80808171e9e18101727e4bd6a67ed6
原文节选
第十九条（节选）　宠物饲养人应当及时清除宠物在城市道路和公共场所排放的粪便。
及时办理
-/
def check_48e1b85af5a7_19 : Rule := ⟨.time, "宠物饲养人", "及时", "清除宠物在城市道路和公共场所排放的粪便"⟩
theorem rule_48e1b85af5a7_19 (e : Evidence) :
    review check_48e1b85af5a7_19 e = .complete ↔ fulfilled check_48e1b85af5a7_19 e :=
  complete_iff check_48e1b85af5a7_19 e
example : tests check_48e1b85af5a7_19 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《大连市城市环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff80808171e9e18101727e4bd6a67ed6
原文节选
第二十五条（节选）　环境卫生作业单位应当及时收集、运输。
及时办理
-/
def check_48e1b85af5a7_25 : Rule := ⟨.time, "环境卫生作业单位", "及时", "收集、运输"⟩
theorem rule_48e1b85af5a7_25 (e : Evidence) :
    review check_48e1b85af5a7_25 e = .complete ↔ fulfilled check_48e1b85af5a7_25 e :=
  complete_iff check_48e1b85af5a7_25 e
example : tests check_48e1b85af5a7_25 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《大连市城市环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff80808171e9e18101727e4bd6a67ed6
原文节选
第四十一条（节选）　从事城市生活垃圾经营性清扫、收集、运输和处置服务的单位，应当按照国家规定配备管理操作人员及设备、设施，
依指定依据办理
-/
def check_48e1b85af5a7_41 : Rule := ⟨.basis, "从事城市生活垃圾经营性清扫、收集、运输和处置服务的单位，", "按照国家规定", "配备管理操作人员及设备、设施"⟩
theorem rule_48e1b85af5a7_41 (e : Evidence) :
    review check_48e1b85af5a7_41 e = .complete ↔ fulfilled check_48e1b85af5a7_41 e :=
  complete_iff check_48e1b85af5a7_41 e
example : tests check_48e1b85af5a7_41 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《大连市城镇燃气管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818ba41cb4018ba7f0656b0f73
原文节选
第七条（节选）　新闻媒体应当定期开展安全使用燃气的公益性宣传。
周期办理
-/
def check_5f04f24adbbb_7 : Rule := ⟨.period, "新闻媒体", "定期", "开展安全使用燃气的公益性宣传"⟩
theorem rule_5f04f24adbbb_7 (e : Evidence) :
    review check_5f04f24adbbb_7 e = .complete ↔ fulfilled check_5f04f24adbbb_7 e :=
  complete_iff check_5f04f24adbbb_7 e
example : tests check_5f04f24adbbb_7 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《大连市城镇燃气管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818ba41cb4018ba7f0656b0f73
原文节选
第十五条（节选）　建设工程施工造成燃气设施损坏的，施工单位应当立即通知燃气经营者，
立即办理
-/
def check_5f04f24adbbb_15 : Rule := ⟨.time, "建设工程施工造成燃气设施损坏的，施工单位", "立即", "通知燃气经营者"⟩
theorem rule_5f04f24adbbb_15 (e : Evidence) :
    review check_5f04f24adbbb_15 e = .complete ↔ fulfilled check_5f04f24adbbb_15 e :=
  complete_iff check_5f04f24adbbb_15 e
example : tests check_5f04f24adbbb_15 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《大连市城镇燃气管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818ba41cb4018ba7f0656b0f73
原文节选
第十七条（节选）　市燃气管理部门应当依照法律法规和国家有关规定制定管道燃气特许经营中期评估办法。
依指定依据办理
-/
def check_5f04f24adbbb_17 : Rule := ⟨.basis, "市燃气管理部门", "依照法律法规和国家有关规定", "制定管道燃气特许经营中期评估办法"⟩
theorem rule_5f04f24adbbb_17 (e : Evidence) :
    review check_5f04f24adbbb_17 e = .complete ↔ fulfilled check_5f04f24adbbb_17 e :=
  complete_iff check_5f04f24adbbb_17 e
example : tests check_5f04f24adbbb_17 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《大连市城镇燃气管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818ba41cb4018ba7f0656b0f73
原文节选
第三十八条（节选）　燃气安全事故发生后，燃气经营者应当及时向事故发生地区（市）县人民政府燃气管理、应急管理、公安等有关部门和单位报告，
及时办理
-/
def check_5f04f24adbbb_38 : Rule := ⟨.time, "燃气安全事故发生后，燃气经营者", "及时", "向事故发生地区（市）县人民政府燃气管理、应急管理、公安等有关部门和单位报告"⟩
theorem rule_5f04f24adbbb_38 (e : Evidence) :
    review check_5f04f24adbbb_38 e = .complete ↔ fulfilled check_5f04f24adbbb_38 e :=
  complete_iff check_5f04f24adbbb_38 e
example : tests check_5f04f24adbbb_38 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《大连市城镇燃气管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818ba41cb4018ba7f0656b0f73
原文节选
第三十九条（节选）　任何单位和个人发现燃气事故、事故隐患以及危害燃气设施安全的情况，应当立即向燃气经营者或者向燃气管理、公安、消防救援等有关部门和单位报告。
立即办理
-/
def check_5f04f24adbbb_39 : Rule := ⟨.time, "任何单位和个人发现燃气事故、事故隐患以及危害燃气设施安全的情况，", "立即", "向燃气经营者或者向燃气管理、公安、消防救援等有关部门和单位报告"⟩
theorem rule_5f04f24adbbb_39 (e : Evidence) :
    review check_5f04f24adbbb_39 e = .complete ↔ fulfilled check_5f04f24adbbb_39 e :=
  complete_iff check_5f04f24adbbb_39 e
example : tests check_5f04f24adbbb_39 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《大连市安全生产条例》
https://flk.npc.gov.cn/detail?id=ff8081819e20aae5019e38ef6b3d4237
原文节选
第三十二条（节选）　当化工园区及危险化学品品种、数量、布局等发生变化，按照国家有关规定需要调整化工园区风险控制条件时，应当及时组织重新开展化工园区整体性安全风险评估，
及时办理
-/
def check_a35407d43299_32 : Rule := ⟨.time, "当化工园区及危险化学品品种、数量、布局等发生变化，按照国家有关规定需要调整化工园区风险控制条件时，", "及时", "组织重新开展化工园区整体性安全风险评估"⟩
theorem rule_a35407d43299_32 (e : Evidence) :
    review check_a35407d43299_32 e = .complete ↔ fulfilled check_a35407d43299_32 e :=
  complete_iff check_a35407d43299_32 e
example : tests check_a35407d43299_32 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《大连市志愿服务条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127fe5de03f81
原文节选
第三十条（节选）　志愿服务活动经费的筹集、管理和使用应当向社会公开并依法接受监督。
社会公开
-/
def check_674908747713_30 : Rule := ⟨.publicNotice, "志愿服务活动经费的筹集、管理和使用", "向社会", "公开并依法接受监督"⟩
theorem rule_674908747713_30 (e : Evidence) :
    review check_674908747713_30 e = .complete ↔ fulfilled check_674908747713_30 e :=
  complete_iff check_674908747713_30 e
example : tests check_674908747713_30 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《大连市推进东北亚国际航运中心建设条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c101710b9761740a54
原文节选
第二十八条（节选）　市科学技术行政、工业和信息化部门应当会同交通运输等部门制定引导政策，
会同办理
-/
def check_701ef0267459_28 : Rule := ⟨.joint, "市科学技术行政、工业和信息化部门", "会同交通运输等部门", "制定引导政策"⟩
theorem rule_701ef0267459_28 (e : Evidence) :
    review check_701ef0267459_28 e = .complete ↔ fulfilled check_701ef0267459_28 e :=
  complete_iff check_701ef0267459_28 e
example : tests check_701ef0267459_28 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《大连市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601932ad3246c5350
原文节选
第三十一条（节选）　符合相关条件的机场、车站、码头、医疗机构、大型商场等公共场所，以及女职工集中的国家机关、企业事业单位，应当按照有关规定配备独立的母婴室。
依指定依据办理
-/
def check_32261f92ae51_31 : Rule := ⟨.basis, "符合相关条件的机场、车站、码头、医疗机构、大型商场等公共场所，以及女职工集中的国家机关、企业事业单位，", "按照有关规定", "配备独立的母婴室"⟩
theorem rule_32261f92ae51_31 (e : Evidence) :
    review check_32261f92ae51_31 e = .complete ↔ fulfilled check_32261f92ae51_31 e :=
  complete_iff check_32261f92ae51_31 e
example : tests check_32261f92ae51_31 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《大连市气象灾害防御条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01932ad524987d46
原文节选
第十五条（节选）　根据预防暴雨工作需要，水务主管部门应当定期组织开展河道、水库、堤防、闸坝、泵站等防洪设施建设，
周期办理
-/
def check_d349e684a890_15 : Rule := ⟨.period, "根据预防暴雨工作需要，水务主管部门", "定期", "组织开展河道、水库、堤防、闸坝、泵站等防洪设施建设"⟩
theorem rule_d349e684a890_15 (e : Evidence) :
    review check_d349e684a890_15 e = .complete ↔ fulfilled check_d349e684a890_15 e :=
  complete_iff check_d349e684a890_15 e
example : tests check_d349e684a890_15 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《大连市气象灾害防御条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01932ad524987d46
原文节选
第二十八条（节选）　灾害性天气警报和气象灾害预警信号解除时，广播、电视、报纸、电信、网络等媒体应当及时予以更新，
及时办理
-/
def check_d349e684a890_28 : Rule := ⟨.time, "灾害性天气警报和气象灾害预警信号解除时，广播、电视、报纸、电信、网络等媒体", "及时", "予以更新"⟩
theorem rule_d349e684a890_28 (e : Evidence) :
    review check_d349e684a890_28 e = .complete ↔ fulfilled check_d349e684a890_28 e :=
  complete_iff check_d349e684a890_28 e
example : tests check_d349e684a890_28 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《大连市气象灾害防御条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01932ad524987d46
原文节选
第三十条（节选）　气象主管机构所属气象台站应当及时向本级人民政府和有关部门报告灾害性天气预报、警报情况和气象灾害预警信息，
及时办理
-/
def check_d349e684a890_30 : Rule := ⟨.time, "气象主管机构所属气象台站", "及时", "向本级人民政府和有关部门报告灾害性天气预报、警报情况和气象灾害预警信息"⟩
theorem rule_d349e684a890_30 (e : Evidence) :
    review check_d349e684a890_30 e = .complete ↔ fulfilled check_d349e684a890_30 e :=
  complete_iff check_d349e684a890_30 e
example : tests check_d349e684a890_30 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《大连市水土保持条例》
https://flk.npc.gov.cn/detail?id=ff8081817c26c8b2017c30bf38c73115
原文节选
第七条（节选）　发现水土流失隐患，应当及时报告乡（镇）人民政府、街道办事处或者水行政主管部门；
及时办理
-/
def check_fe93f5db987d_7 : Rule := ⟨.time, "发现水土流失隐患，", "及时", "报告乡（镇）人民政府、街道办事处或者水行政主管部门"⟩
theorem rule_fe93f5db987d_7 (e : Evidence) :
    review check_fe93f5db987d_7 e = .complete ↔ fulfilled check_fe93f5db987d_7 e :=
  complete_iff check_fe93f5db987d_7 e
example : tests check_fe93f5db987d_7 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《大连市水土保持条例》
https://flk.npc.gov.cn/detail?id=ff8081817c26c8b2017c30bf38c73115
原文节选
第三十三条（节选）　生产建设活动结束后，应当及时在取土场、开挖面和存放地的裸露土地上植树种草、恢复植被，
及时办理
-/
def check_fe93f5db987d_33 : Rule := ⟨.time, "生产建设活动结束后，", "及时", "在取土场、开挖面和存放地的裸露土地上植树种草、恢复植被"⟩
theorem rule_fe93f5db987d_33 (e : Evidence) :
    review check_fe93f5db987d_33 e = .complete ↔ fulfilled check_fe93f5db987d_33 e :=
  complete_iff check_fe93f5db987d_33 e
example : tests check_fe93f5db987d_33 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《大连市海域使用管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127fdcc173ede
原文节选
第二十三条（节选）　海域使用权人从事养殖的，还应当按照有关渔业法律、法规的规定办理养殖手续。
依指定依据办理
-/
def check_b0d9c219fc9c_23 : Rule := ⟨.basis, "海域使用权人从事养殖的，还", "按照有关渔业法律、法规的规定", "办理养殖手续"⟩
theorem rule_b0d9c219fc9c_23 (e : Evidence) :
    review check_b0d9c219fc9c_23 e = .complete ↔ fulfilled check_b0d9c219fc9c_23 e :=
  complete_iff check_b0d9c219fc9c_23 e
example : tests check_b0d9c219fc9c_23 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《大连市消防条例》
https://flk.npc.gov.cn/detail?id=ff8081817b14a0ad017b2e93fe66340d
原文节选
第八条（节选）　对在消防工作中有突出贡献的单位和个人，应当按照有关规定给予表彰和奖励。
依指定依据办理
-/
def check_f8dcfaf8042b_8 : Rule := ⟨.basis, "对在消防工作中有突出贡献的单位和个人，", "按照有关规定", "给予表彰和奖励"⟩
theorem rule_f8dcfaf8042b_8 (e : Evidence) :
    review check_f8dcfaf8042b_8 e = .complete ↔ fulfilled check_f8dcfaf8042b_8 e :=
  complete_iff check_f8dcfaf8042b_8 e
example : tests check_f8dcfaf8042b_8 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《大连市消防条例》
https://flk.npc.gov.cn/detail?id=ff8081817b14a0ad017b2e93fe66340d
原文节选
第十三条（节选）　城市管理主管部门在审批可能影响消防安全的户外广告时，征求消防救援机构意见的，消防救援机构应当及时作出答复。
及时办理
-/
def check_f8dcfaf8042b_13 : Rule := ⟨.time, "城市管理主管部门在审批可能影响消防安全的户外广告时，征求消防救援机构意见的，消防救援机构", "及时", "作出答复"⟩
theorem rule_f8dcfaf8042b_13 (e : Evidence) :
    review check_f8dcfaf8042b_13 e = .complete ↔ fulfilled check_f8dcfaf8042b_13 e :=
  complete_iff check_f8dcfaf8042b_13 e
example : tests check_f8dcfaf8042b_13 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《大连市消防条例》
https://flk.npc.gov.cn/detail?id=ff8081817b14a0ad017b2e93fe66340d
原文节选
第二十一条（节选）　火灾高危单位应当每年委托具有相应资质的消防安全评估机构，
逐年办理
-/
def check_f8dcfaf8042b_21 : Rule := ⟨.period, "火灾高危单位", "每年", "委托具有相应资质的消防安全评估机构"⟩
theorem rule_f8dcfaf8042b_21 (e : Evidence) :
    review check_f8dcfaf8042b_21 e = .complete ↔ fulfilled check_f8dcfaf8042b_21 e :=
  complete_iff check_f8dcfaf8042b_21 e
example : tests check_f8dcfaf8042b_21 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《大连市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff80818188c8b06b01894462e74d1253
原文节选
第二十四条（节选）　住宅物业管理区域内的业主委员会组织召开业主大会会议，应当及时告知街道办事处或者乡镇人民政府、居（村）民委员会。
及时办理
-/
def check_588eaf6617b7_24 : Rule := ⟨.time, "住宅物业管理区域内的业主委员会组织召开业主大会会议，", "及时", "告知街道办事处或者乡镇人民政府、居（村）民委员会"⟩
theorem rule_588eaf6617b7_24 (e : Evidence) :
    review check_588eaf6617b7_24 e = .complete ↔ fulfilled check_588eaf6617b7_24 e :=
  complete_iff check_588eaf6617b7_24 e
example : tests check_588eaf6617b7_24 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《大连市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff80818188c8b06b01894462e74d1253
原文节选
第三十九条（节选）　业主委员会任期届满六十日前，应当书面告知街道办事处或者乡镇人民政府，
书面方式
-/
def check_588eaf6617b7_39 : Rule := ⟨.written, "业主委员会任期届满六十日前，", "书面", "告知街道办事处或者乡镇人民政府"⟩
theorem rule_588eaf6617b7_39 (e : Evidence) :
    review check_588eaf6617b7_39 e = .complete ↔ fulfilled check_588eaf6617b7_39 e :=
  complete_iff check_588eaf6617b7_39 e
example : tests check_588eaf6617b7_39 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《大连市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff80818188c8b06b01894462e74d1253
原文节选
第四十五条（节选）　物业服务收费实行政府指导价的，市、县（市）人民政府价格主管部门应当会同同级物业主管部门根据物业服务标准和物价指数变动情况制定收费标准，
会同办理
-/
def check_588eaf6617b7_45 : Rule := ⟨.joint, "物业服务收费实行政府指导价的，市、县（市）人民政府价格主管部门", "会同同级物业主管部门", "根据物业服务标准和物价指数变动情况制定收费标准"⟩
theorem rule_588eaf6617b7_45 (e : Evidence) :
    review check_588eaf6617b7_45 e = .complete ↔ fulfilled check_588eaf6617b7_45 e :=
  complete_iff check_588eaf6617b7_45 e
example : tests check_588eaf6617b7_45 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《大连市环境保护条例》
https://flk.npc.gov.cn/detail?id=ff808181927f093101932acef5ad0be4
原文节选
第四十七条（节选）　向水体排放污染物的企业事业单位和其他生产经营者，应当按照法律法规和有关规定设置排污口。
依指定依据办理
-/
def check_320925f3caed_47 : Rule := ⟨.basis, "向水体排放污染物的企业事业单位和其他生产经营者，", "按照法律法规和有关规定", "设置排污口"⟩
theorem rule_320925f3caed_47 (e : Evidence) :
    review check_320925f3caed_47 e = .complete ↔ fulfilled check_320925f3caed_47 e :=
  complete_iff check_320925f3caed_47 e
example : tests check_320925f3caed_47 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《大连市环境保护条例》
https://flk.npc.gov.cn/detail?id=ff808181927f093101932acef5ad0be4
原文节选
第五十条（节选）　治理与修复过程中产生的废水、废气和固体废物，应当按照国家有关规定处理或者处置，
依指定依据办理
-/
def check_320925f3caed_50 : Rule := ⟨.basis, "治理与修复过程中产生的废水、废气和固体废物，", "按照国家有关规定", "处理或者处置"⟩
theorem rule_320925f3caed_50 (e : Evidence) :
    review check_320925f3caed_50 e = .complete ↔ fulfilled check_320925f3caed_50 e :=
  complete_iff check_320925f3caed_50 e
example : tests check_320925f3caed_50 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《大连市生活垃圾分类管理条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d430175974dd34d6784
原文节选
第二十二条（节选）　对列入国家强制回收目录的产品和包装物，生产者、销售者应当按照国家有关规定对该产品和包装物进行回收。
依指定依据办理
-/
def check_4f9a76a581cd_22 : Rule := ⟨.basis, "对列入国家强制回收目录的产品和包装物，生产者、销售者", "按照国家有关规定", "对该产品和包装物进行回收"⟩
theorem rule_4f9a76a581cd_22 (e : Evidence) :
    review check_4f9a76a581cd_22 e = .complete ↔ fulfilled check_4f9a76a581cd_22 e :=
  complete_iff check_4f9a76a581cd_22 e
example : tests check_4f9a76a581cd_22 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《大连市畜禽养殖污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081817e00906b017e2eea45c67bc3
原文节选
第六条（节选）　发现本区域内畜禽养殖污染行为的，应当及时予以制止，
及时办理
-/
def check_2ee7efad73e6_6 : Rule := ⟨.time, "发现本区域内畜禽养殖污染行为的，", "及时", "予以制止"⟩
theorem rule_2ee7efad73e6_6 (e : Evidence) :
    review check_2ee7efad73e6_6 e = .complete ↔ fulfilled check_2ee7efad73e6_6 e :=
  complete_iff check_2ee7efad73e6_6 e
example : tests check_2ee7efad73e6_6 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《大连市畜禽养殖污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081817e00906b017e2eea45c67bc3
原文节选
第二十七条（节选）　畜禽养殖场、养殖小区、养殖专业户、养殖散户以及从事畜禽养殖废弃物综合利用和无害化处理的单位和个人应当及时收集、贮存、清运粪便、污水等畜禽养殖废弃物，
及时办理
-/
def check_2ee7efad73e6_27 : Rule := ⟨.time, "畜禽养殖场、养殖小区、养殖专业户、养殖散户以及从事畜禽养殖废弃物综合利用和无害化处理的单位和个人", "及时", "收集、贮存、清运粪便、污水等畜禽养殖废弃物"⟩
theorem rule_2ee7efad73e6_27 (e : Evidence) :
    review check_2ee7efad73e6_27 e = .complete ↔ fulfilled check_2ee7efad73e6_27 e :=
  complete_iff check_2ee7efad73e6_27 e
example : tests check_2ee7efad73e6_27 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《大连市畜禽养殖污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081817e00906b017e2eea45c67bc3
原文节选
第二十九条（节选）　畜禽散养密集区所在地乡镇人民政府、街道办事处应当及时组织对畜禽粪便和污水进行分户收集、集中处理利用。
及时办理
-/
def check_2ee7efad73e6_29 : Rule := ⟨.time, "畜禽散养密集区所在地乡镇人民政府、街道办事处", "及时", "组织对畜禽粪便和污水进行分户收集、集中处理利用"⟩
theorem rule_2ee7efad73e6_29 (e : Evidence) :
    review check_2ee7efad73e6_29 e = .complete ↔ fulfilled check_2ee7efad73e6_29 e :=
  complete_iff check_2ee7efad73e6_29 e
example : tests check_2ee7efad73e6_29 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《大连市轨道交通条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96a292396016b2527318f1ac0
原文节选
第三十九条（节选）　轨道交通运营单位负责对轨道交通设施的管理和维护，应当定期对土建工程、车辆和运营设备进行检查，
周期办理
-/
def check_146540e08c10_39 : Rule := ⟨.period, "轨道交通运营单位负责对轨道交通设施的管理和维护，", "定期", "对土建工程、车辆和运营设备进行检查"⟩
theorem rule_146540e08c10_39 (e : Evidence) :
    review check_146540e08c10_39 e = .complete ↔ fulfilled check_146540e08c10_39 e :=
  complete_iff check_146540e08c10_39 e
example : tests check_146540e08c10_39 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《大连市轨道交通条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96a292396016b2527318f1ac0
原文节选
第四十七条（节选）　轨道交通建设管理机构、轨道交通运营行政主管部门应当会同有关部门制定本市轨道交通建设、运营突发事件应急预案。
会同办理
-/
def check_146540e08c10_47 : Rule := ⟨.joint, "轨道交通建设管理机构、轨道交通运营行政主管部门", "会同有关部门", "制定本市轨道交通建设、运营突发事件应急预案"⟩
theorem rule_146540e08c10_47 (e : Evidence) :
    review check_146540e08c10_47 e = .complete ↔ fulfilled check_146540e08c10_47 e :=
  complete_iff check_146540e08c10_47 e
example : tests check_146540e08c10_47 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《大连市通信基础设施建设与保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819951e187019952208c3701b3
原文节选
第二十二条（节选）　造成通信基础设施损坏或者妨碍线路畅通的，应当及时恢复原状或者予以修复，
及时办理
-/
def check_b27b22a96bca_22 : Rule := ⟨.time, "造成通信基础设施损坏或者妨碍线路畅通的，", "及时", "恢复原状或者予以修复"⟩
theorem rule_b27b22a96bca_22 (e : Evidence) :
    review check_b27b22a96bca_22 e = .complete ↔ fulfilled check_b27b22a96bca_22 e :=
  complete_iff check_b27b22a96bca_22 e
example : tests check_b27b22a96bca_22 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《大连市邮政条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127feda38400b
原文节选
第十条（节选）　建设城市新区、住宅区、经济开发区（先导区）以及旧城区的改造，应当按照国家规定建设配套的提供邮政普遍服务的邮政设施。
依指定依据办理
-/
def check_282d85aeb833_10 : Rule := ⟨.basis, "建设城市新区、住宅区、经济开发区（先导区）以及旧城区的改造，", "按照国家规定", "建设配套的提供邮政普遍服务的邮政设施"⟩
theorem rule_282d85aeb833_10 (e : Evidence) :
    review check_282d85aeb833_10 e = .complete ↔ fulfilled check_282d85aeb833_10 e :=
  complete_iff check_282d85aeb833_10 e
example : tests check_282d85aeb833_10 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《大连市防震减灾条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281f6a1e60dd
原文节选
第十七条（节选）　已经建成的建设工程，未采取抗震设防措施或者抗震设防措施未达到抗震设防要求的，应当按照国家有关规定进行抗震性能鉴定，
依指定依据办理
-/
def check_ed5be2a05b62_17 : Rule := ⟨.basis, "已经建成的建设工程，未采取抗震设防措施或者抗震设防措施未达到抗震设防要求的，", "按照国家有关规定", "进行抗震性能鉴定"⟩
theorem rule_ed5be2a05b62_17 (e : Evidence) :
    review check_ed5be2a05b62_17 e = .complete ↔ fulfilled check_ed5be2a05b62_17 e :=
  complete_iff check_ed5be2a05b62_17 e
example : tests check_ed5be2a05b62_17 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《大连港口条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f8a2483942
原文节选
第十五条（节选）　客运船舶不能按时运输旅客的，港口经营人应当及时发布公告，
及时办理
-/
def check_073d63c669fb_15 : Rule := ⟨.time, "客运船舶不能按时运输旅客的，港口经营人", "及时", "发布公告"⟩
theorem rule_073d63c669fb_15 (e : Evidence) :
    review check_073d63c669fb_15 e = .complete ↔ fulfilled check_073d63c669fb_15 e :=
  complete_iff check_073d63c669fb_15 e
example : tests check_073d63c669fb_15 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《大连港口条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f8a2483942
原文节选
第二十五条（节选）　遇有旅客滞留、货物积压阻塞港口的情况，港口经营人应当立即向港口主管部门报告，
立即办理
-/
def check_073d63c669fb_25 : Rule := ⟨.time, "遇有旅客滞留、货物积压阻塞港口的情况，港口经营人", "立即", "向港口主管部门报告"⟩
theorem rule_073d63c669fb_25 (e : Evidence) :
    review check_073d63c669fb_25 e = .complete ↔ fulfilled check_073d63c669fb_25 e :=
  complete_iff check_073d63c669fb_25 e
example : tests check_073d63c669fb_25 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《大连港口条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f8a2483942
原文节选
第二十六条（节选）　货物或者其他物体落入港口水域可能影响港口安全、航行的，相关责任人应当立即向港口主管部门报告，
立即办理
-/
def check_073d63c669fb_26 : Rule := ⟨.time, "货物或者其他物体落入港口水域可能影响港口安全、航行的，相关责任人", "立即", "向港口主管部门报告"⟩
theorem rule_073d63c669fb_26 (e : Evidence) :
    review check_073d63c669fb_26 e = .complete ↔ fulfilled check_073d63c669fb_26 e :=
  complete_iff check_073d63c669fb_26 e
example : tests check_073d63c669fb_26 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement

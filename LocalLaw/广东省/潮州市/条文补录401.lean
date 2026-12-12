import LocalLaw.Conditional

/- 按一个条号中的一整句建模，省略其余句，规范空格及换行。版本与条号见每段原文。
duty 和 ban 三项依次为条件、句内另列的主体、行为。主体为空时须根据语境确定。
both 三项依次为主体、首项义务、并列义务。两项都履行才记为符合。
输入须针对同一事件，先核对主体、语境、时间、例外和其他适用前提。标签内部的事实由外部核实。
probes 的六组输入（适用前提、行为一、行为二）依次是
（是，是，是）（是，否，待核）（是，是，否）（是，待核，是）（否，否，否）（待核，是，是）。
结果只反映与所选规范的关系，尚未逐条人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Conditional

/- 《潮州市凤凰山区域生态环境保护条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d430176930eae9f22eb
原文节选
第七条（节选）　市、县（区）人民政府应当将凤凰山区域生态环境保护工作纳入本级有关行政主管部门及其负责人和下级人民政府及其负责人的生态环境保护责任考核内容，并保障凤凰山区域生态环境保护工作所需经费。
并列义务
-/
def check_fcdadaa00a97_7 : Clause := .both "市、县（区）人民政府" "将凤凰山区域生态环境保护工作纳入本级有关行政主管部门及其负责人和下级人民政府及其负责人的生态环境保护责任考核内容" "保障凤凰山区域生态环境保护工作所需经费"
theorem rule_fcdadaa00a97_7 (f : Key → Fact) :
    evaluate check_fcdadaa00a97_7 f = .opposed ↔ Opposed check_fcdadaa00a97_7 f :=
  opposed_iff _ _
example : probes check_fcdadaa00a97_7 =
    (.aligned, .opposed, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《潮州市凤凰山区域生态环境保护条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d430176930eae9f22eb
原文节选
第二十三条（节选）　因项目开发建设造成生态和人文资源破坏的，建设施工单位及其他单位应当依法承担治理和相关法律责任。
条件义务
-/
def check_fcdadaa00a97_23 : Clause := .duty "因项目开发建设造成生态和人文资源破坏的" "建设施工单位及其他单位" "依法承担治理和相关法律责任"
theorem rule_fcdadaa00a97_23 (f : Key → Fact) :
    evaluate check_fcdadaa00a97_23 f = .opposed ↔ Opposed check_fcdadaa00a97_23 f :=
  opposed_iff _ _
example : probes check_fcdadaa00a97_23 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《潮州市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff80818191d6169401921cebf6d33aee
原文节选
第四十一条（节选）　不列入常务委员会会议议程的，应当向常务委员会会议报告或者向提案人说明。
条件义务
-/
def check_03071e0ac407_41 : Clause := .duty "不列入常务委员会会议议程的" "" "向常务委员会会议报告或者向提案人说明"
theorem rule_03071e0ac407_41 (f : Key → Fact) :
    evaluate check_03071e0ac407_41 f = .opposed ↔ Opposed check_03071e0ac407_41 f :=
  opposed_iff _ _
example : probes check_03071e0ac407_41 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《潮州市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff80818191d6169401921cebf6d33aee
原文节选
第五十条（节选）　对有关的专门委员会或常务委员会有关工作机构的重要意见没有采纳的，应当向有关的专门委员会或工作机构反馈。
条件义务
-/
def check_03071e0ac407_50 : Clause := .duty "对有关的专门委员会或常务委员会有关工作机构的重要意见没有采纳的" "" "向有关的专门委员会或工作机构反馈"
theorem rule_03071e0ac407_50 (f : Key → Fact) :
    evaluate check_03071e0ac407_50 f = .opposed ↔ Opposed check_03071e0ac407_50 f :=
  opposed_iff _ _
example : probes check_03071e0ac407_50 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《潮州市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff80818191d6169401921cebf6d33aee
原文节选
第七十六条（节选）　法规条文被修改的，应当公布新的法规文本。
条件义务
-/
def check_03071e0ac407_76 : Clause := .duty "法规条文被修改的" "" "公布新的法规文本"
theorem rule_03071e0ac407_76 (f : Key → Fact) :
    evaluate check_03071e0ac407_76 f = .opposed ↔ Opposed check_03071e0ac407_76 f :=
  opposed_iff _ _
example : probes check_03071e0ac407_76 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《潮州市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff80818191d6169401921cebf6d33aee
原文节选
第七十八条（节选）　有关单位未能在期限内作出配套的具体规定的，应当向市人民代表大会常务委员会说明情况。
条件义务
-/
def check_03071e0ac407_78 : Clause := .duty "有关单位未能在期限内作出配套的具体规定的" "" "向市人民代表大会常务委员会说明情况"
theorem rule_03071e0ac407_78 (f : Key → Fact) :
    evaluate check_03071e0ac407_78 f = .opposed ↔ Opposed check_03071e0ac407_78 f :=
  opposed_iff _ _
example : probes check_03071e0ac407_78 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《潮州市历史文化名城保护条例》
https://flk.npc.gov.cn/detail?id=ff808181a1cf065401a21039c7b17ebb
原文节选
第十六条（节选）　市、县（区）人民政府应当加强对各类保护规划实施情况的监督检查，并对各类保护对象的保护状况进行评估。
并列义务
-/
def check_c36883064121_16 : Clause := .both "市、县（区）人民政府" "加强对各类保护规划实施情况的监督检查" "对各类保护对象的保护状况进行评估"
theorem rule_c36883064121_16 (f : Key → Fact) :
    evaluate check_c36883064121_16 f = .opposed ↔ Opposed check_c36883064121_16 f :=
  opposed_iff _ _
example : probes check_c36883064121_16 =
    (.aligned, .opposed, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《潮州市历史文化名城保护条例》
https://flk.npc.gov.cn/detail?id=ff808181a1cf065401a21039c7b17ebb
原文节选
第二十九条（节选）　单位和个人对保护责任人提出异议的，县（区）人民政府应当根据实际情况决定是否予以调整。
条件义务
-/
def check_c36883064121_29 : Clause := .duty "单位和个人对保护责任人提出异议的" "县（区）人民政府" "根据实际情况决定是否予以调整"
theorem rule_c36883064121_29 (f : Key → Fact) :
    evaluate check_c36883064121_29 f = .opposed ↔ Opposed check_c36883064121_29 f :=
  opposed_iff _ _
example : probes check_c36883064121_29 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《潮州市历史文化名城保护条例》
https://flk.npc.gov.cn/detail?id=ff808181a1cf065401a21039c7b17ebb
原文节选
第三十三条（节选）　转让、出租历史建筑的，转让人、出租人应当将保护修缮要求告知受让人、承租人。
条件义务
-/
def check_c36883064121_33 : Clause := .duty "转让、出租历史建筑的" "转让人、出租人" "将保护修缮要求告知受让人、承租人"
theorem rule_c36883064121_33 (f : Key → Fact) :
    evaluate check_c36883064121_33 f = .opposed ↔ Opposed check_c36883064121_33 f :=
  opposed_iff _ _
example : probes check_c36883064121_33 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《潮州市历史文化名城保护条例》
https://flk.npc.gov.cn/detail?id=ff808181a1cf065401a21039c7b17ebb
原文节选
第三十八条（节选）　在历史文化名镇、历史文化名村、历史文化街区核心保护范围和建设控制地带内进行新建、扩建、改建活动的，建设单位或者个人应当依法向市自然资源主管部门提出申请并提交历史文化保护的具体方案。
条件义务
-/
def check_c36883064121_38 : Clause := .duty "在历史文化名镇、历史文化名村、历史文化街区核心保护范围和建设控制地带内进行新建、扩建、改建活动的" "建设单位或者个人" "依法向市自然资源主管部门提出申请并提交历史文化保护的具体方案"
theorem rule_c36883064121_38 (f : Key → Fact) :
    evaluate check_c36883064121_38 f = .opposed ↔ Opposed check_c36883064121_38 f :=
  opposed_iff _ _
example : probes check_c36883064121_38 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《潮州市古茶树保护条例》
https://flk.npc.gov.cn/detail?id=ff8081818a1cb709018a6ec9bec538c8
原文节选
第十八条（节选）　因国家、省级重点建设项目无法避让需要迁移古茶树的，应当依法办理相关手续。
条件义务
-/
def check_c1244ccf90f3_18 : Clause := .duty "因国家、省级重点建设项目无法避让需要迁移古茶树的" "" "依法办理相关手续"
theorem rule_c1244ccf90f3_18 (f : Key → Fact) :
    evaluate check_c1244ccf90f3_18 f = .opposed ↔ Opposed check_c1244ccf90f3_18 f :=
  opposed_iff _ _
example : probes check_c1244ccf90f3_18 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《潮州市城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff808181a1cf000801a2068e9d027a74
原文节选
第九条（节选）　市、县（区）市容和环境卫生行政主管部门应当设立举报电话、举报网络平台，并向社会公布。
并列义务
-/
def check_33d3ab6c70fc_9 : Clause := .both "市、县（区）市容和环境卫生行政主管部门" "设立举报电话、举报网络平台" "向社会公布"
theorem rule_33d3ab6c70fc_9 (f : Key → Fact) :
    evaluate check_33d3ab6c70fc_9 f = .opposed ↔ Opposed check_33d3ab6c70fc_9 f :=
  opposed_iff _ _
example : probes check_33d3ab6c70fc_9 =
    (.aligned, .opposed, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《潮州市城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff808181a1cf000801a2068e9d027a74
原文节选
第十七条（节选）　现有临街建（构）筑物外立面的各类附属设施不符合城市容貌标准要求的，应当逐步改造。
条件义务
-/
def check_33d3ab6c70fc_17 : Clause := .duty "现有临街建（构）筑物外立面的各类附属设施不符合城市容貌标准要求的" "" "逐步改造"
theorem rule_33d3ab6c70fc_17 (f : Key → Fact) :
    evaluate check_33d3ab6c70fc_17 f = .opposed ↔ Opposed check_33d3ab6c70fc_17 f :=
  opposed_iff _ _
example : probes check_33d3ab6c70fc_17 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《潮州市城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff808181a1cf000801a2068e9d027a74
原文节选
第二十八条（节选）　出现污损、毁坏的，设置或者管理单位应当及时清洗、整修或者拆除。
条件义务
-/
def check_33d3ab6c70fc_28 : Clause := .duty "出现污损、毁坏的" "设置或者管理单位" "及时清洗、整修或者拆除"
theorem rule_33d3ab6c70fc_28 (f : Key → Fact) :
    evaluate check_33d3ab6c70fc_28 f = .opposed ↔ Opposed check_33d3ab6c70fc_28 f :=
  opposed_iff _ _
example : probes check_33d3ab6c70fc_28 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《潮州市城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff808181a1cf000801a2068e9d027a74
原文节选
第四十一条（节选）　市、县（区）人民政府应当统筹安排建筑垃圾转运设施、综合利用场所、消纳场的布局和用地，并将其纳入国土空间规划。
并列义务
-/
def check_33d3ab6c70fc_41 : Clause := .both "市、县（区）人民政府" "统筹安排建筑垃圾转运设施、综合利用场所、消纳场的布局和用地" "将其纳入国土空间规划"
theorem rule_33d3ab6c70fc_41 (f : Key → Fact) :
    evaluate check_33d3ab6c70fc_41 f = .opposed ↔ Opposed check_33d3ab6c70fc_41 f :=
  opposed_iff _ _
example : probes check_33d3ab6c70fc_41 =
    (.aligned, .opposed, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《潮州市志愿服务促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697220019bde4a8dbb6618
原文节选
第十四条（节选）　市、县（区）人民政府及其有关主管部门应当支持志愿服务组织参加社会组织等级评估，并将评估结果作为购买服务、评比表彰的参考依据。
并列义务
-/
def check_5a4520f509c9_14 : Clause := .both "市、县（区）人民政府及其有关主管部门" "支持志愿服务组织参加社会组织等级评估" "将评估结果作为购买服务、评比表彰的参考依据"
theorem rule_5a4520f509c9_14 (f : Key → Fact) :
    evaluate check_5a4520f509c9_14 f = .opposed ↔ Opposed check_5a4520f509c9_14 f :=
  opposed_iff _ _
example : probes check_5a4520f509c9_14 =
    (.aligned, .opposed, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《潮州市文化旅游促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d3bc018f4d0de1a674ed
原文节选
第十三条（节选）　市、县（区）人民政府应当依法科学组织编制旅游发展规划、旅游专项规划、跨区域规划以及与旅游业发展有关的规划，并做好旅游发展规划的实施性评估工作。
并列义务
-/
def check_2b4f352f131a_13 : Clause := .both "市、县（区）人民政府" "依法科学组织编制旅游发展规划、旅游专项规划、跨区域规划以及与旅游业发展有关的规划" "做好旅游发展规划的实施性评估工作"
theorem rule_2b4f352f131a_13 (f : Key → Fact) :
    evaluate check_2b4f352f131a_13 f = .opposed ↔ Opposed check_2b4f352f131a_13 f :=
  opposed_iff _ _
example : probes check_2b4f352f131a_13 =
    (.aligned, .opposed, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《潮州市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff808181844232f7018556536beb2d7b
原文节选
第三十七条（节选）　见义勇为人员及其亲属因其见义勇为行为产生民事权利纠纷请求法律援助的，法律援助机构应当及时提供援助。
条件义务
-/
def check_16a035487d98_37 : Clause := .duty "见义勇为人员及其亲属因其见义勇为行为产生民事权利纠纷请求法律援助的" "法律援助机构" "及时提供援助"
theorem rule_16a035487d98_37 (f : Key → Fact) :
    evaluate check_16a035487d98_37 f = .opposed ↔ Opposed check_16a035487d98_37 f :=
  opposed_iff _ _
example : probes check_16a035487d98_37 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《潮州市生物多样性保护条例》
https://flk.npc.gov.cn/detail?id=ff80818191d6169401921cf511473b45
原文节选
第十九条（节选）　任何单位和个人发现疑似外来物种的，应当及时向生态环境、林业、农业农村、卫生健康等主管部门或者相关自然保护地管理机构报告。
条件义务
-/
def check_6de722df97af_19 : Clause := .duty "任何单位和个人发现疑似外来物种的" "" "及时向生态环境、林业、农业农村、卫生健康等主管部门或者相关自然保护地管理机构报告"
theorem rule_6de722df97af_19 (f : Key → Fact) :
    evaluate check_6de722df97af_19 f = .opposed ↔ Opposed check_6de722df97af_19 f :=
  opposed_iff _ _
example : probes check_6de722df97af_19 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《潮州市生物多样性保护条例》
https://flk.npc.gov.cn/detail?id=ff80818191d6169401921cf511473b45
原文节选
第二十条（节选）　技术发展不成熟、应用后果不明确的，应当通过建立评估体系和预警机制进行风险管控。
条件义务
-/
def check_6de722df97af_20 : Clause := .duty "技术发展不成熟、应用后果不明确的" "" "通过建立评估体系和预警机制进行风险管控"
theorem rule_6de722df97af_20 (f : Key → Fact) :
    evaluate check_6de722df97af_20 f = .opposed ↔ Opposed check_6de722df97af_20 f :=
  opposed_iff _ _
example : probes check_6de722df97af_20 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《潮州市电力设施建设与保护条例》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d0173effc20673ddc
原文节选
第十八条（节选）　因施工、线路运行导致房屋损坏的，电力企业应当依法承担修复、赔偿等责任。
条件义务
-/
def check_741c424fed92_18 : Clause := .duty "因施工、线路运行导致房屋损坏的" "电力企业" "依法承担修复、赔偿等责任"
theorem rule_741c424fed92_18 (f : Key → Fact) :
    evaluate check_741c424fed92_18 f = .opposed ↔ Opposed check_741c424fed92_18 f :=
  opposed_iff _ _
example : probes check_741c424fed92_18 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《潮州市电力设施建设与保护条例》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d0173effc20673ddc
原文节选
第十九条（节选）　新建住宅项目的，房地产开发企业应当在销售现场公示住宅小区建设范围内的供电设施、受电设施建设规划。
条件义务
-/
def check_741c424fed92_19 : Clause := .duty "新建住宅项目的" "房地产开发企业" "在销售现场公示住宅小区建设范围内的供电设施、受电设施建设规划"
theorem rule_741c424fed92_19 (f : Key → Fact) :
    evaluate check_741c424fed92_19 f = .opposed ↔ Opposed check_741c424fed92_19 f :=
  opposed_iff _ _
example : probes check_741c424fed92_19 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《潮州市电力设施建设与保护条例》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d0173effc20673ddc
原文节选
第二十三条（节选）　受电设施产权人与供电企业协商一致将其设施移交供电企业的，供电企业应当对移交的受电设施统一维护管理。
条件义务
-/
def check_741c424fed92_23 : Clause := .duty "受电设施产权人与供电企业协商一致将其设施移交供电企业的" "供电企业" "对移交的受电设施统一维护管理"
theorem rule_741c424fed92_23 (f : Key → Fact) :
    evaluate check_741c424fed92_23 f = .opposed ↔ Opposed check_741c424fed92_23 f :=
  opposed_iff _ _
example : probes check_741c424fed92_23 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《潮州市电力设施建设与保护条例》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d0173effc20673ddc
原文节选
第二十八条（节选）　供电企业维护或者抢修电力设施需要临时使用相邻不动产的，不动产权利人应当提供必要的便利。
条件义务
-/
def check_741c424fed92_28 : Clause := .duty "供电企业维护或者抢修电力设施需要临时使用相邻不动产的" "不动产权利人" "提供必要的便利"
theorem rule_741c424fed92_28 (f : Key → Fact) :
    evaluate check_741c424fed92_28 f = .opposed ↔ Opposed check_741c424fed92_28 f :=
  opposed_iff _ _
example : probes check_741c424fed92_28 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《潮州市红色文化资源保护利用条例》
https://flk.npc.gov.cn/detail?id=ff8081817e8f9b80017e958986fe36b8
原文节选
第二十八条（节选）　列入保护名录的红色文化资源存在坍塌、损毁、灭失等重大安全隐患的，市、县（区）人民政府应当在征得保护责任人同意的情况下及时开展抢救性保护和修缮、修复。
条件义务
-/
def check_c27a8ab3f674_28 : Clause := .duty "列入保护名录的红色文化资源存在坍塌、损毁、灭失等重大安全隐患的" "市、县（区）人民政府" "在征得保护责任人同意的情况下及时开展抢救性保护和修缮、修复"
theorem rule_c27a8ab3f674_28 (f : Key → Fact) :
    evaluate check_c27a8ab3f674_28 f = .opposed ↔ Opposed check_c27a8ab3f674_28 f :=
  opposed_iff _ _
example : probes check_c27a8ab3f674_28 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《潮州市韩江流域水环境保护条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016be029219731f7
原文节选
第十七条（节选）　改建建设项目的，不得增加排污量。
条件禁止
-/
def check_2c098f55f5e7_17 : Clause := .ban "改建建设项目的" "" "增加排污量"
theorem rule_2c098f55f5e7_17 (f : Key → Fact) :
    evaluate check_2c098f55f5e7_17 f = .opposed ↔ Opposed check_2c098f55f5e7_17 f :=
  opposed_iff _ _
example : probes check_2c098f55f5e7_17 =
    (.opposed, .aligned, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《潮州市韩江流域水环境保护条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016be029219731f7
原文节选
第二十条（节选）　市、县（区）生态环境主管部门应当将重点水污染物排放总量控制指标和减排计划分解落实到排污单位，并向社会公布。
并列义务
-/
def check_2c098f55f5e7_20 : Clause := .both "市、县（区）生态环境主管部门" "将重点水污染物排放总量控制指标和减排计划分解落实到排污单位" "向社会公布"
theorem rule_2c098f55f5e7_20 (f : Key → Fact) :
    evaluate check_2c098f55f5e7_20 f = .opposed ↔ Opposed check_2c098f55f5e7_20 f :=
  opposed_iff _ _
example : probes check_2c098f55f5e7_20 =
    (.aligned, .opposed, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《潮州市韩江流域水环境保护条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016be029219731f7
原文节选
第二十五条（节选）　市、县（区）人民政府应当划定畜禽养殖禁养区、限养区，并向社会公布。
并列义务
-/
def check_2c098f55f5e7_25 : Clause := .both "市、县（区）人民政府" "划定畜禽养殖禁养区、限养区" "向社会公布"
theorem rule_2c098f55f5e7_25 (f : Key → Fact) :
    evaluate check_2c098f55f5e7_25 f = .opposed ↔ Opposed check_2c098f55f5e7_25 f :=
  opposed_iff _ _
example : probes check_2c098f55f5e7_25 =
    (.aligned, .opposed, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《潮州市黄冈河流域水环境保护条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb6a291f86016be02e630a3242
原文节选
第二十一条（节选）　改建建设项目的，不得增加排污量。
条件禁止
-/
def check_e2c06bf84c40_21 : Clause := .ban "改建建设项目的" "" "增加排污量"
theorem rule_e2c06bf84c40_21 (f : Key → Fact) :
    evaluate check_e2c06bf84c40_21 f = .opposed ↔ Opposed check_e2c06bf84c40_21 f :=
  opposed_iff _ _
example : probes check_e2c06bf84c40_21 =
    (.opposed, .aligned, .opposed, .actionPending, .outside, .scopePending) := by decide

end LocalLaw.Supplement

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

/- 《《湖南省水上交通安全条例（通过稿）》》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612828b67c6b83
原文节选
第十五条（节选）　渡口经营人应当编制渡口安全应急预案，并按照国家有关规定定期开展应急演习。
并列义务
-/
def check_2916068213cd_15 : Clause := .both "渡口经营人" "编制渡口安全应急预案" "按照国家有关规定定期开展应急演习"
theorem rule_2916068213cd_15 (f : Key → Fact) :
    evaluate check_2916068213cd_15 f = .opposed ↔ Opposed check_2916068213cd_15 f :=
  opposed_iff _ _
example : probes check_2916068213cd_15 =
    (.aligned, .opposed, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《《湖南省水上交通安全条例（通过稿）》》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612828b67c6b83
原文节选
第二十一条（节选）　水电站等水工程建设单位或者运营单位大幅度减流、大流量泄水可能影响通航安全的，应当在作出决定后及时通过航道管理机构、海事管理机构发布水情信息。
条件义务
-/
def check_2916068213cd_21 : Clause := .duty "水电站等水工程建设单位或者运营单位大幅度减流、大流量泄水可能影响通航安全的" "" "在作出决定后及时通过航道管理机构、海事管理机构发布水情信息"
theorem rule_2916068213cd_21 (f : Key → Fact) :
    evaluate check_2916068213cd_21 f = .opposed ↔ Opposed check_2916068213cd_21 f :=
  opposed_iff _ _
example : probes check_2916068213cd_21 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《《湖南省水上交通安全条例（通过稿）》》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612828b67c6b83
原文节选
第二十九条（节选）　海事管理机构应当立即组织力量救助遇险人员，并按照规定向遇险地县级以上人民政府和上级海事管理机构报告。
并列义务
-/
def check_2916068213cd_29 : Clause := .both "海事管理机构" "立即组织力量救助遇险人员" "按照规定向遇险地县级以上人民政府和上级海事管理机构报告"
theorem rule_2916068213cd_29 (f : Key → Fact) :
    evaluate check_2916068213cd_29 f = .opposed ↔ Opposed check_2916068213cd_29 f :=
  opposed_iff _ _
example : probes check_2916068213cd_29 =
    (.aligned, .opposed, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《湖南省乡镇财政管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612817d2f5586e
原文节选
第三十二条（节选）　审计部门应当将审计结果向社会公开，并抄送乡镇人民代表大会。
并列义务
-/
def check_a3165bd450e6_32 : Clause := .both "审计部门" "将审计结果向社会公开" "抄送乡镇人民代表大会"
theorem rule_a3165bd450e6_32 (f : Key → Fact) :
    evaluate check_a3165bd450e6_32 f = .opposed ↔ Opposed check_a3165bd450e6_32 f :=
  opposed_iff _ _
example : probes check_a3165bd450e6_32 =
    (.aligned, .opposed, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《湖南省交通建设工程质量与安全生产条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd40176b19500293062
原文节选
第十七条（节选）　未经检测或者检测不合格的，建设单位不得组织交工验收。
条件禁止
-/
def check_402b560b7c07_17 : Clause := .ban "未经检测或者检测不合格的" "建设单位" "组织交工验收"
theorem rule_402b560b7c07_17 (f : Key → Fact) :
    evaluate check_402b560b7c07_17 f = .opposed ↔ Opposed check_402b560b7c07_17 f :=
  opposed_iff _ _
example : probes check_402b560b7c07_17 =
    (.opposed, .aligned, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《湖南省人力资源市场条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760196a4bfed8a17f1
原文节选
第二十条（节选）　交流会举办单位应当编制组织方案、安全工作方案和突发事件应急预案，并于交流会举办七日前将交流会信息向社会公布。
并列义务
-/
def check_06004adb6b71_20 : Clause := .both "交流会举办单位" "编制组织方案、安全工作方案和突发事件应急预案" "于交流会举办七日前将交流会信息向社会公布"
theorem rule_06004adb6b71_20 (f : Key → Fact) :
    evaluate check_06004adb6b71_20 f = .opposed ↔ Opposed check_06004adb6b71_20 f :=
  opposed_iff _ _
example : probes check_06004adb6b71_20 =
    (.aligned, .opposed, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《湖南省人民代表大会代表建议、批评和意见工作条例》
https://flk.npc.gov.cn/detail?id=ff80818188d322d50189068fe8a7447b
原文节选
第六条（节选）　有关机关和组织应当认真研究办理代表提出的建议、批评和意见，并答复代表。
并列义务
-/
def check_78973d791531_6 : Clause := .both "有关机关和组织" "认真研究办理代表提出的建议、批评和意见" "答复代表"
theorem rule_78973d791531_6 (f : Key → Fact) :
    evaluate check_78973d791531_6 f = .opposed ↔ Opposed check_78973d791531_6 f :=
  opposed_iff _ _
example : probes check_78973d791531_6 =
    (.aligned, .opposed, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《湖南省人民代表大会常务委员会人事任免办法》
https://flk.npc.gov.cn/detail?id=ff808181842c261c01851a4ff0fa165c
原文节选
第十六条（节选）　担任国家行政机关、监察机关、审判机关和检察机关职务的，不得担任省人民代表大会常务委员会的职务。
条件禁止
-/
def check_6b30b4b9e108_16 : Clause := .ban "担任国家行政机关、监察机关、审判机关和检察机关职务的" "" "担任省人民代表大会常务委员会的职务"
theorem rule_6b30b4b9e108_16 (f : Key → Fact) :
    evaluate check_6b30b4b9e108_16 f = .opposed ↔ Opposed check_6b30b4b9e108_16 f :=
  opposed_iff _ _
example : probes check_6b30b4b9e108_16 =
    (.opposed, .aligned, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《湖南省人民代表大会常务委员会议事规则》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0193f26410ef4a97
原文节选
第十二条（节选）　因特殊原因不能出席、列席会议的，应当通过常务委员会办事机构向常委会主持日常工作的副主任书面请假。
条件义务
-/
def check_6c4c3da238b9_12 : Clause := .duty "因特殊原因不能出席、列席会议的" "" "通过常务委员会办事机构向常委会主持日常工作的副主任书面请假"
theorem rule_6c4c3da238b9_12 (f : Key → Fact) :
    evaluate check_6c4c3da238b9_12 f = .opposed ↔ Opposed check_6c4c3da238b9_12 f :=
  opposed_iff _ _
example : probes check_6c4c3da238b9_12 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《湖南省人民代表大会常务委员会议事规则》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0193f26410ef4a97
原文节选
第十五条（节选）　不提请常务委员会会议审议的，应当向提案人说明。
条件义务
-/
def check_6c4c3da238b9_15 : Clause := .duty "不提请常务委员会会议审议的" "" "向提案人说明"
theorem rule_6c4c3da238b9_15 (f : Key → Fact) :
    evaluate check_6c4c3da238b9_15 f = .opposed ↔ Opposed check_6c4c3da238b9_15 f :=
  opposed_iff _ _
example : probes check_6c4c3da238b9_15 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《湖南省人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=ff808181927f12760193f26411414c8a
原文节选
第四十四条（节选）　常务委员会决定接受辞职的，应当报请省人民代表大会下次会议备案。
条件义务
-/
def check_af71b7de1f3a_44 : Clause := .duty "常务委员会决定接受辞职的" "" "报请省人民代表大会下次会议备案"
theorem rule_af71b7de1f3a_44 (f : Key → Fact) :
    evaluate check_af71b7de1f3a_44 f = .opposed ↔ Opposed check_af71b7de1f3a_44 f :=
  opposed_iff _ _
example : probes check_af71b7de1f3a_44 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《湖南省人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=ff808181927f12760193f26411414c8a
原文节选
第五十一条（节选）　提供情况和材料的单位、个人要求保密的，调查委员会应当保密。
条件义务
-/
def check_af71b7de1f3a_51 : Clause := .duty "提供情况和材料的单位、个人要求保密的" "调查委员会" "保密"
theorem rule_af71b7de1f3a_51 (f : Key → Fact) :
    evaluate check_af71b7de1f3a_51 f = .opposed ↔ Opposed check_af71b7de1f3a_51 f :=
  opposed_iff _ _
example : probes check_af71b7de1f3a_51 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《湖南省价格监督管理条例》
https://flk.npc.gov.cn/detail?id=ff80818198a7eafa0198cbe3797c45c8
原文节选
第九条（节选）　定价机关应当实行集体审议后作出价格决定，并将决定和有关情况向社会公布。
并列义务
-/
def check_44b241a4025d_9 : Clause := .both "定价机关" "实行集体审议后作出价格决定" "将决定和有关情况向社会公布"
theorem rule_44b241a4025d_9 (f : Key → Fact) :
    evaluate check_44b241a4025d_9 f = .opposed ↔ Opposed check_44b241a4025d_9 f :=
  opposed_iff _ _
example : probes check_44b241a4025d_9 =
    (.aligned, .opposed, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《湖南省优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0931019401d102b70af3
原文节选
第十三条（节选）　对因自然灾害、公共卫生事件等突发事件造成市场主体普遍性生产经营困难的，县级以上人民政府及其有关部门应当依法及时采取补助、减免等纾困救助措施。
条件义务
-/
def check_383ee5cc2574_13 : Clause := .duty "对因自然灾害、公共卫生事件等突发事件造成市场主体普遍性生产经营困难的" "县级以上人民政府及其有关部门" "依法及时采取补助、减免等纾困救助措施"
theorem rule_383ee5cc2574_13 (f : Key → Fact) :
    evaluate check_383ee5cc2574_13 f = .opposed ↔ Opposed check_383ee5cc2574_13 f :=
  opposed_iff _ _
example : probes check_383ee5cc2574_13 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《湖南省优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0931019401d102b70af3
原文节选
第五十三条（节选）　新闻媒体报道失实的，应当依法承担消除影响、恢复名誉、赔礼道歉以及赔偿损失等责任。
条件义务
-/
def check_383ee5cc2574_53 : Clause := .duty "新闻媒体报道失实的" "" "依法承担消除影响、恢复名誉、赔礼道歉以及赔偿损失等责任"
theorem rule_383ee5cc2574_53 (f : Key → Fact) :
    evaluate check_383ee5cc2574_53 f = .opposed ↔ Opposed check_383ee5cc2574_53 f :=
  opposed_iff _ _
example : probes check_383ee5cc2574_53 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《湖南省体育后备人才培养条例》
https://flk.npc.gov.cn/detail?id=ff8081818d1708e0018d1fc9edc42607
原文节选
第十九条（节选）　省体育专业运动队从体育后备人才培养机构中选调体育后备人才进行集训或者试训的，应当与体育后备人才培养机构以及被选调的体育后备人才或者其监护人签订协议。
条件义务
-/
def check_0014102361e9_19 : Clause := .duty "省体育专业运动队从体育后备人才培养机构中选调体育后备人才进行集训或者试训的" "" "与体育后备人才培养机构以及被选调的体育后备人才或者其监护人签订协议"
theorem rule_0014102361e9_19 (f : Key → Fact) :
    evaluate check_0014102361e9_19 f = .opposed ↔ Opposed check_0014102361e9_19 f :=
  opposed_iff _ _
example : probes check_0014102361e9_19 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《湖南省先进制造业促进条例》
https://flk.npc.gov.cn/detail?id=ff808181862ee02d018638d213442f2b
原文节选
第八条（节选）　省人民政府应当对设区的市、自治州人民政府和省级以上园区先进制造业发展工作进行专项考核，并建立考核结果与省级专项支持挂钩机制。
并列义务
-/
def check_c4e9f33397ec_8 : Clause := .both "省人民政府" "对设区的市、自治州人民政府和省级以上园区先进制造业发展工作进行专项考核" "建立考核结果与省级专项支持挂钩机制"
theorem rule_c4e9f33397ec_8 (f : Key → Fact) :
    evaluate check_c4e9f33397ec_8 f = .opposed ↔ Opposed check_c4e9f33397ec_8 f :=
  opposed_iff _ _
example : probes check_c4e9f33397ec_8 =
    (.aligned, .opposed, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《湖南省农业机械管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f09310193f26411343ad9
原文节选
第二十六条（节选）　经检验不合格的，应当限期修复。
条件义务
-/
def check_45a90e957fdf_26 : Clause := .duty "经检验不合格的" "" "限期修复"
theorem rule_45a90e957fdf_26 (f : Key → Fact) :
    evaluate check_45a90e957fdf_26 f = .opposed ↔ Opposed check_45a90e957fdf_26 f :=
  opposed_iff _ _
example : probes check_45a90e957fdf_26 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《湖南省农村可再生能源条例》
https://flk.npc.gov.cn/detail?id=ff8081817bbfc9f2017bc00f75b40088
原文节选
第二十七条（节选）　未经认证的，不得在其产品和产品包装上使用节能质量认证标志。
条件禁止
-/
def check_3c4cde2b26c8_27 : Clause := .ban "未经认证的" "" "在其产品和产品包装上使用节能质量认证标志"
theorem rule_3c4cde2b26c8_27 (f : Key → Fact) :
    evaluate check_3c4cde2b26c8_27 f = .opposed ↔ Opposed check_3c4cde2b26c8_27 f :=
  opposed_iff _ _
example : probes check_3c4cde2b26c8_27 =
    (.opposed, .aligned, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《湖南省县级以上人民代表大会常务委员会监督条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd63e019b0c5813d95798
原文节选
第二十三条（节选）　规划纲要经中期评估需要调整的，人民政府应当将调整方案提请本级人民代表大会常务委员会审查和批准。
条件义务
-/
def check_937e2cef25da_23 : Clause := .duty "规划纲要经中期评估需要调整的" "人民政府" "将调整方案提请本级人民代表大会常务委员会审查和批准"
theorem rule_937e2cef25da_23 (f : Key → Fact) :
    evaluate check_937e2cef25da_23 f = .opposed ↔ Opposed check_937e2cef25da_23 f :=
  opposed_iff _ _
example : probes check_937e2cef25da_23 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《湖南省县级以下人民代表大会代表直接选举细则》
https://flk.npc.gov.cn/detail?id=ff8081817bc2fb63017bc30fc8fa00a2
原文节选
第六条（节选）　选举委员会的组成人员为代表候选人的，应当辞去选举委员会的职务。
条件义务
-/
def check_27397d0c188a_6 : Clause := .duty "选举委员会的组成人员为代表候选人的" "" "辞去选举委员会的职务"
theorem rule_27397d0c188a_6 (f : Key → Fact) :
    evaluate check_27397d0c188a_6 f = .opposed ↔ Opposed check_27397d0c188a_6 f :=
  opposed_iff _ _
example : probes check_27397d0c188a_6 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《湖南省县级以下人民代表大会代表直接选举细则》
https://flk.npc.gov.cn/detail?id=ff8081817bc2fb63017bc30fc8fa00a2
原文节选
第二十七条（节选）　提供的基本情况不实的，选举委员会应当向选民通报。
条件义务
-/
def check_27397d0c188a_27 : Clause := .duty "提供的基本情况不实的" "选举委员会" "向选民通报"
theorem rule_27397d0c188a_27 (f : Key → Fact) :
    evaluate check_27397d0c188a_27 f = .opposed ↔ Opposed check_27397d0c188a_27 f :=
  opposed_iff _ _
example : probes check_27397d0c188a_27 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《湖南省噪声污染防治若干规定》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a05bef426d67c3
原文节选
第三条（节选）　环境监测机构应当按照相关规范开展噪声监测，并对出具的数据、报告等的真实性和准确性负责。
并列义务
-/
def check_6363cb16537e_3 : Clause := .both "环境监测机构" "按照相关规范开展噪声监测" "对出具的数据、报告等的真实性和准确性负责"
theorem rule_6363cb16537e_3 (f : Key → Fact) :
    evaluate check_6363cb16537e_3 f = .opposed ↔ Opposed check_6363cb16537e_3 f :=
  opposed_iff _ _
example : probes check_6363cb16537e_3 =
    (.aligned, .opposed, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《湖南省噪声污染防治若干规定》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a05bef426d67c3
原文节选
第十九条（节选）　在噪声敏感建筑物集中区域建设充换电基础设施的，应当选用低噪声设备。
条件义务
-/
def check_6363cb16537e_19 : Clause := .duty "在噪声敏感建筑物集中区域建设充换电基础设施的" "" "选用低噪声设备"
theorem rule_6363cb16537e_19 (f : Key → Fact) :
    evaluate check_6363cb16537e_19 f = .opposed ↔ Opposed check_6363cb16537e_19 f :=
  opposed_iff _ _
example : probes check_6363cb16537e_19 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《湖南省土地开发整理条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d4301769363e08a234f
原文节选
第十八条（节选）　验收不合格的，工程施工单位应当返工或者返修。
条件义务
-/
def check_1cfac0445d67_18 : Clause := .duty "验收不合格的" "工程施工单位" "返工或者返修"
theorem rule_1cfac0445d67_18 (f : Key → Fact) :
    evaluate check_1cfac0445d67_18 f = .opposed ↔ Opposed check_1cfac0445d67_18 f :=
  opposed_iff _ _
example : probes check_1cfac0445d67_18 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《湖南省土地开发整理条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d4301769363e08a234f
原文节选
第二十二条（节选）　土地开发整理项目涉及土地承包经营权权属调整的，应当按照《中华人民共和国农村土地承包法》和《湖南省实施〈中华人民共和国农村土地承包法〉办法》的规定执行。
条件义务
-/
def check_1cfac0445d67_22 : Clause := .duty "土地开发整理项目涉及土地承包经营权权属调整的" "" "按照《中华人民共和国农村土地承包法》和《湖南省实施〈中华人民共和国农村土地承包法〉办法》的规定执行"
theorem rule_1cfac0445d67_22 (f : Key → Fact) :
    evaluate check_1cfac0445d67_22 f = .opposed ↔ Opposed check_1cfac0445d67_22 f :=
  opposed_iff _ _
example : probes check_1cfac0445d67_22 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《湖南省土地监察条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612880f67a3a61
原文节选
第三十三条（节选）　在土地管理活动中因非法审批或者采取强制措施造成公民、法人或者其他组织的合法权益受到损害的，应当依法承担赔偿责任。
条件义务
-/
def check_5139f0d95453_33 : Clause := .duty "在土地管理活动中因非法审批或者采取强制措施造成公民、法人或者其他组织的合法权益受到损害的" "" "依法承担赔偿责任"
theorem rule_5139f0d95453_33 (f : Key → Fact) :
    evaluate check_5139f0d95453_33 f = .opposed ↔ Opposed check_5139f0d95453_33 f :=
  opposed_iff _ _
example : probes check_5139f0d95453_33 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《湖南省地方立法条例》
https://flk.npc.gov.cn/detail?id=ff8081818d1708e0018d68e7a80949f3
原文节选
第四十七条（节选）　规章实施满两年需要继续实施规章所规定的行政措施的，应当提请本级人民代表大会或者其常务委员会制定地方性法规。
条件义务
-/
def check_fc8a9b27dd84_47 : Clause := .duty "规章实施满两年需要继续实施规章所规定的行政措施的" "" "提请本级人民代表大会或者其常务委员会制定地方性法规"
theorem rule_fc8a9b27dd84_47 (f : Key → Fact) :
    evaluate check_fc8a9b27dd84_47 f = .opposed ↔ Opposed check_fc8a9b27dd84_47 f :=
  opposed_iff _ _
example : probes check_fc8a9b27dd84_47 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《湖南省地方立法条例》
https://flk.npc.gov.cn/detail?id=ff8081818d1708e0018d68e7a80949f3
原文节选
第五十七条（节选）　有关国家机关未能在期限内作出配套规定的，应当及时向省人民代表大会常务委员会说明情况。
条件义务
-/
def check_fc8a9b27dd84_57 : Clause := .duty "有关国家机关未能在期限内作出配套规定的" "" "及时向省人民代表大会常务委员会说明情况"
theorem rule_fc8a9b27dd84_57 (f : Key → Fact) :
    evaluate check_fc8a9b27dd84_57 f = .opposed ↔ Opposed check_fc8a9b27dd84_57 f :=
  opposed_iff _ _
example : probes check_fc8a9b27dd84_57 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《湖南省地方金融监督管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818225750b018280b114a41882
原文节选
第十七条（节选）　地方金融组织解散或者被依法宣告破产的，应当依法进行清算并对未到期债务及相关责任的承担作出安排。
条件义务
-/
def check_3267d4dc36fb_17 : Clause := .duty "地方金融组织解散或者被依法宣告破产的" "" "依法进行清算并对未到期债务及相关责任的承担作出安排"
theorem rule_3267d4dc36fb_17 (f : Key → Fact) :
    evaluate check_3267d4dc36fb_17 f = .opposed ↔ Opposed check_3267d4dc36fb_17 f :=
  opposed_iff _ _
example : probes check_3267d4dc36fb_17 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《湖南省地方金融监督管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818225750b018280b114a41882
原文节选
第二十一条（节选）　地方金融组织应当及时整改，并向地方金融监督管理部门报送整改结果。
并列义务
-/
def check_3267d4dc36fb_21 : Clause := .both "地方金融组织" "及时整改" "向地方金融监督管理部门报送整改结果"
theorem rule_3267d4dc36fb_21 (f : Key → Fact) :
    evaluate check_3267d4dc36fb_21 f = .opposed ↔ Opposed check_3267d4dc36fb_21 f :=
  opposed_iff _ _
example : probes check_3267d4dc36fb_21 =
    (.aligned, .opposed, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《湖南省地方金融监督管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818225750b018280b114a41882
原文节选
第二十五条（节选）　对实名举报并提供相关证据的，县级以上人民政府地方金融监督管理部门和其他有关部门应当将处理结果及时告知举报人。
条件义务
-/
def check_3267d4dc36fb_25 : Clause := .duty "对实名举报并提供相关证据的" "县级以上人民政府地方金融监督管理部门和其他有关部门" "将处理结果及时告知举报人"
theorem rule_3267d4dc36fb_25 (f : Key → Fact) :
    evaluate check_3267d4dc36fb_25 f = .opposed ↔ Opposed check_3267d4dc36fb_25 f :=
  opposed_iff _ _
example : probes check_3267d4dc36fb_25 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《湖南省地质环境保护条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb681ce128016836dcd7220982
原文节选
第十五条（节选）　县级人民政府组织恢复治理的，省、设区的市人民政府应当给予支持。
条件义务
-/
def check_d18d4c4b1a83_15 : Clause := .duty "县级人民政府组织恢复治理的" "省、设区的市人民政府" "给予支持"
theorem rule_d18d4c4b1a83_15 (f : Key → Fact) :
    evaluate check_d18d4c4b1a83_15 f = .opposed ↔ Opposed check_d18d4c4b1a83_15 f :=
  opposed_iff _ _
example : probes check_d18d4c4b1a83_15 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《湖南省城市综合管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24df58018c84eecb3930cd
原文节选
第二十八条（节选）　设区的市、县（市、区）人民政府应当综合设置城市交通、照明、通信、治安、广告等立杆设施，并进行规范管理。
并列义务
-/
def check_c80f74b9c063_28 : Clause := .both "设区的市、县（市、区）人民政府" "综合设置城市交通、照明、通信、治安、广告等立杆设施" "进行规范管理"
theorem rule_c80f74b9c063_28 (f : Key → Fact) :
    evaluate check_c80f74b9c063_28 f = .opposed ↔ Opposed check_c80f74b9c063_28 f :=
  opposed_iff _ _
example : probes check_c80f74b9c063_28 =
    (.aligned, .opposed, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《湖南省城市综合管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24df58018c84eecb3930cd
原文节选
第三十九条（节选）　设区的市、县（市、区）人民政府应当根据便民原则合理设置自由市场、服务网点等经营场所，并规定流动商贩经营区域和经营时段。
并列义务
-/
def check_c80f74b9c063_39 : Clause := .both "设区的市、县（市、区）人民政府" "根据便民原则合理设置自由市场、服务网点等经营场所" "规定流动商贩经营区域和经营时段"
theorem rule_c80f74b9c063_39 (f : Key → Fact) :
    evaluate check_c80f74b9c063_39 f = .opposed ↔ Opposed check_c80f74b9c063_39 f :=
  opposed_iff _ _
example : probes check_c80f74b9c063_39 =
    (.aligned, .opposed, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《湖南省城市综合管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24df58018c84eecb3930cd
原文节选
第四十三条（节选）　设区的市、自治州、县（市、区）人民政府应当建立城市管理部门权力和责任清单，并向社会公开其职责、执法依据、处罚标准、运行流程和监督途径。
并列义务
-/
def check_c80f74b9c063_43 : Clause := .both "设区的市、自治州、县（市、区）人民政府" "建立城市管理部门权力和责任清单" "向社会公开其职责、执法依据、处罚标准、运行流程和监督途径"
theorem rule_c80f74b9c063_43 (f : Key → Fact) :
    evaluate check_c80f74b9c063_43 f = .opposed ↔ Opposed check_c80f74b9c063_43 f :=
  opposed_iff _ _
example : probes check_c80f74b9c063_43 =
    (.aligned, .opposed, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《湖南省城镇划拨土地使用权管理条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd401768909ba9008b0
原文节选
第五条（节选）　划拨土地使用权或者连同地上建筑物和其他附着物依法需要转让的，应当报市、县人民政府批准。
条件义务
-/
def check_76d5e200440f_5 : Clause := .duty "划拨土地使用权或者连同地上建筑物和其他附着物依法需要转让的" "" "报市、县人民政府批准"
theorem rule_76d5e200440f_5 (f : Key → Fact) :
    evaluate check_76d5e200440f_5 f = .opposed ↔ Opposed check_76d5e200440f_5 f :=
  opposed_iff _ _
example : probes check_76d5e200440f_5 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《湖南省城镇居民住宅区消防安全管理若干规定》
https://flk.npc.gov.cn/detail?id=ff8081818e750883018ea2cb3c8a7a40
原文节选
第八条（节选）　既有城镇居民住宅区内消防车通道、消防车登高操作场地不能满足消防救援要求的，县（市、区）人民政府应当组织改造、调整。
条件义务
-/
def check_7d0b331d56b6_8 : Clause := .duty "既有城镇居民住宅区内消防车通道、消防车登高操作场地不能满足消防救援要求的" "县（市、区）人民政府" "组织改造、调整"
theorem rule_7d0b331d56b6_8 (f : Key → Fact) :
    evaluate check_7d0b331d56b6_8 f = .opposed ↔ Opposed check_7d0b331d56b6_8 f :=
  opposed_iff _ _
example : probes check_7d0b331d56b6_8 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《湖南省城镇居民住宅区消防安全管理若干规定》
https://flk.npc.gov.cn/detail?id=ff8081818e750883018ea2cb3c8a7a40
原文节选
第九条（节选）　未按要求设置的，不得组织竣工验收。
条件禁止
-/
def check_7d0b331d56b6_9 : Clause := .ban "未按要求设置的" "" "组织竣工验收"
theorem rule_7d0b331d56b6_9 (f : Key → Fact) :
    evaluate check_7d0b331d56b6_9 f = .opposed ↔ Opposed check_7d0b331d56b6_9 f :=
  opposed_iff _ _
example : probes check_7d0b331d56b6_9 =
    (.opposed, .aligned, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《湖南省城镇污水管网建设运行管理若干规定》
https://flk.npc.gov.cn/detail?id=ff8081818c24df58018c46fd33116c80
原文节选
第五条（节选）　新建居住小区、公共建筑排水未规范接入市政排水管网、未进行竣工验收以及竣工验收不合格的，不得交付使用。
条件禁止
-/
def check_461b81911116_5 : Clause := .ban "新建居住小区、公共建筑排水未规范接入市政排水管网、未进行竣工验收以及竣工验收不合格的" "" "交付使用"
theorem rule_461b81911116_5 (f : Key → Fact) :
    evaluate check_461b81911116_5 f = .opposed ↔ Opposed check_461b81911116_5 f :=
  opposed_iff _ _
example : probes check_461b81911116_5 =
    (.opposed, .aligned, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《湖南省城镇污水管网建设运行管理若干规定》
https://flk.npc.gov.cn/detail?id=ff8081818c24df58018c46fd33116c80
原文节选
第六条（节选）　竣工资料和设施符合相关技术标准的，管网维护运营单位应当接收。
条件义务
-/
def check_461b81911116_6 : Clause := .duty "竣工资料和设施符合相关技术标准的" "管网维护运营单位" "接收"
theorem rule_461b81911116_6 (f : Key → Fact) :
    evaluate check_461b81911116_6 f = .opposed ↔ Opposed check_461b81911116_6 f :=
  opposed_iff _ _
example : probes check_461b81911116_6 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《湖南省城镇蔬菜基地管理条例》
https://flk.npc.gov.cn/detail?id=ff808081736ba7420173c2e69f6a2778
原文节选
第八条（节选）　因国家建设确需征收的，用地单位应当按照土地管理法律、法规规定的审批权限和程序申请办理有关手续。
条件义务
-/
def check_5265bac1856e_8 : Clause := .duty "因国家建设确需征收的" "用地单位" "按照土地管理法律、法规规定的审批权限和程序申请办理有关手续"
theorem rule_5265bac1856e_8 (f : Key → Fact) :
    evaluate check_5265bac1856e_8 f = .opposed ↔ Opposed check_5265bac1856e_8 f :=
  opposed_iff _ _
example : probes check_5265bac1856e_8 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《湖南省城镇蔬菜基地管理条例》
https://flk.npc.gov.cn/detail?id=ff808081736ba7420173c2e69f6a2778
原文节选
第十二条（节选）　无法修复的，建设单位或者个人应当向受损单位或者个人予以相应补偿。
条件义务
-/
def check_5265bac1856e_12 : Clause := .duty "无法修复的" "建设单位或者个人" "向受损单位或者个人予以相应补偿"
theorem rule_5265bac1856e_12 (f : Key → Fact) :
    evaluate check_5265bac1856e_12 f = .opposed ↔ Opposed check_5265bac1856e_12 f :=
  opposed_iff _ _
example : probes check_5265bac1856e_12 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《湖南省外来物种管理条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd4017693950f2817d4
原文节选
第十八条（节选）　任何单位和个人发现疑似外来物种的，应当及时向当地农业农村、林业、卫生健康行政主管部门报告。
条件义务
-/
def check_a23e6517915b_18 : Clause := .duty "任何单位和个人发现疑似外来物种的" "" "及时向当地农业农村、林业、卫生健康行政主管部门报告"
theorem rule_a23e6517915b_18 (f : Key → Fact) :
    evaluate check_a23e6517915b_18 f = .opposed ↔ Opposed check_a23e6517915b_18 f :=
  opposed_iff _ _
example : probes check_a23e6517915b_18 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《湖南省大中型水库移民条例》
https://flk.npc.gov.cn/detail?id=ff8081817b9fa4e9017baaea56020eeb
原文节选
第二十二条（节选）　安置地人民政府及其有关部门应当及时为移民办理户籍登记、子女就学及土地、山林和房产确权发证等手续，并提供方便。
并列义务
-/
def check_154248f7cd84_22 : Clause := .both "安置地人民政府及其有关部门" "及时为移民办理户籍登记、子女就学及土地、山林和房产确权发证等手续" "提供方便"
theorem rule_154248f7cd84_22 (f : Key → Fact) :
    evaluate check_154248f7cd84_22 f = .opposed ↔ Opposed check_154248f7cd84_22 f :=
  opposed_iff _ _
example : probes check_154248f7cd84_22 =
    (.aligned, .opposed, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《湖南省大中型水库移民条例》
https://flk.npc.gov.cn/detail?id=ff8081817b9fa4e9017baaea56020eeb
原文节选
第二十九条（节选）　验收合格的，应当按照规定移交有关部门管理。
条件义务
-/
def check_154248f7cd84_29 : Clause := .duty "验收合格的" "" "按照规定移交有关部门管理"
theorem rule_154248f7cd84_29 (f : Key → Fact) :
    evaluate check_154248f7cd84_29 f = .opposed ↔ Opposed check_154248f7cd84_29 f :=
  opposed_iff _ _
example : probes check_154248f7cd84_29 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《湖南省大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a05bf559e459cb
原文节选
第十七条（节选）　确需控制燃油机动车保有量的，应当依法举行听证。
条件义务
-/
def check_f247cf0f2efd_17 : Clause := .duty "确需控制燃油机动车保有量的" "" "依法举行听证"
theorem rule_f247cf0f2efd_17 (f : Key → Fact) :
    evaluate check_f247cf0f2efd_17 f = .opposed ↔ Opposed check_f247cf0f2efd_17 f :=
  opposed_iff _ _
example : probes check_f247cf0f2efd_17 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《湖南省学校学生人身伤害事故预防和处理条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba64fa82060165adff50071160
原文节选
第二十四条（节选）　未签订实习协议、知情同意书的，不得安排学生实习。
条件禁止
-/
def check_9d2f422ff47c_24 : Clause := .ban "未签订实习协议、知情同意书的" "" "安排学生实习"
theorem rule_9d2f422ff47c_24 (f : Key → Fact) :
    evaluate check_9d2f422ff47c_24 f = .opposed ↔ Opposed check_9d2f422ff47c_24 f :=
  opposed_iff _ _
example : probes check_9d2f422ff47c_24 =
    (.opposed, .aligned, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《湖南省学校学生人身伤害事故预防和处理条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba64fa82060165adff50071160
原文节选
第三十三条（节选）　因学生人身伤害事故引发群体性事件的，学校所在地县级以上人民政府应当组织公安、教育等部门和学校依法做好处置工作。
条件义务
-/
def check_9d2f422ff47c_33 : Clause := .duty "因学生人身伤害事故引发群体性事件的" "学校所在地县级以上人民政府" "组织公安、教育等部门和学校依法做好处置工作"
theorem rule_9d2f422ff47c_33 (f : Key → Fact) :
    evaluate check_9d2f422ff47c_33 f = .opposed ↔ Opposed check_9d2f422ff47c_33 f :=
  opposed_iff _ _
example : probes check_9d2f422ff47c_33 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《湖南省学校学生人身伤害事故预防和处理条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba64fa82060165adff50071160
原文节选
第三十八条（节选）　学校和学生、学生父母或者其他监护人申请人民调解的，应当向学校所在地的学生人身伤害事故纠纷人民调解委员会或者基层人民调解组织申请。
条件义务
-/
def check_9d2f422ff47c_38 : Clause := .duty "学校和学生、学生父母或者其他监护人申请人民调解的" "" "向学校所在地的学生人身伤害事故纠纷人民调解委员会或者基层人民调解组织申请"
theorem rule_9d2f422ff47c_38 (f : Key → Fact) :
    evaluate check_9d2f422ff47c_38 f = .opposed ↔ Opposed check_9d2f422ff47c_38 f :=
  opposed_iff _ _
example : probes check_9d2f422ff47c_38 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《湖南省安全生产条例》
https://flk.npc.gov.cn/detail?id=ff8081818225750b01827c8deb1b0bfd
原文节选
第四十六条（节选）　所在地消防救援机构应当根据化工园区内危险化学品的生产、储存情况制定应急救援预案、储备应急救援物资，并与化工园区内危险化学品生产经营单位的应急救援队伍定期进行联合演练。
并列义务
-/
def check_a33ab50857a3_46 : Clause := .both "所在地消防救援机构" "根据化工园区内危险化学品的生产、储存情况制定应急救援预案、储备应急救援物资" "与化工园区内危险化学品生产经营单位的应急救援队伍定期进行联合演练"
theorem rule_a33ab50857a3_46 (f : Key → Fact) :
    evaluate check_a33ab50857a3_46 f = .opposed ↔ Opposed check_a33ab50857a3_46 f :=
  opposed_iff _ _
example : probes check_a33ab50857a3_46 =
    (.aligned, .opposed, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《湖南省安全生产条例》
https://flk.npc.gov.cn/detail?id=ff8081818225750b01827c8deb1b0bfd
原文节选
第四十八条（节选）　单位和个人应当支持、配合、协助生产安全事故的应急救援工作，并提供必要的便利条件。
并列义务
-/
def check_a33ab50857a3_48 : Clause := .both "单位和个人" "支持、配合、协助生产安全事故的应急救援工作" "提供必要的便利条件"
theorem rule_a33ab50857a3_48 (f : Key → Fact) :
    evaluate check_a33ab50857a3_48 f = .opposed ↔ Opposed check_a33ab50857a3_48 f :=
  opposed_iff _ _
example : probes check_a33ab50857a3_48 =
    (.aligned, .opposed, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《湖南省宗教事务条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd4017669f867927148
原文节选
第二十六条（节选）　未取得或者已丧失宗教教职人员资格的，不得以宗教教职人员的身份从事活动。
条件禁止
-/
def check_39a4b2aab65b_26 : Clause := .ban "未取得或者已丧失宗教教职人员资格的" "" "以宗教教职人员的身份从事活动"
theorem rule_39a4b2aab65b_26 (f : Key → Fact) :
    evaluate check_39a4b2aab65b_26 f = .opposed ↔ Opposed check_39a4b2aab65b_26 f :=
  opposed_iff _ _
example : probes check_39a4b2aab65b_26 =
    (.opposed, .aligned, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《湖南省实施《中华人民共和国义务教育法》办法》
https://flk.npc.gov.cn/detail?id=ff80818181d821ec0181f6ab24f95e57
原文节选
第三十六条（节选）　县级人民政府教育、人力资源和社会保障行政部门应当按照学校学生人数确定教师岗位数量，并根据教师岗位数量确定各种教师职务比例。
并列义务
-/
def check_86fa7b368847_36 : Clause := .both "县级人民政府教育、人力资源和社会保障行政部门" "按照学校学生人数确定教师岗位数量" "根据教师岗位数量确定各种教师职务比例"
theorem rule_86fa7b368847_36 (f : Key → Fact) :
    evaluate check_86fa7b368847_36 f = .opposed ↔ Opposed check_86fa7b368847_36 f :=
  opposed_iff _ _
example : probes check_86fa7b368847_36 =
    (.aligned, .opposed, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《湖南省实施《中华人民共和国人民防空法》办法》
https://flk.npc.gov.cn/detail?id=ff80808175265dd401769364f51015c0
原文节选
第二十六条（节选）　改造人民防空工程的，不得降低国家规定的防护标准。
条件禁止
-/
def check_e41c11b29d9b_26 : Clause := .ban "改造人民防空工程的" "" "降低国家规定的防护标准"
theorem rule_e41c11b29d9b_26 (f : Key → Fact) :
    evaluate check_e41c11b29d9b_26 f = .opposed ↔ Opposed check_e41c11b29d9b_26 f :=
  opposed_iff _ _
example : probes check_e41c11b29d9b_26 =
    (.opposed, .aligned, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《湖南省实施《中华人民共和国会计法》办法》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0193f26410d44a91
原文节选
第五条（节选）　会计机构、会计人员必须按照国家统一会计制度的规定对原始凭证进行审核，并根据审核后的原始凭证编制记账凭证。
并列义务
-/
def check_a645d43621d8_5 : Clause := .both "会计机构、会计人员" "按照国家统一会计制度的规定对原始凭证进行审核" "根据审核后的原始凭证编制记账凭证"
theorem rule_a645d43621d8_5 (f : Key → Fact) :
    evaluate check_a645d43621d8_5 f = .opposed ↔ Opposed check_a645d43621d8_5 f :=
  opposed_iff _ _
example : probes check_a645d43621d8_5 =
    (.aligned, .opposed, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《湖南省实施《中华人民共和国公共文化服务保障法》办法》
https://flk.npc.gov.cn/detail?id=ff80808175265dd4017688d923850828
原文节选
第八条（节选）　对社会力量兴建公共文化设施的，各级人民政府及有关部门应当按照国家和本省有关规定给予用地用房等支持。
条件义务
-/
def check_09ac27ab7732_8 : Clause := .duty "对社会力量兴建公共文化设施的" "各级人民政府及有关部门" "按照国家和本省有关规定给予用地用房等支持"
theorem rule_09ac27ab7732_8 (f : Key → Fact) :
    evaluate check_09ac27ab7732_8 f = .opposed ↔ Opposed check_09ac27ab7732_8 f :=
  opposed_iff _ _
example : probes check_09ac27ab7732_8 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《湖南省实施《中华人民共和国公共文化服务保障法》办法》
https://flk.npc.gov.cn/detail?id=ff80808175265dd4017688d923850828
原文节选
第十二条（节选）　公共文化设施开放收取费用的，应当按照规定对未成年人、老年人、残疾人、现（退）役军人、学生等特殊群体实行免费或者优惠。
条件义务
-/
def check_09ac27ab7732_12 : Clause := .duty "公共文化设施开放收取费用的" "" "按照规定对未成年人、老年人、残疾人、现（退）役军人、学生等特殊群体实行免费或者优惠"
theorem rule_09ac27ab7732_12 (f : Key → Fact) :
    evaluate check_09ac27ab7732_12 f = .opposed ↔ Opposed check_09ac27ab7732_12 f :=
  opposed_iff _ _
example : probes check_09ac27ab7732_12 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《湖南省实施《中华人民共和国公路法》办法》
https://flk.npc.gov.cn/detail?id=ff808081752b7d430176b19ff0513ec8
原文节选
第十二条（节选）　防洪堤兼作公路的，防洪堤所在地的县级以上人民政府应当组织有关部门制定防洪堤和公路保护、养护的具体办法。
条件义务
-/
def check_34628f8b2e6d_12 : Clause := .duty "防洪堤兼作公路的" "防洪堤所在地的县级以上人民政府" "组织有关部门制定防洪堤和公路保护、养护的具体办法"
theorem rule_34628f8b2e6d_12 (f : Key → Fact) :
    evaluate check_34628f8b2e6d_12 f = .opposed ↔ Opposed check_34628f8b2e6d_12 f :=
  opposed_iff _ _
example : probes check_34628f8b2e6d_12 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《湖南省实施《中华人民共和国公路法》办法》
https://flk.npc.gov.cn/detail?id=ff808081752b7d430176b19ff0513ec8
原文节选
第十四条（节选）　进行公路大修或者改造、改建施工不能通行的，施工单位应当事先在绕行路口予以公告。
条件义务
-/
def check_34628f8b2e6d_14 : Clause := .duty "进行公路大修或者改造、改建施工不能通行的" "施工单位" "事先在绕行路口予以公告"
theorem rule_34628f8b2e6d_14 (f : Key → Fact) :
    evaluate check_34628f8b2e6d_14 f = .opposed ↔ Opposed check_34628f8b2e6d_14 f :=
  opposed_iff _ _
example : probes check_34628f8b2e6d_14 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《湖南省实施《中华人民共和国农业技术推广法》办法》
https://flk.npc.gov.cn/detail?id=ff8081817bc08894017bc2f7ea78012e
原文节选
第十五条（节选）　未经审定、登记、认定、鉴定的，不得推广。
条件禁止
-/
def check_0850954ee4bd_15 : Clause := .ban "未经审定、登记、认定、鉴定的" "" "推广"
theorem rule_0850954ee4bd_15 (f : Key → Fact) :
    evaluate check_0850954ee4bd_15 f = .opposed ↔ Opposed check_0850954ee4bd_15 f :=
  opposed_iff _ _
example : probes check_0850954ee4bd_15 =
    (.opposed, .aligned, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《湖南省实施《中华人民共和国农村土地承包法》办法》
https://flk.npc.gov.cn/detail?id=ff8081817bc08d43017bc2f50bcc010f
原文节选
第六条（节选）　本集体组织成员自愿放弃承包权的，必须向发包方提出由本人签名或者盖章的书面声明。
条件义务
-/
def check_48c22238d545_6 : Clause := .duty "本集体组织成员自愿放弃承包权的" "" "向发包方提出由本人签名或者盖章的书面声明"
theorem rule_48c22238d545_6 (f : Key → Fact) :
    evaluate check_48c22238d545_6 f = .opposed ↔ Opposed check_48c22238d545_6 f :=
  opposed_iff _ _
example : probes check_48c22238d545_6 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《湖南省实施《中华人民共和国农村土地承包法》办法》
https://flk.npc.gov.cn/detail?id=ff8081817bc08d43017bc2f50bcc010f
原文节选
第二十七条（节选）　发包方、承包方不履行承包合同义务或者履行义务不符合约定的，应当依法承担违约责任。
条件义务
-/
def check_48c22238d545_27 : Clause := .duty "发包方、承包方不履行承包合同义务或者履行义务不符合约定的" "" "依法承担违约责任"
theorem rule_48c22238d545_27 (f : Key → Fact) :
    evaluate check_48c22238d545_27 f = .opposed ↔ Opposed check_48c22238d545_27 f :=
  opposed_iff _ _
example : probes check_48c22238d545_27 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《湖南省实施《中华人民共和国农民专业合作社法》办法》
https://flk.npc.gov.cn/detail?id=ff80818188c8adb80189069e0b574545
原文节选
第七条（节选）　农民专业合作社法定登记事项发生变更或者解散、破产的，应当依法向原登记机关申请变更或者注销登记。
条件义务
-/
def check_f303f6afd141_7 : Clause := .duty "农民专业合作社法定登记事项发生变更或者解散、破产的" "" "依法向原登记机关申请变更或者注销登记"
theorem rule_f303f6afd141_7 (f : Key → Fact) :
    evaluate check_f303f6afd141_7 f = .opposed ↔ Opposed check_f303f6afd141_7 f :=
  opposed_iff _ _
example : probes check_f303f6afd141_7 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《湖南省实施《中华人民共和国农民专业合作社法》办法》
https://flk.npc.gov.cn/detail?id=ff80818188c8adb80189069e0b574545
原文节选
第二十条（节选）　税务机关应当公布并落实国家和本省对农民专业合作社的相关税收优惠政策，并为农民专业合作社办理税务手续提供便利。
并列义务
-/
def check_f303f6afd141_20 : Clause := .both "税务机关" "公布并落实国家和本省对农民专业合作社的相关税收优惠政策" "为农民专业合作社办理税务手续提供便利"
theorem rule_f303f6afd141_20 (f : Key → Fact) :
    evaluate check_f303f6afd141_20 f = .opposed ↔ Opposed check_f303f6afd141_20 f :=
  opposed_iff _ _
example : probes check_f303f6afd141_20 =
    (.aligned, .opposed, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《湖南省实施《中华人民共和国动物防疫法》办法》
https://flk.npc.gov.cn/detail?id=ff8081818a1cb709018acf8d8f584584
原文节选
第七条（节选）　市场开办者和经营者应当根据制度要求休市、清洗和消毒，并在休市之日前三日向社会公告。
并列义务
-/
def check_44f9854dd5e5_7 : Clause := .both "市场开办者和经营者" "根据制度要求休市、清洗和消毒" "在休市之日前三日向社会公告"
theorem rule_44f9854dd5e5_7 (f : Key → Fact) :
    evaluate check_44f9854dd5e5_7 f = .opposed ↔ Opposed check_44f9854dd5e5_7 f :=
  opposed_iff _ _
example : probes check_44f9854dd5e5_7 =
    (.aligned, .opposed, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《湖南省实施《中华人民共和国动物防疫法》办法》
https://flk.npc.gov.cn/detail?id=ff8081818a1cb709018acf8d8f584584
原文节选
第十六条（节选）　对举报属实的，应当予以奖励。
条件义务
-/
def check_44f9854dd5e5_16 : Clause := .duty "对举报属实的" "" "予以奖励"
theorem rule_44f9854dd5e5_16 (f : Key → Fact) :
    evaluate check_44f9854dd5e5_16 f = .opposed ↔ Opposed check_44f9854dd5e5_16 f :=
  opposed_iff _ _
example : probes check_44f9854dd5e5_16 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《湖南省实施《中华人民共和国动物防疫法》办法》
https://flk.npc.gov.cn/detail?id=ff8081818a1cb709018acf8d8f584584
原文节选
第十八条（节选）　对运输的动物查验合格的，应当在《动物检疫合格证明》上加盖指定通道检查专用章。
条件义务
-/
def check_44f9854dd5e5_18 : Clause := .duty "对运输的动物查验合格的" "" "在《动物检疫合格证明》上加盖指定通道检查专用章"
theorem rule_44f9854dd5e5_18 (f : Key → Fact) :
    evaluate check_44f9854dd5e5_18 f = .opposed ↔ Opposed check_44f9854dd5e5_18 f :=
  opposed_iff _ _
example : probes check_44f9854dd5e5_18 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《湖南省实施《中华人民共和国反家庭暴力法》办法》
https://flk.npc.gov.cn/detail?id=ff80808172b5fee80172c096d89605d2
原文节选
第十七条（节选）　村（居）民委员会、申请人和被申请人所在单位发现被申请人违反人身安全保护令的，应当及时向作出人身安全保护令的人民法院报告。
条件义务
-/
def check_953d6b5ac9f7_17 : Clause := .duty "村（居）民委员会、申请人和被申请人所在单位发现被申请人违反人身安全保护令的" "" "及时向作出人身安全保护令的人民法院报告"
theorem rule_953d6b5ac9f7_17 (f : Key → Fact) :
    evaluate check_953d6b5ac9f7_17 f = .opposed ↔ Opposed check_953d6b5ac9f7_17 f :=
  opposed_iff _ _
example : probes check_953d6b5ac9f7_17 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《湖南省实施《中华人民共和国固体废物污染环境防治法》办法》
https://flk.npc.gov.cn/detail?id=ff808081752b7d430176891db9d61740
原文节选
第二十七条（节选）　第三方专业技术服务机构应当对其出具的审核报告真实性和准确性负责，并承担相应的法律责任。
并列义务
-/
def check_fc4674586c53_27 : Clause := .both "第三方专业技术服务机构" "对其出具的审核报告真实性和准确性负责" "承担相应的法律责任"
theorem rule_fc4674586c53_27 (f : Key → Fact) :
    evaluate check_fc4674586c53_27 f = .opposed ↔ Opposed check_fc4674586c53_27 f :=
  opposed_iff _ _
example : probes check_fc4674586c53_27 =
    (.aligned, .opposed, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《湖南省实施《中华人民共和国国家通用语言文字法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a05bfd06de2265
原文节选
第十条（节选）　汉语文出版物中需要使用外国语言文字的，应当用国家通用语言文字作必要的注释。
条件义务
-/
def check_113011d98c25_10 : Clause := .duty "汉语文出版物中需要使用外国语言文字的" "" "用国家通用语言文字作必要的注释"
theorem rule_113011d98c25_10 (f : Key → Fact) :
    evaluate check_113011d98c25_10 f = .opposed ↔ Opposed check_113011d98c25_10 f :=
  opposed_iff _ _
example : probes check_113011d98c25_10 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《湖南省实施《中华人民共和国国防教育法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281967135a3e
原文节选
第二十四条（节选）　各级人民政府应当加强对国防教育基地的规划、建设和管理，并为其发挥作用提供必要的保障。
并列义务
-/
def check_6a3d19fac669_24 : Clause := .both "各级人民政府" "加强对国防教育基地的规划、建设和管理" "为其发挥作用提供必要的保障"
theorem rule_6a3d19fac669_24 (f : Key → Fact) :
    evaluate check_6a3d19fac669_24 f = .opposed ↔ Opposed check_6a3d19fac669_24 f :=
  opposed_iff _ _
example : probes check_6a3d19fac669_24 =
    (.aligned, .opposed, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《湖南省实施《中华人民共和国土地管理法》办法》
https://flk.npc.gov.cn/detail?id=ff8081817f26b5f7017f29a5b8ea241e
原文节选
第十六条（节选）　因挖损、压占、临时使用土地等造成土地破坏以及地下采矿等造成地表塌陷的，用地单位和个人应当按照国家有关规定承担复垦责任。
条件义务
-/
def check_291b9d3cfd4d_16 : Clause := .duty "因挖损、压占、临时使用土地等造成土地破坏以及地下采矿等造成地表塌陷的" "用地单位和个人" "按照国家有关规定承担复垦责任"
theorem rule_291b9d3cfd4d_16 (f : Key → Fact) :
    evaluate check_291b9d3cfd4d_16 f = .opposed ↔ Opposed check_291b9d3cfd4d_16 f :=
  opposed_iff _ _
example : probes check_291b9d3cfd4d_16 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《湖南省实施《中华人民共和国土地管理法》办法》
https://flk.npc.gov.cn/detail?id=ff8081817f26b5f7017f29a5b8ea241e
原文节选
第十七条（节选）　非农业建设经依法批准占用永久基本农田的，县级人民政府自然资源、农业农村主管部门应当组织编制耕地耕作层土壤再利用方案。
条件义务
-/
def check_291b9d3cfd4d_17 : Clause := .duty "非农业建设经依法批准占用永久基本农田的" "县级人民政府自然资源、农业农村主管部门" "组织编制耕地耕作层土壤再利用方案"
theorem rule_291b9d3cfd4d_17 (f : Key → Fact) :
    evaluate check_291b9d3cfd4d_17 f = .opposed ↔ Opposed check_291b9d3cfd4d_17 f :=
  opposed_iff _ _
example : probes check_291b9d3cfd4d_17 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《湖南省实施《中华人民共和国土地管理法》办法》
https://flk.npc.gov.cn/detail?id=ff8081817f26b5f7017f29a5b8ea241e
原文节选
第三十一条（节选）　未落实被征地农民社会保障费用的，不得批准征收土地。
条件禁止
-/
def check_291b9d3cfd4d_31 : Clause := .ban "未落实被征地农民社会保障费用的" "" "批准征收土地"
theorem rule_291b9d3cfd4d_31 (f : Key → Fact) :
    evaluate check_291b9d3cfd4d_31 f = .opposed ↔ Opposed check_291b9d3cfd4d_31 f :=
  opposed_iff _ _
example : probes check_291b9d3cfd4d_31 =
    (.opposed, .aligned, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《湖南省实施《中华人民共和国土地管理法》办法》
https://flk.npc.gov.cn/detail?id=ff8081817f26b5f7017f29a5b8ea241e
原文节选
第四十二条（节选）　涉及占用农用地的，应当依照本办法第二十三条的规定办理农用地转用审批手续。
条件义务
-/
def check_291b9d3cfd4d_42 : Clause := .duty "涉及占用农用地的" "" "依照本办法第二十三条的规定办理农用地转用审批手续"
theorem rule_291b9d3cfd4d_42 (f : Key → Fact) :
    evaluate check_291b9d3cfd4d_42 f = .opposed ↔ Opposed check_291b9d3cfd4d_42 f :=
  opposed_iff _ _
example : probes check_291b9d3cfd4d_42 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《湖南省实施《中华人民共和国土地管理法》办法》
https://flk.npc.gov.cn/detail?id=ff8081817f26b5f7017f29a5b8ea241e
原文节选
第五十一条（节选）　设区的市（自治州）、县（市、区）人民政府及其有关部门应当认真组织整改，并及时报告整改情况。
并列义务
-/
def check_291b9d3cfd4d_51 : Clause := .both "设区的市（自治州）、县（市、区）人民政府及其有关部门" "认真组织整改" "及时报告整改情况"
theorem rule_291b9d3cfd4d_51 (f : Key → Fact) :
    evaluate check_291b9d3cfd4d_51 f = .opposed ↔ Opposed check_291b9d3cfd4d_51 f :=
  opposed_iff _ _
example : probes check_291b9d3cfd4d_51 =
    (.aligned, .opposed, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《湖南省实施《中华人民共和国土壤污染防治法》办法》
https://flk.npc.gov.cn/detail?id=ff80808172b5f6e30172bb0d47bb035e
原文节选
第二十三条（节选）　设区的市、自治州人民政府应当委托第三方机构按照国家规定对本辖区内县（市、区）土壤污染治理与修复成效进行综合评估，并将结果向社会公开。
并列义务
-/
def check_08778ddacb4f_23 : Clause := .both "设区的市、自治州人民政府" "委托第三方机构按照国家规定对本辖区内县（市、区）土壤污染治理与修复成效进行综合评估" "将结果向社会公开"
theorem rule_08778ddacb4f_23 (f : Key → Fact) :
    evaluate check_08778ddacb4f_23 f = .opposed ↔ Opposed check_08778ddacb4f_23 f :=
  opposed_iff _ _
example : probes check_08778ddacb4f_23 =
    (.aligned, .opposed, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《湖南省实施《中华人民共和国城乡规划法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612815a75f566a
原文节选
第九条（节选）　镇、乡人民政府应当对代表的审议意见进行研究处理，并报告处理情况。
并列义务
-/
def check_b1c5fb2e22f5_9 : Clause := .both "镇、乡人民政府" "对代表的审议意见进行研究处理" "报告处理情况"
theorem rule_b1c5fb2e22f5_9 (f : Key → Fact) :
    evaluate check_b1c5fb2e22f5_9 f = .opposed ↔ Opposed check_b1c5fb2e22f5_9 f :=
  opposed_iff _ _
example : probes check_b1c5fb2e22f5_9 =
    (.aligned, .opposed, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《湖南省实施《中华人民共和国城乡规划法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612815a75f566a
原文节选
第二十四条（节选）　建设用地规划条件确定后一年内国有土地使用权未出让的，应当由城市、县人民政府城乡规划主管部门重新确定建设用地规划条件。
条件义务
-/
def check_b1c5fb2e22f5_24 : Clause := .duty "建设用地规划条件确定后一年内国有土地使用权未出让的" "" "由城市、县人民政府城乡规划主管部门重新确定建设用地规划条件"
theorem rule_b1c5fb2e22f5_24 (f : Key → Fact) :
    evaluate check_b1c5fb2e22f5_24 f = .opposed ↔ Opposed check_b1c5fb2e22f5_24 f :=
  opposed_iff _ _
example : probes check_b1c5fb2e22f5_24 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《湖南省实施《中华人民共和国城乡规划法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612815a75f566a
原文节选
第四十条（节选）　城乡规划编制单位应当依据国家和省有关技术标准和规范计算规划技术经济指标，并对指标的合法性、真实性、准确性负责。
并列义务
-/
def check_b1c5fb2e22f5_40 : Clause := .both "城乡规划编制单位" "依据国家和省有关技术标准和规范计算规划技术经济指标" "对指标的合法性、真实性、准确性负责"
theorem rule_b1c5fb2e22f5_40 (f : Key → Fact) :
    evaluate check_b1c5fb2e22f5_40 f = .opposed ↔ Opposed check_b1c5fb2e22f5_40 f :=
  opposed_iff _ _
example : probes check_b1c5fb2e22f5_40 =
    (.aligned, .opposed, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《湖南省实施《中华人民共和国城乡规划法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612815a75f566a
原文节选
第四十六条（节选）　因撤销规划许可给当事人合法权益造成损失的，应当依法给予赔偿。
条件义务
-/
def check_b1c5fb2e22f5_46 : Clause := .duty "因撤销规划许可给当事人合法权益造成损失的" "" "依法给予赔偿"
theorem rule_b1c5fb2e22f5_46 (f : Key → Fact) :
    evaluate check_b1c5fb2e22f5_46 f = .opposed ↔ Opposed check_b1c5fb2e22f5_46 f :=
  opposed_iff _ _
example : probes check_b1c5fb2e22f5_46 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《湖南省实施《中华人民共和国妇女权益保障法》办法》
https://flk.npc.gov.cn/detail?id=ff808181987f0d790198823f768a0c3f
原文节选
第二十五条（节选）　有关部门发现公益诉讼案件线索的，应当及时移送人民检察院。
条件义务
-/
def check_e1ec24e0b964_25 : Clause := .duty "有关部门发现公益诉讼案件线索的" "" "及时移送人民检察院"
theorem rule_e1ec24e0b964_25 (f : Key → Fact) :
    evaluate check_e1ec24e0b964_25 f = .opposed ↔ Opposed check_e1ec24e0b964_25 f :=
  opposed_iff _ _
example : probes check_e1ec24e0b964_25 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《湖南省实施《中华人民共和国就业促进法》办法》
https://flk.npc.gov.cn/detail?id=ff8081817bc08c03017bc2e5e4f700c3
原文节选
第二十四条（节选）　公共就业服务机构应当及时收集和发布职业供求信息、市场工资指导价位信息、职业培训信息、人力资源市场分析信息，并对信息来源进行核实。
并列义务
-/
def check_af64e3cfc67c_24 : Clause := .both "公共就业服务机构" "及时收集和发布职业供求信息、市场工资指导价位信息、职业培训信息、人力资源市场分析信息" "对信息来源进行核实"
theorem rule_af64e3cfc67c_24 (f : Key → Fact) :
    evaluate check_af64e3cfc67c_24 f = .opposed ↔ Opposed check_af64e3cfc67c_24 f :=
  opposed_iff _ _
example : probes check_af64e3cfc67c_24 =
    (.aligned, .opposed, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《湖南省实施《中华人民共和国就业促进法》办法》
https://flk.npc.gov.cn/detail?id=ff8081817bc08c03017bc2e5e4f700c3
原文节选
第二十五条（节选）　公共就业服务机构应当建立就业、失业、求职人员档案，并对其进行动态跟踪管理。
并列义务
-/
def check_af64e3cfc67c_25 : Clause := .both "公共就业服务机构" "建立就业、失业、求职人员档案" "对其进行动态跟踪管理"
theorem rule_af64e3cfc67c_25 (f : Key → Fact) :
    evaluate check_af64e3cfc67c_25 f = .opposed ↔ Opposed check_af64e3cfc67c_25 f :=
  opposed_iff _ _
example : probes check_af64e3cfc67c_25 =
    (.aligned, .opposed, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《湖南省实施《中华人民共和国就业促进法》办法》
https://flk.npc.gov.cn/detail?id=ff8081817bc08c03017bc2e5e4f700c3
原文节选
第三十一条（节选）　设立职业院校、职业技能培训机构应当符合法定条件，并经依法批准。
并列义务
-/
def check_af64e3cfc67c_31 : Clause := .both "设立职业院校、职业技能培训机构" "符合法定条件" "经依法批准"
theorem rule_af64e3cfc67c_31 (f : Key → Fact) :
    evaluate check_af64e3cfc67c_31 f = .opposed ↔ Opposed check_af64e3cfc67c_31 f :=
  opposed_iff _ _
example : probes check_af64e3cfc67c_31 =
    (.aligned, .opposed, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《湖南省实施《中华人民共和国工会法》办法》
https://flk.npc.gov.cn/detail?id=ff8081817bc08894017bc2dcf21e0082
原文节选
第十五条（节选）　企业、事业单位确因生产经营需要延长工作时间或者在休息日、法定休假日安排职工工作的，应当与工会和职工协商。
条件义务
-/
def check_5b42be4ab311_15 : Clause := .duty "企业、事业单位确因生产经营需要延长工作时间或者在休息日、法定休假日安排职工工作的" "" "与工会和职工协商"
theorem rule_5b42be4ab311_15 (f : Key → Fact) :
    evaluate check_5b42be4ab311_15 f = .opposed ↔ Opposed check_5b42be4ab311_15 f :=
  opposed_iff _ _
example : probes check_5b42be4ab311_15 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《湖南省实施《中华人民共和国归侨侨眷权益保护法》办法》
https://flk.npc.gov.cn/detail?id=ff808081752b7d430176935a1c8a231f
原文节选
第十二条（节选）　归侨、侨眷符合租用廉租房或者购买经济适用房条件的，当地人民政府及其有关部门应当给予优先安排。
条件义务
-/
def check_b1fc0502039e_12 : Clause := .duty "归侨、侨眷符合租用廉租房或者购买经济适用房条件的" "当地人民政府及其有关部门" "给予优先安排"
theorem rule_b1fc0502039e_12 (f : Key → Fact) :
    evaluate check_b1fc0502039e_12 f = .opposed ↔ Opposed check_b1fc0502039e_12 f :=
  opposed_iff _ _
example : probes check_b1fc0502039e_12 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《湖南省实施《中华人民共和国慈善法》若干规定》
https://flk.npc.gov.cn/detail?id=ff8081817ca25a70017ca6c636190ff9
原文节选
第六条（节选）　经评估无法确认价值的，应当另行造册登记。
条件义务
-/
def check_6cf3778b243e_6 : Clause := .duty "经评估无法确认价值的" "" "另行造册登记"
theorem rule_6cf3778b243e_6 (f : Key → Fact) :
    evaluate check_6cf3778b243e_6 f = .opposed ↔ Opposed check_6cf3778b243e_6 f :=
  opposed_iff _ _
example : probes check_6cf3778b243e_6 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《湖南省实施《中华人民共和国招标投标法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161286e88522cc1
原文节选
第十八条（节选）　招标人应当根据招标项目的特点和需要编制招标文件，并按照国家有关规定和项目管理权限于发售前报有关行政监督部门备案。
并列义务
-/
def check_4067b4996b07_18 : Clause := .both "招标人" "根据招标项目的特点和需要编制招标文件" "按照国家有关规定和项目管理权限于发售前报有关行政监督部门备案"
theorem rule_4067b4996b07_18 (f : Key → Fact) :
    evaluate check_4067b4996b07_18 f = .opposed ↔ Opposed check_4067b4996b07_18 f :=
  opposed_iff _ _
example : probes check_4067b4996b07_18 =
    (.aligned, .opposed, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《湖南省实施《中华人民共和国招标投标法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161286e88522cc1
原文节选
第十九条（节选）　采用公开方式招标的，应当发布招标公告。
条件义务
-/
def check_4067b4996b07_19 : Clause := .duty "采用公开方式招标的" "" "发布招标公告"
theorem rule_4067b4996b07_19 (f : Key → Fact) :
    evaluate check_4067b4996b07_19 f = .opposed ↔ Opposed check_4067b4996b07_19 f :=
  opposed_iff _ _
example : probes check_4067b4996b07_19 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《湖南省实施《中华人民共和国招标投标法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161286e88522cc1
原文节选
第二十条（节选）　招标人需要对潜在投标人进行资格审查的，应当在招标公告或者招标文件中予以声明。
条件义务
-/
def check_4067b4996b07_20 : Clause := .duty "招标人需要对潜在投标人进行资格审查的" "" "在招标公告或者招标文件中予以声明"
theorem rule_4067b4996b07_20 (f : Key → Fact) :
    evaluate check_4067b4996b07_20 f = .opposed ↔ Opposed check_4067b4996b07_20 f :=
  opposed_iff _ _
example : probes check_4067b4996b07_20 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《湖南省实施《中华人民共和国招标投标法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161286e88522cc1
原文节选
第二十四条（节选）　招标人拒绝签订合同的，应当向中标人双倍返还保证金。
条件义务
-/
def check_4067b4996b07_24 : Clause := .duty "招标人拒绝签订合同的" "" "向中标人双倍返还保证金"
theorem rule_4067b4996b07_24 (f : Key → Fact) :
    evaluate check_4067b4996b07_24 f = .opposed ↔ Opposed check_4067b4996b07_24 f :=
  opposed_iff _ _
example : probes check_4067b4996b07_24 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《湖南省实施《中华人民共和国招标投标法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161286e88522cc1
原文节选
第二十五条（节选）　投标人委托他人编制投标文件的，被委托人不得为同一项目两个或者两个以上投标人编制投标文件。
条件禁止
-/
def check_4067b4996b07_25 : Clause := .ban "投标人委托他人编制投标文件的" "被委托人" "为同一项目两个或者两个以上投标人编制投标文件"
theorem rule_4067b4996b07_25 (f : Key → Fact) :
    evaluate check_4067b4996b07_25 f = .opposed ↔ Opposed check_4067b4996b07_25 f :=
  opposed_iff _ _
example : probes check_4067b4996b07_25 =
    (.opposed, .aligned, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《湖南省实施《中华人民共和国旅游法》办法》
https://flk.npc.gov.cn/detail?id=ff808081752b7d430176b682ae4a4471
原文节选
第二十三条（节选）　旅行社新增网络旅游经营业务的，应当书面告知其所在地县级旅游主管部门。
条件义务
-/
def check_bfc04408d493_23 : Clause := .duty "旅行社新增网络旅游经营业务的" "" "书面告知其所在地县级旅游主管部门"
theorem rule_bfc04408d493_23 (f : Key → Fact) :
    evaluate check_bfc04408d493_23 f = .opposed ↔ Opposed check_bfc04408d493_23 f :=
  opposed_iff _ _
example : probes check_bfc04408d493_23 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《湖南省实施《中华人民共和国残疾人保障法》办法》
https://flk.npc.gov.cn/detail?id=ff8081818c24e05b018c84e78f6d66b9
原文节选
第三十七条（节选）　优先使用无障碍停车位的，应当在显著位置放置残疾人车辆专用标志或者提供残疾人证。
条件义务
-/
def check_8ff6bb81b949_37 : Clause := .duty "优先使用无障碍停车位的" "" "在显著位置放置残疾人车辆专用标志或者提供残疾人证"
theorem rule_8ff6bb81b949_37 (f : Key → Fact) :
    evaluate check_8ff6bb81b949_37 f = .opposed ↔ Opposed check_8ff6bb81b949_37 f :=
  opposed_iff _ _
example : probes check_8ff6bb81b949_37 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《湖南省实施《中华人民共和国母婴保健法》办法》
https://flk.npc.gov.cn/detail?id=ff808181927f127601961dbba8df62ba
原文节选
第十八条（节选）　没有条件住院分娩的，应当由经过培训、具备相应接生能力的家庭接生人员接生。
条件义务
-/
def check_d836c11ece02_18 : Clause := .duty "没有条件住院分娩的" "" "由经过培训、具备相应接生能力的家庭接生人员接生"
theorem rule_d836c11ece02_18 (f : Key → Fact) :
    evaluate check_d836c11ece02_18 f = .opposed ↔ Opposed check_d836c11ece02_18 f :=
  opposed_iff _ _
example : probes check_d836c11ece02_18 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《湖南省实施《中华人民共和国母婴保健法》办法》
https://flk.npc.gov.cn/detail?id=ff808181927f127601961dbba8df62ba
原文节选
第二十五条（节选）　因特殊情况需要用母乳代用品喂养的，应当选择符合国家卫生标准的代用品。
条件义务
-/
def check_d836c11ece02_25 : Clause := .duty "因特殊情况需要用母乳代用品喂养的" "" "选择符合国家卫生标准的代用品"
theorem rule_d836c11ece02_25 (f : Key → Fact) :
    evaluate check_d836c11ece02_25 f = .opposed ↔ Opposed check_d836c11ece02_25 f :=
  opposed_iff _ _
example : probes check_d836c11ece02_25 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《湖南省实施《中华人民共和国民办教育促进法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280dc6854e35
原文节选
第十一条（节选）　民办学校应当冠以行政区域名，并与民办学校的教育类别、办学层次及办学范围相适应。
并列义务
-/
def check_72f84cd5052d_11 : Clause := .both "民办学校" "冠以行政区域名" "与民办学校的教育类别、办学层次及办学范围相适应"
theorem rule_72f84cd5052d_11 (f : Key → Fact) :
    evaluate check_72f84cd5052d_11 f = .opposed ↔ Opposed check_72f84cd5052d_11 f :=
  opposed_iff _ _
example : probes check_72f84cd5052d_11 =
    (.aligned, .opposed, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《湖南省实施《中华人民共和国气象法》办法》
https://flk.npc.gov.cn/detail?id=ff8081817b63b895017b778b4d147f43
原文节选
第九条（节选）　气象台站迁移的，必须进行为期一年的新、旧气象台站气象对比观测。
条件义务
-/
def check_33a8cb61dc35_9 : Clause := .duty "气象台站迁移的" "" "进行为期一年的新、旧气象台站气象对比观测"
theorem rule_33a8cb61dc35_9 (f : Key → Fact) :
    evaluate check_33a8cb61dc35_9 f = .opposed ↔ Opposed check_33a8cb61dc35_9 f :=
  opposed_iff _ _
example : probes check_33a8cb61dc35_9 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《湖南省实施《中华人民共和国水法》办法》
https://flk.npc.gov.cn/detail?id=ff80818188c8adb8018906a2f75b4585
原文节选
第十五条（节选）　确实无法避免的，建设单位应当采取相应的补救措施。
条件义务
-/
def check_85db4955626b_15 : Clause := .duty "确实无法避免的" "建设单位" "采取相应的补救措施"
theorem rule_85db4955626b_15 (f : Key → Fact) :
    evaluate check_85db4955626b_15 f = .opposed ↔ Opposed check_85db4955626b_15 f :=
  opposed_iff _ _
example : probes check_85db4955626b_15 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《湖南省实施《中华人民共和国水法》办法》
https://flk.npc.gov.cn/detail?id=ff80818188c8adb8018906a2f75b4585
原文节选
第二十条（节选）　开采矿藏可能造成地表水源枯竭、水资源污染、地下水含水层串通、地面塌陷和影响水工程安全的，采矿单位或者建设单位应当组织科学论证。
条件义务
-/
def check_85db4955626b_20 : Clause := .duty "开采矿藏可能造成地表水源枯竭、水资源污染、地下水含水层串通、地面塌陷和影响水工程安全的" "采矿单位或者建设单位" "组织科学论证"
theorem rule_85db4955626b_20 (f : Key → Fact) :
    evaluate check_85db4955626b_20 f = .opposed ↔ Opposed check_85db4955626b_20 f :=
  opposed_iff _ _
example : probes check_85db4955626b_20 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《湖南省实施《中华人民共和国水法》办法》
https://flk.npc.gov.cn/detail?id=ff80818188c8adb8018906a2f75b4585
原文节选
第二十一条（节选）　县级以上人民政府水行政主管部门应当加强对河道采砂的统一管理和监督检查，并做好有关组织、协调的指导工作。
并列义务
-/
def check_85db4955626b_21 : Clause := .both "县级以上人民政府水行政主管部门" "加强对河道采砂的统一管理和监督检查" "做好有关组织、协调的指导工作"
theorem rule_85db4955626b_21 (f : Key → Fact) :
    evaluate check_85db4955626b_21 f = .opposed ↔ Opposed check_85db4955626b_21 f :=
  opposed_iff _ _
example : probes check_85db4955626b_21 =
    (.aligned, .opposed, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《湖南省实施《中华人民共和国消防法》办法》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0193f2640fad4a86
原文节选
第三十九条（节选）　根据消防技术规范需要设置消防控制室的，应当实行消防控制室二十四小时值班制度。
条件义务
-/
def check_043552042f00_39 : Clause := .duty "根据消防技术规范需要设置消防控制室的" "" "实行消防控制室二十四小时值班制度"
theorem rule_043552042f00_39 (f : Key → Fact) :
    evaluate check_043552042f00_39 f = .opposed ↔ Opposed check_043552042f00_39 f :=
  opposed_iff _ _
example : probes check_043552042f00_39 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《湖南省实施《中华人民共和国港口法》办法》
https://flk.npc.gov.cn/detail?id=ff808181927f09310193f264125d3ae4
原文节选
第三条（节选）　省和有关设区的市、自治州、县（市）人民政府应当在国民经济和社会发展计划中体现港口的发展和规划要求，并依法保护和合理利用港口资源。
并列义务
-/
def check_45418695b22d_3 : Clause := .both "省和有关设区的市、自治州、县（市）人民政府" "在国民经济和社会发展计划中体现港口的发展和规划要求" "依法保护和合理利用港口资源"
theorem rule_45418695b22d_3 (f : Key → Fact) :
    evaluate check_45418695b22d_3 f = .opposed ↔ Opposed check_45418695b22d_3 f :=
  opposed_iff _ _
example : probes check_45418695b22d_3 =
    (.aligned, .opposed, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《湖南省实施《中华人民共和国港口法》办法》
https://flk.npc.gov.cn/detail?id=ff808181927f09310193f264125d3ae4
原文节选
第九条（节选）　在港口总体规划区内新建、改建、扩建港口设施使用港口岸线的，应当在项目批准立项前依法申请办理岸线使用审批手续。
条件义务
-/
def check_45418695b22d_9 : Clause := .duty "在港口总体规划区内新建、改建、扩建港口设施使用港口岸线的" "" "在项目批准立项前依法申请办理岸线使用审批手续"
theorem rule_45418695b22d_9 (f : Key → Fact) :
    evaluate check_45418695b22d_9 f = .opposed ↔ Opposed check_45418695b22d_9 f :=
  opposed_iff _ _
example : probes check_45418695b22d_9 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《湖南省实施《中华人民共和国港口法》办法》
https://flk.npc.gov.cn/detail?id=ff808181927f09310193f264125d3ae4
原文节选
第二十一条（节选）　港口经营人变更企业法定代表人、经营范围的，应当向原许可机关办理变更登记手续。
条件义务
-/
def check_45418695b22d_21 : Clause := .duty "港口经营人变更企业法定代表人、经营范围的" "" "向原许可机关办理变更登记手续"
theorem rule_45418695b22d_21 (f : Key → Fact) :
    evaluate check_45418695b22d_21 f = .opposed ↔ Opposed check_45418695b22d_21 f :=
  opposed_iff _ _
example : probes check_45418695b22d_21 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《湖南省实施《中华人民共和国港口法》办法》
https://flk.npc.gov.cn/detail?id=ff808181927f09310193f264125d3ae4
原文节选
第二十八条（节选）　港口经营人应当依法制定危险货物事故应急预案、重大生产安全事故旅客紧急疏散和救援预案以及预防自然灾害预案，并报港口管理机构和安全生产监督部门备案。
并列义务
-/
def check_45418695b22d_28 : Clause := .both "港口经营人" "依法制定危险货物事故应急预案、重大生产安全事故旅客紧急疏散和救援预案以及预防自然灾害预案" "报港口管理机构和安全生产监督部门备案"
theorem rule_45418695b22d_28 (f : Key → Fact) :
    evaluate check_45418695b22d_28 f = .opposed ↔ Opposed check_45418695b22d_28 f :=
  opposed_iff _ _
example : probes check_45418695b22d_28 =
    (.aligned, .opposed, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《湖南省实施《中华人民共和国矿山安全法》办法》
https://flk.npc.gov.cn/detail?id=ff8081817bc08d43017bc2e92c2f00e3
原文节选
第七条（节选）　修改或者变更设计文件涉及生产安全的，必须经原批准机关和矿山安全生产监督管理部门同意。
条件义务
-/
def check_fd41d37ee818_7 : Clause := .duty "修改或者变更设计文件涉及生产安全的" "" "经原批准机关和矿山安全生产监督管理部门同意"
theorem rule_fd41d37ee818_7 (f : Key → Fact) :
    evaluate check_fd41d37ee818_7 f = .opposed ↔ Opposed check_fd41d37ee818_7 f :=
  opposed_iff _ _
example : probes check_fd41d37ee818_7 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《湖南省实施《中华人民共和国矿山安全法》办法》
https://flk.npc.gov.cn/detail?id=ff8081817bc08d43017bc2e92c2f00e3
原文节选
第十四条（节选）　经检测、检验不符合安全要求的，企业必须及时处理。
条件义务
-/
def check_fd41d37ee818_14 : Clause := .duty "经检测、检验不符合安全要求的" "企业" "及时处理"
theorem rule_fd41d37ee818_14 (f : Key → Fact) :
    evaluate check_fd41d37ee818_14 f = .opposed ↔ Opposed check_fd41d37ee818_14 f :=
  opposed_iff _ _
example : probes check_fd41d37ee818_14 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《湖南省实施《中华人民共和国突发事件应对法》办法》
https://flk.npc.gov.cn/detail?id=ff80808175265dd40176938f6b721774
原文节选
第三十六条（节选）　有关人民政府及其部门应当及时返还在突发事件应对工作中征用单位和个人的财产，并按照有关规定给予补偿。
并列义务
-/
def check_29affa43c86a_36 : Clause := .both "有关人民政府及其部门" "及时返还在突发事件应对工作中征用单位和个人的财产" "按照有关规定给予补偿"
theorem rule_29affa43c86a_36 (f : Key → Fact) :
    evaluate check_29affa43c86a_36 f = .opposed ↔ Opposed check_29affa43c86a_36 f :=
  opposed_iff _ _
example : probes check_29affa43c86a_36 =
    (.aligned, .opposed, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《湖南省实施《中华人民共和国突发事件应对法》办法》
https://flk.npc.gov.cn/detail?id=ff80808175265dd40176938f6b721774
原文节选
第四十三条（节选）　县级以上人民政府及其有关部门、乡镇人民政府、街道办事处、村(居)民委员会应当向社会公开抢险救灾、救济、社会捐助等款物的管理、分配和使用等情况，并接受有关部门的审计和监督。
并列义务
-/
def check_29affa43c86a_43 : Clause := .both "县级以上人民政府及其有关部门、乡镇人民政府、街道办事处、村(居)民委员会" "向社会公开抢险救灾、救济、社会捐助等款物的管理、分配和使用等情况" "接受有关部门的审计和监督"
theorem rule_29affa43c86a_43 (f : Key → Fact) :
    evaluate check_29affa43c86a_43 f = .opposed ↔ Opposed check_29affa43c86a_43 f :=
  opposed_iff _ _
example : probes check_29affa43c86a_43 =
    (.aligned, .opposed, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《湖南省实施《中华人民共和国老年人权益保障法》办法》
https://flk.npc.gov.cn/detail?id=ff8081817bc08c03017bc2edaf4a00eb
原文节选
第十七条（节选）　老城区和已建成住宅区无养老服务设施或者现有设施未达到配套标准的，应当通过购置、置换、租赁等方式予以完善。
条件义务
-/
def check_7771e2965c12_17 : Clause := .duty "老城区和已建成住宅区无养老服务设施或者现有设施未达到配套标准的" "" "通过购置、置换、租赁等方式予以完善"
theorem rule_7771e2965c12_17 (f : Key → Fact) :
    evaluate check_7771e2965c12_17 f = .opposed ↔ Opposed check_7771e2965c12_17 f :=
  opposed_iff _ _
example : probes check_7771e2965c12_17 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《湖南省实施《中华人民共和国道路交通安全法》办法》
https://flk.npc.gov.cn/detail?id=ff80808175265dd40176b17278082f91
原文节选
第八条（节选）　尚未登记的机动车需要临时上道路行驶的，应当申请临时通行号牌。
条件义务
-/
def check_bd2f37a387fe_8 : Clause := .duty "尚未登记的机动车需要临时上道路行驶的" "" "申请临时通行号牌"
theorem rule_bd2f37a387fe_8 (f : Key → Fact) :
    evaluate check_bd2f37a387fe_8 f = .opposed ↔ Opposed check_bd2f37a387fe_8 f :=
  opposed_iff _ _
example : probes check_bd2f37a387fe_8 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《湖南省实施《中华人民共和国道路交通安全法》办法》
https://flk.npc.gov.cn/detail?id=ff80808175265dd40176b17278082f91
原文节选
第十三条（节选）　公安机关交通管理部门及其交通警察发现机动车有未处理的违法行为记录的，应当按照车辆管理档案中记录的联系方式及时告知机动车所有人。
条件义务
-/
def check_bd2f37a387fe_13 : Clause := .duty "公安机关交通管理部门及其交通警察发现机动车有未处理的违法行为记录的" "" "按照车辆管理档案中记录的联系方式及时告知机动车所有人"
theorem rule_bd2f37a387fe_13 (f : Key → Fact) :
    evaluate check_bd2f37a387fe_13 f = .opposed ↔ Opposed check_bd2f37a387fe_13 f :=
  opposed_iff _ _
example : probes check_bd2f37a387fe_13 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《湖南省实施《中华人民共和国道路交通安全法》办法》
https://flk.npc.gov.cn/detail?id=ff80808175265dd40176b17278082f91
原文节选
第十五条（节选）　申请非机动车登记的，应当提交车辆来历证明、整车出厂合格证明、所有人身份证明。
条件义务
-/
def check_bd2f37a387fe_15 : Clause := .duty "申请非机动车登记的" "" "提交车辆来历证明、整车出厂合格证明、所有人身份证明"
theorem rule_bd2f37a387fe_15 (f : Key → Fact) :
    evaluate check_bd2f37a387fe_15 f = .opposed ↔ Opposed check_bd2f37a387fe_15 f :=
  opposed_iff _ _
example : probes check_bd2f37a387fe_15 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《湖南省实施《中华人民共和国道路交通安全法》办法》
https://flk.npc.gov.cn/detail?id=ff80808175265dd40176b17278082f91
原文节选
第十九条（节选）　在城市道路两侧增设或者封闭平面交叉口、机动车通道、机动车出入口的，应当征得住房和城乡建设部门和公安机关交通管理部门同意。
条件义务
-/
def check_bd2f37a387fe_19 : Clause := .duty "在城市道路两侧增设或者封闭平面交叉口、机动车通道、机动车出入口的" "" "征得住房和城乡建设部门和公安机关交通管理部门同意"
theorem rule_bd2f37a387fe_19 (f : Key → Fact) :
    evaluate check_bd2f37a387fe_19 f = .opposed ↔ Opposed check_bd2f37a387fe_19 f :=
  opposed_iff _ _
example : probes check_bd2f37a387fe_19 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《湖南省实施《中华人民共和国高等教育法》办法》
https://flk.npc.gov.cn/detail?id=ff808081752b7d430176b67a7e1d43ce
原文节选
第十四条（节选）　高等学校应当招收符合国家规定录取标准的残疾学生入学，并在学习、生活等方面为残疾学生提供便利。
并列义务
-/
def check_d743c0f69e36_14 : Clause := .both "高等学校" "招收符合国家规定录取标准的残疾学生入学" "在学习、生活等方面为残疾学生提供便利"
theorem rule_d743c0f69e36_14 (f : Key → Fact) :
    evaluate check_d743c0f69e36_14 f = .opposed ↔ Opposed check_d743c0f69e36_14 f :=
  opposed_iff _ _
example : probes check_d743c0f69e36_14 =
    (.aligned, .opposed, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《湖南省崀山风景名胜区保护条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d43017693742bcd23df
原文节选
第九条（节选）　新宁县人民政府应当将各保护区的范围向社会公布，并在各保护区边界线设立界址、标牌。
并列义务
-/
def check_a7a7aa1d3ac1_9 : Clause := .both "新宁县人民政府" "将各保护区的范围向社会公布" "在各保护区边界线设立界址、标牌"
theorem rule_a7a7aa1d3ac1_9 (f : Key → Fact) :
    evaluate check_a7a7aa1d3ac1_9 f = .opposed ↔ Opposed check_a7a7aa1d3ac1_9 f :=
  opposed_iff _ _
example : probes check_a7a7aa1d3ac1_9 =
    (.aligned, .opposed, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《湖南省工会劳动法律监督条例》
https://flk.npc.gov.cn/detail?id=ff8081818364d90301838826085062b5
原文节选
第十三条（节选）　监督事项与本人或者其近亲属有利害关系的，应当回避。
条件义务
-/
def check_e849a244c811_13 : Clause := .duty "监督事项与本人或者其近亲属有利害关系的" "" "回避"
theorem rule_e849a244c811_13 (f : Key → Fact) :
    evaluate check_e849a244c811_13 f = .opposed ↔ Opposed check_e849a244c811_13 f :=
  opposed_iff _ _
example : probes check_e849a244c811_13 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《湖南省建筑市场管理条例》
https://flk.npc.gov.cn/detail?id=ff80818188d322d50189069b23b644c8
原文节选
第七条（节选）　住房和城乡建设行政管理部门和其他有关部门应当及时查处，并对检举、揭发有功人员给予奖励。
并列义务
-/
def check_67368b9b6757_7 : Clause := .both "住房和城乡建设行政管理部门和其他有关部门" "及时查处" "对检举、揭发有功人员给予奖励"
theorem rule_67368b9b6757_7 (f : Key → Fact) :
    evaluate check_67368b9b6757_7 f = .opposed ↔ Opposed check_67368b9b6757_7 f :=
  opposed_iff _ _
example : probes check_67368b9b6757_7 =
    (.aligned, .opposed, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《湖南省建筑市场管理条例》
https://flk.npc.gov.cn/detail?id=ff80818188d322d50189069b23b644c8
原文节选
第八条（节选）　从事建设工程勘察、设计、施工、质量试验检测、监理的，应当向住房和城乡建设行政管理部门申请领取相应的工程建设资质等级证书。
条件义务
-/
def check_67368b9b6757_8 : Clause := .duty "从事建设工程勘察、设计、施工、质量试验检测、监理的" "" "向住房和城乡建设行政管理部门申请领取相应的工程建设资质等级证书"
theorem rule_67368b9b6757_8 (f : Key → Fact) :
    evaluate check_67368b9b6757_8 f = .opposed ↔ Opposed check_67368b9b6757_8 f :=
  opposed_iff _ _
example : probes check_67368b9b6757_8 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《湖南省建筑市场管理条例》
https://flk.npc.gov.cn/detail?id=ff80818188d322d50189069b23b644c8
原文节选
第九条（节选）　省外(含境外)工程建设单位来本省行政区域内承揽建设工程业务的，应当按照国家规定向省住房和城乡建设行政管理部门或者其委托的机构申请登记。
条件义务
-/
def check_67368b9b6757_9 : Clause := .duty "省外(含境外)工程建设单位来本省行政区域内承揽建设工程业务的" "" "按照国家规定向省住房和城乡建设行政管理部门或者其委托的机构申请登记"
theorem rule_67368b9b6757_9 (f : Key → Fact) :
    evaluate check_67368b9b6757_9 f = .opposed ↔ Opposed check_67368b9b6757_9 f :=
  opposed_iff _ _
example : probes check_67368b9b6757_9 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《湖南省建筑市场管理条例》
https://flk.npc.gov.cn/detail?id=ff80818188d322d50189069b23b644c8
原文节选
第十六条（节选）　工程项目按照招标投标管理规定属于招标范围的，必须实行招标。
条件义务
-/
def check_67368b9b6757_16 : Clause := .duty "工程项目按照招标投标管理规定属于招标范围的" "" "实行招标"
theorem rule_67368b9b6757_16 (f : Key → Fact) :
    evaluate check_67368b9b6757_16 f = .opposed ↔ Opposed check_67368b9b6757_16 f :=
  opposed_iff _ _
example : probes check_67368b9b6757_16 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《湖南省建筑市场管理条例》
https://flk.npc.gov.cn/detail?id=ff80818188d322d50189069b23b644c8
原文节选
第十七条（节选）　在省级以上部门立项的，建设单位应当向项目所在地设区的市、自治州住房和城乡建设行政管理部门申请办理工程报建手续。
条件义务
-/
def check_67368b9b6757_17 : Clause := .duty "在省级以上部门立项的" "建设单位" "向项目所在地设区的市、自治州住房和城乡建设行政管理部门申请办理工程报建手续"
theorem rule_67368b9b6757_17 (f : Key → Fact) :
    evaluate check_67368b9b6757_17 f = .opposed ↔ Opposed check_67368b9b6757_17 f :=
  opposed_iff _ _
example : probes check_67368b9b6757_17 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《湖南省建设工程勘察设计管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128816b993aa7
原文节选
第八条（节选）　勘察设计单位必须按照国家规定向住房和城乡建设主管部门申领勘察资质证书、设计资质证书，并向工商行政管理部门申请办理工商注册登记。
并列义务
-/
def check_3a45e4edce13_8 : Clause := .both "勘察设计单位" "按照国家规定向住房和城乡建设主管部门申领勘察资质证书、设计资质证书" "向工商行政管理部门申请办理工商注册登记"
theorem rule_3a45e4edce13_8 (f : Key → Fact) :
    evaluate check_3a45e4edce13_8 f = .opposed ↔ Opposed check_3a45e4edce13_8 f :=
  opposed_iff _ _
example : probes check_3a45e4edce13_8 =
    (.aligned, .opposed, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《湖南省建设工程监理条例》
https://flk.npc.gov.cn/detail?id=ff80818188c8b06b0189069c100353b1
原文节选
第九条（节选）　取得监理工程师资格证书但未经注册的，不得以监理工程师的名义从事监理工作。
条件禁止
-/
def check_abcd02e455d4_9 : Clause := .ban "取得监理工程师资格证书但未经注册的" "" "以监理工程师的名义从事监理工作"
theorem rule_abcd02e455d4_9 (f : Key → Fact) :
    evaluate check_abcd02e455d4_9 f = .opposed ↔ Opposed check_abcd02e455d4_9 f :=
  opposed_iff _ _
example : probes check_abcd02e455d4_9 =
    (.opposed, .aligned, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《湖南省建设工程监理条例》
https://flk.npc.gov.cn/detail?id=ff80818188c8b06b0189069c100353b1
原文节选
第二十九条（节选）　监理工程师发现工程设计不符合建设工程质量标准、设计规范或者合同约定的质量要求的，应当报告项目法人要求设计单位改正。
条件义务
-/
def check_abcd02e455d4_29 : Clause := .duty "监理工程师发现工程设计不符合建设工程质量标准、设计规范或者合同约定的质量要求的" "" "报告项目法人要求设计单位改正"
theorem rule_abcd02e455d4_29 (f : Key → Fact) :
    evaluate check_abcd02e455d4_29 f = .opposed ↔ Opposed check_abcd02e455d4_29 f :=
  opposed_iff _ _
example : probes check_abcd02e455d4_29 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《湖南省建设工程质量和安全生产管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128307b3f7403
原文节选
第十条（节选）　建设单位对同一建设工程分项发包的，必须依法分别取得施工许可证。
条件义务
-/
def check_c7d028f60503_10 : Clause := .duty "建设单位对同一建设工程分项发包的" "" "依法分别取得施工许可证"
theorem rule_c7d028f60503_10 (f : Key → Fact) :
    evaluate check_c7d028f60503_10 f = .opposed ↔ Opposed check_c7d028f60503_10 f :=
  opposed_iff _ _
example : probes check_c7d028f60503_10 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《湖南省建设工程质量和安全生产管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128307b3f7403
原文节选
第二十五条（节选）　施工单位施工可能造成毗邻建（构）筑物和地下管线等损害的，应当采取专项防护措施。
条件义务
-/
def check_c7d028f60503_25 : Clause := .duty "施工单位施工可能造成毗邻建（构）筑物和地下管线等损害的" "" "采取专项防护措施"
theorem rule_c7d028f60503_25 (f : Key → Fact) :
    evaluate check_c7d028f60503_25 f = .opposed ↔ Opposed check_c7d028f60503_25 f :=
  opposed_iff _ _
example : probes check_c7d028f60503_25 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《湖南省征兵工作条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161287629c63413
原文节选
第十七条（节选）　经抽查合格率低于百分之九十五的，应当对体格检查合格人员全部进行复查。
条件义务
-/
def check_aee67845f267_17 : Clause := .duty "经抽查合格率低于百分之九十五的" "" "对体格检查合格人员全部进行复查"
theorem rule_aee67845f267_17 (f : Key → Fact) :
    evaluate check_aee67845f267_17 f = .opposed ↔ Opposed check_aee67845f267_17 f :=
  opposed_iff _ _
example : probes check_aee67845f267_17 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《湖南省征兵工作条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161287629c63413
原文节选
第三十六条（节选）　义务兵入伍前是全日制高等学校学生的，原就读学校应当保留其学籍至退役后一年。
条件义务
-/
def check_aee67845f267_36 : Clause := .duty "义务兵入伍前是全日制高等学校学生的" "原就读学校" "保留其学籍至退役后一年"
theorem rule_aee67845f267_36 (f : Key → Fact) :
    evaluate check_aee67845f267_36 f = .opposed ↔ Opposed check_aee67845f267_36 f :=
  opposed_iff _ _
example : probes check_aee67845f267_36 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《湖南省扶持革命老区发展条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612826770f6902
原文节选
第七条（节选）　省、设区的市、自治州人民政府应当在财政预算中安排扶持革命老区发展的专项资金，并根据财政经常性收入增长逐年增加。
并列义务
-/
def check_6e03cfe2ca23_7 : Clause := .both "省、设区的市、自治州人民政府" "在财政预算中安排扶持革命老区发展的专项资金" "根据财政经常性收入增长逐年增加"
theorem rule_6e03cfe2ca23_7 (f : Key → Fact) :
    evaluate check_6e03cfe2ca23_7 f = .opposed ↔ Opposed check_6e03cfe2ca23_7 f :=
  opposed_iff _ _
example : probes check_6e03cfe2ca23_7 =
    (.aligned, .opposed, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《湖南省政府投资建设工程造价管理若干规定》
https://flk.npc.gov.cn/detail?id=ff8081818fe2c82301900679b9256bc6
原文节选
第七条（节选）　建设单位、施工单位应当按照合同约定及时支付工程款，并按照国家相关规定足额支付合同用工人员工资。
并列义务
-/
def check_e135cb7ebf43_7 : Clause := .both "建设单位、施工单位" "按照合同约定及时支付工程款" "按照国家相关规定足额支付合同用工人员工资"
theorem rule_e135cb7ebf43_7 (f : Key → Fact) :
    evaluate check_e135cb7ebf43_7 f = .opposed ↔ Opposed check_e135cb7ebf43_7 f :=
  opposed_iff _ _
example : probes check_e135cb7ebf43_7 =
    (.aligned, .opposed, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《湖南省教育督导条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612810a749510c
原文节选
第十五条（节选）　教育督导人员与被督导单位有直接利害关系的，应当回避。
条件义务
-/
def check_af5d1b19f8e4_15 : Clause := .duty "教育督导人员与被督导单位有直接利害关系的" "" "回避"
theorem rule_af5d1b19f8e4_15 (f : Key → Fact) :
    evaluate check_af5d1b19f8e4_15 f = .opposed ↔ Opposed check_af5d1b19f8e4_15 f :=
  opposed_iff _ _
example : probes check_af5d1b19f8e4_15 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《湖南省无障碍环境建设若干规定》
https://flk.npc.gov.cn/detail?id=ff8081819878641401987ea3d78c3823
原文节选
第十二条（节选）　因城市建设、重大社会公益活动等特殊情况需要临时占用城市道路的，应当避免占用盲道等无障碍设施。
条件义务
-/
def check_16f71831bde0_12 : Clause := .duty "因城市建设、重大社会公益活动等特殊情况需要临时占用城市道路的" "" "避免占用盲道等无障碍设施"
theorem rule_16f71831bde0_12 (f : Key → Fact) :
    evaluate check_16f71831bde0_12 f = .opposed ↔ Opposed check_16f71831bde0_12 f :=
  opposed_iff _ _
example : probes check_16f71831bde0_12 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《湖南省林业有害生物防治检疫条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a05c07de3c5ac8
原文节选
第十七条（节选）　从检疫性林业有害生物发生区域调入的，调入单位和个人所在地防治检疫机构应当复检。
条件义务
-/
def check_0dada6e1046a_17 : Clause := .duty "从检疫性林业有害生物发生区域调入的" "调入单位和个人所在地防治检疫机构" "复检"
theorem rule_0dada6e1046a_17 (f : Key → Fact) :
    evaluate check_0dada6e1046a_17 f = .opposed ↔ Opposed check_0dada6e1046a_17 f :=
  opposed_iff _ _
example : probes check_0dada6e1046a_17 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《湖南省林产品质量安全条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d4301769377192e240f
原文节选
第十三条（节选）　经检测不符合林产品质量安全标准的，不得出售。
条件禁止
-/
def check_476285bee129_13 : Clause := .ban "经检测不符合林产品质量安全标准的" "" "出售"
theorem rule_476285bee129_13 (f : Key → Fact) :
    evaluate check_476285bee129_13 f = .opposed ↔ Opposed check_476285bee129_13 f :=
  opposed_iff _ _
example : probes check_476285bee129_13 =
    (.opposed, .aligned, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《湖南省档案条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd494019afbb4b260509e
原文节选
第八条（节选）　不具备安全保管条件的，应当将档案交由乡镇人民政府、街道办事处代为保管。
条件义务
-/
def check_8a4430e6e9e7_8 : Clause := .duty "不具备安全保管条件的" "" "将档案交由乡镇人民政府、街道办事处代为保管"
theorem rule_8a4430e6e9e7_8 (f : Key → Fact) :
    evaluate check_8a4430e6e9e7_8 f = .opposed ↔ Opposed check_8a4430e6e9e7_8 f :=
  opposed_iff _ _
example : probes check_8a4430e6e9e7_8 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《湖南省档案条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd494019afbb4b260509e
原文节选
第十四条（节选）　机关、团体、企业事业单位以及其他组织应当加强对建设项目档案、科学技术研究档案、设备仪器档案、产品档案等科技档案的收集、整理和归档，并按照规定做好移交工作。
并列义务
-/
def check_8a4430e6e9e7_14 : Clause := .both "机关、团体、企业事业单位以及其他组织" "加强对建设项目档案、科学技术研究档案、设备仪器档案、产品档案等科技档案的收集、整理和归档" "按照规定做好移交工作"
theorem rule_8a4430e6e9e7_14 (f : Key → Fact) :
    evaluate check_8a4430e6e9e7_14 f = .opposed ↔ Opposed check_8a4430e6e9e7_14 f :=
  opposed_iff _ _
example : probes check_8a4430e6e9e7_14 =
    (.aligned, .opposed, .opposed, .actionPending, .outside, .scopePending) := by decide

end LocalLaw.Supplement

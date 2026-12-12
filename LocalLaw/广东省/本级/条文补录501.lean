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

/- 《广东省东江西江北江韩江流域水资源管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612858f6ed1855
原文节选
第十条（节选）　流域、区域规划经批准后，应当及时向社会公布。
阶段义务
-/
def check_7ddfa9096da2_10 : Clause := .duty "流域、区域规划经批准后" "" "及时向社会公布"
theorem rule_7ddfa9096da2_10 (f : Key → Fact) :
    evaluate check_7ddfa9096da2_10 f = .opposed ↔ Opposed check_7ddfa9096da2_10 f :=
  opposed_iff _ _
example : probes check_7ddfa9096da2_10 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《广东省人才发展条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb65c68cfd0167ba2b6c41254d
原文节选
第三十四条（节选）　各级人才工作相关主管部门制定人才认定标准时，应当将同行评价、市场评价和社会评价等纳入评价要素。
阶段义务
-/
def check_e065a9c9c60c_34 : Clause := .duty "各级人才工作相关主管部门制定人才认定标准时" "" "将同行评价、市场评价和社会评价等纳入评价要素"
theorem rule_e065a9c9c60c_34 (f : Key → Fact) :
    evaluate check_e065a9c9c60c_34 f = .opposed ↔ Opposed check_e065a9c9c60c_34 f :=
  opposed_iff _ _
example : probes check_e065a9c9c60c_34 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《广东省人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=ff8081817e9b236f017ee173276a5fc5
原文节选
第三十三条（节选）　财政经济委员会进行初步审查时，应当邀请省人民代表大会代表和有关专家参加。
阶段义务
-/
def check_716516e12e56_33 : Clause := .duty "财政经济委员会进行初步审查时" "" "邀请省人民代表大会代表和有关专家参加"
theorem rule_716516e12e56_33 (f : Key → Fact) :
    evaluate check_716516e12e56_33 f = .opposed ↔ Opposed check_716516e12e56_33 f :=
  opposed_iff _ _
example : probes check_716516e12e56_33 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《广东省保护公民举报条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128404e827fce
原文节选
第十三条（节选）　在举报人的人身安全受到威胁时，检查机关、公安部门必须给予法律保护。
阶段义务
-/
def check_faca61ffbb45_13 : Clause := .duty "在举报人的人身安全受到威胁时" "检查机关、公安部门" "给予法律保护"
theorem rule_faca61ffbb45_13 (f : Key → Fact) :
    evaluate check_faca61ffbb45_13 f = .opposed ↔ Opposed check_faca61ffbb45_13 f :=
  opposed_iff _ _
example : probes check_faca61ffbb45_13 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《广东省保护公民举报条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128404e827fce
原文节选
第十六条（节选）　在违纪、违法和犯罪事实未核实之前，不得对被举报人的名誉和工作造成不良影响。
阶段禁止
-/
def check_faca61ffbb45_16 : Clause := .ban "在违纪、违法和犯罪事实未核实之前" "" "对被举报人的名誉和工作造成不良影响"
theorem rule_faca61ffbb45_16 (f : Key → Fact) :
    evaluate check_faca61ffbb45_16 f = .opposed ↔ Opposed check_faca61ffbb45_16 f :=
  opposed_iff _ _
example : probes check_faca61ffbb45_16 =
    (.opposed, .aligned, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《广东省公路条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24df58018c5d2c313532d3
原文节选
第十九条（节选）　公路监督检查人员进行超限运输检查时，应当确保公路安全和畅通。
阶段义务
-/
def check_98c9515980b5_19 : Clause := .duty "公路监督检查人员进行超限运输检查时" "" "确保公路安全和畅通"
theorem rule_98c9515980b5_19 (f : Key → Fact) :
    evaluate check_98c9515980b5_19 f = .opposed ↔ Opposed check_98c9515980b5_19 f :=
  opposed_iff _ _
example : probes check_98c9515980b5_19 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《广东省养老服务条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba65c68cf70167f90762126a4a
原文节选
第十一条（节选）　养老服务设施竣工验收时，住房城乡建设行政主管部门和建设单位应当征求所在地民政部门的意见。
阶段义务
-/
def check_5097f06455cc_11 : Clause := .duty "养老服务设施竣工验收时" "住房城乡建设行政主管部门和建设单位" "征求所在地民政部门的意见"
theorem rule_5097f06455cc_11 (f : Key → Fact) :
    evaluate check_5097f06455cc_11 f = .opposed ↔ Opposed check_5097f06455cc_11 f :=
  opposed_iff _ _
example : probes check_5097f06455cc_11 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《广东省农业机械管理条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72c4f019a4905d0c1738f
原文节选
第二十二条（节选）　违章行为或者事故处理完毕后，应当及时将所扣证件归还当事人。
阶段义务
-/
def check_4180d4cc159d_22 : Clause := .duty "违章行为或者事故处理完毕后" "" "及时将所扣证件归还当事人"
theorem rule_4180d4cc159d_22 (f : Key → Fact) :
    evaluate check_4180d4cc159d_22 f = .opposed ↔ Opposed check_4180d4cc159d_22 f :=
  opposed_iff _ _
example : probes check_4180d4cc159d_22 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《广东省农村集体资产管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161285733a81686
原文节选
第三十五条（节选）　农村集体经济组织的主要负责人离任时，应当依照国家和省的有关规定接受离任审计。
阶段义务
-/
def check_4726bd58a5b3_35 : Clause := .duty "农村集体经济组织的主要负责人离任时" "" "依照国家和省的有关规定接受离任审计"
theorem rule_4726bd58a5b3_35 (f : Key → Fact) :
    evaluate check_4726bd58a5b3_35 f = .opposed ↔ Opposed check_4726bd58a5b3_35 f :=
  opposed_iff _ _
example : probes check_4726bd58a5b3_35 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《广东省制造业高质量发展促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818d6d7003018d73181204133c
原文节选
第三十二条（节选）　在推进旧工业区、旧厂房改造时，应当严格管控工业用地用途变更。
阶段义务
-/
def check_6c2d48c4bdde_32 : Clause := .duty "在推进旧工业区、旧厂房改造时" "" "严格管控工业用地用途变更"
theorem rule_6c2d48c4bdde_32 (f : Key → Fact) :
    evaluate check_6c2d48c4bdde_32 f = .opposed ↔ Opposed check_6c2d48c4bdde_32 f :=
  opposed_iff _ _
example : probes check_6c2d48c4bdde_32 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《广东省化妆品安全条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016a2a78a45700c1
原文节选
第二十二条（节选）　受委托方在分装过程中，不得改变化妆品半成品的配比、外观和特性。
阶段禁止
-/
def check_da649505dfcc_22 : Clause := .ban "受委托方在分装过程中" "" "改变化妆品半成品的配比、外观和特性"
theorem rule_da649505dfcc_22 (f : Key → Fact) :
    evaluate check_da649505dfcc_22 f = .opposed ↔ Opposed check_da649505dfcc_22 f :=
  opposed_iff _ _
example : probes check_da649505dfcc_22 =
    (.opposed, .aligned, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《广东省危险货物道路运输安全管理条例》
https://flk.npc.gov.cn/detail?id=ff808181900f8e94019010a5d4a607c0
原文节选
第十七条（节选）　危险货物道路运输企业聘用危险货物道路运输驾驶人员、押运人员时，应当在人员上岗前向地级以上市人民政府交通运输主管部门报送聘用人员的信息。
阶段义务
-/
def check_65a54c1eeb4b_17 : Clause := .duty "危险货物道路运输企业聘用危险货物道路运输驾驶人员、押运人员时" "" "在人员上岗前向地级以上市人民政府交通运输主管部门报送聘用人员的信息"
theorem rule_65a54c1eeb4b_17 (f : Key → Fact) :
    evaluate check_65a54c1eeb4b_17 f = .opposed ↔ Opposed check_65a54c1eeb4b_17 f :=
  opposed_iff _ _
example : probes check_65a54c1eeb4b_17 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《广东省司法鉴定管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817fd9859b01803bf2c1af4ee2
原文节选
第三十一条（节选）　司法鉴定机构接受鉴定委托后，应当指定本机构具有该鉴定事项执业资格的二名以上司法鉴定人进行鉴定。
阶段义务
-/
def check_30a0141263f9_31 : Clause := .duty "司法鉴定机构接受鉴定委托后" "" "指定本机构具有该鉴定事项执业资格的二名以上司法鉴定人进行鉴定"
theorem rule_30a0141263f9_31 (f : Key → Fact) :
    evaluate check_30a0141263f9_31 f = .opposed ↔ Opposed check_30a0141263f9_31 f :=
  opposed_iff _ _
example : probes check_30a0141263f9_31 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《广东省司法鉴定管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817fd9859b01803bf2c1af4ee2
原文节选
第五十二条（节选）　办案机关查询、复制相关鉴定档案时，应当出示工作单位函件和工作证件。
阶段义务
-/
def check_30a0141263f9_52 : Clause := .duty "办案机关查询、复制相关鉴定档案时" "" "出示工作单位函件和工作证件"
theorem rule_30a0141263f9_52 (f : Key → Fact) :
    evaluate check_30a0141263f9_52 f = .opposed ↔ Opposed check_30a0141263f9_52 f :=
  opposed_iff _ _
example : probes check_30a0141263f9_52 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《广东省各级人民代表大会代表建议、批评和意见办理规定》
https://flk.npc.gov.cn/detail?id=ff808081752b7d43017554c177482327
原文节选
第二十二条（节选）　主办单位答复代表时，应当向代表说明相关协办单位的办理意见。
阶段义务
-/
def check_80a74871a5b7_22 : Clause := .duty "主办单位答复代表时" "" "向代表说明相关协办单位的办理意见"
theorem rule_80a74871a5b7_22 (f : Key → Fact) :
    evaluate check_80a74871a5b7_22 f = .opposed ↔ Opposed check_80a74871a5b7_22 f :=
  opposed_iff _ _
example : probes check_80a74871a5b7_22 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《广东省各级人民代表大会常务委员会规范性文件备案审查条例》
https://flk.npc.gov.cn/detail?id=ff808181915044450191550208ce078e
原文节选
第七条（节选）　规范性文件审查工作完成后，各专门委员会、常务委员会工作机构应当按照规定将有关审查工作材料归档保存。
阶段义务
-/
def check_b392c501fc4c_7 : Clause := .duty "规范性文件审查工作完成后" "各专门委员会、常务委员会工作机构" "按照规定将有关审查工作材料归档保存"
theorem rule_b392c501fc4c_7 (f : Key → Fact) :
    evaluate check_b392c501fc4c_7 f = .opposed ↔ Opposed check_b392c501fc4c_7 f :=
  opposed_iff _ _
example : probes check_b392c501fc4c_7 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《广东省各级人民代表大会常务委员会讨论决定重大事项规定》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161289156234800
原文节选
第十条（节选）　人大常委会讨论、决定重大事项前，应当组织人大常委会组成人员、人大代表对有关工作进行视察或者专题调查研究。
阶段义务
-/
def check_5feec32a7dcd_10 : Clause := .duty "人大常委会讨论、决定重大事项前" "" "组织人大常委会组成人员、人大代表对有关工作进行视察或者专题调查研究"
theorem rule_5feec32a7dcd_10 (f : Key → Fact) :
    evaluate check_5feec32a7dcd_10 f = .opposed ↔ Opposed check_5feec32a7dcd_10 f :=
  opposed_iff _ _
example : probes check_5feec32a7dcd_10 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《广东省各级人民代表大会选举实施细则》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612846d5c605f2
原文节选
第二十九条（节选）　预选投票结束后，应当公开计票并公告各代表候选人的得票情况。
阶段义务
-/
def check_de57a38d7235_29 : Clause := .duty "预选投票结束后" "" "公开计票并公告各代表候选人的得票情况"
theorem rule_de57a38d7235_29 (f : Key → Fact) :
    evaluate check_de57a38d7235_29 f = .opposed ↔ Opposed check_de57a38d7235_29 f :=
  opposed_iff _ _
example : probes check_de57a38d7235_29 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《广东省各级人民代表大会选举实施细则》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612846d5c605f2
原文节选
第三十一条（节选）　正式代表候选人名单公布之后，选举委员会应当向选民介绍代表候选人的情况。
阶段义务
-/
def check_de57a38d7235_31 : Clause := .duty "正式代表候选人名单公布之后" "选举委员会" "向选民介绍代表候选人的情况"
theorem rule_de57a38d7235_31 (f : Key → Fact) :
    evaluate check_de57a38d7235_31 f = .opposed ↔ Opposed check_de57a38d7235_31 f :=
  opposed_iff _ _
example : probes check_de57a38d7235_31 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《广东省各级人民代表大会选举实施细则》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612846d5c605f2
原文节选
第三十三条（节选）　不设区的市、市辖区、县、自治县、乡、民族乡、镇换届选举本级人民代表大会代表时，应当规定统一的选举日。
阶段义务
-/
def check_de57a38d7235_33 : Clause := .duty "不设区的市、市辖区、县、自治县、乡、民族乡、镇换届选举本级人民代表大会代表时" "" "规定统一的选举日"
theorem rule_de57a38d7235_33 (f : Key → Fact) :
    evaluate check_de57a38d7235_33 f = .opposed ↔ Opposed check_de57a38d7235_33 f :=
  opposed_iff _ _
example : probes check_de57a38d7235_33 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《广东省各级人民代表大会选举实施细则》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612846d5c605f2
原文节选
第三十九条（节选）　各级人民代表大会会议进行选举时，应当制定选举办法。
阶段义务
-/
def check_de57a38d7235_39 : Clause := .duty "各级人民代表大会会议进行选举时" "" "制定选举办法"
theorem rule_de57a38d7235_39 (f : Key → Fact) :
    evaluate check_de57a38d7235_39 f = .opposed ↔ Opposed check_de57a38d7235_39 f :=
  opposed_iff _ _
example : probes check_de57a38d7235_39 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《广东省商品房预售管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161284216cf0198
原文节选
第十九条（节选）　预售人发布预售广告时，应当已取得商品房预售许可证。
阶段义务
-/
def check_104061040fa4_19 : Clause := .duty "预售人发布预售广告时" "" "已取得商品房预售许可证"
theorem rule_104061040fa4_19 (f : Key → Fact) :
    evaluate check_104061040fa4_19 f = .opposed ↔ Opposed check_104061040fa4_19 f :=
  opposed_iff _ _
example : probes check_104061040fa4_19 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《广东省商品房预售管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161284216cf0198
原文节选
第二十八条（节选）　预售人向预购人交付预售的住宅商品房时，应当提供住宅质量保证书和住宅使用说明书。
阶段义务
-/
def check_104061040fa4_28 : Clause := .duty "预售人向预购人交付预售的住宅商品房时" "" "提供住宅质量保证书和住宅使用说明书"
theorem rule_104061040fa4_28 (f : Key → Fact) :
    evaluate check_104061040fa4_28 f = .opposed ↔ Opposed check_104061040fa4_28 f :=
  opposed_iff _ _
example : probes check_104061040fa4_28 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《广东省地方志工作条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb6200722a0164397ed569767b
原文节选
第十七条（节选）　志书、地方史、年鉴通过审查验收或者经过批准后，不得擅自修改。
阶段禁止
-/
def check_86e00acbdc40_17 : Clause := .ban "志书、地方史、年鉴通过审查验收或者经过批准后" "" "擅自修改"
theorem rule_86e00acbdc40_17 (f : Key → Fact) :
    evaluate check_86e00acbdc40_17 f = .opposed ↔ Opposed check_86e00acbdc40_17 f :=
  opposed_iff _ _
example : probes check_86e00acbdc40_17 =
    (.opposed, .aligned, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《广东省地方立法条例》
https://flk.npc.gov.cn/detail?id=ff8081818b288414018b37b0b2101ee0
原文节选
第十四条（节选）　立法建议项目列入省人民代表大会常务委员会立法规划和立法计划前，应当进行论证。
阶段义务
-/
def check_a9ef6a47ad76_14 : Clause := .duty "立法建议项目列入省人民代表大会常务委员会立法规划和立法计划前" "" "进行论证"
theorem rule_a9ef6a47ad76_14 (f : Key → Fact) :
    evaluate check_a9ef6a47ad76_14 f = .opposed ↔ Opposed check_a9ef6a47ad76_14 f :=
  opposed_iff _ _
example : probes check_a9ef6a47ad76_14 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《广东省地方立法条例》
https://flk.npc.gov.cn/detail?id=ff8081818b288414018b37b0b2101ee0
原文节选
第四十三条（节选）　省人民代表大会常务委员会收到提请审议的地方性法规案后，有关的专门委员会或者常务委员会工作机构应当提出审议意见或者初步审查意见。
阶段义务
-/
def check_a9ef6a47ad76_43 : Clause := .duty "省人民代表大会常务委员会收到提请审议的地方性法规案后" "有关的专门委员会或者常务委员会工作机构" "提出审议意见或者初步审查意见"
theorem rule_a9ef6a47ad76_43 (f : Key → Fact) :
    evaluate check_a9ef6a47ad76_43 f = .opposed ↔ Opposed check_a9ef6a47ad76_43 f :=
  opposed_iff _ _
example : probes check_a9ef6a47ad76_43 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《广东省地方立法条例》
https://flk.npc.gov.cn/detail?id=ff8081818b288414018b37b0b2101ee0
原文节选
第五十六条（节选）　专门委员会之间对法规草案的重要问题意见不一致时，应当向主任会议报告。
阶段义务
-/
def check_a9ef6a47ad76_56 : Clause := .duty "专门委员会之间对法规草案的重要问题意见不一致时" "" "向主任会议报告"
theorem rule_a9ef6a47ad76_56 (f : Key → Fact) :
    evaluate check_a9ef6a47ad76_56 f = .opposed ↔ Opposed check_a9ef6a47ad76_56 f :=
  opposed_iff _ _
example : probes check_a9ef6a47ad76_56 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《广东省地方立法条例》
https://flk.npc.gov.cn/detail?id=ff8081818b288414018b37b0b2101ee0
原文节选
第七十八条（节选）　设区的市的人民代表大会常务委员会编制年度立法计划时，应当加强与省人民代表大会有关的专门委员会和常务委员会工作机构的沟通。
阶段义务
-/
def check_a9ef6a47ad76_78 : Clause := .duty "设区的市的人民代表大会常务委员会编制年度立法计划时" "" "加强与省人民代表大会有关的专门委员会和常务委员会工作机构的沟通"
theorem rule_a9ef6a47ad76_78 (f : Key → Fact) :
    evaluate check_a9ef6a47ad76_78 f = .opposed ↔ Opposed check_a9ef6a47ad76_78 f :=
  opposed_iff _ _
example : probes check_a9ef6a47ad76_78 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《广东省城市控制性详细规划管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161284dfb370cb1
原文节选
第十二条（节选）　城市规划编制单位完成控制性详细规划草案后，应当报城市规划行政主管部门审查。
阶段义务
-/
def check_dca7ece526e2_12 : Clause := .duty "城市规划编制单位完成控制性详细规划草案后" "" "报城市规划行政主管部门审查"
theorem rule_dca7ece526e2_12 (f : Key → Fact) :
    evaluate check_dca7ece526e2_12 f = .opposed ↔ Opposed check_dca7ece526e2_12 f :=
  opposed_iff _ _
example : probes check_dca7ece526e2_12 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《广东省大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff808181a1cf000801a21098d5353a21
原文节选
第四十四条（节选）　非道路移动机械所有人或者使用人在进场施工时，应当建立非道路移动机械使用台账。
阶段义务
-/
def check_2365ca7868c5_44 : Clause := .duty "非道路移动机械所有人或者使用人在进场施工时" "" "建立非道路移动机械使用台账"
theorem rule_2365ca7868c5_44 (f : Key → Fact) :
    evaluate check_2365ca7868c5_44 f = .opposed ↔ Opposed check_2365ca7868c5_44 f :=
  opposed_iff _ _
example : probes check_2365ca7868c5_44 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《广东省学校安全条例》
https://flk.npc.gov.cn/detail?id=ff80808172082b32017217885fdd0a5a
原文节选
第五十二条（节选）　学校组织学生开展实验、体育、舞蹈、研学、社会实践等教育教学活动前，应当按照课程规范、教学大纲或者活动特点对学生进行特定活动的安全教育。
阶段义务
-/
def check_1f6be3fb7d81_52 : Clause := .duty "学校组织学生开展实验、体育、舞蹈、研学、社会实践等教育教学活动前" "" "按照课程规范、教学大纲或者活动特点对学生进行特定活动的安全教育"
theorem rule_1f6be3fb7d81_52 (f : Key → Fact) :
    evaluate check_1f6be3fb7d81_52 f = .opposed ↔ Opposed check_1f6be3fb7d81_52 f :=
  opposed_iff _ _
example : probes check_1f6be3fb7d81_52 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《广东省学校安全条例》
https://flk.npc.gov.cn/detail?id=ff80808172082b32017217885fdd0a5a
原文节选
第六十条（节选）　突发事件应急处置结束后，学校应当及时对学生进行心理辅导。
阶段义务
-/
def check_1f6be3fb7d81_60 : Clause := .duty "突发事件应急处置结束后" "学校" "及时对学生进行心理辅导"
theorem rule_1f6be3fb7d81_60 (f : Key → Fact) :
    evaluate check_1f6be3fb7d81_60 f = .opposed ↔ Opposed check_1f6be3fb7d81_60 f :=
  opposed_iff _ _
example : probes check_1f6be3fb7d81_60 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《广东省安全生产条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128928ec4492d
原文节选
第四十四条（节选）　事故调查组对事故原因和责任认定等不能取得一致意见时，应当根据调查组多数成员的意见作出结论性意见。
阶段义务
-/
def check_030df7071791_44 : Clause := .duty "事故调查组对事故原因和责任认定等不能取得一致意见时" "" "根据调查组多数成员的意见作出结论性意见"
theorem rule_030df7071791_44 (f : Key → Fact) :
    evaluate check_030df7071791_44 f = .opposed ↔ Opposed check_030df7071791_44 f :=
  opposed_iff _ _
example : probes check_030df7071791_44 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《广东省宗教事务条例》
https://flk.npc.gov.cn/detail?id=ff8081819b5e239c019b696903bf3a22
原文节选
第三十八条（节选）　涉及土地使用权变更或者转移时，不动产登记机构应当征求同级宗教事务部门的意见。
阶段义务
-/
def check_64a6d65d61f0_38 : Clause := .duty "涉及土地使用权变更或者转移时" "不动产登记机构" "征求同级宗教事务部门的意见"
theorem rule_64a6d65d61f0_38 (f : Key → Fact) :
    evaluate check_64a6d65d61f0_38 f = .opposed ↔ Opposed check_64a6d65d61f0_38 f :=
  opposed_iff _ _
example : probes check_64a6d65d61f0_38 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《广东省实施《中华人民共和国全国人民代表大会和地方各级人民代表大会代表法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819b5e239c019b69489f713855
原文节选
第十一条（节选）　采用无记名按表决器方式进行表决时，代表应当按表决器。
阶段义务
-/
def check_50cc24033005_11 : Clause := .duty "采用无记名按表决器方式进行表决时" "代表" "按表决器"
theorem rule_50cc24033005_11 (f : Key → Fact) :
    evaluate check_50cc24033005_11 f = .opposed ↔ Opposed check_50cc24033005_11 f :=
  opposed_iff _ _
example : probes check_50cc24033005_11 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《广东省实施《中华人民共和国城市居民委员会组织法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128371c4876a1
原文节选
第十一条（节选）　城建规划部门审核城市新区和改造旧城区规划时，应当监督建设单位按照城市规划要求的指标配套建设居民委员会办公用房。
阶段义务
-/
def check_abc328e3d9af_11 : Clause := .duty "城建规划部门审核城市新区和改造旧城区规划时" "" "监督建设单位按照城市规划要求的指标配套建设居民委员会办公用房"
theorem rule_abc328e3d9af_11 (f : Key → Fact) :
    evaluate check_abc328e3d9af_11 f = .opposed ↔ Opposed check_abc328e3d9af_11 f :=
  opposed_iff _ _
example : probes check_abc328e3d9af_11 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《广东省实施《中华人民共和国妇女权益保障法》办法》
https://flk.npc.gov.cn/detail?id=ff80818199e72c4f019a48e47fe1722c
原文节选
第三十三条（节选）　用人单位在录（聘）用女职工时，应当依法与其签订劳动（聘用）合同或者服务协议。
阶段义务
-/
def check_085a7ebd5578_33 : Clause := .duty "用人单位在录（聘）用女职工时" "" "依法与其签订劳动（聘用）合同或者服务协议"
theorem rule_085a7ebd5578_33 (f : Key → Fact) :
    evaluate check_085a7ebd5578_33 f = .opposed ↔ Opposed check_085a7ebd5578_33 f :=
  opposed_iff _ _
example : probes check_085a7ebd5578_33 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《广东省实施《中华人民共和国妇女权益保障法》办法》
https://flk.npc.gov.cn/detail?id=ff80818199e72c4f019a48e47fe1722c
原文节选
第三十四条（节选）　用人单位单方解除与女职工的劳动（聘用）合同、服务协议时，应当事先将理由通知工会。
阶段义务
-/
def check_085a7ebd5578_34 : Clause := .duty "用人单位单方解除与女职工的劳动（聘用）合同、服务协议时" "" "事先将理由通知工会"
theorem rule_085a7ebd5578_34 (f : Key → Fact) :
    evaluate check_085a7ebd5578_34 f = .opposed ↔ Opposed check_085a7ebd5578_34 f :=
  opposed_iff _ _
example : probes check_085a7ebd5578_34 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《广东省实施《中华人民共和国妇女权益保障法》办法》
https://flk.npc.gov.cn/detail?id=ff80818199e72c4f019a48e47fe1722c
原文节选
第五十条（节选）　夫妻离婚时，不得因女方劳动收入少或者无劳动收入等为由少分或者不分财产给女方。
阶段禁止
-/
def check_085a7ebd5578_50 : Clause := .ban "夫妻离婚时" "" "因女方劳动收入少或者无劳动收入等为由少分或者不分财产给女方"
theorem rule_085a7ebd5578_50 (f : Key → Fact) :
    evaluate check_085a7ebd5578_50 f = .opposed ↔ Opposed check_085a7ebd5578_50 f :=
  opposed_iff _ _
example : probes check_085a7ebd5578_50 =
    (.opposed, .aligned, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《广东省实施《中华人民共和国律师法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612828f72b6bc9
原文节选
第四十四条（节选）　律师接受犯罪嫌疑人、被告人委托期间或者解除委托后，不得接受同一案件或者未同案处理但实施的犯罪存在关联的其他犯罪嫌疑人、被告人的委托担任辩护人。
阶段禁止
-/
def check_3f7309f9e04f_44 : Clause := .ban "律师接受犯罪嫌疑人、被告人委托期间或者解除委托后" "" "接受同一案件或者未同案处理但实施的犯罪存在关联的其他犯罪嫌疑人、被告人的委托担任辩护人"
theorem rule_3f7309f9e04f_44 (f : Key → Fact) :
    evaluate check_3f7309f9e04f_44 f = .opposed ↔ Opposed check_3f7309f9e04f_44 f :=
  opposed_iff _ _
example : probes check_3f7309f9e04f_44 =
    (.opposed, .aligned, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《广东省实施《中华人民共和国村民委员会组织法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128401a4d7f99
原文节选
第三十四条（节选）　新一届村民委员会产生后，应当及时推选产生新一届村务监督委员会。
阶段义务
-/
def check_232e4e643036_34 : Clause := .duty "新一届村民委员会产生后" "" "及时推选产生新一届村务监督委员会"
theorem rule_232e4e643036_34 (f : Key → Fact) :
    evaluate check_232e4e643036_34 f = .opposed ↔ Opposed check_232e4e643036_34 f :=
  opposed_iff _ _
example : probes check_232e4e643036_34 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《广东省实施《中华人民共和国残疾人保障法》办法》
https://flk.npc.gov.cn/detail?id=2c90e5bb64fa8313016532bababa0184
原文节选
第六十四条（节选）　大型公共建设项目无障碍设施在建筑设计方案审批或者竣工验收时，有关行政主管部门和建设单位应当听取残疾人组织和残疾人代表的意见。
阶段义务
-/
def check_effc2d126e0f_64 : Clause := .duty "大型公共建设项目无障碍设施在建筑设计方案审批或者竣工验收时" "有关行政主管部门和建设单位" "听取残疾人组织和残疾人代表的意见"
theorem rule_effc2d126e0f_64 (f : Key → Fact) :
    evaluate check_effc2d126e0f_64 f = .opposed ↔ Opposed check_effc2d126e0f_64 f :=
  opposed_iff _ _
example : probes check_effc2d126e0f_64 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《广东省实施《中华人民共和国民办教育促进法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161284164fc00e3
原文节选
第十九条（节选）　实施义务教育的民办学校终止时，审批机关应当帮助安排受教育者继续就学。
阶段义务
-/
def check_3af66db4b8d8_19 : Clause := .duty "实施义务教育的民办学校终止时" "审批机关" "帮助安排受教育者继续就学"
theorem rule_3af66db4b8d8_19 (f : Key → Fact) :
    evaluate check_3af66db4b8d8_19 f = .opposed ↔ Opposed check_3af66db4b8d8_19 f :=
  opposed_iff _ _
example : probes check_3af66db4b8d8_19 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《广东省实施《中华人民共和国水法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612845fc670530
原文节选
第十四条（节选）　水资源规划批准后，批准机关应当按规定公开。
阶段义务
-/
def check_f60d1610963a_14 : Clause := .duty "水资源规划批准后" "批准机关" "按规定公开"
theorem rule_f60d1610963a_14 (f : Key → Fact) :
    evaluate check_f60d1610963a_14 f = .opposed ↔ Opposed check_f60d1610963a_14 f :=
  opposed_iff _ _
example : probes check_f60d1610963a_14 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《广东省实施《中华人民共和国水法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612845fc670530
原文节选
第十六条（节选）　上述规划和布局报请批准前，应当征求同级水行政主管部门的意见。
阶段义务
-/
def check_f60d1610963a_16 : Clause := .duty "上述规划和布局报请批准前" "" "征求同级水行政主管部门的意见"
theorem rule_f60d1610963a_16 (f : Key → Fact) :
    evaluate check_f60d1610963a_16 f = .opposed ↔ Opposed check_f60d1610963a_16 f :=
  opposed_iff _ _
example : probes check_f60d1610963a_16 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《广东省实施《中华人民共和国消费者权益保护法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819150444501915518dbd50834
原文节选
第四条（节选）　各级人民政府及其有关行政部门制定有关消费者权益的政策、规定时，应当通过在新闻媒体公布、召开听证会或者座谈会等形式听取消费者的意见和要求。
阶段义务
-/
def check_4b7ae1f89117_4 : Clause := .duty "各级人民政府及其有关行政部门制定有关消费者权益的政策、规定时" "" "通过在新闻媒体公布、召开听证会或者座谈会等形式听取消费者的意见和要求"
theorem rule_4b7ae1f89117_4 (f : Key → Fact) :
    evaluate check_4b7ae1f89117_4 f = .opposed ↔ Opposed check_4b7ae1f89117_4 f :=
  opposed_iff _ _
example : probes check_4b7ae1f89117_4 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《广东省实施《中华人民共和国消防法》办法》
https://flk.npc.gov.cn/detail?id=ff8081817fd9834101803bfff59559a0
原文节选
第十八条（节选）　公众聚集场所投入使用、营业前，建设单位或者使用单位应当依法向场所所在地的县级以上人民政府消防救援机构申请消防安全检查。
阶段义务
-/
def check_376e2d9f083a_18 : Clause := .duty "公众聚集场所投入使用、营业前" "建设单位或者使用单位" "依法向场所所在地的县级以上人民政府消防救援机构申请消防安全检查"
theorem rule_376e2d9f083a_18 (f : Key → Fact) :
    evaluate check_376e2d9f083a_18 f = .opposed ↔ Opposed check_376e2d9f083a_18 f :=
  opposed_iff _ _
example : probes check_376e2d9f083a_18 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《广东省实施《中华人民共和国消防法》办法》
https://flk.npc.gov.cn/detail?id=ff8081817fd9834101803bfff59559a0
原文节选
第三十三条（节选）　未经消防救援机构同意，任何单位和个人不得进入火灾扑救现场警戒范围。
批准或同意等前提
-/
def check_376e2d9f083a_33 : Clause := .ban "未经消防救援机构同意" "任何单位和个人" "进入火灾扑救现场警戒范围"
theorem rule_376e2d9f083a_33 (f : Key → Fact) :
    evaluate check_376e2d9f083a_33 f = .opposed ↔ Opposed check_376e2d9f083a_33 f :=
  opposed_iff _ _
example : probes check_376e2d9f083a_33 =
    (.opposed, .aligned, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《广东省工伤保险条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96a292396016b457b5cc91dc6
原文节选
第二十一条（节选）　职工发生工伤时，用人单位应当采取措施及时救治工伤职工。
阶段义务
-/
def check_bc79c915c2e6_21 : Clause := .duty "职工发生工伤时" "用人单位" "采取措施及时救治工伤职工"
theorem rule_bc79c915c2e6_21 (f : Key → Fact) :
    evaluate check_bc79c915c2e6_21 f = .opposed ↔ Opposed check_bc79c915c2e6_21 f :=
  opposed_iff _ _
example : probes check_bc79c915c2e6_21 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《广东省工资支付条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612845bb5c04fa
原文节选
第十七条（节选）　用人单位支付工资时，应当向劳动者提供其本人的工资清单。
阶段义务
-/
def check_f9550d03b971_17 : Clause := .duty "用人单位支付工资时" "" "向劳动者提供其本人的工资清单"
theorem rule_f9550d03b971_17 (f : Key → Fact) :
    evaluate check_f9550d03b971_17 f = .opposed ↔ Opposed check_f9550d03b971_17 f :=
  opposed_iff _ _
example : probes check_f9550d03b971_17 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《广东省工资支付条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612845bb5c04fa
原文节选
第十九条（节选）　劳动者依法享受法定休假日、年休假、探亲假、婚假、丧假、产假、看护假、计划生育假等假期期间，用人单位应当视同其正常劳动并支付正常工作时间的工资。
阶段义务
-/
def check_f9550d03b971_19 : Clause := .duty "劳动者依法享受法定休假日、年休假、探亲假、婚假、丧假、产假、看护假、计划生育假等假期期间" "用人单位" "视同其正常劳动并支付正常工作时间的工资"
theorem rule_f9550d03b971_19 (f : Key → Fact) :
    evaluate check_f9550d03b971_19 f = .opposed ↔ Opposed check_f9550d03b971_19 f :=
  opposed_iff _ _
example : probes check_f9550d03b971_19 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《广东省工资支付条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612845bb5c04fa
原文节选
第三十五条（节选）　建设单位申请施工许可证时，应当提供工资支付专用账户的开立等建设资金落实情况。
阶段义务
-/
def check_f9550d03b971_35 : Clause := .duty "建设单位申请施工许可证时" "" "提供工资支付专用账户的开立等建设资金落实情况"
theorem rule_f9550d03b971_35 (f : Key → Fact) :
    evaluate check_f9550d03b971_35 f = .opposed ↔ Opposed check_f9550d03b971_35 f :=
  opposed_iff _ _
example : probes check_f9550d03b971_35 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《广东省市场监管条例》
https://flk.npc.gov.cn/detail?id=ff8081817ca25a70017ca5d4e60c08c6
原文节选
第十七条（节选）　监管部门实施市场准入行政许可时，不得违法增减条件和程序。
阶段禁止
-/
def check_4dc9ee201108_17 : Clause := .ban "监管部门实施市场准入行政许可时" "" "违法增减条件和程序"
theorem rule_4dc9ee201108_17 (f : Key → Fact) :
    evaluate check_4dc9ee201108_17 f = .opposed ↔ Opposed check_4dc9ee201108_17 f :=
  opposed_iff _ _
example : probes check_4dc9ee201108_17 =
    (.opposed, .aligned, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《广东省建设工程勘察设计管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819b5e239c019b696811f43a1e
原文节选
第十七条（节选）　建设工程项目施工图设计文件编制完成后，建设单位应当送施工图审查单位审查。
阶段义务
-/
def check_7dc95508f848_17 : Clause := .duty "建设工程项目施工图设计文件编制完成后" "建设单位" "送施工图审查单位审查"
theorem rule_7dc95508f848_17 (f : Key → Fact) :
    evaluate check_7dc95508f848_17 f = .opposed ↔ Opposed check_7dc95508f848_17 f :=
  opposed_iff _ _
example : probes check_7dc95508f848_17 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《广东省建设工程质量管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24df58018c8f87054e733a
原文节选
第二十四条（节选）　建设工程竣工后，应当由建设单位组织勘察、设计、施工、监理等有关单位进行竣工验收。
阶段义务
-/
def check_fd2496bc8ea2_24 : Clause := .duty "建设工程竣工后" "" "由建设单位组织勘察、设计、施工、监理等有关单位进行竣工验收"
theorem rule_fd2496bc8ea2_24 (f : Key → Fact) :
    evaluate check_fd2496bc8ea2_24 f = .opposed ↔ Opposed check_fd2496bc8ea2_24 f :=
  opposed_iff _ _
example : probes check_fd2496bc8ea2_24 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《广东省建设工程质量管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24df58018c8f87054e733a
原文节选
第四十四条（节选）　接到举报、投诉后，应当及时、完整地进行记录并妥善保存。
阶段义务
-/
def check_fd2496bc8ea2_44 : Clause := .duty "接到举报、投诉后" "" "及时、完整地进行记录并妥善保存"
theorem rule_fd2496bc8ea2_44 (f : Key → Fact) :
    evaluate check_fd2496bc8ea2_44 f = .opposed ↔ Opposed check_fd2496bc8ea2_44 f :=
  opposed_iff _ _
example : probes check_fd2496bc8ea2_44 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《广东省征兵工作规定》
https://flk.npc.gov.cn/detail?id=ff8081819dba0be4019dd21d108c6829
原文节选
第二十一条（节选）　新兵起运时，有关地方人民政府应当组织欢送。
阶段义务
-/
def check_6d95c28e5955_21 : Clause := .duty "新兵起运时" "有关地方人民政府" "组织欢送"
theorem rule_6d95c28e5955_21 (f : Key → Fact) :
    evaluate check_6d95c28e5955_21 f = .opposed ↔ Opposed check_6d95c28e5955_21 f :=
  opposed_iff _ _
example : probes check_6d95c28e5955_21 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《广东省房地产开发经营条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d43017660b8c6b97752
原文节选
第二十二条（节选）　开发经营企业转让房屋及土地使用权时，应当依法缴纳税、费。
阶段义务
-/
def check_b412aa7e86aa_22 : Clause := .duty "开发经营企业转让房屋及土地使用权时" "" "依法缴纳税、费"
theorem rule_b412aa7e86aa_22 (f : Key → Fact) :
    evaluate check_b412aa7e86aa_22 f = .opposed ↔ Opposed check_b412aa7e86aa_22 f :=
  opposed_iff _ _
example : probes check_b412aa7e86aa_22 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《广东省房地产评估条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d4301766aaf47e07e87
原文节选
第十一条（节选）　委托合同签订后，房地产评估机构应当委派两名以上房地产评估专业人员办理。
阶段义务
-/
def check_975a2db0da3d_11 : Clause := .duty "委托合同签订后" "房地产评估机构" "委派两名以上房地产评估专业人员办理"
theorem rule_975a2db0da3d_11 (f : Key → Fact) :
    evaluate check_975a2db0da3d_11 f = .opposed ↔ Opposed check_975a2db0da3d_11 f :=
  opposed_iff _ _
example : probes check_975a2db0da3d_11 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《广东省房地产评估条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d4301766aaf47e07e87
原文节选
第十四条（节选）　房地产评估机构完成评估后，必须出具房地产评估报告书。
阶段义务
-/
def check_975a2db0da3d_14 : Clause := .duty "房地产评估机构完成评估后" "" "出具房地产评估报告书"
theorem rule_975a2db0da3d_14 (f : Key → Fact) :
    evaluate check_975a2db0da3d_14 f = .opposed ↔ Opposed check_975a2db0da3d_14 f :=
  opposed_iff _ _
example : probes check_975a2db0da3d_14 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《广东省政务服务数字化条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24e05b018c5d27703b1b96
原文节选
第十八条（节选）　申请人在线下办理业务时，政务服务机构不得强制要求申请人先到线上预约或者线上提交申请材料。
阶段禁止
-/
def check_dfc53b17879f_18 : Clause := .ban "申请人在线下办理业务时" "政务服务机构" "强制要求申请人先到线上预约或者线上提交申请材料"
theorem rule_dfc53b17879f_18 (f : Key → Fact) :
    evaluate check_dfc53b17879f_18 f = .opposed ↔ Opposed check_dfc53b17879f_18 f :=
  opposed_iff _ _
example : probes check_dfc53b17879f_18 =
    (.opposed, .aligned, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《广东省散居少数民族权益保障条例》
https://flk.npc.gov.cn/detail?id=ff808181842c261c0185055ab37e78eb
原文节选
第九条（节选）　散居少数民族公民合法权益受到侵害时，有关国家机关应当依法及时处理。
阶段义务
-/
def check_6476eff2df5f_9 : Clause := .duty "散居少数民族公民合法权益受到侵害时" "有关国家机关" "依法及时处理"
theorem rule_6476eff2df5f_9 (f : Key → Fact) :
    evaluate check_6476eff2df5f_9 f = .opposed ↔ Opposed check_6476eff2df5f_9 f :=
  opposed_iff _ _
example : probes check_6476eff2df5f_9 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《广东省旅游条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd40175642168d42f92
原文节选
第四十一条（节选）　旅游者接受相关组织或者机构的救助后，应当支付应由个人承担的费用。
阶段义务
-/
def check_42272f657f0e_41 : Clause := .duty "旅游者接受相关组织或者机构的救助后" "" "支付应由个人承担的费用"
theorem rule_42272f657f0e_41 (f : Key → Fact) :
    evaluate check_42272f657f0e_41 f = .opposed ↔ Opposed check_42272f657f0e_41 f :=
  opposed_iff _ _
example : probes check_42272f657f0e_41 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《广东省林木林地权属争议调解处理条例》
https://flk.npc.gov.cn/detail?id=ff8081818d6d9371018d73256c4111dd
原文节选
第十九条（节选）　林权争议解决后，应当将提存款项支付给确权后的相关权利人。
阶段义务
-/
def check_49b213a3db02_19 : Clause := .duty "林权争议解决后" "" "将提存款项支付给确权后的相关权利人"
theorem rule_49b213a3db02_19 (f : Key → Fact) :
    evaluate check_49b213a3db02_19 f = .opposed ↔ Opposed check_49b213a3db02_19 f :=
  opposed_iff _ _
example : probes check_49b213a3db02_19 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《广东省森林保护管理条例》
https://flk.npc.gov.cn/detail?id=ff808181889567210188c1f333ec3439
原文节选
第五十四条（节选）　有关部门在办理建设项目选址、施工手续时，应当征求古树名木主管部门的意见。
阶段义务
-/
def check_3dc273cf44ae_54 : Clause := .duty "有关部门在办理建设项目选址、施工手续时" "" "征求古树名木主管部门的意见"
theorem rule_3dc273cf44ae_54 (f : Key → Fact) :
    evaluate check_3dc273cf44ae_54 f = .opposed ↔ Opposed check_3dc273cf44ae_54 f :=
  opposed_iff _ _
example : probes check_3dc273cf44ae_54 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《广东省民用核设施核事故预防和应急管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819150415e0191550f4b5a0a92
原文节选
第十六条（节选）　核动力厂等重要民用核设施出现可能影响运行安全的情况时，电力调度单位应当保障核事故预防和应急的电力需要。
阶段义务
-/
def check_c7da45bb7b2d_16 : Clause := .duty "核动力厂等重要民用核设施出现可能影响运行安全的情况时" "电力调度单位" "保障核事故预防和应急的电力需要"
theorem rule_c7da45bb7b2d_16 (f : Key → Fact) :
    evaluate check_c7da45bb7b2d_16 f = .opposed ↔ Opposed check_c7da45bb7b2d_16 f :=
  opposed_iff _ _
example : probes check_c7da45bb7b2d_16 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《广东省民用核设施核事故预防和应急管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819150415e0191550f4b5a0a92
原文节选
第十八条（节选）　省人民政府核应急管理部门接到事故情况报告后，应当按照规定履行报告职责。
阶段义务
-/
def check_c7da45bb7b2d_18 : Clause := .duty "省人民政府核应急管理部门接到事故情况报告后" "" "按照规定履行报告职责"
theorem rule_c7da45bb7b2d_18 (f : Key → Fact) :
    evaluate check_c7da45bb7b2d_18 f = .opposed ↔ Opposed check_c7da45bb7b2d_18 f :=
  opposed_iff _ _
example : probes check_c7da45bb7b2d_18 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《广东省水产品质量安全条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ec4bd27202430
原文节选
第二十七条（节选）　需要冷藏保鲜的水产品贮存、运输时，应当配备冷藏设施。
阶段义务
-/
def check_60ca16bfb4cf_27 : Clause := .duty "需要冷藏保鲜的水产品贮存、运输时" "" "配备冷藏设施"
theorem rule_60ca16bfb4cf_27 (f : Key → Fact) :
    evaluate check_60ca16bfb4cf_27 f = .opposed ↔ Opposed check_60ca16bfb4cf_27 f :=
  opposed_iff _ _
example : probes check_60ca16bfb4cf_27 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《广东省水文条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612851baff1175
原文节选
第十一条（节选）　专用水文测站投入使用前，应当报省水文机构组织验收。
阶段义务
-/
def check_a1b48d54ba55_11 : Clause := .duty "专用水文测站投入使用前" "" "报省水文机构组织验收"
theorem rule_a1b48d54ba55_11 (f : Key → Fact) :
    evaluate check_a1b48d54ba55_11 f = .opposed ↔ Opposed check_a1b48d54ba55_11 f :=
  opposed_iff _ _
example : probes check_a1b48d54ba55_11 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《广东省水文条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612851baff1175
原文节选
第十八条（节选）　未经原审批机构批准，不得中止水文监测。
批准或同意等前提
-/
def check_a1b48d54ba55_18 : Clause := .ban "未经原审批机构批准" "" "中止水文监测"
theorem rule_a1b48d54ba55_18 (f : Key → Fact) :
    evaluate check_a1b48d54ba55_18 f = .opposed ↔ Opposed check_a1b48d54ba55_18 f :=
  opposed_iff _ _
example : probes check_a1b48d54ba55_18 =
    (.opposed, .aligned, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《广东省水污染防治条例》
https://flk.npc.gov.cn/detail?id=ff808181a1cf000801a210ab6a8d3b46
原文节选
第十三条（节选）　县级以上人民政府在制定国土空间规划时，应当统筹水生态环境保护规划的空间布局和需求。
阶段义务
-/
def check_fa0ffd2b5a0f_13 : Clause := .duty "县级以上人民政府在制定国土空间规划时" "" "统筹水生态环境保护规划的空间布局和需求"
theorem rule_fa0ffd2b5a0f_13 (f : Key → Fact) :
    evaluate check_fa0ffd2b5a0f_13 f = .opposed ↔ Opposed check_fa0ffd2b5a0f_13 f :=
  opposed_iff _ _
example : probes check_fa0ffd2b5a0f_13 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《广东省河口滩涂管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ec4a8f20222ed
原文节选
第三条（节选）　未经批准，任何单位和个人不得占用。
批准或同意等前提
-/
def check_1097b28602ee_3 : Clause := .ban "未经批准" "任何单位和个人" "占用"
theorem rule_1097b28602ee_3 (f : Key → Fact) :
    evaluate check_1097b28602ee_3 f = .opposed ↔ Opposed check_1097b28602ee_3 f :=
  opposed_iff _ _
example : probes check_1097b28602ee_3 =
    (.opposed, .aligned, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《广东省法治宣传教育条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb6200722a016310735fae40db
原文节选
第十二条（节选）　国家机关在处理教育、就业、医疗卫生、征地拆迁、食品安全、环境保护、安全生产、社会救助等社会热点难点问题过程中，应当面向管理、服务对象和社会公众开展法治宣传教育。
阶段义务
-/
def check_b7dbaa5b76f6_12 : Clause := .duty "国家机关在处理教育、就业、医疗卫生、征地拆迁、食品安全、环境保护、安全生产、社会救助等社会热点难点问题过程中" "" "面向管理、服务对象和社会公众开展法治宣传教育"
theorem rule_b7dbaa5b76f6_12 (f : Key → Fact) :
    evaluate check_b7dbaa5b76f6_12 f = .opposed ↔ Opposed check_b7dbaa5b76f6_12 f :=
  opposed_iff _ _
example : probes check_b7dbaa5b76f6_12 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《广东省流动人口服务管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816f21a161016f224028cc0312
原文节选
第十七条（节选）　换领新证时，应当交回原证。
阶段义务
-/
def check_a6d1dc385501_17 : Clause := .duty "换领新证时" "" "交回原证"
theorem rule_a6d1dc385501_17 (f : Key → Fact) :
    evaluate check_a6d1dc385501_17 f = .opposed ↔ Opposed check_a6d1dc385501_17 f :=
  opposed_iff _ _
example : probes check_a6d1dc385501_17 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《广东省海域使用管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817ca258e9017ca6fa12540ed1
原文节选
第二十一条（节选）　县级以上人民政府批准海域使用申请后，应当向社会公告。
阶段义务
-/
def check_fc170a2f30e4_21 : Clause := .duty "县级以上人民政府批准海域使用申请后" "" "向社会公告"
theorem rule_fc170a2f30e4_21 (f : Key → Fact) :
    evaluate check_fc170a2f30e4_21 f = .opposed ↔ Opposed check_fc170a2f30e4_21 f :=
  opposed_iff _ _
example : probes check_fc170a2f30e4_21 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《广东省港口管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161288d3a8d439f
原文节选
第二十条（节选）　客运船舶不能按时运输旅客时，港口经营人应当及时发布信息。
阶段义务
-/
def check_5cb5fa1f73a2_20 : Clause := .duty "客运船舶不能按时运输旅客时" "港口经营人" "及时发布信息"
theorem rule_5cb5fa1f73a2_20 (f : Key → Fact) :
    evaluate check_5cb5fa1f73a2_20 f = .opposed ↔ Opposed check_5cb5fa1f73a2_20 f :=
  opposed_iff _ _
example : probes check_5cb5fa1f73a2_20 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《广东省燃气管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818b288414018b37a417571de2
原文节选
第三十一条（节选）　建设工程开工前，建设单位应当向燃气管理部门以及其他有关部门、燃气经营者查明施工范围内地下及其他燃气设施的相关情况。
阶段义务
-/
def check_73217265eb57_31 : Clause := .duty "建设工程开工前" "建设单位" "向燃气管理部门以及其他有关部门、燃气经营者查明施工范围内地下及其他燃气设施的相关情况"
theorem rule_73217265eb57_31 (f : Key → Fact) :
    evaluate check_73217265eb57_31 f = .opposed ↔ Opposed check_73217265eb57_31 f :=
  opposed_iff _ _
example : probes check_73217265eb57_31 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《广东省爱国卫生工作条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb65c68cfd0167f8acdd9f6682
原文节选
第六十二条（节选）　爱国卫生义务监督员在进行监督检查时，应当佩戴标志或者出示证件。
阶段义务
-/
def check_27e71cb82a11_62 : Clause := .duty "爱国卫生义务监督员在进行监督检查时" "" "佩戴标志或者出示证件"
theorem rule_27e71cb82a11_62 (f : Key → Fact) :
    evaluate check_27e71cb82a11_62 f = .opposed ↔ Opposed check_27e71cb82a11_62 f :=
  opposed_iff _ _
example : probes check_27e71cb82a11_62 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《广东省物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24e05b018c5d2c34971bef
原文节选
第四十条（节选）　建设单位在交付物业前，应当对物业服务用房、共用场地、共用设施设备配置独立的水电气计量器具。
阶段义务
-/
def check_ed8512bba398_40 : Clause := .duty "建设单位在交付物业前" "" "对物业服务用房、共用场地、共用设施设备配置独立的水电气计量器具"
theorem rule_ed8512bba398_40 (f : Key → Fact) :
    evaluate check_ed8512bba398_40 f = .opposed ↔ Opposed check_ed8512bba398_40 f :=
  opposed_iff _ _
example : probes check_ed8512bba398_40 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《广东省物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24e05b018c5d2c34971bef
原文节选
第四十一条（节选）　建设单位出售物业时，不得承诺或者约定减免物业服务费用。
阶段禁止
-/
def check_ed8512bba398_41 : Clause := .ban "建设单位出售物业时" "" "承诺或者约定减免物业服务费用"
theorem rule_ed8512bba398_41 (f : Key → Fact) :
    evaluate check_ed8512bba398_41 f = .opposed ↔ Opposed check_ed8512bba398_41 f :=
  opposed_iff _ _
example : probes check_ed8512bba398_41 =
    (.opposed, .aligned, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《广东省物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24e05b018c5d2c34971bef
原文节选
第四十二条（节选）　物业服务企业承接物业时，应当对物业共用部位、共用设施设备进行查验。
阶段义务
-/
def check_ed8512bba398_42 : Clause := .duty "物业服务企业承接物业时" "" "对物业共用部位、共用设施设备进行查验"
theorem rule_ed8512bba398_42 (f : Key → Fact) :
    evaluate check_ed8512bba398_42 f = .opposed ↔ Opposed check_ed8512bba398_42 f :=
  opposed_iff _ _
example : probes check_ed8512bba398_42 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《广东省物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24e05b018c5d2c34971bef
原文节选
第五十六条（节选）　物业共用部位、共用设施设备维修、更新时，相关业主、物业使用人应当予以配合。
阶段义务
-/
def check_ed8512bba398_56 : Clause := .duty "物业共用部位、共用设施设备维修、更新时" "相关业主、物业使用人" "予以配合"
theorem rule_ed8512bba398_56 (f : Key → Fact) :
    evaluate check_ed8512bba398_56 f = .opposed ↔ Opposed check_ed8512bba398_56 f :=
  opposed_iff _ _
example : probes check_ed8512bba398_56 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《广东省生态环境教育条例》
https://flk.npc.gov.cn/detail?id=ff8081818b2884d0018b37aa90d11cd9
原文节选
第八条（节选）　在世界地球日、世界环境日、世界森林日、世界水日、世界海洋日和中国植树节、全国节能宣传周、全国低碳日等主题活动期间，各有关部门应当按照职责组织开展生态环境教育。
阶段义务
-/
def check_0e0f04755d60_8 : Clause := .duty "在世界地球日、世界环境日、世界森林日、世界水日、世界海洋日和中国植树节、全国节能宣传周、全国低碳日等主题活动期间" "各有关部门" "按照职责组织开展生态环境教育"
theorem rule_0e0f04755d60_8 (f : Key → Fact) :
    evaluate check_0e0f04755d60_8 f = .opposed ↔ Opposed check_0e0f04755d60_8 f :=
  opposed_iff _ _
example : probes check_0e0f04755d60_8 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《广东省盐业管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161285727161677
原文节选
第十四条（节选）　未经省盐业行政主管部门批准，任何单位和个人不得生产、印制、购销食盐包装袋和防伪碘盐标志。
批准或同意等前提
-/
def check_c7a0b5ac66f3_14 : Clause := .ban "未经省盐业行政主管部门批准" "任何单位和个人" "生产、印制、购销食盐包装袋和防伪碘盐标志"
theorem rule_c7a0b5ac66f3_14 (f : Key → Fact) :
    evaluate check_c7a0b5ac66f3_14 f = .opposed ↔ Opposed check_c7a0b5ac66f3_14 f :=
  opposed_iff _ _
example : probes check_c7a0b5ac66f3_14 =
    (.opposed, .aligned, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《广东省知识产权保护条例》
https://flk.npc.gov.cn/detail?id=ff8081817fd9859b01803bf7d1ab4f64
原文节选
第二十九条（节选）　市场主体在开展对外投资、参加展会、招商引资、产品或者技术进出口业务时，应当及时检索、查询有关国家、地区的相关知识产权情况。
阶段义务
-/
def check_8e1f04055e97_29 : Clause := .duty "市场主体在开展对外投资、参加展会、招商引资、产品或者技术进出口业务时" "" "及时检索、查询有关国家、地区的相关知识产权情况"
theorem rule_8e1f04055e97_29 (f : Key → Fact) :
    evaluate check_8e1f04055e97_29 f = .opposed ↔ Opposed check_8e1f04055e97_29 f :=
  opposed_iff _ _
example : probes check_8e1f04055e97_29 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《广东省社会保险基金监督条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161284c46b30b12
原文节选
第五十七条（节选）　社会保险行政部门发现本行政区域内发生隐匿、转移、侵占或者挪用社会保险基金等重大违反社会保险基金相关法律、法规问题时，应当按照规定及时向本级人民政府和上一级行政主管部门书面报告。
阶段义务
-/
def check_1f31acfacfe0_57 : Clause := .duty "社会保险行政部门发现本行政区域内发生隐匿、转移、侵占或者挪用社会保险基金等重大违反社会保险基金相关法律、法规问题时" "" "按照规定及时向本级人民政府和上一级行政主管部门书面报告"
theorem rule_1f31acfacfe0_57 (f : Key → Fact) :
    evaluate check_1f31acfacfe0_57 f = .opposed ↔ Opposed check_1f31acfacfe0_57 f :=
  opposed_iff _ _
example : probes check_1f31acfacfe0_57 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《广东省社会力量参与救灾促进条例》
https://flk.npc.gov.cn/detail?id=ff8080816f21a161016f224b796403b1
原文节选
第二十八条（节选）　应急管理等有关部门接受投诉、举报后，应当及时调查处理。
阶段义务
-/
def check_2602c837660d_28 : Clause := .duty "应急管理等有关部门接受投诉、举报后" "" "及时调查处理"
theorem rule_2602c837660d_28 (f : Key → Fact) :
    evaluate check_2602c837660d_28 f = .opposed ↔ Opposed check_2602c837660d_28 f :=
  opposed_iff _ _
example : probes check_2602c837660d_28 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《广东省社会救助条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd40175643832ae301d
原文节选
第四十八条（节选）　住房救助对象的住房因公共利益需要被征收或者征用时，应当按照国家和省的有关规定优先给予住房保障。
阶段义务
-/
def check_8df9b92c80c1_48 : Clause := .duty "住房救助对象的住房因公共利益需要被征收或者征用时" "" "按照国家和省的有关规定优先给予住房保障"
theorem rule_8df9b92c80c1_48 (f : Key → Fact) :
    evaluate check_8df9b92c80c1_48 f = .opposed ↔ Opposed check_8df9b92c80c1_48 f :=
  opposed_iff _ _
example : probes check_8df9b92c80c1_48 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《广东省突发公共卫生事件应急办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e62a4f2548
原文节选
第十九条（节选）　接到建议的人民政府作出是否启动应急实施预案的决定后，应当立即向省卫生行政主管部门和省人民政府报告。
阶段义务
-/
def check_e2a7e3873933_19 : Clause := .duty "接到建议的人民政府作出是否启动应急实施预案的决定后" "" "立即向省卫生行政主管部门和省人民政府报告"
theorem rule_e2a7e3873933_19 (f : Key → Fact) :
    evaluate check_e2a7e3873933_19 f = .opposed ↔ Opposed check_e2a7e3873933_19 f :=
  opposed_iff _ _
example : probes check_e2a7e3873933_19 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《广东省粮食安全保障条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72aa4019a48ec3178034d
原文节选
第二十四条（节选）　动用、调用政府粮食储备后，应当按照国家和省有关规定恢复储备库存。
阶段义务
-/
def check_456221371312_24 : Clause := .duty "动用、调用政府粮食储备后" "" "按照国家和省有关规定恢复储备库存"
theorem rule_456221371312_24 (f : Key → Fact) :
    evaluate check_456221371312_24 f = .opposed ↔ Opposed check_456221371312_24 f :=
  opposed_iff _ _
example : probes check_456221371312_24 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《广东省红十字会条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96a292396016a2a7ebaf900f4
原文节选
第十五条（节选）　未经授权，红十字会基层组织不得以红十字会名义开展募捐和接受捐赠。
批准或同意等前提
-/
def check_fc2036c8f60a_15 : Clause := .ban "未经授权" "红十字会基层组织" "以红十字会名义开展募捐和接受捐赠"
theorem rule_fc2036c8f60a_15 (f : Key → Fact) :
    evaluate check_fc2036c8f60a_15 f = .opposed ↔ Opposed check_fc2036c8f60a_15 f :=
  opposed_iff _ _
example : probes check_fc2036c8f60a_15 =
    (.opposed, .aligned, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《广东省行政机构设置和编制管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128575f6b16af
原文节选
第十三条（节选）　机构编制管理机关在确定行政机构的职责前，应当征求相关部门的意见。
阶段义务
-/
def check_1606ed57b61b_13 : Clause := .duty "机构编制管理机关在确定行政机构的职责前" "" "征求相关部门的意见"
theorem rule_1606ed57b61b_13 (f : Key → Fact) :
    evaluate check_1606ed57b61b_13 f = .opposed ↔ Opposed check_1606ed57b61b_13 f :=
  opposed_iff _ _
example : probes check_1606ed57b61b_13 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《广东省道路交通安全条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612845ce1f0503
原文节选
第二十五条（节选）　未经县级以上人民政府公安机关交通管理部门会同有关部门的许可，任何单位和个人不得占用道路从事非交通活动。
批准或同意等前提
-/
def check_9798e26ad56c_25 : Clause := .ban "未经县级以上人民政府公安机关交通管理部门会同有关部门的许可" "任何单位和个人" "占用道路从事非交通活动"
theorem rule_9798e26ad56c_25 (f : Key → Fact) :
    evaluate check_9798e26ad56c_25 f = .opposed ↔ Opposed check_9798e26ad56c_25 f :=
  opposed_iff _ _
example : probes check_9798e26ad56c_25 =
    (.opposed, .aligned, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《广东省道路交通安全条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612845ce1f0503
原文节选
第二十八条（节选）　驾驶车辆驶入、驶出道路或者借道通行时，应当让在道路内正常行驶的车辆或者行人优先通行。
阶段义务
-/
def check_9798e26ad56c_28 : Clause := .duty "驾驶车辆驶入、驶出道路或者借道通行时" "" "让在道路内正常行驶的车辆或者行人优先通行"
theorem rule_9798e26ad56c_28 (f : Key → Fact) :
    evaluate check_9798e26ad56c_28 f = .opposed ↔ Opposed check_9798e26ad56c_28 f :=
  opposed_iff _ _
example : probes check_9798e26ad56c_28 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《广东省道路交通安全条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612845ce1f0503
原文节选
第三十一条（节选）　机动车行驶时，驾驶人和乘坐人员应当按照规定使用安全带。
阶段义务
-/
def check_9798e26ad56c_31 : Clause := .duty "机动车行驶时" "驾驶人和乘坐人员" "按照规定使用安全带"
theorem rule_9798e26ad56c_31 (f : Key → Fact) :
    evaluate check_9798e26ad56c_31 f = .opposed ↔ Opposed check_9798e26ad56c_31 f :=
  opposed_iff _ _
example : probes check_9798e26ad56c_31 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《广东省道路交通安全条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612845ce1f0503
原文节选
第三十五条（节选）　未经批准，任何单位和个人不得组织、参与道路赛车。
批准或同意等前提
-/
def check_9798e26ad56c_35 : Clause := .ban "未经批准" "任何单位和个人" "组织、参与道路赛车"
theorem rule_9798e26ad56c_35 (f : Key → Fact) :
    evaluate check_9798e26ad56c_35 f = .opposed ↔ Opposed check_9798e26ad56c_35 f :=
  opposed_iff _ _
example : probes check_9798e26ad56c_35 =
    (.opposed, .aligned, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《广东省道路交通安全条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612845ce1f0503
原文节选
第五十三条（节选）　当事人要求查阅公安机关交通管理部门确认其交通违法行为的交通技术监控记录资料时，公安机关交通管理部门应当允许查阅并提供方便。
阶段义务
-/
def check_9798e26ad56c_53 : Clause := .duty "当事人要求查阅公安机关交通管理部门确认其交通违法行为的交通技术监控记录资料时" "公安机关交通管理部门" "允许查阅并提供方便"
theorem rule_9798e26ad56c_53 (f : Key → Fact) :
    evaluate check_9798e26ad56c_53 f = .opposed ↔ Opposed check_9798e26ad56c_53 f :=
  opposed_iff _ _
example : probes check_9798e26ad56c_53 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《广东省道路交通安全条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612845ce1f0503
原文节选
第六十七条（节选）　机动车所有人、驾驶人接受处理后，公安机关交通管理部门应当立即返还机动车驾驶证、行驶证或者机动车。
阶段义务
-/
def check_9798e26ad56c_67 : Clause := .duty "机动车所有人、驾驶人接受处理后" "公安机关交通管理部门" "立即返还机动车驾驶证、行驶证或者机动车"
theorem rule_9798e26ad56c_67 (f : Key → Fact) :
    evaluate check_9798e26ad56c_67 f = .opposed ↔ Opposed check_9798e26ad56c_67 f :=
  opposed_iff _ _
example : probes check_9798e26ad56c_67 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《广东省防汛防旱防风条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb692e8155016a0a6ce5f37161
原文节选
第三十八条（节选）　紧急情况解除后，发布决定、命令的人民政府应当及时通知被转移人员。
阶段义务
-/
def check_86217c80e785_38 : Clause := .duty "紧急情况解除后" "发布决定、命令的人民政府" "及时通知被转移人员"
theorem rule_86217c80e785_38 (f : Key → Fact) :
    evaluate check_86217c80e785_38 f = .opposed ↔ Opposed check_86217c80e785_38 f :=
  opposed_iff _ _
example : probes check_86217c80e785_38 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《广东省防汛防旱防风条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb692e8155016a0a6ce5f37161
原文节选
第四十四条（节选）　暴雨、洪水、内涝、干旱、台风、风暴潮引发次生灾害或者非防洪工程安全事故、公共卫生和社会安全等事件时，事发地人民政府或者相关主管部门和单位应当依法组织应对处置。
阶段义务
-/
def check_86217c80e785_44 : Clause := .duty "暴雨、洪水、内涝、干旱、台风、风暴潮引发次生灾害或者非防洪工程安全事故、公共卫生和社会安全等事件时" "事发地人民政府或者相关主管部门和单位" "依法组织应对处置"
theorem rule_86217c80e785_44 (f : Key → Fact) :
    evaluate check_86217c80e785_44 f = .opposed ↔ Opposed check_86217c80e785_44 f :=
  opposed_iff _ _
example : probes check_86217c80e785_44 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《广东省防汛防旱防风条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb692e8155016a0a6ce5f37161
原文节选
第五十七条（节选）　应急响应启动期间，公安机关、交通运输部门应当安排参与抢险救援的车辆优先通行。
阶段义务
-/
def check_86217c80e785_57 : Clause := .duty "应急响应启动期间" "公安机关、交通运输部门" "安排参与抢险救援的车辆优先通行"
theorem rule_86217c80e785_57 (f : Key → Fact) :
    evaluate check_86217c80e785_57 f = .opposed ↔ Opposed check_86217c80e785_57 f :=
  opposed_iff _ _
example : probes check_86217c80e785_57 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《广东省预算审批监督条例》
https://flk.npc.gov.cn/detail?id=ff8080816f135f46016f214f42ab1946
原文节选
第三十九条（节选）　各级人民政府在提请本级人民代表大会常务委员会审查和批准本级决算草案时，应当提出审计部门对预算执行和其他财政收支的审计工作报告。
阶段义务
-/
def check_591612901918_39 : Clause := .duty "各级人民政府在提请本级人民代表大会常务委员会审查和批准本级决算草案时" "" "提出审计部门对预算执行和其他财政收支的审计工作报告"
theorem rule_591612901918_39 (f : Key → Fact) :
    evaluate check_591612901918_39 f = .opposed ↔ Opposed check_591612901918_39 f :=
  opposed_iff _ _
example : probes check_591612901918_39 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《广东省预算审批监督条例》
https://flk.npc.gov.cn/detail?id=ff8080816f135f46016f214f42ab1946
原文节选
第五十三条（节选）　各级人民政府在重大财税政策出台前，应当向本级人民代表大会常务委员会报告。
阶段义务
-/
def check_591612901918_53 : Clause := .duty "各级人民政府在重大财税政策出台前" "" "向本级人民代表大会常务委员会报告"
theorem rule_591612901918_53 (f : Key → Fact) :
    evaluate check_591612901918_53 f = .opposed ↔ Opposed check_591612901918_53 f :=
  opposed_iff _ _
example : probes check_591612901918_53 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《广东省预算执行审计条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e49360239a
原文节选
第十六条（节选）　年度预算执行审计结束后，审计机关应当及时向本级人民政府和上一级审计机关提交审计结果报告。
阶段义务
-/
def check_25e18ebc5137_16 : Clause := .duty "年度预算执行审计结束后" "审计机关" "及时向本级人民政府和上一级审计机关提交审计结果报告"
theorem rule_25e18ebc5137_16 (f : Key → Fact) :
    evaluate check_25e18ebc5137_16 f = .opposed ↔ Opposed check_25e18ebc5137_16 f :=
  opposed_iff _ _
example : probes check_25e18ebc5137_16 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《广东省食品生产加工小作坊和食品摊贩管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127dfaf201e8f
原文节选
第十一条（节选）　食品小作坊登记信息发生变更时，应当在三个工作日内向所在地食品药品监督管理部门提出申请。
阶段义务
-/
def check_3a2b557dc59b_11 : Clause := .duty "食品小作坊登记信息发生变更时" "" "在三个工作日内向所在地食品药品监督管理部门提出申请"
theorem rule_3a2b557dc59b_11 (f : Key → Fact) :
    evaluate check_3a2b557dc59b_11 f = .opposed ↔ Opposed check_3a2b557dc59b_11 f :=
  opposed_iff _ _
example : probes check_3a2b557dc59b_11 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

end LocalLaw.Supplement

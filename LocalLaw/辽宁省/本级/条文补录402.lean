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

/- 《辽宁省消防条例》
https://flk.npc.gov.cn/detail?id=ff8081818225814401825da9490e2d96
原文节选
第二十一条（节选）　因施工影响道路通行的，施工单位应当预留消防车通道。
条件义务
-/
def check_7de84bb45287_21 : Clause := .duty "因施工影响道路通行的" "施工单位" "预留消防车通道"
theorem rule_7de84bb45287_21 (f : Key → Fact) :
    evaluate check_7de84bb45287_21 f = .opposed ↔ Opposed check_7de84bb45287_21 f :=
  opposed_iff _ _
example : probes check_7de84bb45287_21 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《辽宁省消防条例》
https://flk.npc.gov.cn/detail?id=ff8081818225814401825da9490e2d96
原文节选
第二十三条（节选）　对高层民用建筑外墙外保温系统破损、开裂和脱落的，应当及时修复。
条件义务
-/
def check_7de84bb45287_23 : Clause := .duty "对高层民用建筑外墙外保温系统破损、开裂和脱落的" "" "及时修复"
theorem rule_7de84bb45287_23 (f : Key → Fact) :
    evaluate check_7de84bb45287_23 f = .opposed ↔ Opposed check_7de84bb45287_23 f :=
  opposed_iff _ _
example : probes check_7de84bb45287_23 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《辽宁省消防条例》
https://flk.npc.gov.cn/detail?id=ff8081818225814401825da9490e2d96
原文节选
第三十条（节选）　按照国家工程建设消防技术标准设有消防控制室的，应当实行二十四小时值班制度。
条件义务
-/
def check_7de84bb45287_30 : Clause := .duty "按照国家工程建设消防技术标准设有消防控制室的" "" "实行二十四小时值班制度"
theorem rule_7de84bb45287_30 (f : Key → Fact) :
    evaluate check_7de84bb45287_30 f = .opposed ↔ Opposed check_7de84bb45287_30 f :=
  opposed_iff _ _
example : probes check_7de84bb45287_30 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《辽宁省消防条例》
https://flk.npc.gov.cn/detail?id=ff8081818225814401825da9490e2d96
原文节选
第四十九条（节选）　经认定为生产安全事故的，应当按照国家和省有关生产安全事故调查规定处理。
条件义务
-/
def check_7de84bb45287_49 : Clause := .duty "经认定为生产安全事故的" "" "按照国家和省有关生产安全事故调查规定处理"
theorem rule_7de84bb45287_49 (f : Key → Fact) :
    evaluate check_7de84bb45287_49 f = .opposed ↔ Opposed check_7de84bb45287_49 f :=
  opposed_iff _ _
example : probes check_7de84bb45287_49 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《辽宁省清真食品生产经营管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612807ee7e49d2
原文节选
第七条（节选）　未取得《清真食品生产经营许可证》的，不得生产经营清真食品。
条件禁止
-/
def check_1fad915e71b0_7 : Clause := .ban "未取得《清真食品生产经营许可证》的" "" "生产经营清真食品"
theorem rule_1fad915e71b0_7 (f : Key → Fact) :
    evaluate check_1fad915e71b0_7 f = .opposed ↔ Opposed check_1fad915e71b0_7 f :=
  opposed_iff _ _
example : probes check_1fad915e71b0_7 =
    (.opposed, .aligned, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《辽宁省清真食品生产经营管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612807ee7e49d2
原文节选
第九条（节选）　需要延续有效期的，应当在该行政许可有效期届满30日前向原发证机关提出申请。
条件义务
-/
def check_1fad915e71b0_9 : Clause := .duty "需要延续有效期的" "" "在该行政许可有效期届满30日前向原发证机关提出申请"
theorem rule_1fad915e71b0_9 (f : Key → Fact) :
    evaluate check_1fad915e71b0_9 f = .opposed ↔ Opposed check_1fad915e71b0_9 f :=
  opposed_iff _ _
example : probes check_1fad915e71b0_9 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《辽宁省清真食品生产经营管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612807ee7e49d2
原文节选
第十八条（节选）　从省外进入本省和向外省销售清真食品的，应当持有产地清真食品的有效证明。
条件义务
-/
def check_1fad915e71b0_18 : Clause := .duty "从省外进入本省和向外省销售清真食品的" "" "持有产地清真食品的有效证明"
theorem rule_1fad915e71b0_18 (f : Key → Fact) :
    evaluate check_1fad915e71b0_18 f = .opposed ↔ Opposed check_1fad915e71b0_18 f :=
  opposed_iff _ _
example : probes check_1fad915e71b0_18 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《辽宁省渔港管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161285da7551ce1
原文节选
第八条（节选）　造成损坏的，必须限期修复。
条件义务
-/
def check_6749f98a0a72_8 : Clause := .duty "造成损坏的" "" "限期修复"
theorem rule_6749f98a0a72_8 (f : Key → Fact) :
    evaluate check_6749f98a0a72_8 f = .opposed ↔ Opposed check_6749f98a0a72_8 f :=
  opposed_iff _ _
example : probes check_6749f98a0a72_8 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《辽宁省煤矿安全生产监督管理条例》
https://flk.npc.gov.cn/detail?id=ff80818180e0a5d0018113f41abe0dc7
原文节选
第十三条（节选）　煤矿企业使用的矿用产品纳入安全标志管理的，应当具备煤矿矿用产品安全标志。
条件义务
-/
def check_80cae21d12f7_13 : Clause := .duty "煤矿企业使用的矿用产品纳入安全标志管理的" "" "具备煤矿矿用产品安全标志"
theorem rule_80cae21d12f7_13 (f : Key → Fact) :
    evaluate check_80cae21d12f7_13 f = .opposed ↔ Opposed check_80cae21d12f7_13 f :=
  opposed_iff _ _
example : probes check_80cae21d12f7_13 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《辽宁省物业管理条例》
https://flk.npc.gov.cn/detail?id=ff808181971b86bf0197969848642f65
原文节选
第八条（节选）　物业配套设施设备共用的，应当划分为一个物业管理区域。
条件义务
-/
def check_c717c743a0b1_8 : Clause := .duty "物业配套设施设备共用的" "" "划分为一个物业管理区域"
theorem rule_c717c743a0b1_8 (f : Key → Fact) :
    evaluate check_c717c743a0b1_8 f = .opposed ↔ Opposed check_c717c743a0b1_8 f :=
  opposed_iff _ _
example : probes check_c717c743a0b1_8 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《辽宁省物业管理条例》
https://flk.npc.gov.cn/detail?id=ff808181971b86bf0197969848642f65
原文节选
第十五条（节选）　已投入使用的设施设备及相关管线尚未移交专业经营单位维护管理的，物业行政主管部门应当组织专业经营单位按照国家有关规定进行验收。
条件义务
-/
def check_c717c743a0b1_15 : Clause := .duty "已投入使用的设施设备及相关管线尚未移交专业经营单位维护管理的" "物业行政主管部门" "组织专业经营单位按照国家有关规定进行验收"
theorem rule_c717c743a0b1_15 (f : Key → Fact) :
    evaluate check_c717c743a0b1_15 f = .opposed ↔ Opposed check_c717c743a0b1_15 f :=
  opposed_iff _ _
example : probes check_c717c743a0b1_15 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《辽宁省物业管理条例》
https://flk.npc.gov.cn/detail?id=ff808181971b86bf0197969848642f65
原文节选
第三十六条（节选）　业主要求出具书面答复意见的，业主委员会应当出具。
条件义务
-/
def check_c717c743a0b1_36 : Clause := .duty "业主要求出具书面答复意见的" "业主委员会" "出具"
theorem rule_c717c743a0b1_36 (f : Key → Fact) :
    evaluate check_c717c743a0b1_36 f = .opposed ↔ Opposed check_c717c743a0b1_36 f :=
  opposed_iff _ _
example : probes check_c717c743a0b1_36 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《辽宁省物业管理条例》
https://flk.npc.gov.cn/detail?id=ff808181971b86bf0197969848642f65
原文节选
第六十五条（节选）　决定实施自行管理的，应当就管理负责人、管理事项、管理实施方式、管理责任的承担人、人员雇佣等事项作出决定。
条件义务
-/
def check_c717c743a0b1_65 : Clause := .duty "决定实施自行管理的" "" "就管理负责人、管理事项、管理实施方式、管理责任的承担人、人员雇佣等事项作出决定"
theorem rule_c717c743a0b1_65 (f : Key → Fact) :
    evaluate check_c717c743a0b1_65 f = .opposed ↔ Opposed check_c717c743a0b1_65 f :=
  opposed_iff _ _
example : probes check_c717c743a0b1_65 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《辽宁省物业管理条例》
https://flk.npc.gov.cn/detail?id=ff808181971b86bf0197969848642f65
原文节选
第七十五条（节选）　因物业维修、更新造成相邻业主、物业使用人财产损失的，责任人应当依法负责赔偿。
条件义务
-/
def check_c717c743a0b1_75 : Clause := .duty "因物业维修、更新造成相邻业主、物业使用人财产损失的" "责任人" "依法负责赔偿"
theorem rule_c717c743a0b1_75 (f : Key → Fact) :
    evaluate check_c717c743a0b1_75 f = .opposed ↔ Opposed check_c717c743a0b1_75 f :=
  opposed_iff _ _
example : probes check_c717c743a0b1_75 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《辽宁省物业管理条例》
https://flk.npc.gov.cn/detail?id=ff808181971b86bf0197969848642f65
原文节选
第八十条（节选）　市、县人民政府应当对配套设施不齐全、环境较差的老旧住宅区进行改造整治，并向社会公布改造整治规划和年度计划。
并列义务
-/
def check_c717c743a0b1_80 : Clause := .both "市、县人民政府" "对配套设施不齐全、环境较差的老旧住宅区进行改造整治" "向社会公布改造整治规划和年度计划"
theorem rule_c717c743a0b1_80 (f : Key → Fact) :
    evaluate check_c717c743a0b1_80 f = .opposed ↔ Opposed check_c717c743a0b1_80 f :=
  opposed_iff _ _
example : probes check_c717c743a0b1_80 =
    (.aligned, .opposed, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《辽宁省生活饮用水卫生监督管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016ae988540813cc
原文节选
第十四条（节选）　集中式供水单位、自建设施供水单位应当配备检验人员和相应设施设备，并按照国家卫生标准规定的频次和项目进行水质检测。
并列义务
-/
def check_cbdfd8f27e8b_14 : Clause := .both "集中式供水单位、自建设施供水单位" "配备检验人员和相应设施设备" "按照国家卫生标准规定的频次和项目进行水质检测"
theorem rule_cbdfd8f27e8b_14 (f : Key → Fact) :
    evaluate check_cbdfd8f27e8b_14 f = .opposed ↔ Opposed check_cbdfd8f27e8b_14 f :=
  opposed_iff _ _
example : probes check_cbdfd8f27e8b_14 =
    (.aligned, .opposed, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《辽宁省生活饮用水卫生监督管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016ae988540813cc
原文节选
第十六条（节选）　市、县人民政府应当对居民住宅区的二次供水设施组织供水管网改造，并逐步纳入规模化净水企业进行统一管理。
并列义务
-/
def check_cbdfd8f27e8b_16 : Clause := .both "市、县人民政府" "对居民住宅区的二次供水设施组织供水管网改造" "逐步纳入规模化净水企业进行统一管理"
theorem rule_cbdfd8f27e8b_16 (f : Key → Fact) :
    evaluate check_cbdfd8f27e8b_16 f = .opposed ↔ Opposed check_cbdfd8f27e8b_16 f :=
  opposed_iff _ _
example : probes check_cbdfd8f27e8b_16 =
    (.aligned, .opposed, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《辽宁省生活饮用水卫生监督管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016ae988540813cc
原文节选
第三十二条（节选）　卫生计生行政主管部门应当将农村集中式供水水质列为卫生监测重点，并为农村集中式供水卫生安全提供技术指导。
并列义务
-/
def check_cbdfd8f27e8b_32 : Clause := .both "卫生计生行政主管部门" "将农村集中式供水水质列为卫生监测重点" "为农村集中式供水卫生安全提供技术指导"
theorem rule_cbdfd8f27e8b_32 (f : Key → Fact) :
    evaluate check_cbdfd8f27e8b_32 f = .opposed ↔ Opposed check_cbdfd8f27e8b_32 f :=
  opposed_iff _ _
example : probes check_cbdfd8f27e8b_32 =
    (.aligned, .opposed, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《辽宁省电信管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f09310193ec70dc4c24aa
原文节选
第五条（节选）　未取得电信业务经营许可证的，不得从事电信业务经营活动。
条件禁止
-/
def check_d7c453eee350_5 : Clause := .ban "未取得电信业务经营许可证的" "" "从事电信业务经营活动"
theorem rule_d7c453eee350_5 (f : Key → Fact) :
    evaluate check_d7c453eee350_5 f = .opposed ↔ Opposed check_d7c453eee350_5 f :=
  opposed_iff _ _
example : probes check_d7c453eee350_5 =
    (.opposed, .aligned, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《辽宁省电信管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f09310193ec70dc4c24aa
原文节选
第三十一条（节选）　电信业务经营者应当委托具有资质的机构对通信基站进行电磁辐射检测，并将检测结果向社会公布。
并列义务
-/
def check_d7c453eee350_31 : Clause := .both "电信业务经营者" "委托具有资质的机构对通信基站进行电磁辐射检测" "将检测结果向社会公布"
theorem rule_d7c453eee350_31 (f : Key → Fact) :
    evaluate check_d7c453eee350_31 f = .opposed ↔ Opposed check_d7c453eee350_31 f :=
  opposed_iff _ _
example : probes check_d7c453eee350_31 =
    (.aligned, .opposed, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《辽宁省畜禽产品质量安全管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e2a97d219d
原文节选
第十七条（节选）　输入的畜禽需要申报检疫的，应当依法向省动物卫生监督机构申报检疫。
条件义务
-/
def check_95a90ad40c50_17 : Clause := .duty "输入的畜禽需要申报检疫的" "" "依法向省动物卫生监督机构申报检疫"
theorem rule_95a90ad40c50_17 (f : Key → Fact) :
    evaluate check_95a90ad40c50_17 f = .opposed ↔ Opposed check_95a90ad40c50_17 f :=
  opposed_iff _ _
example : probes check_95a90ad40c50_17 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《辽宁省畜禽产品质量安全管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e2a97d219d
原文节选
第十九条（节选）　未申报检疫的，不得屠宰。
条件禁止
-/
def check_95a90ad40c50_19 : Clause := .ban "未申报检疫的" "" "屠宰"
theorem rule_95a90ad40c50_19 (f : Key → Fact) :
    evaluate check_95a90ad40c50_19 f = .opposed ↔ Opposed check_95a90ad40c50_19 f :=
  opposed_iff _ _
example : probes check_95a90ad40c50_19 =
    (.opposed, .aligned, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《辽宁省畜禽屠宰管理条例》
https://flk.npc.gov.cn/detail?id=ff8080817217c6df01723aeed88112d6
原文节选
第十三条（节选）　市人民政府应当将其确定的畜禽定点屠宰厂、点名单及时向社会公布，并报省畜牧兽医行政主管部门备案。
并列义务
-/
def check_c7178334f4ab_13 : Clause := .both "市人民政府" "将其确定的畜禽定点屠宰厂、点名单及时向社会公布" "报省畜牧兽医行政主管部门备案"
theorem rule_c7178334f4ab_13 (f : Key → Fact) :
    evaluate check_c7178334f4ab_13 f = .opposed ↔ Opposed check_c7178334f4ab_13 f :=
  opposed_iff _ _
example : probes check_c7178334f4ab_13 =
    (.aligned, .opposed, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《辽宁省知识产权保护条例》
https://flk.npc.gov.cn/detail?id=ff8081817c26c8b2017c58f7702741ac
原文节选
第十八条（节选）　省、市、县公安机关应当依法办理知识产权犯罪案件，并协同同级知识产权主管部门和管理部门开展相关行政执法工作。
并列义务
-/
def check_250f920bf3a6_18 : Clause := .both "省、市、县公安机关" "依法办理知识产权犯罪案件" "协同同级知识产权主管部门和管理部门开展相关行政执法工作"
theorem rule_250f920bf3a6_18 (f : Key → Fact) :
    evaluate check_250f920bf3a6_18 f = .opposed ↔ Opposed check_250f920bf3a6_18 f :=
  opposed_iff _ _
example : probes check_250f920bf3a6_18 =
    (.aligned, .opposed, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《辽宁省矿产资源管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818e750bc6018f1511229e1ce9
原文节选
第六条（节选）　从事矿产资源勘查和开采的，应当具备与所承担的勘查、开采工作相适应的资金、技术和设备等条件。
条件义务
-/
def check_4d35f96b8c0c_6 : Clause := .duty "从事矿产资源勘查和开采的" "" "具备与所承担的勘查、开采工作相适应的资金、技术和设备等条件"
theorem rule_4d35f96b8c0c_6 (f : Key → Fact) :
    evaluate check_4d35f96b8c0c_6 f = .opposed ↔ Opposed check_4d35f96b8c0c_6 f :=
  opposed_iff _ _
example : probes check_4d35f96b8c0c_6 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《辽宁省矿山综合治理条例》
https://flk.npc.gov.cn/detail?id=ff8080816f65c379016f832b01882f7b
原文节选
第十三条（节选）　因国家政策调整需要撤回采矿许可的，省、市、县人民政府应当建立补偿机制。
条件义务
-/
def check_df5549b40c7b_13 : Clause := .duty "因国家政策调整需要撤回采矿许可的" "省、市、县人民政府" "建立补偿机制"
theorem rule_df5549b40c7b_13 (f : Key → Fact) :
    evaluate check_df5549b40c7b_13 f = .opposed ↔ Opposed check_df5549b40c7b_13 f :=
  opposed_iff _ _
example : probes check_df5549b40c7b_13 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《辽宁省矿山综合治理条例》
https://flk.npc.gov.cn/detail?id=ff8080816f65c379016f832b01882f7b
原文节选
第二十五条（节选）　未经验收或者验收不合格的，不得投入生产或者使用。
条件禁止
-/
def check_df5549b40c7b_25 : Clause := .ban "未经验收或者验收不合格的" "" "投入生产或者使用"
theorem rule_df5549b40c7b_25 (f : Key → Fact) :
    evaluate check_df5549b40c7b_25 f = .opposed ↔ Opposed check_df5549b40c7b_25 f :=
  opposed_iff _ _
example : probes check_df5549b40c7b_25 =
    (.opposed, .aligned, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《辽宁省社会信用条例》
https://flk.npc.gov.cn/detail?id=ff8081817e00906b017e0981fcf02039
原文节选
第二十九条（节选）　法人或者非法人组织被列入在本省行政区域内实施的严重失信主体名单的，应当依法对其法定代表人、实际控制人、主要负责人和其他负有直接责任人员采取惩戒措施。
条件义务
-/
def check_3605e77d032a_29 : Clause := .duty "法人或者非法人组织被列入在本省行政区域内实施的严重失信主体名单的" "" "依法对其法定代表人、实际控制人、主要负责人和其他负有直接责任人员采取惩戒措施"
theorem rule_3605e77d032a_29 (f : Key → Fact) :
    evaluate check_3605e77d032a_29 f = .opposed ↔ Opposed check_3605e77d032a_29 f :=
  opposed_iff _ _
example : probes check_3605e77d032a_29 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《辽宁省社会信用条例》
https://flk.npc.gov.cn/detail?id=ff8081817e00906b017e0981fcf02039
原文节选
第三十五条（节选）　市场信用信息采集单位应当建立健全市场信用信息异议处理机制，并向社会公开。
并列义务
-/
def check_3605e77d032a_35 : Clause := .both "市场信用信息采集单位" "建立健全市场信用信息异议处理机制" "向社会公开"
theorem rule_3605e77d032a_35 (f : Key → Fact) :
    evaluate check_3605e77d032a_35 f = .opposed ↔ Opposed check_3605e77d032a_35 f :=
  opposed_iff _ _
example : probes check_3605e77d032a_35 =
    (.aligned, .opposed, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《辽宁省禁毒条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd63e019b34c496217f81
原文节选
第四条（节选）　省、市、县人民政府应当将禁毒工作纳入国民经济和社会发展规划，并将禁毒经费列入本级财政预算。
并列义务
-/
def check_cb6b65fc9be5_4 : Clause := .both "省、市、县人民政府" "将禁毒工作纳入国民经济和社会发展规划" "将禁毒经费列入本级财政预算"
theorem rule_cb6b65fc9be5_4 (f : Key → Fact) :
    evaluate check_cb6b65fc9be5_4 f = .opposed ↔ Opposed check_cb6b65fc9be5_4 f :=
  opposed_iff _ _
example : probes check_cb6b65fc9be5_4 =
    (.aligned, .opposed, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《辽宁省禁毒条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd63e019b34c496217f81
原文节选
第十五条（节选）　药品生产、批发企业发现销售的麻醉药品、精神药品等国家有相关限制规定的药品被用于非法目的的，应当立即停止销售。
条件义务
-/
def check_cb6b65fc9be5_15 : Clause := .duty "药品生产、批发企业发现销售的麻醉药品、精神药品等国家有相关限制规定的药品被用于非法目的的" "" "立即停止销售"
theorem rule_cb6b65fc9be5_15 (f : Key → Fact) :
    evaluate check_cb6b65fc9be5_15 f = .opposed ↔ Opposed check_cb6b65fc9be5_15 f :=
  opposed_iff _ _
example : probes check_cb6b65fc9be5_15 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《辽宁省突发事件应对条例》
https://flk.npc.gov.cn/detail?id=ff80808171e9e181017202f8bea633a6
原文节选
第六条（节选）　省、市、县人民政府应当将应急体系建设纳入国民经济和社会发展规划、专项计划，并组织实施。
并列义务
-/
def check_d8ce8b1f2201_6 : Clause := .both "省、市、县人民政府" "将应急体系建设纳入国民经济和社会发展规划、专项计划" "组织实施"
theorem rule_d8ce8b1f2201_6 (f : Key → Fact) :
    evaluate check_d8ce8b1f2201_6 f = .opposed ↔ Opposed check_d8ce8b1f2201_6 f :=
  opposed_iff _ _
example : probes check_d8ce8b1f2201_6 =
    (.aligned, .opposed, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《辽宁省突发事件应对条例》
https://flk.npc.gov.cn/detail?id=ff80808171e9e181017202f8bea633a6
原文节选
第十四条（节选）　下级人民政府应当将危险源、危险区域的风险隐患排查结果报上一级人民政府备案，并按照国家规定及时向社会公布。
并列义务
-/
def check_d8ce8b1f2201_14 : Clause := .both "下级人民政府" "将危险源、危险区域的风险隐患排查结果报上一级人民政府备案" "按照国家规定及时向社会公布"
theorem rule_d8ce8b1f2201_14 (f : Key → Fact) :
    evaluate check_d8ce8b1f2201_14 f = .opposed ↔ Opposed check_d8ce8b1f2201_14 f :=
  opposed_iff _ _
example : probes check_d8ce8b1f2201_14 =
    (.aligned, .opposed, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《辽宁省突发事件应对条例》
https://flk.npc.gov.cn/detail?id=ff80808171e9e181017202f8bea633a6
原文节选
第四十一条（节选）　财产被征用或者征用后毁损、灭失的，应当给予补偿。
条件义务
-/
def check_d8ce8b1f2201_41 : Clause := .duty "财产被征用或者征用后毁损、灭失的" "" "给予补偿"
theorem rule_d8ce8b1f2201_41 (f : Key → Fact) :
    evaluate check_d8ce8b1f2201_41 f = .opposed ↔ Opposed check_d8ce8b1f2201_41 f :=
  opposed_iff _ _
example : probes check_d8ce8b1f2201_41 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《辽宁省老年人权益保障条例》
https://flk.npc.gov.cn/detail?id=ff80808176d5d4d80176d6795d1c01f7
原文节选
第四十三条（节选）　老城区和已建成的居住区无养老服务设施或者现有设施未达到规定要求的，应当限期开辟养老服务设施。
条件义务
-/
def check_02b3454c6206_43 : Clause := .duty "老城区和已建成的居住区无养老服务设施或者现有设施未达到规定要求的" "" "限期开辟养老服务设施"
theorem rule_02b3454c6206_43 (f : Key → Fact) :
    evaluate check_02b3454c6206_43 f = .opposed ↔ Opposed check_02b3454c6206_43 f :=
  opposed_iff _ _
example : probes check_02b3454c6206_43 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《辽宁省职工劳动权益保障条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c101710674f39778ae
原文节选
第十七条（节选）　职工违反服务期约定的，应当按照约定向用人单位支付违约金。
条件义务
-/
def check_8c9a21e0286c_17 : Clause := .duty "职工违反服务期约定的" "" "按照约定向用人单位支付违约金"
theorem rule_8c9a21e0286c_17 (f : Key → Fact) :
    evaluate check_8c9a21e0286c_17 f = .opposed ↔ Opposed check_8c9a21e0286c_17 f :=
  opposed_iff _ _
example : probes check_8c9a21e0286c_17 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《辽宁省职工劳动权益保障条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c101710674f39778ae
原文节选
第三十一条（节选）　被派遣职工在派遣期间发生工伤事故的，用工单位应当协助劳务派遣单位做好工伤认定申报工作。
条件义务
-/
def check_8c9a21e0286c_31 : Clause := .duty "被派遣职工在派遣期间发生工伤事故的" "用工单位" "协助劳务派遣单位做好工伤认定申报工作"
theorem rule_8c9a21e0286c_31 (f : Key → Fact) :
    evaluate check_8c9a21e0286c_31 f = .opposed ↔ Opposed check_8c9a21e0286c_31 f :=
  opposed_iff _ _
example : probes check_8c9a21e0286c_31 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《辽宁省节约用水条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb681ce128016882fae06918d0
原文节选
第十条（节选）　计划用水单位未按照规定提出用水计划建议的，节约用水主管部门应当根据本行政区域年度用水总量控制指标、行业用水定额和该单位历年用水情况确定并下达用水计划。
条件义务
-/
def check_cb89febb3c18_10 : Clause := .duty "计划用水单位未按照规定提出用水计划建议的" "节约用水主管部门" "根据本行政区域年度用水总量控制指标、行业用水定额和该单位历年用水情况确定并下达用水计划"
theorem rule_cb89febb3c18_10 (f : Key → Fact) :
    evaluate check_cb89febb3c18_10 f = .opposed ↔ Opposed check_cb89febb3c18_10 f :=
  opposed_iff _ _
example : probes check_cb89febb3c18_10 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《辽宁省节约用水条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb681ce128016882fae06918d0
原文节选
第十三条（节选）　用水单位和个人有两个以上不同水源或者两类以上不同用途用水的，应当分别、分类计量。
条件义务
-/
def check_cb89febb3c18_13 : Clause := .duty "用水单位和个人有两个以上不同水源或者两类以上不同用途用水的" "" "分别、分类计量"
theorem rule_cb89febb3c18_13 (f : Key → Fact) :
    evaluate check_cb89febb3c18_13 f = .opposed ↔ Opposed check_cb89febb3c18_13 f :=
  opposed_iff _ _
example : probes check_cb89febb3c18_13 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《辽宁省节约用水条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb681ce128016882fae06918d0
原文节选
第二十六条（节选）　集中办公的机关、学校、宾馆饭店、住宅小区等适宜使用再生水的，应当鼓励使用。
条件义务
-/
def check_cb89febb3c18_26 : Clause := .duty "集中办公的机关、学校、宾馆饭店、住宅小区等适宜使用再生水的" "" "鼓励使用"
theorem rule_cb89febb3c18_26 (f : Key → Fact) :
    evaluate check_cb89febb3c18_26 f = .opposed ↔ Opposed check_cb89febb3c18_26 f :=
  opposed_iff _ _
example : probes check_cb89febb3c18_26 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《辽宁省节约能源条例》
https://flk.npc.gov.cn/detail?id=ff80818189b5beeb018a1b122b7464ae
原文节选
第十二条（节选）　未经节能产品认证或者认证不合格的，不得在用能产品或者其包装上使用节能认证标志。
条件禁止
-/
def check_4aae65160395_12 : Clause := .ban "未经节能产品认证或者认证不合格的" "" "在用能产品或者其包装上使用节能认证标志"
theorem rule_4aae65160395_12 (f : Key → Fact) :
    evaluate check_4aae65160395_12 f = .opposed ↔ Opposed check_4aae65160395_12 f :=
  opposed_iff _ _
example : probes check_4aae65160395_12 =
    (.opposed, .aligned, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《辽宁省节约能源条例》
https://flk.npc.gov.cn/detail?id=ff80818189b5beeb018a1b122b7464ae
原文节选
第二十四条（节选）　对能耗超标的，应当进行节能改造或者按照国家有关规定予以报废。
条件义务
-/
def check_4aae65160395_24 : Clause := .duty "对能耗超标的" "" "进行节能改造或者按照国家有关规定予以报废"
theorem rule_4aae65160395_24 (f : Key → Fact) :
    evaluate check_4aae65160395_24 f = .opposed ↔ Opposed check_4aae65160395_24 f :=
  opposed_iff _ _
example : probes check_4aae65160395_24 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《辽宁省行政执法条例》
https://flk.npc.gov.cn/detail?id=ff80808171e9e1810171ede4c219076d
原文节选
第十七条（节选）　行政执法机关对管辖发生争议的，应当报共同上一级行政执法机关指定管辖。
条件义务
-/
def check_3c0159d4cd24_17 : Clause := .duty "行政执法机关对管辖发生争议的" "" "报共同上一级行政执法机关指定管辖"
theorem rule_3c0159d4cd24_17 (f : Key → Fact) :
    evaluate check_3c0159d4cd24_17 f = .opposed ↔ Opposed check_3c0159d4cd24_17 f :=
  opposed_iff _ _
example : probes check_3c0159d4cd24_17 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《辽宁省行政执法条例》
https://flk.npc.gov.cn/detail?id=ff80808171e9e1810171ede4c219076d
原文节选
第四十条（节选）　受理机关应当依法及时处理，并将处理结果告知投诉、举报人。
并列义务
-/
def check_3c0159d4cd24_40 : Clause := .both "受理机关" "依法及时处理" "将处理结果告知投诉、举报人"
theorem rule_3c0159d4cd24_40 (f : Key → Fact) :
    evaluate check_3c0159d4cd24_40 f = .opposed ↔ Opposed check_3c0159d4cd24_40 f :=
  opposed_iff _ _
example : probes check_3c0159d4cd24_40 =
    (.aligned, .opposed, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《辽宁省计算机信息系统安全管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127ef01872ed4
原文节选
第十条（节选）　对已经投入运行但不符合安全保护等级要求的，应当采取技术措施补救或者改建。
条件义务
-/
def check_f66d40c6aacc_10 : Clause := .duty "对已经投入运行但不符合安全保护等级要求的" "" "采取技术措施补救或者改建"
theorem rule_f66d40c6aacc_10 (f : Key → Fact) :
    evaluate check_f66d40c6aacc_10 f = .opposed ↔ Opposed check_f66d40c6aacc_10 f :=
  opposed_iff _ _
example : probes check_f66d40c6aacc_10 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《辽宁省计算机信息系统安全管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127ef01872ed4
原文节选
第十二条（节选）　未达到安全等级保护要求的，信息系统运营、使用单位应当及时进行整改。
条件义务
-/
def check_f66d40c6aacc_12 : Clause := .duty "未达到安全等级保护要求的" "信息系统运营、使用单位" "及时进行整改"
theorem rule_f66d40c6aacc_12 (f : Key → Fact) :
    evaluate check_f66d40c6aacc_12 f = .opposed ↔ Opposed check_f66d40c6aacc_12 f :=
  opposed_iff _ _
example : probes check_f66d40c6aacc_12 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《辽宁省计算机信息系统安全管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127ef01872ed4
原文节选
第十八条（节选）　公安机关在检查中发现信息系统安全保护状况不符合信息安全等级保护管理规范和技术标准的，应当向运营、使用单位发出书面整改通知。
条件义务
-/
def check_f66d40c6aacc_18 : Clause := .duty "公安机关在检查中发现信息系统安全保护状况不符合信息安全等级保护管理规范和技术标准的" "" "向运营、使用单位发出书面整改通知"
theorem rule_f66d40c6aacc_18 (f : Key → Fact) :
    evaluate check_f66d40c6aacc_18 f = .opposed ↔ Opposed check_f66d40c6aacc_18 f :=
  opposed_iff _ _
example : probes check_f66d40c6aacc_18 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《辽宁省财政监督条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127fdd3863ee7
原文节选
第七条（节选）　财政部门应当为检举者保密，并对检举有功人员给予奖励。
并列义务
-/
def check_3a5c9980dd4d_7 : Clause := .both "财政部门" "为检举者保密" "对检举有功人员给予奖励"
theorem rule_3a5c9980dd4d_7 (f : Key → Fact) :
    evaluate check_3a5c9980dd4d_7 f = .opposed ↔ Opposed check_3a5c9980dd4d_7 f :=
  opposed_iff _ _
example : probes check_3a5c9980dd4d_7 =
    (.aligned, .opposed, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《辽宁省货物运输车辆超限超载治理条例》
https://flk.npc.gov.cn/detail?id=ff8081817b14a0ad017b2e5074b332e1
原文节选
第七条（节选）　对查证属实的，应当给予举报人奖励。
条件义务
-/
def check_1d06e046d1dc_7 : Clause := .duty "对查证属实的" "" "给予举报人奖励"
theorem rule_1d06e046d1dc_7 (f : Key → Fact) :
    evaluate check_1d06e046d1dc_7 f = .opposed ↔ Opposed check_1d06e046d1dc_7 f :=
  opposed_iff _ _
example : probes check_1d06e046d1dc_7 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《辽宁省货物运输车辆超限超载治理条例》
https://flk.npc.gov.cn/detail?id=ff8081817b14a0ad017b2e5074b332e1
原文节选
第九条（节选）　运输不可解体物品需要改装车辆的，应当由具有相应资质的车辆生产企业按照国家规定的车型和技术参数进行改装。
条件义务
-/
def check_1d06e046d1dc_9 : Clause := .duty "运输不可解体物品需要改装车辆的" "" "由具有相应资质的车辆生产企业按照国家规定的车型和技术参数进行改装"
theorem rule_1d06e046d1dc_9 (f : Key → Fact) :
    evaluate check_1d06e046d1dc_9 f = .opposed ↔ Opposed check_1d06e046d1dc_9 f :=
  opposed_iff _ _
example : probes check_1d06e046d1dc_9 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《辽宁省货物运输车辆超限超载治理条例》
https://flk.npc.gov.cn/detail?id=ff8081817b14a0ad017b2e5074b332e1
原文节选
第二十二条（节选）　经流动检测设备检测显示货运车辆超限超载的，公路管理机构应当将其就近引导至固定超限超载检测站点进行处理。
条件义务
-/
def check_1d06e046d1dc_22 : Clause := .duty "经流动检测设备检测显示货运车辆超限超载的" "公路管理机构" "将其就近引导至固定超限超载检测站点进行处理"
theorem rule_1d06e046d1dc_22 (f : Key → Fact) :
    evaluate check_1d06e046d1dc_22 f = .opposed ↔ Opposed check_1d06e046d1dc_22 f :=
  opposed_iff _ _
example : probes check_1d06e046d1dc_22 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《辽宁省边境沿海地区边防管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819dba1254019dd1b7e1714083
原文节选
第八条（节选）　发现界标、边防基础设施被移动、损毁的，应当及时向外事部门、移民管理机构或者解放军边防部队报告。
条件义务
-/
def check_3f707828146f_8 : Clause := .duty "发现界标、边防基础设施被移动、损毁的" "" "及时向外事部门、移民管理机构或者解放军边防部队报告"
theorem rule_3f707828146f_8 (f : Key → Fact) :
    evaluate check_3f707828146f_8 f = .opposed ↔ Opposed check_3f707828146f_8 f :=
  opposed_iff _ _
example : probes check_3f707828146f_8 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《辽宁省道路运输管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818c00e12e018c1ff7fc1c6514
原文节选
第十七条（节选）　货主无准运手续的，货运经营者不得承运。
条件禁止
-/
def check_6d5bdf5144eb_17 : Clause := .ban "货主无准运手续的" "货运经营者" "承运"
theorem rule_6d5bdf5144eb_17 (f : Key → Fact) :
    evaluate check_6d5bdf5144eb_17 f = .opposed ↔ Opposed check_6d5bdf5144eb_17 f :=
  opposed_iff _ _
example : probes check_6d5bdf5144eb_17 =
    (.opposed, .aligned, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《辽宁省道路运输管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818c00e12e018c1ff7fc1c6514
原文节选
第十九条（节选）　申请人数量达不到招投标要求的，交通运输主管部门应当按照许可条件择优确定客运经营者。
条件义务
-/
def check_6d5bdf5144eb_19 : Clause := .duty "申请人数量达不到招投标要求的" "交通运输主管部门" "按照许可条件择优确定客运经营者"
theorem rule_6d5bdf5144eb_19 (f : Key → Fact) :
    evaluate check_6d5bdf5144eb_19 f = .opposed ↔ Opposed check_6d5bdf5144eb_19 f :=
  opposed_iff _ _
example : probes check_6d5bdf5144eb_19 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《辽宁省道路运输管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818c00e12e018c1ff7fc1c6514
原文节选
第三十一条（节选）　车辆维修经营者承接机动车二级维护、总成修理或者整车修理的，应当进行维修质量检验。
条件义务
-/
def check_6d5bdf5144eb_31 : Clause := .duty "车辆维修经营者承接机动车二级维护、总成修理或者整车修理的" "" "进行维修质量检验"
theorem rule_6d5bdf5144eb_31 (f : Key → Fact) :
    evaluate check_6d5bdf5144eb_31 f = .opposed ↔ Opposed check_6d5bdf5144eb_31 f :=
  opposed_iff _ _
example : probes check_6d5bdf5144eb_31 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《辽宁省道路运输管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818c00e12e018c1ff7fc1c6514
原文节选
第三十九条（节选）　货运代理、货物联运经营者在货运中发生货损、货差的，应当依法承担责任。
条件义务
-/
def check_6d5bdf5144eb_39 : Clause := .duty "货运代理、货物联运经营者在货运中发生货损、货差的" "" "依法承担责任"
theorem rule_6d5bdf5144eb_39 (f : Key → Fact) :
    evaluate check_6d5bdf5144eb_39 f = .opposed ↔ Opposed check_6d5bdf5144eb_39 f :=
  opposed_iff _ _
example : probes check_6d5bdf5144eb_39 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《辽宁省邮政条例》
https://flk.npc.gov.cn/detail?id=ff80818189b5beeb018a1b144c0764cb
原文节选
第十条（节选）　建设单位应当按照国家规定的标准设置信报箱，并与主体工程同时施工。
并列义务
-/
def check_d654b16c1caf_10 : Clause := .both "建设单位" "按照国家规定的标准设置信报箱" "与主体工程同时施工"
theorem rule_d654b16c1caf_10 (f : Key → Fact) :
    evaluate check_d654b16c1caf_10 f = .opposed ↔ Opposed check_d654b16c1caf_10 f :=
  opposed_iff _ _
example : probes check_d654b16c1caf_10 =
    (.aligned, .opposed, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《辽宁省邮政条例》
https://flk.npc.gov.cn/detail?id=ff80818189b5beeb018a1b144c0764cb
原文节选
第三十一条（节选）　用邮单位接收邮件的人员应当及时、准确传递邮件，并对邮件负有保管和保密的责任。
并列义务
-/
def check_d654b16c1caf_31 : Clause := .both "用邮单位接收邮件的人员" "及时、准确传递邮件" "对邮件负有保管和保密的责任"
theorem rule_d654b16c1caf_31 (f : Key → Fact) :
    evaluate check_d654b16c1caf_31 f = .opposed ↔ Opposed check_d654b16c1caf_31 f :=
  opposed_iff _ _
example : probes check_d654b16c1caf_31 =
    (.aligned, .opposed, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《辽宁省铁路安全管理条例》
https://flk.npc.gov.cn/detail?id=ff80808176d5cbce0176d6c6ac2b0362
原文节选
第二十六条（节选）　建设施工作业可能危及铁路安全的，应当征得铁路运输企业同意。
条件义务
-/
def check_6c13638bc8ac_26 : Clause := .duty "建设施工作业可能危及铁路安全的" "" "征得铁路运输企业同意"
theorem rule_6c13638bc8ac_26 (f : Key → Fact) :
    evaluate check_6c13638bc8ac_26 f = .opposed ↔ Opposed check_6c13638bc8ac_26 f :=
  opposed_iff _ _
example : probes check_6c13638bc8ac_26 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《辽宁省铁路安全管理条例》
https://flk.npc.gov.cn/detail?id=ff80808176d5cbce0176d6c6ac2b0362
原文节选
第二十九条（节选）　没有国家标准、行业标准和技术规范的，铁路建设单位或者铁路运输企业应当与从事铁路建设工程勘察、设计、施工、监理等业务的单位约定保障铁路建设工程质量和安全管理的具体措施及责任。
条件义务
-/
def check_6c13638bc8ac_29 : Clause := .duty "没有国家标准、行业标准和技术规范的" "铁路建设单位或者铁路运输企业" "与从事铁路建设工程勘察、设计、施工、监理等业务的单位约定保障铁路建设工程质量和安全管理的具体措施及责任"
theorem rule_6c13638bc8ac_29 (f : Key → Fact) :
    evaluate check_6c13638bc8ac_29 f = .opposed ↔ Opposed check_6c13638bc8ac_29 f :=
  opposed_iff _ _
example : probes check_6c13638bc8ac_29 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《辽宁省铁路安全管理条例》
https://flk.npc.gov.cn/detail?id=ff80808176d5cbce0176d6c6ac2b0362
原文节选
第三十一条（节选）　未经协商擅自施工造成损坏的，后建单位应当依法承担责任。
条件义务
-/
def check_6c13638bc8ac_31 : Clause := .duty "未经协商擅自施工造成损坏的" "后建单位" "依法承担责任"
theorem rule_6c13638bc8ac_31 (f : Key → Fact) :
    evaluate check_6c13638bc8ac_31 f = .opposed ↔ Opposed check_6c13638bc8ac_31 f :=
  opposed_iff _ _
example : probes check_6c13638bc8ac_31 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《辽宁省防沙治沙条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612810c552512e
原文节选
第十三条（节选）　在封禁保护区内确需进行修建铁路、公路等建设活动的，应当依法报国务院或者国务院指定的部门同意。
条件义务
-/
def check_d260a09f575a_13 : Clause := .duty "在封禁保护区内确需进行修建铁路、公路等建设活动的" "" "依法报国务院或者国务院指定的部门同意"
theorem rule_d260a09f575a_13 (f : Key → Fact) :
    evaluate check_d260a09f575a_13 f = .opposed ↔ Opposed check_d260a09f575a_13 f :=
  opposed_iff _ _
example : probes check_d260a09f575a_13 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《辽宁省防沙治沙条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612810c552512e
原文节选
第二十三条（节选）　对治理不合格的，有关部门不得进行竣工验收。
条件禁止
-/
def check_d260a09f575a_23 : Clause := .ban "对治理不合格的" "有关部门" "进行竣工验收"
theorem rule_d260a09f575a_23 (f : Key → Fact) :
    evaluate check_d260a09f575a_23 f = .opposed ↔ Opposed check_d260a09f575a_23 f :=
  opposed_iff _ _
example : probes check_d260a09f575a_23 =
    (.opposed, .aligned, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《辽宁省防沙治沙条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612810c552512e
原文节选
第二十七条（节选）　县以上林业行政主管部门应当对责任单位治理任务的落实情况进行督促检查，并将检查结果向同级人民政府和上一级林业行政主管部门报告。
并列义务
-/
def check_d260a09f575a_27 : Clause := .both "县以上林业行政主管部门" "对责任单位治理任务的落实情况进行督促检查" "将检查结果向同级人民政府和上一级林业行政主管部门报告"
theorem rule_d260a09f575a_27 (f : Key → Fact) :
    evaluate check_d260a09f575a_27 f = .opposed ↔ Opposed check_d260a09f575a_27 f :=
  opposed_iff _ _
example : probes check_d260a09f575a_27 =
    (.aligned, .opposed, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《辽宁省防范和处置金融风险条例》
https://flk.npc.gov.cn/detail?id=ff80808171ba0ccc0171c89181cb0db4
原文节选
第十一条（节选）　省地方金融监管部门应当定期对地方金融从业机构的风险状况进行评估，并提出相应的监管措施。
并列义务
-/
def check_319c27a2b260_11 : Clause := .both "省地方金融监管部门" "定期对地方金融从业机构的风险状况进行评估" "提出相应的监管措施"
theorem rule_319c27a2b260_11 (f : Key → Fact) :
    evaluate check_319c27a2b260_11 f = .opposed ↔ Opposed check_319c27a2b260_11 f :=
  opposed_iff _ _
example : probes check_319c27a2b260_11 =
    (.aligned, .opposed, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《辽宁省非物质文化遗产条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127fab5613b8c
原文节选
第五条（节选）　省、市、县人民政府应当设立非物质文化遗产保护专项资金，并将保护经费列入本级财政预算。
并列义务
-/
def check_2465e5b3a339_5 : Clause := .both "省、市、县人民政府" "设立非物质文化遗产保护专项资金" "将保护经费列入本级财政预算"
theorem rule_2465e5b3a339_5 (f : Key → Fact) :
    evaluate check_2465e5b3a339_5 f = .opposed ↔ Opposed check_2465e5b3a339_5 f :=
  opposed_iff _ _
example : probes check_2465e5b3a339_5 =
    (.aligned, .opposed, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《辽宁省非物质文化遗产条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127fab5613b8c
原文节选
第十一条（节选）　成立专家评审小组和专家评审委员会的，应当从专家库中随机选择相关领域的专家。
条件义务
-/
def check_2465e5b3a339_11 : Clause := .duty "成立专家评审小组和专家评审委员会的" "" "从专家库中随机选择相关领域的专家"
theorem rule_2465e5b3a339_11 (f : Key → Fact) :
    evaluate check_2465e5b3a339_11 f = .opposed ↔ Opposed check_2465e5b3a339_11 f :=
  opposed_iff _ _
example : probes check_2465e5b3a339_11 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《辽宁省非物质文化遗产条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127fab5613b8c
原文节选
第二十八条（节选）　省、市、县人民政府利用财政性资金新建公共文化设施的，应当优先考虑满足非物质文化遗产的收藏、研究、传习、展示等需要。
条件义务
-/
def check_2465e5b3a339_28 : Clause := .duty "省、市、县人民政府利用财政性资金新建公共文化设施的" "" "优先考虑满足非物质文化遗产的收藏、研究、传习、展示等需要"
theorem rule_2465e5b3a339_28 (f : Key → Fact) :
    evaluate check_2465e5b3a339_28 f = .opposed ↔ Opposed check_2465e5b3a339_28 f :=
  opposed_iff _ _
example : probes check_2465e5b3a339_28 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《辽宁省食品安全条例》
https://flk.npc.gov.cn/detail?id=ff8081819dba131e019dd1d9f1fa4fec
原文节选
第二十二条（节选）　食品经营者销售散装食品的，应当在散装食品外包装、容器显著位置标明食品名称和数量、生产日期或者生产批号、保质期以及生产经营者的名称、地址、联系方式等内容。
条件义务
-/
def check_7eb974fe22eb_22 : Clause := .duty "食品经营者销售散装食品的" "" "在散装食品外包装、容器显著位置标明食品名称和数量、生产日期或者生产批号、保质期以及生产经营者的名称、地址、联系方式等内容"
theorem rule_7eb974fe22eb_22 (f : Key → Fact) :
    evaluate check_7eb974fe22eb_22 f = .opposed ↔ Opposed check_7eb974fe22eb_22 f :=
  opposed_iff _ _
example : probes check_7eb974fe22eb_22 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《辽宁省食品安全条例》
https://flk.npc.gov.cn/detail?id=ff8081819dba131e019dd1d9f1fa4fec
原文节选
第二十三条（节选）　食品经营者销售保健食品、特殊医学用途配方食品的，应当在显著位置标明警示用语和消费提示。
条件义务
-/
def check_7eb974fe22eb_23 : Clause := .duty "食品经营者销售保健食品、特殊医学用途配方食品的" "" "在显著位置标明警示用语和消费提示"
theorem rule_7eb974fe22eb_23 (f : Key → Fact) :
    evaluate check_7eb974fe22eb_23 f = .opposed ↔ Opposed check_7eb974fe22eb_23 f :=
  opposed_iff _ _
example : probes check_7eb974fe22eb_23 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《辽宁省食品安全条例》
https://flk.npc.gov.cn/detail?id=ff8081819dba131e019dd1d9f1fa4fec
原文节选
第三十四条（节选）　配送具有保鲜、保温、冷藏或者冷冻等特殊要求食品的，应当采取保证食品安全的保存、配送措施。
条件义务
-/
def check_7eb974fe22eb_34 : Clause := .duty "配送具有保鲜、保温、冷藏或者冷冻等特殊要求食品的" "" "采取保证食品安全的保存、配送措施"
theorem rule_7eb974fe22eb_34 (f : Key → Fact) :
    evaluate check_7eb974fe22eb_34 f = .opposed ↔ Opposed check_7eb974fe22eb_34 f :=
  opposed_iff _ _
example : probes check_7eb974fe22eb_34 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《辽宁省食品安全条例》
https://flk.npc.gov.cn/detail?id=ff8081819dba131e019dd1d9f1fa4fec
原文节选
第三十八条（节选）　对符合条件的，应当及时办理延续手续。
条件义务
-/
def check_7eb974fe22eb_38 : Clause := .duty "对符合条件的" "" "及时办理延续手续"
theorem rule_7eb974fe22eb_38 (f : Key → Fact) :
    evaluate check_7eb974fe22eb_38 f = .opposed ↔ Opposed check_7eb974fe22eb_38 f :=
  opposed_iff _ _
example : probes check_7eb974fe22eb_38 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《辽宁省食品安全条例》
https://flk.npc.gov.cn/detail?id=ff8081819dba131e019dd1d9f1fa4fec
原文节选
第五十五条（节选）　食品安全风险监测结果表明可能存在食品安全隐患的，市场监督管理、农业农村等部门应当依法依规调查处理。
条件义务
-/
def check_7eb974fe22eb_55 : Clause := .duty "食品安全风险监测结果表明可能存在食品安全隐患的" "市场监督管理、农业农村等部门" "依法依规调查处理"
theorem rule_7eb974fe22eb_55 (f : Key → Fact) :
    evaluate check_7eb974fe22eb_55 f = .opposed ↔ Opposed check_7eb974fe22eb_55 f :=
  opposed_iff _ _
example : probes check_7eb974fe22eb_55 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《辽宁省食品安全条例》
https://flk.npc.gov.cn/detail?id=ff8081819dba131e019dd1d9f1fa4fec
原文节选
第五十六条（节选）　省市场监督管理、工业和信息化、农业农村、粮食和储备等部门以及海关在工作中发现食品安全地方标准缺失、执行中存在问题的，应当及时向省卫生健康主管部门通报。
条件义务
-/
def check_7eb974fe22eb_56 : Clause := .duty "省市场监督管理、工业和信息化、农业农村、粮食和储备等部门以及海关在工作中发现食品安全地方标准缺失、执行中存在问题的" "" "及时向省卫生健康主管部门通报"
theorem rule_7eb974fe22eb_56 (f : Key → Fact) :
    evaluate check_7eb974fe22eb_56 f = .opposed ↔ Opposed check_7eb974fe22eb_56 f :=
  opposed_iff _ _
example : probes check_7eb974fe22eb_56 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《辽宁省食品安全条例》
https://flk.npc.gov.cn/detail?id=ff8081819dba131e019dd1d9f1fa4fec
原文节选
第六十七条（节选）　对构成严重失信的，应当依法予以联合惩戒。
条件义务
-/
def check_7eb974fe22eb_67 : Clause := .duty "对构成严重失信的" "" "依法予以联合惩戒"
theorem rule_7eb974fe22eb_67 (f : Key → Fact) :
    evaluate check_7eb974fe22eb_67 f = .opposed ↔ Opposed check_7eb974fe22eb_67 f :=
  opposed_iff _ _
example : probes check_7eb974fe22eb_67 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《辽宁省高速公路管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128681c2826cf
原文节选
第二十三条（节选）　公安交通管理部门处理交通事故涉及路产损害的，应当及时通知高速公路管理部门。
条件义务
-/
def check_8f1a263e830b_23 : Clause := .duty "公安交通管理部门处理交通事故涉及路产损害的" "" "及时通知高速公路管理部门"
theorem rule_8f1a263e830b_23 (f : Key → Fact) :
    evaluate check_8f1a263e830b_23 f = .opposed ↔ Opposed check_8f1a263e830b_23 f :=
  opposed_iff _ _
example : probes check_8f1a263e830b_23 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《辽宁省黑土地保护条例》
https://flk.npc.gov.cn/detail?id=ff808181922891870192660718095757
原文节选
第二十条（节选）　因突发事件造成黑土地污染或者破坏的，当事人应当及时向当地县人民政府有关部门报告。
条件义务
-/
def check_84b33b841b09_20 : Clause := .duty "因突发事件造成黑土地污染或者破坏的" "当事人" "及时向当地县人民政府有关部门报告"
theorem rule_84b33b841b09_20 (f : Key → Fact) :
    evaluate check_84b33b841b09_20 f = .opposed ↔ Opposed check_84b33b841b09_20 f :=
  opposed_iff _ _
example : probes check_84b33b841b09_20 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《辽宁省黑土地保护条例》
https://flk.npc.gov.cn/detail?id=ff808181922891870192660718095757
原文节选
第二十五条（节选）　建设项目占用黑土地的，应当按照规定的标准对耕作层的土壤进行剥离。
条件义务
-/
def check_84b33b841b09_25 : Clause := .duty "建设项目占用黑土地的" "" "按照规定的标准对耕作层的土壤进行剥离"
theorem rule_84b33b841b09_25 (f : Key → Fact) :
    evaluate check_84b33b841b09_25 f = .opposed ↔ Opposed check_84b33b841b09_25 f :=
  opposed_iff _ _
example : probes check_84b33b841b09_25 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

end LocalLaw.Supplement

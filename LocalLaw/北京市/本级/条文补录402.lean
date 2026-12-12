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

/- 《北京市审计条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24df58018c90c064657f94
原文节选
第十三条（节选）　审计机关应当将审计报告、专项审计调查报告和审计决定书送达被审计单位和有关主管机关、单位，并报上一级审计机关。
并列义务
-/
def check_acffbde165ae_13 : Clause := .both "审计机关" "将审计报告、专项审计调查报告和审计决定书送达被审计单位和有关主管机关、单位" "报上一级审计机关"
theorem rule_acffbde165ae_13 (f : Key → Fact) :
    evaluate check_acffbde165ae_13 f = .opposed ↔ Opposed check_acffbde165ae_13 f :=
  opposed_iff _ _
example : probes check_acffbde165ae_13 =
    (.aligned, .opposed, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《北京市市容环境卫生条例》
https://flk.npc.gov.cn/detail?id=ff8081817c7932cd017c81e9f8d73352
原文节选
第二十八条（节选）　出现破旧、污损的，应当及时粉刷、修饰。
条件义务
-/
def check_eece1816ecf7_28 : Clause := .duty "出现破旧、污损的" "" "及时粉刷、修饰"
theorem rule_eece1816ecf7_28 (f : Key → Fact) :
    evaluate check_eece1816ecf7_28 f = .opposed ↔ Opposed check_eece1816ecf7_28 f :=
  opposed_iff _ _
example : probes check_eece1816ecf7_28 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《北京市市容环境卫生条例》
https://flk.npc.gov.cn/detail?id=ff8081817c7932cd017c81e9f8d73352
原文节选
第四十九条（节选）　车身不整洁或者破损的，应当及时清洗、维修。
条件义务
-/
def check_eece1816ecf7_49 : Clause := .duty "车身不整洁或者破损的" "" "及时清洗、维修"
theorem rule_eece1816ecf7_49 (f : Key → Fact) :
    evaluate check_eece1816ecf7_49 f = .opposed ↔ Opposed check_eece1816ecf7_49 f :=
  opposed_iff _ _
example : probes check_eece1816ecf7_49 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《北京市建筑绿色发展条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24da9e018c90d0b6f81758
原文节选
第十三条（节选）　提高全市或者部分区域、部分类型新建建筑绿色发展要求和执行标准的，市、区住房城乡建设部门应当报同级人民政府同意后实施。
条件义务
-/
def check_869b4067cc8c_13 : Clause := .duty "提高全市或者部分区域、部分类型新建建筑绿色发展要求和执行标准的" "市、区住房城乡建设部门" "报同级人民政府同意后实施"
theorem rule_869b4067cc8c_13 (f : Key → Fact) :
    evaluate check_869b4067cc8c_13 f = .opposed ↔ Opposed check_869b4067cc8c_13 f :=
  opposed_iff _ _
example : probes check_869b4067cc8c_13 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《北京市建筑绿色发展条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24da9e018c90d0b6f81758
原文节选
第十九条（节选）　未进行查验或者查验不合格的，不得出具竣工验收合格报告。
条件禁止
-/
def check_869b4067cc8c_19 : Clause := .ban "未进行查验或者查验不合格的" "" "出具竣工验收合格报告"
theorem rule_869b4067cc8c_19 (f : Key → Fact) :
    evaluate check_869b4067cc8c_19 f = .opposed ↔ Opposed check_869b4067cc8c_19 f :=
  opposed_iff _ _
example : probes check_869b4067cc8c_19 =
    (.opposed, .aligned, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《北京市建设工程质量条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127fafb053bde
原文节选
第二十九条（节选）　建设工程由多个单位合作设计的，各设计单位应当通过合作协议确定各自的工作内容和责任划分。
条件义务
-/
def check_635dcb8af2d1_29 : Clause := .duty "建设工程由多个单位合作设计的" "各设计单位" "通过合作协议确定各自的工作内容和责任划分"
theorem rule_635dcb8af2d1_29 (f : Key → Fact) :
    evaluate check_635dcb8af2d1_29 f = .opposed ↔ Opposed check_635dcb8af2d1_29 f :=
  opposed_iff _ _
example : probes check_635dcb8af2d1_29 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《北京市建设工程质量条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127fafb053bde
原文节选
第三十条（节选）　建设工程进行改建、扩建的，建设单位应当委托原设计单位或者具有相同或者以上资质等级的设计单位设计。
条件义务
-/
def check_635dcb8af2d1_30 : Clause := .duty "建设工程进行改建、扩建的" "建设单位" "委托原设计单位或者具有相同或者以上资质等级的设计单位设计"
theorem rule_635dcb8af2d1_30 (f : Key → Fact) :
    evaluate check_635dcb8af2d1_30 f = .opposed ↔ Opposed check_635dcb8af2d1_30 f :=
  opposed_iff _ _
example : probes check_635dcb8af2d1_30 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《北京市建设工程质量条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127fafb053bde
原文节选
第三十二条（节选）　设计变更或者工程洽商改变施工图设计文件内容的，设计技术人员应当按照规定签字签章。
条件义务
-/
def check_635dcb8af2d1_32 : Clause := .duty "设计变更或者工程洽商改变施工图设计文件内容的" "设计技术人员" "按照规定签字签章"
theorem rule_635dcb8af2d1_32 (f : Key → Fact) :
    evaluate check_635dcb8af2d1_32 f = .opposed ↔ Opposed check_635dcb8af2d1_32 f :=
  opposed_iff _ _
example : probes check_635dcb8af2d1_32 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《北京市建设工程质量条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127fafb053bde
原文节选
第三十八条（节选）　相关工程建设标准、施工图设计文件要求实施第三方监测的，建设单位应当委托监测单位进行监测。
条件义务
-/
def check_635dcb8af2d1_38 : Clause := .duty "相关工程建设标准、施工图设计文件要求实施第三方监测的" "建设单位" "委托监测单位进行监测"
theorem rule_635dcb8af2d1_38 (f : Key → Fact) :
    evaluate check_635dcb8af2d1_38 f = .opposed ↔ Opposed check_635dcb8af2d1_38 f :=
  opposed_iff _ _
example : probes check_635dcb8af2d1_38 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《北京市建设工程质量条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127fafb053bde
原文节选
第六十一条（节选）　建设单位调整勘察、设计周期和施工工期的，应当承担相应增加费用。
条件义务
-/
def check_635dcb8af2d1_61 : Clause := .duty "建设单位调整勘察、设计周期和施工工期的" "" "承担相应增加费用"
theorem rule_635dcb8af2d1_61 (f : Key → Fact) :
    evaluate check_635dcb8af2d1_61 f = .opposed ↔ Opposed check_635dcb8af2d1_61 f :=
  opposed_iff _ _
example : probes check_635dcb8af2d1_61 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《北京市征兵工作条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280be3d24c9b
原文节选
第三十一条（节选）　义务兵原所在单位上年度人均收入高于优待金标准的，原所在单位应当给予适当补贴。
条件义务
-/
def check_c8e0383d6045_31 : Clause := .duty "义务兵原所在单位上年度人均收入高于优待金标准的" "原所在单位" "给予适当补贴"
theorem rule_c8e0383d6045_31 (f : Key → Fact) :
    evaluate check_c8e0383d6045_31 f = .opposed ↔ Opposed check_c8e0383d6045_31 f :=
  opposed_iff _ _
example : probes check_c8e0383d6045_31 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《北京市志愿服务促进条例》
https://flk.npc.gov.cn/detail?id=ff80808176f4de080176fe7dfacb0b88
原文节选
第十二条（节选）　组织未成年人参与志愿服务活动的，应当与其年龄、智力、身心健康状况相适应。
条件义务
-/
def check_1c2eccfbe339_12 : Clause := .duty "组织未成年人参与志愿服务活动的" "" "与其年龄、智力、身心健康状况相适应"
theorem rule_1c2eccfbe339_12 (f : Key → Fact) :
    evaluate check_1c2eccfbe339_12 f = .opposed ↔ Opposed check_1c2eccfbe339_12 f :=
  opposed_iff _ _
example : probes check_1c2eccfbe339_12 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《北京市户外广告设施、牌匾标识和标语宣传品设置管理条例》
https://flk.npc.gov.cn/detail?id=ff80818179f5d2480179f9e115c00295
原文节选
第十五条（节选）　尚未制定街区户外广告设施设置规划的，不得设置户外广告设施。
条件禁止
-/
def check_a7be32fafc73_15 : Clause := .ban "尚未制定街区户外广告设施设置规划的" "" "设置户外广告设施"
theorem rule_a7be32fafc73_15 (f : Key → Fact) :
    evaluate check_a7be32fafc73_15 f = .opposed ↔ Opposed check_a7be32fafc73_15 f :=
  opposed_iff _ _
example : probes check_a7be32fafc73_15 =
    (.opposed, .aligned, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《北京市户外广告设施、牌匾标识和标语宣传品设置管理条例》
https://flk.npc.gov.cn/detail?id=ff80818179f5d2480179f9e115c00295
原文节选
第三十八条（节选）　经许可在公共场所设置标语宣传品的，应当按照城市管理部门许可的范围、地点、形式、数量、规格和期限设置。
条件义务
-/
def check_a7be32fafc73_38 : Clause := .duty "经许可在公共场所设置标语宣传品的" "" "按照城市管理部门许可的范围、地点、形式、数量、规格和期限设置"
theorem rule_a7be32fafc73_38 (f : Key → Fact) :
    evaluate check_a7be32fafc73_38 f = .opposed ↔ Opposed check_a7be32fafc73_38 f :=
  opposed_iff _ _
example : probes check_a7be32fafc73_38 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《北京市房屋建筑使用安全条例》
https://flk.npc.gov.cn/detail?id=ff8081819ae8b25b019aedafd2ca3c19
原文节选
第二十四条（节选）　房屋建筑在建设工程质量保修范围和保修期限内出现质量缺陷的，建设、勘察、设计、施工、监理等单位应当依法承担相应的保修责任。
条件义务
-/
def check_0358d2cfdd3e_24 : Clause := .duty "房屋建筑在建设工程质量保修范围和保修期限内出现质量缺陷的" "建设、勘察、设计、施工、监理等单位" "依法承担相应的保修责任"
theorem rule_0358d2cfdd3e_24 (f : Key → Fact) :
    evaluate check_0358d2cfdd3e_24 f = .opposed ↔ Opposed check_0358d2cfdd3e_24 f :=
  opposed_iff _ _
example : probes check_0358d2cfdd3e_24 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《北京市技术市场条例》
https://flk.npc.gov.cn/detail?id=ff808181971b86bf0197d45e30655ceb
原文节选
第三条（节选）　技术交易涉及国家安全、国家秘密的，应当按照国家有关规定办理。
条件义务
-/
def check_c045ca4c6261_3 : Clause := .duty "技术交易涉及国家安全、国家秘密的" "" "按照国家有关规定办理"
theorem rule_c045ca4c6261_3 (f : Key → Fact) :
    evaluate check_c045ca4c6261_3 f = .opposed ↔ Opposed check_c045ca4c6261_3 f :=
  opposed_iff _ _
example : probes check_c045ca4c6261_3 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《北京市技术市场条例》
https://flk.npc.gov.cn/detail?id=ff808181971b86bf0197d45e30655ceb
原文节选
第十一条（节选）　政府财政投入为主的科技计划项目适宜招标的，应当招标。
条件义务
-/
def check_c045ca4c6261_11 : Clause := .duty "政府财政投入为主的科技计划项目适宜招标的" "" "招标"
theorem rule_c045ca4c6261_11 (f : Key → Fact) :
    evaluate check_c045ca4c6261_11 f = .opposed ↔ Opposed check_c045ca4c6261_11 f :=
  opposed_iff _ _
example : probes check_c045ca4c6261_11 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《北京市招标投标条例》
https://flk.npc.gov.cn/detail?id=ff8081817c793497017c8313ebbb3884
原文节选
第十五条（节选）　招标人公开招标的，应当发布招标公告。
条件义务
-/
def check_2acedd4bc502_15 : Clause := .duty "招标人公开招标的" "" "发布招标公告"
theorem rule_2acedd4bc502_15 (f : Key → Fact) :
    evaluate check_2acedd4bc502_15 f = .opposed ↔ Opposed check_2acedd4bc502_15 f :=
  opposed_iff _ _
example : probes check_2acedd4bc502_15 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《北京市招标投标条例》
https://flk.npc.gov.cn/detail?id=ff8081817c793497017c8313ebbb3884
原文节选
第十六条（节选）　招标公告或者资格预审公告中没有载明预审后投标人数量的，招标人不得限制达到资格预审标准的投标人进行投标。
条件禁止
-/
def check_2acedd4bc502_16 : Clause := .ban "招标公告或者资格预审公告中没有载明预审后投标人数量的" "招标人" "限制达到资格预审标准的投标人进行投标"
theorem rule_2acedd4bc502_16 (f : Key → Fact) :
    evaluate check_2acedd4bc502_16 f = .opposed ↔ Opposed check_2acedd4bc502_16 f :=
  opposed_iff _ _
example : probes check_2acedd4bc502_16 =
    (.opposed, .aligned, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《北京市招标投标条例》
https://flk.npc.gov.cn/detail?id=ff8081817c793497017c8313ebbb3884
原文节选
第十七条（节选）　投标文件不同文本之间有歧义的，应当以中文文本为准。
条件义务
-/
def check_2acedd4bc502_17 : Clause := .duty "投标文件不同文本之间有歧义的" "" "以中文文本为准"
theorem rule_2acedd4bc502_17 (f : Key → Fact) :
    evaluate check_2acedd4bc502_17 f = .opposed ↔ Opposed check_2acedd4bc502_17 f :=
  opposed_iff _ _
example : probes check_2acedd4bc502_17 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《北京市招标投标条例》
https://flk.npc.gov.cn/detail?id=ff8081817c793497017c8313ebbb3884
原文节选
第二十一条（节选）　投标人在投标截止时间之前撤回投标的，应当书面通知招标人。
条件义务
-/
def check_2acedd4bc502_21 : Clause := .duty "投标人在投标截止时间之前撤回投标的" "" "书面通知招标人"
theorem rule_2acedd4bc502_21 (f : Key → Fact) :
    evaluate check_2acedd4bc502_21 f = .opposed ↔ Opposed check_2acedd4bc502_21 f :=
  opposed_iff _ _
example : probes check_2acedd4bc502_21 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《北京市招标投标条例》
https://flk.npc.gov.cn/detail?id=ff8081817c793497017c8313ebbb3884
原文节选
第二十九条（节选）　采用招标方式确定基础设施和公用事业项目的投资主体、经营主体以及政府投资和政府融资项目的项目法人的，应当采用综合评估法评标。
条件义务
-/
def check_2acedd4bc502_29 : Clause := .duty "采用招标方式确定基础设施和公用事业项目的投资主体、经营主体以及政府投资和政府融资项目的项目法人的" "" "采用综合评估法评标"
theorem rule_2acedd4bc502_29 (f : Key → Fact) :
    evaluate check_2acedd4bc502_29 f = .opposed ↔ Opposed check_2acedd4bc502_29 f :=
  opposed_iff _ _
example : probes check_2acedd4bc502_29 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《北京市数字经济促进条例》
https://flk.npc.gov.cn/detail?id=ff808181862eda2a018634fb58021e67
原文节选
第十六条（节选）　公共机构应当确保汇聚数据的合法、准确、完整、及时，并探索建立新型数据目录管理方式。
并列义务
-/
def check_38d40b066a52_16 : Clause := .both "公共机构" "确保汇聚数据的合法、准确、完整、及时" "探索建立新型数据目录管理方式"
theorem rule_38d40b066a52_16 (f : Key → Fact) :
    evaluate check_38d40b066a52_16 f = .opposed ↔ Opposed check_38d40b066a52_16 f :=
  opposed_iff _ _
example : probes check_38d40b066a52_16 =
    (.aligned, .opposed, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《北京市旅游条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161289076504716
原文节选
第四十九条（节选）　旅行社通过网络交易平台经营旅行社业务的，应当向网络交易平台经营者提供旅行社业务经营许可证。
条件义务
-/
def check_4c578a87a59e_49 : Clause := .duty "旅行社通过网络交易平台经营旅行社业务的" "" "向网络交易平台经营者提供旅行社业务经营许可证"
theorem rule_4c578a87a59e_49 (f : Key → Fact) :
    evaluate check_4c578a87a59e_49 f = .opposed ↔ Opposed check_4c578a87a59e_49 f :=
  opposed_iff _ _
example : probes check_4c578a87a59e_49 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《北京市旅游条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161289076504716
原文节选
第五十一条（节选）　市旅游行政部门、网信部门发现网络信息搜索结果含有虚假旅游经营信息的，应当责令网络信息搜索服务提供者采取必要措施停止提供相关搜索结果。
条件义务
-/
def check_4c578a87a59e_51 : Clause := .duty "市旅游行政部门、网信部门发现网络信息搜索结果含有虚假旅游经营信息的" "" "责令网络信息搜索服务提供者采取必要措施停止提供相关搜索结果"
theorem rule_4c578a87a59e_51 (f : Key → Fact) :
    evaluate check_4c578a87a59e_51 f = .opposed ↔ Opposed check_4c578a87a59e_51 f :=
  opposed_iff _ _
example : probes check_4c578a87a59e_51 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《北京市旅游条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161289076504716
原文节选
第六十二条（节选）　有关行政部门在监督检查中发现旅游违法行为涉嫌构成犯罪的，应当及时移送公安机关。
条件义务
-/
def check_4c578a87a59e_62 : Clause := .duty "有关行政部门在监督检查中发现旅游违法行为涉嫌构成犯罪的" "" "及时移送公安机关"
theorem rule_4c578a87a59e_62 (f : Key → Fact) :
    evaluate check_4c578a87a59e_62 f = .opposed ↔ Opposed check_4c578a87a59e_62 f :=
  opposed_iff _ _
example : probes check_4c578a87a59e_62 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《北京市无障碍环境建设条例》
https://flk.npc.gov.cn/detail?id=ff8081817c79349c017c832a646e3831
原文节选
第十六条（节选）　出租汽车经营者应当配置一定比例的供使用轮椅乘客乘坐的无障碍车辆，并为残疾人、老年人等社会成员预约使用提供便利。
并列义务
-/
def check_79c697495497_16 : Clause := .both "出租汽车经营者" "配置一定比例的供使用轮椅乘客乘坐的无障碍车辆" "为残疾人、老年人等社会成员预约使用提供便利"
theorem rule_79c697495497_16 (f : Key → Fact) :
    evaluate check_79c697495497_16 f = .opposed ↔ Opposed check_79c697495497_16 f :=
  opposed_iff _ _
example : probes check_79c697495497_16 =
    (.aligned, .opposed, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《北京市无障碍环境建设条例》
https://flk.npc.gov.cn/detail?id=ff8081817c79349c017c832a646e3831
原文节选
第十七条（节选）　停车场管理人员应当进行引导，并提供必要的便利服务。
并列义务
-/
def check_79c697495497_17 : Clause := .both "停车场管理人员" "进行引导" "提供必要的便利服务"
theorem rule_79c697495497_17 (f : Key → Fact) :
    evaluate check_79c697495497_17 f = .opposed ↔ Opposed check_79c697495497_17 f :=
  opposed_iff _ _
example : probes check_79c697495497_17 =
    (.aligned, .opposed, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《北京市无障碍环境建设条例》
https://flk.npc.gov.cn/detail?id=ff8081817c79349c017c832a646e3831
原文节选
第二十三条（节选）　政府通过视频方式发布涉及自然灾害、事故灾难、公共卫生事件等突发事件信息的，应当同时采取实时字幕、手语等无障碍方式。
条件义务
-/
def check_79c697495497_23 : Clause := .duty "政府通过视频方式发布涉及自然灾害、事故灾难、公共卫生事件等突发事件信息的" "" "同时采取实时字幕、手语等无障碍方式"
theorem rule_79c697495497_23 (f : Key → Fact) :
    evaluate check_79c697495497_23 f = .opposed ↔ Opposed check_79c697495497_23 f :=
  opposed_iff _ _
example : probes check_79c697495497_23 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《北京市无障碍环境建设条例》
https://flk.npc.gov.cn/detail?id=ff8081817c79349c017c832a646e3831
原文节选
第三十一条（节选）　符合机动车驾驶资格考试条件的听力障碍者参加考试的，公安机关交通管理部门应当为其提供便利。
条件义务
-/
def check_79c697495497_31 : Clause := .duty "符合机动车驾驶资格考试条件的听力障碍者参加考试的" "公安机关交通管理部门" "为其提供便利"
theorem rule_79c697495497_31 (f : Key → Fact) :
    evaluate check_79c697495497_31 f = .opposed ↔ Opposed check_79c697495497_31 f :=
  opposed_iff _ _
example : probes check_79c697495497_31 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《北京市未成年人保护条例》
https://flk.npc.gov.cn/detail?id=ff808181889571e00188ad4a228e30e0
原文节选
第二十九条（节选）　在学校、幼儿园周边开展生产、经营及其他活动的，应当符合法律、法规的规定。
条件义务
-/
def check_1885527c062b_29 : Clause := .duty "在学校、幼儿园周边开展生产、经营及其他活动的" "" "符合法律、法规的规定"
theorem rule_1885527c062b_29 (f : Key → Fact) :
    evaluate check_1885527c062b_29 f = .opposed ↔ Opposed check_1885527c062b_29 f :=
  opposed_iff _ _
example : probes check_1885527c062b_29 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《北京市机动车停车条例》
https://flk.npc.gov.cn/detail?id=ff8081818e750883018ef527203b737c
原文节选
第十三条（节选）　停车设施管理单位应当予以支持和配合，并提供便利。
并列义务
-/
def check_68a446d89fc1_13 : Clause := .both "停车设施管理单位" "予以支持和配合" "提供便利"
theorem rule_68a446d89fc1_13 (f : Key → Fact) :
    evaluate check_68a446d89fc1_13 f = .opposed ↔ Opposed check_68a446d89fc1_13 f :=
  opposed_iff _ _
example : probes check_68a446d89fc1_13 =
    (.aligned, .opposed, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《北京市机动车停车条例》
https://flk.npc.gov.cn/detail?id=ff8081818e750883018ef527203b737c
原文节选
第十八条（节选）　影响交通运行的，应当及时调整或者取消。
条件义务
-/
def check_68a446d89fc1_18 : Clause := .duty "影响交通运行的" "" "及时调整或者取消"
theorem rule_68a446d89fc1_18 (f : Key → Fact) :
    evaluate check_68a446d89fc1_18 f = .opposed ↔ Opposed check_68a446d89fc1_18 f :=
  opposed_iff _ _
example : probes check_68a446d89fc1_18 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《北京市机动车和非道路移动机械排放污染防治条例》
https://flk.npc.gov.cn/detail?id=ff808081713927d1017176753e284977
原文节选
第十八条（节选）　出租汽车、租赁汽车、驾校教练汽车以及从事运输经营的轻型汽油车辆的行驶里程超过标准规定的环保耐久性里程的，应当更换尾气净化装置。
条件义务
-/
def check_bb673a918136_18 : Clause := .duty "出租汽车、租赁汽车、驾校教练汽车以及从事运输经营的轻型汽油车辆的行驶里程超过标准规定的环保耐久性里程的" "" "更换尾气净化装置"
theorem rule_bb673a918136_18 (f : Key → Fact) :
    evaluate check_bb673a918136_18 f = .opposed ↔ Opposed check_bb673a918136_18 f :=
  opposed_iff _ _
example : probes check_bb673a918136_18 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《北京市机动车和非道路移动机械排放污染防治条例》
https://flk.npc.gov.cn/detail?id=ff808081713927d1017176753e284977
原文节选
第二十三条（节选）　市交通部门应当向社会公布在本市依法备案的机动车维修经营者目录，并制定机动车排放达标维修服务规范。
并列义务
-/
def check_bb673a918136_23 : Clause := .both "市交通部门" "向社会公布在本市依法备案的机动车维修经营者目录" "制定机动车排放达标维修服务规范"
theorem rule_bb673a918136_23 (f : Key → Fact) :
    evaluate check_bb673a918136_23 f = .opposed ↔ Opposed check_bb673a918136_23 f :=
  opposed_iff _ _
example : probes check_bb673a918136_23 =
    (.aligned, .opposed, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《北京市殡葬管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161286b914c2a0d
原文节选
第八条（节选）　实行土葬的，应当在指定地点埋葬。
条件义务
-/
def check_fcc798a40ffb_8 : Clause := .duty "实行土葬的" "" "在指定地点埋葬"
theorem rule_fcc798a40ffb_8 (f : Key → Fact) :
    evaluate check_fcc798a40ffb_8 f = .opposed ↔ Opposed check_fcc798a40ffb_8 f :=
  opposed_iff _ _
example : probes check_fcc798a40ffb_8 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《北京市民兵预备役工作条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280f56854fbd
原文节选
第七条（节选）　按照规定不建立民兵组织的，应当对符合条件的公民进行预备役登记。
条件义务
-/
def check_c5e5fcb31220_7 : Clause := .duty "按照规定不建立民兵组织的" "" "对符合条件的公民进行预备役登记"
theorem rule_c5e5fcb31220_7 (f : Key → Fact) :
    evaluate check_c5e5fcb31220_7 f = .opposed ↔ Opposed check_c5e5fcb31220_7 f :=
  opposed_iff _ _
example : probes check_c5e5fcb31220_7 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《北京市气象灾害防御条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba692e7f82016998ce77cf67fc
原文节选
第十八条（节选）　项目审批部门应当统筹考虑气候的适宜性、影响性、风险性，并征求气象主管机构的意见。
并列义务
-/
def check_3672cad15814_18 : Clause := .both "项目审批部门" "统筹考虑气候的适宜性、影响性、风险性" "征求气象主管机构的意见"
theorem rule_3672cad15814_18 (f : Key → Fact) :
    evaluate check_3672cad15814_18 f = .opposed ↔ Opposed check_3672cad15814_18 f :=
  opposed_iff _ _
example : probes check_3672cad15814_18 =
    (.aligned, .opposed, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《北京市气象灾害防御条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba692e7f82016998ce77cf67fc
原文节选
第三十九条（节选）　市和区人民政府应当支持和鼓励已建成的工程项目补建雨水收集利用设施，并在农村地区因地制宜建设雨水收集利用设施。
并列义务
-/
def check_3672cad15814_39 : Clause := .both "市和区人民政府" "支持和鼓励已建成的工程项目补建雨水收集利用设施" "在农村地区因地制宜建设雨水收集利用设施"
theorem rule_3672cad15814_39 (f : Key → Fact) :
    evaluate check_3672cad15814_39 f = .opposed ↔ Opposed check_3672cad15814_39 f :=
  opposed_iff _ _
example : probes check_3672cad15814_39 =
    (.aligned, .opposed, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《北京市水土保持条例》
https://flk.npc.gov.cn/detail?id=ff808181971b897301978c3e7cb93808
原文节选
第十五条（节选）　水行政部门应当统筹本行政区域内生态清洁小流域建设，并会同有关部门因地制宜制定生态清洁小流域建设方案。
并列义务
-/
def check_59c897e1fced_15 : Clause := .both "水行政部门" "统筹本行政区域内生态清洁小流域建设" "会同有关部门因地制宜制定生态清洁小流域建设方案"
theorem rule_59c897e1fced_15 (f : Key → Fact) :
    evaluate check_59c897e1fced_15 f = .opposed ↔ Opposed check_59c897e1fced_15 f :=
  opposed_iff _ _
example : probes check_59c897e1fced_15 =
    (.aligned, .opposed, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《北京市水污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819f691a4a019f6e28d3f21876
原文节选
第二十三条（节选）　建设或者运行水环境监测设施需要相关机关、团体、企业事业单位或者其他组织提供便利条件的，相关机关、团体、企业事业单位或者其他组织应当予以配合。
条件义务
-/
def check_c07088b7d566_23 : Clause := .duty "建设或者运行水环境监测设施需要相关机关、团体、企业事业单位或者其他组织提供便利条件的" "相关机关、团体、企业事业单位或者其他组织" "予以配合"
theorem rule_c07088b7d566_23 (f : Key → Fact) :
    evaluate check_c07088b7d566_23 f = .opposed ↔ Opposed check_c07088b7d566_23 f :=
  opposed_iff _ _
example : probes check_c07088b7d566_23 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《北京市水污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819f691a4a019f6e28d3f21876
原文节选
第二十五条（节选）　对举报属实的，应当对举报人给予奖励。
条件义务
-/
def check_c07088b7d566_25 : Clause := .duty "对举报属实的" "" "对举报人给予奖励"
theorem rule_c07088b7d566_25 (f : Key → Fact) :
    evaluate check_c07088b7d566_25 f = .opposed ↔ Opposed check_c07088b7d566_25 f :=
  opposed_iff _ _
example : probes check_c07088b7d566_25 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《北京市水污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819f691a4a019f6e28d3f21876
原文节选
第四十二条（节选）　污水处理单位将产生的污泥委托其他单位处置的，应当与被委托单位约定双方的污染防治责任。
条件义务
-/
def check_c07088b7d566_42 : Clause := .duty "污水处理单位将产生的污泥委托其他单位处置的" "" "与被委托单位约定双方的污染防治责任"
theorem rule_c07088b7d566_42 (f : Key → Fact) :
    evaluate check_c07088b7d566_42 f = .opposed ↔ Opposed check_c07088b7d566_42 f :=
  opposed_iff _ _
example : probes check_c07088b7d566_42 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《北京市水污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819f691a4a019f6e28d3f21876
原文节选
第四十三条（节选）　现有污水处理设施不能达到污泥处理标准的，应当限期进行改造完善。
条件义务
-/
def check_c07088b7d566_43 : Clause := .duty "现有污水处理设施不能达到污泥处理标准的" "" "限期进行改造完善"
theorem rule_c07088b7d566_43 (f : Key → Fact) :
    evaluate check_c07088b7d566_43 f = .opposed ↔ Opposed check_c07088b7d566_43 f :=
  opposed_iff _ _
example : probes check_c07088b7d566_43 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《北京市水污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819f691a4a019f6e28d3f21876
原文节选
第四十四条（节选）　政府投资的沙荒地治理、园林绿化、土壤改良等项目实施政府采购的，应当优先采购符合国家和本市相关标准的污泥衍生产品。
条件义务
-/
def check_c07088b7d566_44 : Clause := .duty "政府投资的沙荒地治理、园林绿化、土壤改良等项目实施政府采购的" "" "优先采购符合国家和本市相关标准的污泥衍生产品"
theorem rule_c07088b7d566_44 (f : Key → Fact) :
    evaluate check_c07088b7d566_44 f = .opposed ↔ Opposed check_c07088b7d566_44 f :=
  opposed_iff _ _
example : probes check_c07088b7d566_44 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《北京市水污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819f691a4a019f6e28d3f21876
原文节选
第五十条（节选）　水产养殖的排水直接排入地表水体的，应当达到受纳水体水环境功能区的要求。
条件义务
-/
def check_c07088b7d566_50 : Clause := .duty "水产养殖的排水直接排入地表水体的" "" "达到受纳水体水环境功能区的要求"
theorem rule_c07088b7d566_50 (f : Key → Fact) :
    evaluate check_c07088b7d566_50 f = .opposed ↔ Opposed check_c07088b7d566_50 f :=
  opposed_iff _ _
example : probes check_c07088b7d566_50 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《北京市水污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819f691a4a019f6e28d3f21876
原文节选
第六十六条（节选）　人工回灌补给地下水的，不得恶化地下水水质。
条件禁止
-/
def check_c07088b7d566_66 : Clause := .ban "人工回灌补给地下水的" "" "恶化地下水水质"
theorem rule_c07088b7d566_66 (f : Key → Fact) :
    evaluate check_c07088b7d566_66 f = .opposed ↔ Opposed check_c07088b7d566_66 f :=
  opposed_iff _ _
example : probes check_c07088b7d566_66 =
    (.opposed, .aligned, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《北京市河湖保护管理条例》
https://flk.npc.gov.cn/detail?id=ff808181971b83ab01978c3dd12d4363
原文节选
第十四条（节选）　有关部门编制各类专业规划涉及河湖的，应当征求水行政主管部门的意见。
条件义务
-/
def check_67ba9cb96090_14 : Clause := .duty "有关部门编制各类专业规划涉及河湖的" "" "征求水行政主管部门的意见"
theorem rule_67ba9cb96090_14 (f : Key → Fact) :
    evaluate check_67ba9cb96090_14 f = .opposed ↔ Opposed check_67ba9cb96090_14 f :=
  opposed_iff _ _
example : probes check_67ba9cb96090_14 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《北京市河湖保护管理条例》
https://flk.npc.gov.cn/detail?id=ff808181971b83ab01978c3dd12d4363
原文节选
第二十八条（节选）　需要在河湖管理范围内新建、改建或者扩大排水口的，应当经有管辖权的水行政主管部门审查批准。
条件义务
-/
def check_67ba9cb96090_28 : Clause := .duty "需要在河湖管理范围内新建、改建或者扩大排水口的" "" "经有管辖权的水行政主管部门审查批准"
theorem rule_67ba9cb96090_28 (f : Key → Fact) :
    evaluate check_67ba9cb96090_28 f = .opposed ↔ Opposed check_67ba9cb96090_28 f :=
  opposed_iff _ _
example : probes check_67ba9cb96090_28 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《北京市测绘条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128106f9750ce
原文节选
第三十七条（节选）　涉及军用控制点的，应当征得军队测绘行政主管部门同意。
条件义务
-/
def check_c48ba73bd3a9_37 : Clause := .duty "涉及军用控制点的" "" "征得军队测绘行政主管部门同意"
theorem rule_c48ba73bd3a9_37 (f : Key → Fact) :
    evaluate check_c48ba73bd3a9_37 f = .opposed ↔ Opposed check_c48ba73bd3a9_37 f :=
  opposed_iff _ _
example : probes check_c48ba73bd3a9_37 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《北京市消防条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760196561690e44c66
原文节选
第二十条（节选）　新建、改建公共供水设施的，建设单位应当按照国家和本市标准同步建设消火栓等消防供水设施。
条件义务
-/
def check_e9ae54ac125c_20 : Clause := .duty "新建、改建公共供水设施的" "建设单位" "按照国家和本市标准同步建设消火栓等消防供水设施"
theorem rule_e9ae54ac125c_20 (f : Key → Fact) :
    evaluate check_e9ae54ac125c_20 f = .opposed ↔ Opposed check_e9ae54ac125c_20 f :=
  opposed_iff _ _
example : probes check_e9ae54ac125c_20 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《北京市消防条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760196561690e44c66
原文节选
第五十二条（节选）　在消防安全领域有国家标准、行业标准的，应当执行国家标准、行业标准。
条件义务
-/
def check_e9ae54ac125c_52 : Clause := .duty "在消防安全领域有国家标准、行业标准的" "" "执行国家标准、行业标准"
theorem rule_e9ae54ac125c_52 (f : Key → Fact) :
    evaluate check_e9ae54ac125c_52 f = .opposed ↔ Opposed check_e9ae54ac125c_52 f :=
  opposed_iff _ _
example : probes check_e9ae54ac125c_52 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《北京市消防条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760196561690e44c66
原文节选
第六十七条（节选）　各级人民政府应当为国家综合性消防救援队、政府专职消防队开展应急救援工作配备相应的应急救援装备，并保障工作所需经费。
并列义务
-/
def check_e9ae54ac125c_67 : Clause := .both "各级人民政府" "为国家综合性消防救援队、政府专职消防队开展应急救援工作配备相应的应急救援装备" "保障工作所需经费"
theorem rule_e9ae54ac125c_67 (f : Key → Fact) :
    evaluate check_e9ae54ac125c_67 f = .opposed ↔ Opposed check_e9ae54ac125c_67 f :=
  opposed_iff _ _
example : probes check_e9ae54ac125c_67 =
    (.aligned, .opposed, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《北京市湿地保护条例》
https://flk.npc.gov.cn/detail?id=ff8080816eea6bee016eee589cf8077f
原文节选
第十一条（节选）　确需修改的，应当按照原审批程序报批、备案。
条件义务
-/
def check_89753a224609_11 : Clause := .duty "确需修改的" "" "按照原审批程序报批、备案"
theorem rule_89753a224609_11 (f : Key → Fact) :
    evaluate check_89753a224609_11 f = .opposed ↔ Opposed check_89753a224609_11 f :=
  opposed_iff _ _
example : probes check_89753a224609_11 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《北京市燃气管理条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f88017857c2aecd75a4
原文节选
第五条（节选）　燃气供应企业应当对燃气供应安全负责，并加强对燃气使用安全的服务指导和技术保障。
并列义务
-/
def check_5f15951357a5_5 : Clause := .both "燃气供应企业" "对燃气供应安全负责" "加强对燃气使用安全的服务指导和技术保障"
theorem rule_5f15951357a5_5 (f : Key → Fact) :
    evaluate check_5f15951357a5_5 f = .opposed ↔ Opposed check_5f15951357a5_5 f :=
  opposed_iff _ _
example : probes check_5f15951357a5_5 =
    (.aligned, .opposed, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《北京市燃气管理条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f88017857c2aecd75a4
原文节选
第十一条（节选）　在城市主干道、繁华商业地段、历史文化保护区等设置燃气调压装置的，应当逐步采用地下等隐蔽设置方式。
条件义务
-/
def check_5f15951357a5_11 : Clause := .duty "在城市主干道、繁华商业地段、历史文化保护区等设置燃气调压装置的" "" "逐步采用地下等隐蔽设置方式"
theorem rule_5f15951357a5_11 (f : Key → Fact) :
    evaluate check_5f15951357a5_11 f = .opposed ↔ Opposed check_5f15951357a5_11 f :=
  opposed_iff _ _
example : probes check_5f15951357a5_11 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《北京市燃气管理条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f88017857c2aecd75a4
原文节选
第十七条（节选）　实施燃气特许经营的，特许经营者或者按照特许经营协议成立的项目公司应当取得燃气经营许可。
条件义务
-/
def check_5f15951357a5_17 : Clause := .duty "实施燃气特许经营的" "特许经营者或者按照特许经营协议成立的项目公司" "取得燃气经营许可"
theorem rule_5f15951357a5_17 (f : Key → Fact) :
    evaluate check_5f15951357a5_17 f = .opposed ↔ Opposed check_5f15951357a5_17 f :=
  opposed_iff _ _
example : probes check_5f15951357a5_17 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《北京市燃气管理条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f88017857c2aecd75a4
原文节选
第二十九条（节选）　管道燃气非居民用户变更户名、用气量、燃气使用性质的，应当到燃气供应企业办理相应手续。
条件义务
-/
def check_5f15951357a5_29 : Clause := .duty "管道燃气非居民用户变更户名、用气量、燃气使用性质的" "" "到燃气供应企业办理相应手续"
theorem rule_5f15951357a5_29 (f : Key → Fact) :
    evaluate check_5f15951357a5_29 f = .opposed ↔ Opposed check_5f15951357a5_29 f :=
  opposed_iff _ _
example : probes check_5f15951357a5_29 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《北京市燃气管理条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f88017857c2aecd75a4
原文节选
第四十五条（节选）　市场监督管理部门发现气瓶不符合安全技术规范要求或者存在严重安全事故隐患的，应当实施查封、扣押。
条件义务
-/
def check_5f15951357a5_45 : Clause := .duty "市场监督管理部门发现气瓶不符合安全技术规范要求或者存在严重安全事故隐患的" "" "实施查封、扣押"
theorem rule_5f15951357a5_45 (f : Key → Fact) :
    evaluate check_5f15951357a5_45 f = .opposed ↔ Opposed check_5f15951357a5_45 f :=
  opposed_iff _ _
example : probes check_5f15951357a5_45 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《北京市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818e750bc6018ef52824412e07
原文节选
第七十条（节选）　业主对公示内容提出异议的，物业服务人应当予以答复。
条件义务
-/
def check_f6387d871123_70 : Clause := .duty "业主对公示内容提出异议的" "物业服务人" "予以答复"
theorem rule_f6387d871123_70 (f : Key → Fact) :
    evaluate check_f6387d871123_70 f = .opposed ↔ Opposed check_f6387d871123_70 f :=
  opposed_iff _ _
example : probes check_f6387d871123_70 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《北京市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818e750bc6018ef52824412e07
原文节选
第七十四条（节选）　物业服务人利用共用部分从事经营活动的，应当将公共收益单独列账。
条件义务
-/
def check_f6387d871123_74 : Clause := .duty "物业服务人利用共用部分从事经营活动的" "" "将公共收益单独列账"
theorem rule_f6387d871123_74 (f : Key → Fact) :
    evaluate check_f6387d871123_74 f = .opposed ↔ Opposed check_f6387d871123_74 f :=
  opposed_iff _ _
example : probes check_f6387d871123_74 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《北京市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818e750bc6018ef52824412e07
原文节选
第八十三条（节选）　专项维修资金余额不足首期筹集金额百分之三十的，业主委员会或者物业管理委员会应当及时通知、督促业主按照届时适用的标准补足专项维修资金。
条件义务
-/
def check_f6387d871123_83 : Clause := .duty "专项维修资金余额不足首期筹集金额百分之三十的" "业主委员会或者物业管理委员会" "及时通知、督促业主按照届时适用的标准补足专项维修资金"
theorem rule_f6387d871123_83 (f : Key → Fact) :
    evaluate check_f6387d871123_83 f = .opposed ↔ Opposed check_f6387d871123_83 f :=
  opposed_iff _ _
example : probes check_f6387d871123_83 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《北京市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818e750bc6018ef52824412e07
原文节选
第八十四条（节选）　业主大会或者业主委员会自行管理共有资金的，应当每季度公布一次自行管理账目。
条件义务
-/
def check_f6387d871123_84 : Clause := .duty "业主大会或者业主委员会自行管理共有资金的" "" "每季度公布一次自行管理账目"
theorem rule_f6387d871123_84 (f : Key → Fact) :
    evaluate check_f6387d871123_84 f = .opposed ↔ Opposed check_f6387d871123_84 f :=
  opposed_iff _ _
example : probes check_f6387d871123_84 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《北京市献血条例》
https://flk.npc.gov.cn/detail?id=ff8081817db1b755017dbbd1aa8b1a74
原文节选
第四十三条（节选）　献血工作机构应当建立应急献血者预备队人员名录，并加强服务和管理。
并列义务
-/
def check_04091771d681_43 : Clause := .both "献血工作机构" "建立应急献血者预备队人员名录" "加强服务和管理"
theorem rule_04091771d681_43 (f : Key → Fact) :
    evaluate check_04091771d681_43 f = .opposed ↔ Opposed check_04091771d681_43 f :=
  opposed_iff _ _
example : probes check_04091771d681_43 =
    (.aligned, .opposed, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《北京市生活垃圾管理条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f88017857d1e40c7657
原文节选
第二十四条（节选）　电子商务经营者在本市销售商品需要使用快递服务的，应当选择使用环保包装材料的经营快递业务的企业。
条件义务
-/
def check_1cbc7a1b3f49_24 : Clause := .duty "电子商务经营者在本市销售商品需要使用快递服务的" "" "选择使用环保包装材料的经营快递业务的企业"
theorem rule_1cbc7a1b3f49_24 (f : Key → Fact) :
    evaluate check_1cbc7a1b3f49_24 f = .opposed ↔ Opposed check_1cbc7a1b3f49_24 f :=
  opposed_iff _ _
example : probes check_1cbc7a1b3f49_24 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《北京市生活垃圾管理条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f88017857d1e40c7657
原文节选
第三十七条（节选）　市城市管理部门应当就生活垃圾分类收集容器的颜色、图文标识、设置标准和地点等制定规范，并向社会公布。
并列义务
-/
def check_1cbc7a1b3f49_37 : Clause := .both "市城市管理部门" "就生活垃圾分类收集容器的颜色、图文标识、设置标准和地点等制定规范" "向社会公布"
theorem rule_1cbc7a1b3f49_37 (f : Key → Fact) :
    evaluate check_1cbc7a1b3f49_37 f = .opposed ↔ Opposed check_1cbc7a1b3f49_37 f :=
  opposed_iff _ _
example : probes check_1cbc7a1b3f49_37 =
    (.aligned, .opposed, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《北京市生活垃圾管理条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f88017857d1e40c7657
原文节选
第四十六条（节选）　设置建筑垃圾消纳场所的，应当取得城市管理部门核发的建筑垃圾消纳场所设置许可。
条件义务
-/
def check_1cbc7a1b3f49_46 : Clause := .duty "设置建筑垃圾消纳场所的" "" "取得城市管理部门核发的建筑垃圾消纳场所设置许可"
theorem rule_1cbc7a1b3f49_46 (f : Key → Fact) :
    evaluate check_1cbc7a1b3f49_46 f = .opposed ↔ Opposed check_1cbc7a1b3f49_46 f :=
  opposed_iff _ _
example : probes check_1cbc7a1b3f49_46 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《北京市生活垃圾管理条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f88017857d1e40c7657
原文节选
第四十九条（节选）　新建大型蔬菜果品批发市场、农贸市场、物流配送中心的，建设单位应当按照规划、标准同步配置废弃蔬菜、果品就地处理设施。
条件义务
-/
def check_1cbc7a1b3f49_49 : Clause := .duty "新建大型蔬菜果品批发市场、农贸市场、物流配送中心的" "建设单位" "按照规划、标准同步配置废弃蔬菜、果品就地处理设施"
theorem rule_1cbc7a1b3f49_49 (f : Key → Fact) :
    evaluate check_1cbc7a1b3f49_49 f = .opposed ↔ Opposed check_1cbc7a1b3f49_49 f :=
  opposed_iff _ _
example : probes check_1cbc7a1b3f49_49 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《北京市生活垃圾管理条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f88017857d1e40c7657
原文节选
第五十五条（节选）　生态环境部门应当定期对生活垃圾集中转运、处理设施的污染物排放情况进行监测，并按照规定发布监测信息。
并列义务
-/
def check_1cbc7a1b3f49_55 : Clause := .both "生态环境部门" "定期对生活垃圾集中转运、处理设施的污染物排放情况进行监测" "按照规定发布监测信息"
theorem rule_1cbc7a1b3f49_55 (f : Key → Fact) :
    evaluate check_1cbc7a1b3f49_55 f = .opposed ↔ Opposed check_1cbc7a1b3f49_55 f :=
  opposed_iff _ _
example : probes check_1cbc7a1b3f49_55 =
    (.aligned, .opposed, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《北京市生活饮用水卫生监督管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f009362fd5
原文节选
第四条（节选）　市、区人民政府应当将饮用水卫生工作纳入本地区国民经济和社会发展规划，并组织实施。
并列义务
-/
def check_9760137ced04_4 : Clause := .both "市、区人民政府" "将饮用水卫生工作纳入本地区国民经济和社会发展规划" "组织实施"
theorem rule_9760137ced04_4 (f : Key → Fact) :
    evaluate check_9760137ced04_4 f = .opposed ↔ Opposed check_9760137ced04_4 f :=
  opposed_iff _ _
example : probes check_9760137ced04_4 =
    (.aligned, .opposed, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《北京市知识产权保护条例》
https://flk.npc.gov.cn/detail?id=ff8081817fd9834101801b5771cb069e
原文节选
第二十一条（节选）　单位或者个人向境外转移国家限制出口的技术涉及知识产权对外转让的，市商务、知识产权、科技、农业农村、园林绿化等部门应当按照规定进行审查。
条件义务
-/
def check_37cf4ece56e5_21 : Clause := .duty "单位或者个人向境外转移国家限制出口的技术涉及知识产权对外转让的" "市商务、知识产权、科技、农业农村、园林绿化等部门" "按照规定进行审查"
theorem rule_37cf4ece56e5_21 (f : Key → Fact) :
    evaluate check_37cf4ece56e5_21 f = .opposed ↔ Opposed check_37cf4ece56e5_21 f :=
  opposed_iff _ _
example : probes check_37cf4ece56e5_21 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《北京市矿产资源管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161286e47252c85
原文节选
第二十五条（节选）　采矿许可证期限届满不予延续的，市地质矿产行政主管部门应当予以注销。
条件义务
-/
def check_d3a0e77d33e0_25 : Clause := .duty "采矿许可证期限届满不予延续的" "市地质矿产行政主管部门" "予以注销"
theorem rule_d3a0e77d33e0_25 (f : Key → Fact) :
    evaluate check_d3a0e77d33e0_25 f = .opposed ↔ Opposed check_d3a0e77d33e0_25 f :=
  opposed_iff _ _
example : probes check_d3a0e77d33e0_25 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《北京市种子条例》
https://flk.npc.gov.cn/detail?id=ff8081817e5815dc017e7690bb9e3173
原文节选
第三十四条（节选）　利用互联网等信息网络经营种子的，应当在其首页显著位置持续公示种子生产经营许可证或者备案信息。
条件义务
-/
def check_ea7d5f1b9db0_34 : Clause := .duty "利用互联网等信息网络经营种子的" "" "在其首页显著位置持续公示种子生产经营许可证或者备案信息"
theorem rule_ea7d5f1b9db0_34 (f : Key → Fact) :
    evaluate check_ea7d5f1b9db0_34 f = .opposed ↔ Opposed check_ea7d5f1b9db0_34 f :=
  opposed_iff _ _
example : probes check_ea7d5f1b9db0_34 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《北京市突发公共卫生事件应急条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f880178685f400b1830
原文节选
第二十五条（节选）　执行职务的医疗卫生人员以及有关人员发现发生或者可能发生突发公共卫生事件线索的，应当依法将具体情况向本单位和疾病预防控制机构报告。
条件义务
-/
def check_d0d3c410d074_25 : Clause := .duty "执行职务的医疗卫生人员以及有关人员发现发生或者可能发生突发公共卫生事件线索的" "" "依法将具体情况向本单位和疾病预防控制机构报告"
theorem rule_d0d3c410d074_25 (f : Key → Fact) :
    evaluate check_d0d3c410d074_25 f = .opposed ↔ Opposed check_d0d3c410d074_25 f :=
  opposed_iff _ _
example : probes check_d0d3c410d074_25 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《北京市突发公共卫生事件应急条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f880178685f400b1830
原文节选
第四十九条（节选）　卫生健康部门和其他有关部门在监督检查中发现公职人员涉嫌违法的，应当将线索转送监察机关依法调查处理。
条件义务
-/
def check_d0d3c410d074_49 : Clause := .duty "卫生健康部门和其他有关部门在监督检查中发现公职人员涉嫌违法的" "" "将线索转送监察机关依法调查处理"
theorem rule_d0d3c410d074_49 (f : Key → Fact) :
    evaluate check_d0d3c410d074_49 f = .opposed ↔ Opposed check_d0d3c410d074_49 f :=
  opposed_iff _ _
example : probes check_d0d3c410d074_49 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《北京市精神卫生条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280f523b4fb8
原文节选
第十条（节选）　区、县精神疾病预防控制机构应当对信息进行核实，并向市精神疾病预防控制机构报告。
并列义务
-/
def check_20a816d10e6c_10 : Clause := .both "区、县精神疾病预防控制机构" "对信息进行核实" "向市精神疾病预防控制机构报告"
theorem rule_20a816d10e6c_10 (f : Key → Fact) :
    evaluate check_20a816d10e6c_10 f = .opposed ↔ Opposed check_20a816d10e6c_10 f :=
  opposed_iff _ _
example : probes check_20a816d10e6c_10 =
    (.aligned, .opposed, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《北京市精神卫生条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280f523b4fb8
原文节选
第十一条（节选）　区、县精神疾病预防控制机构应当对重性精神疾病患者建立档案，并将重性精神疾病患者信息通报社区卫生服务机构和街道办事处、乡镇人民政府。
并列义务
-/
def check_20a816d10e6c_11 : Clause := .both "区、县精神疾病预防控制机构" "对重性精神疾病患者建立档案" "将重性精神疾病患者信息通报社区卫生服务机构和街道办事处、乡镇人民政府"
theorem rule_20a816d10e6c_11 (f : Key → Fact) :
    evaluate check_20a816d10e6c_11 f = .opposed ↔ Opposed check_20a816d10e6c_11 f :=
  opposed_iff _ _
example : probes check_20a816d10e6c_11 =
    (.aligned, .opposed, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《北京市精神卫生条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280f523b4fb8
原文节选
第二十七条（节选）　对经诊断复核未能确诊或者对诊断复核结论有异议的，医疗机构应当组织会诊。
条件义务
-/
def check_20a816d10e6c_27 : Clause := .duty "对经诊断复核未能确诊或者对诊断复核结论有异议的" "医疗机构" "组织会诊"
theorem rule_20a816d10e6c_27 (f : Key → Fact) :
    evaluate check_20a816d10e6c_27 f = .opposed ↔ Opposed check_20a816d10e6c_27 f :=
  opposed_iff _ _
example : probes check_20a816d10e6c_27 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《北京市精神卫生条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280f523b4fb8
原文节选
第四十二条（节选）　因学术交流等原因需要在一定场合公开精神疾病患者病情资料的，应当隐去能够识别该精神疾病患者身份的内容。
条件义务
-/
def check_20a816d10e6c_42 : Clause := .duty "因学术交流等原因需要在一定场合公开精神疾病患者病情资料的" "" "隐去能够识别该精神疾病患者身份的内容"
theorem rule_20a816d10e6c_42 (f : Key → Fact) :
    evaluate check_20a816d10e6c_42 f = .opposed ↔ Opposed check_20a816d10e6c_42 f :=
  opposed_iff _ _
example : probes check_20a816d10e6c_42 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《北京市统计条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127fc40e33d3d
原文节选
第十一条（节选）　能够通过已有统计资料和行政记录取得所需资料的，不得制定地方统计调查项目。
条件禁止
-/
def check_a87a2afb3323_11 : Clause := .ban "能够通过已有统计资料和行政记录取得所需资料的" "" "制定地方统计调查项目"
theorem rule_a87a2afb3323_11 (f : Key → Fact) :
    evaluate check_a87a2afb3323_11 f = .opposed ↔ Opposed check_a87a2afb3323_11 f :=
  opposed_iff _ _
example : probes check_a87a2afb3323_11 =
    (.opposed, .aligned, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《北京市统计条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127fc40e33d3d
原文节选
第十七条（节选）　市和区、县人民政府统计机构及有关部门应当制定年度统计调查计划，并于每年年底前公布下一年度拟开展的统计调查项目。
并列义务
-/
def check_a87a2afb3323_17 : Clause := .both "市和区、县人民政府统计机构及有关部门" "制定年度统计调查计划" "于每年年底前公布下一年度拟开展的统计调查项目"
theorem rule_a87a2afb3323_17 (f : Key → Fact) :
    evaluate check_a87a2afb3323_17 f = .opposed ↔ Opposed check_a87a2afb3323_17 f :=
  opposed_iff _ _
example : probes check_a87a2afb3323_17 =
    (.aligned, .opposed, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《北京市统计条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127fc40e33d3d
原文节选
第二十二条（节选）　任何单位和个人公开使用市和区、县人民政府统计机构及有关部门公布的统计资料的，应当注明统计资料来源并如实使用。
条件义务
-/
def check_a87a2afb3323_22 : Clause := .duty "任何单位和个人公开使用市和区、县人民政府统计机构及有关部门公布的统计资料的" "" "注明统计资料来源并如实使用"
theorem rule_a87a2afb3323_22 (f : Key → Fact) :
    evaluate check_a87a2afb3323_22 f = .opposed ↔ Opposed check_a87a2afb3323_22 f :=
  opposed_iff _ _
example : probes check_a87a2afb3323_22 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《北京市统计条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127fc40e33d3d
原文节选
第二十八条（节选）　已公布的统计资料调整或者修改的，应当说明调整或者修改的具体事项和理由。
条件义务
-/
def check_a87a2afb3323_28 : Clause := .duty "已公布的统计资料调整或者修改的" "" "说明调整或者修改的具体事项和理由"
theorem rule_a87a2afb3323_28 (f : Key → Fact) :
    evaluate check_a87a2afb3323_28 f = .opposed ↔ Opposed check_a87a2afb3323_28 f :=
  opposed_iff _ _
example : probes check_a87a2afb3323_28 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《北京市绿化条例》
https://flk.npc.gov.cn/detail?id=ff8080816eea6bee016eee5574550764
原文节选
第十五条（节选）　绿地系统规划在实施中因特殊情况确需变更的，应当按照原批准程序重新审批。
条件义务
-/
def check_0073d439641f_15 : Clause := .duty "绿地系统规划在实施中因特殊情况确需变更的" "" "按照原批准程序重新审批"
theorem rule_0073d439641f_15 (f : Key → Fact) :
    evaluate check_0073d439641f_15 f = .opposed ↔ Opposed check_0073d439641f_15 f :=
  opposed_iff _ _
example : probes check_0073d439641f_15 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《北京市绿化条例》
https://flk.npc.gov.cn/detail?id=ff8080816eea6bee016eee5574550764
原文节选
第五十七条（节选）　需要改变其他绿地性质和用途的，应当经市园林绿化部门审核、市规划自然资源部门批准。
条件义务
-/
def check_0073d439641f_57 : Clause := .duty "需要改变其他绿地性质和用途的" "" "经市园林绿化部门审核、市规划自然资源部门批准"
theorem rule_0073d439641f_57 (f : Key → Fact) :
    evaluate check_0073d439641f_57 f = .opposed ↔ Opposed check_0073d439641f_57 f :=
  opposed_iff _ _
example : probes check_0073d439641f_57 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《北京市绿化条例》
https://flk.npc.gov.cn/detail?id=ff8080816eea6bee016eee5574550764
原文节选
第五十八条（节选）　因城市建设、居住安全和设施安全等特殊原因确需移植树木的，应当经园林绿化部门批准。
条件义务
-/
def check_0073d439641f_58 : Clause := .duty "因城市建设、居住安全和设施安全等特殊原因确需移植树木的" "" "经园林绿化部门批准"
theorem rule_0073d439641f_58 (f : Key → Fact) :
    evaluate check_0073d439641f_58 f = .opposed ↔ Opposed check_0073d439641f_58 f :=
  opposed_iff _ _
example : probes check_0073d439641f_58 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《北京市老年人权益保障条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d7652a165d
原文节选
第十条（节选）　赡养人与老年人不在一起生活的，应当对老年人的生活给予妥善安排。
条件义务
-/
def check_e5aafec255f5_10 : Clause := .duty "赡养人与老年人不在一起生活的" "" "对老年人的生活给予妥善安排"
theorem rule_e5aafec255f5_10 (f : Key → Fact) :
    evaluate check_e5aafec255f5_10 f = .opposed ↔ Opposed check_e5aafec255f5_10 f :=
  opposed_iff _ _
example : probes check_e5aafec255f5_10 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《北京市老年人权益保障条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d7652a165d
原文节选
第十五条（节选）　经老年人同意由子女或者其他亲属出资翻建的，应当明确老年人享有的产权和居住权。
条件义务
-/
def check_e5aafec255f5_15 : Clause := .duty "经老年人同意由子女或者其他亲属出资翻建的" "" "明确老年人享有的产权和居住权"
theorem rule_e5aafec255f5_15 (f : Key → Fact) :
    evaluate check_e5aafec255f5_15 f = .opposed ↔ Opposed check_e5aafec255f5_15 f :=
  opposed_iff _ _
example : probes check_e5aafec255f5_15 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《北京市自动驾驶汽车条例》
https://flk.npc.gov.cn/detail?id=ff808181927f093101944eefd46737e1
原文节选
第四十一条（节选）　利用自动驾驶汽车开展测绘活动的，应当依法取得相应等级的导航电子地图制作等测绘资质或者委托具有相应测绘资质的单位开展相应测绘活动。
条件义务
-/
def check_ef82b6b0f7fb_41 : Clause := .duty "利用自动驾驶汽车开展测绘活动的" "" "依法取得相应等级的导航电子地图制作等测绘资质或者委托具有相应测绘资质的单位开展相应测绘活动"
theorem rule_ef82b6b0f7fb_41 (f : Key → Fact) :
    evaluate check_ef82b6b0f7fb_41 f = .opposed ↔ Opposed check_ef82b6b0f7fb_41 f :=
  opposed_iff _ _
example : probes check_ef82b6b0f7fb_41 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《北京市节水条例》
https://flk.npc.gov.cn/detail?id=ff80818186024df3018625671f5b46d8
原文节选
第十五条（节选）　新建、改建、扩建建设项目依法需要进行水资源论证、水土保持方案编制、洪水影响评价的，应当依法办理。
条件义务
-/
def check_a06122e15e49_15 : Clause := .duty "新建、改建、扩建建设项目依法需要进行水资源论证、水土保持方案编制、洪水影响评价的" "" "依法办理"
theorem rule_a06122e15e49_15 (f : Key → Fact) :
    evaluate check_a06122e15e49_15 f = .opposed ↔ Opposed check_a06122e15e49_15 f :=
  opposed_iff _ _
example : probes check_a06122e15e49_15 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《北京市节水条例》
https://flk.npc.gov.cn/detail?id=ff80818186024df3018625671f5b46d8
原文节选
第十六条（节选）　规划设计单位应当按照国家和本市的节水标准和规范进行节水设施设计，并单独成册。
并列义务
-/
def check_a06122e15e49_16 : Clause := .both "规划设计单位" "按照国家和本市的节水标准和规范进行节水设施设计" "单独成册"
theorem rule_a06122e15e49_16 (f : Key → Fact) :
    evaluate check_a06122e15e49_16 f = .opposed ↔ Opposed check_a06122e15e49_16 f :=
  opposed_iff _ _
example : probes check_a06122e15e49_16 =
    (.aligned, .opposed, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《北京市节水条例》
https://flk.npc.gov.cn/detail?id=ff80818186024df3018625671f5b46d8
原文节选
第十八条（节选）　取水许可有效期届满需要延续的，取水单位和个人应当依法提出延续申请。
条件义务
-/
def check_a06122e15e49_18 : Clause := .duty "取水许可有效期届满需要延续的" "取水单位和个人" "依法提出延续申请"
theorem rule_a06122e15e49_18 (f : Key → Fact) :
    evaluate check_a06122e15e49_18 f = .opposed ↔ Opposed check_a06122e15e49_18 f :=
  opposed_iff _ _
example : probes check_a06122e15e49_18 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《北京市节水条例》
https://flk.npc.gov.cn/detail?id=ff80818186024df3018625671f5b46d8
原文节选
第二十九条（节选）　园林绿化、环境卫生、建筑施工等需要临时用水的，应当向水务部门申请临时用水指标。
条件义务
-/
def check_a06122e15e49_29 : Clause := .duty "园林绿化、环境卫生、建筑施工等需要临时用水的" "" "向水务部门申请临时用水指标"
theorem rule_a06122e15e49_29 (f : Key → Fact) :
    evaluate check_a06122e15e49_29 f = .opposed ↔ Opposed check_a06122e15e49_29 f :=
  opposed_iff _ _
example : probes check_a06122e15e49_29 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《北京市节水条例》
https://flk.npc.gov.cn/detail?id=ff80818186024df3018625671f5b46d8
原文节选
第三十六条（节选）　未达到强制性标准的，应当及时进行技术改造。
条件义务
-/
def check_a06122e15e49_36 : Clause := .duty "未达到强制性标准的" "" "及时进行技术改造"
theorem rule_a06122e15e49_36 (f : Key → Fact) :
    evaluate check_a06122e15e49_36 f = .opposed ↔ Opposed check_a06122e15e49_36 f :=
  opposed_iff _ _
example : probes check_a06122e15e49_36 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《北京市街道办事处条例》
https://flk.npc.gov.cn/detail?id=ff8080816f135f46016f1bed89c50cce
原文节选
第八条（节选）　已设立的街道办事处不符合设立标准的，区人民政府应当及时提出调整方案。
条件义务
-/
def check_bb64a57ec8c1_8 : Clause := .duty "已设立的街道办事处不符合设立标准的" "区人民政府" "及时提出调整方案"
theorem rule_bb64a57ec8c1_8 (f : Key → Fact) :
    evaluate check_bb64a57ec8c1_8 f = .opposed ↔ Opposed check_bb64a57ec8c1_8 f :=
  opposed_iff _ _
example : probes check_bb64a57ec8c1_8 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《北京市轨道交通运营安全条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128068bd34843
原文节选
第十七条（节选）　在城市轨道交通线路的地面部分设置户外广告的，应当按照户外广告管理的相关规定执行。
条件义务
-/
def check_74c873796ae2_17 : Clause := .duty "在城市轨道交通线路的地面部分设置户外广告的" "" "按照户外广告管理的相关规定执行"
theorem rule_74c873796ae2_17 (f : Key → Fact) :
    evaluate check_74c873796ae2_17 f = .opposed ↔ Opposed check_74c873796ae2_17 f :=
  opposed_iff _ _
example : probes check_74c873796ae2_17 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《北京市轨道交通运营安全条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128068bd34843
原文节选
第二十条（节选）　评估认为影响运营安全的，作业单位应当立即采取措施消除影响。
条件义务
-/
def check_74c873796ae2_20 : Clause := .duty "评估认为影响运营安全的" "作业单位" "立即采取措施消除影响"
theorem rule_74c873796ae2_20 (f : Key → Fact) :
    evaluate check_74c873796ae2_20 f = .opposed ↔ Opposed check_74c873796ae2_20 f :=
  opposed_iff _ _
example : probes check_74c873796ae2_20 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《北京市轨道交通运营安全条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128068bd34843
原文节选
第二十四条（节选）　检查维护管线需要运营单位配合的，运营单位应当提供便利。
条件义务
-/
def check_74c873796ae2_24 : Clause := .duty "检查维护管线需要运营单位配合的" "运营单位" "提供便利"
theorem rule_74c873796ae2_24 (f : Key → Fact) :
    evaluate check_74c873796ae2_24 f = .opposed ↔ Opposed check_74c873796ae2_24 f :=
  opposed_iff _ _
example : probes check_74c873796ae2_24 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《北京市野生动物保护管理条例》
https://flk.npc.gov.cn/detail?id=ff808181971b897301978c3f2987380c
原文节选
第二十三条（节选）　人工繁育有重要生态、科学、社会价值的陆生野生动物的，应当向区野生动物主管部门备案。
条件义务
-/
def check_57c160480a31_23 : Clause := .duty "人工繁育有重要生态、科学、社会价值的陆生野生动物的" "" "向区野生动物主管部门备案"
theorem rule_57c160480a31_23 (f : Key → Fact) :
    evaluate check_57c160480a31_23 f = .opposed ↔ Opposed check_57c160480a31_23 f :=
  opposed_iff _ _
example : probes check_57c160480a31_23 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《北京市野生动物保护管理条例》
https://flk.npc.gov.cn/detail?id=ff808181971b897301978c3f2987380c
原文节选
第二十九条（节选）　以非食用性目的运输、携带、寄递列入名录的野生动物及其制品的，应当持有或者附有特许猎捕证、狩猎证、人工繁育许可证等相关许可证、批准文件或者专用标识、检疫证明、进出口证明等合法来源证明。
条件义务
-/
def check_57c160480a31_29 : Clause := .duty "以非食用性目的运输、携带、寄递列入名录的野生动物及其制品的" "" "持有或者附有特许猎捕证、狩猎证、人工繁育许可证等相关许可证、批准文件或者专用标识、检疫证明、进出口证明等合法来源证明"
theorem rule_57c160480a31_29 (f : Key → Fact) :
    evaluate check_57c160480a31_29 f = .opposed ↔ Opposed check_57c160480a31_29 f :=
  opposed_iff _ _
example : probes check_57c160480a31_29 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《北京市长城保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ae8b564019aed9f612439f8
原文节选
第二十六条（节选）　长城点段被认定为世界文化遗产的，市、有关区人民政府及其文物部门和相关保护机构应当依照国家有关规定做好世界文化遗产保护工作。
条件义务
-/
def check_d89de885c8e2_26 : Clause := .duty "长城点段被认定为世界文化遗产的" "市、有关区人民政府及其文物部门和相关保护机构" "依照国家有关规定做好世界文化遗产保护工作"
theorem rule_d89de885c8e2_26 (f : Key → Fact) :
    evaluate check_d89de885c8e2_26 f = .opposed ↔ Opposed check_d89de885c8e2_26 f :=
  opposed_iff _ _
example : probes check_d89de885c8e2_26 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《北京市长城保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ae8b564019aed9f612439f8
原文节选
第三十条（节选）　有关区人民政府决定将长城点段辟为参观游览区的，应当确定运营单位。
条件义务
-/
def check_d89de885c8e2_30 : Clause := .duty "有关区人民政府决定将长城点段辟为参观游览区的" "" "确定运营单位"
theorem rule_d89de885c8e2_30 (f : Key → Fact) :
    evaluate check_d89de885c8e2_30 f = .opposed ↔ Opposed check_d89de885c8e2_30 f :=
  opposed_iff _ _
example : probes check_d89de885c8e2_30 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《北京市院前医疗急救服务条例》
https://flk.npc.gov.cn/detail?id=ff80818179f5d52f0179f8ce9aea01c8
原文节选
第二十六条（节选）　院前医疗急救机构、院内医疗急救机构应当做好医疗急救信息的登记、保存、汇总、统计、分析等工作，并按照规定报送市卫生健康部门。
并列义务
-/
def check_07bdbb0617bb_26 : Clause := .both "院前医疗急救机构、院内医疗急救机构" "做好医疗急救信息的登记、保存、汇总、统计、分析等工作" "按照规定报送市卫生健康部门"
theorem rule_07bdbb0617bb_26 (f : Key → Fact) :
    evaluate check_07bdbb0617bb_26 f = .opposed ↔ Opposed check_07bdbb0617bb_26 f :=
  opposed_iff _ _
example : probes check_07bdbb0617bb_26 =
    (.aligned, .opposed, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《北京市院前医疗急救服务条例》
https://flk.npc.gov.cn/detail?id=ff80818179f5d52f0179f8ce9aea01c8
原文节选
第三十五条（节选）　患者及其家属因自身原因拒绝接受调度机构已派出的院前救护车提供院前医疗急救服务的，应当支付已经发生的院前救护车使用费。
条件义务
-/
def check_07bdbb0617bb_35 : Clause := .duty "患者及其家属因自身原因拒绝接受调度机构已派出的院前救护车提供院前医疗急救服务的" "" "支付已经发生的院前救护车使用费"
theorem rule_07bdbb0617bb_35 (f : Key → Fact) :
    evaluate check_07bdbb0617bb_35 f = .opposed ↔ Opposed check_07bdbb0617bb_35 f :=
  opposed_iff _ _
example : probes check_07bdbb0617bb_35 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《北京市院前医疗急救服务条例》
https://flk.npc.gov.cn/detail?id=ff80818179f5d52f0179f8ce9aea01c8
原文节选
第四十八条（节选）　生产经营单位应当将医疗急救保障等相关内容纳入本单位生产安全事故应急救援预案，并组织实施。
并列义务
-/
def check_07bdbb0617bb_48 : Clause := .both "生产经营单位" "将医疗急救保障等相关内容纳入本单位生产安全事故应急救援预案" "组织实施"
theorem rule_07bdbb0617bb_48 (f : Key → Fact) :
    evaluate check_07bdbb0617bb_48 f = .opposed ↔ Opposed check_07bdbb0617bb_48 f :=
  opposed_iff _ _
example : probes check_07bdbb0617bb_48 =
    (.aligned, .opposed, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《北京市院前医疗急救服务条例》
https://flk.npc.gov.cn/detail?id=ff80818179f5d52f0179f8ce9aea01c8
原文节选
第五十一条（节选）　市卫生健康部门应当设立院前医疗急救服务投诉、举报电话，并向社会公布。
并列义务
-/
def check_07bdbb0617bb_51 : Clause := .both "市卫生健康部门" "设立院前医疗急救服务投诉、举报电话" "向社会公布"
theorem rule_07bdbb0617bb_51 (f : Key → Fact) :
    evaluate check_07bdbb0617bb_51 f = .opposed ↔ Opposed check_07bdbb0617bb_51 f :=
  opposed_iff _ _
example : probes check_07bdbb0617bb_51 =
    (.aligned, .opposed, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《北京市院前医疗急救服务条例》
https://flk.npc.gov.cn/detail?id=ff80818179f5d52f0179f8ce9aea01c8
原文节选
第六十二条（节选）　院前医疗急救机构、院内医疗急救机构及其工作人员在院前医疗急救服务工作中对患者合法权益造成损害的，应当依法承担民事责任。
条件义务
-/
def check_07bdbb0617bb_62 : Clause := .duty "院前医疗急救机构、院内医疗急救机构及其工作人员在院前医疗急救服务工作中对患者合法权益造成损害的" "" "依法承担民事责任"
theorem rule_07bdbb0617bb_62 (f : Key → Fact) :
    evaluate check_07bdbb0617bb_62 f = .opposed ↔ Opposed check_07bdbb0617bb_62 f :=
  opposed_iff _ _
example : probes check_07bdbb0617bb_62 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《北京市非机动车管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ae8b564019aed97bf5838b2
原文节选
第十二条（节选）　电动自行车废旧电池属于危险废物的，应当交由具备相应资质条件的单位处置。
条件义务
-/
def check_3b6d4c5db074_12 : Clause := .duty "电动自行车废旧电池属于危险废物的" "" "交由具备相应资质条件的单位处置"
theorem rule_3b6d4c5db074_12 (f : Key → Fact) :
    evaluate check_3b6d4c5db074_12 f = .opposed ↔ Opposed check_3b6d4c5db074_12 f :=
  opposed_iff _ _
example : probes check_3b6d4c5db074_12 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《北京市非机动车管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ae8b564019aed97bf5838b2
原文节选
第十七条（节选）　已注册登记的非机动车遗失、灭失、损毁、退车或者不再使用的，非机动车所有人应当向公安机关交通管理部门申请注销登记。
条件义务
-/
def check_3b6d4c5db074_17 : Clause := .duty "已注册登记的非机动车遗失、灭失、损毁、退车或者不再使用的" "非机动车所有人" "向公安机关交通管理部门申请注销登记"
theorem rule_3b6d4c5db074_17 (f : Key → Fact) :
    evaluate check_3b6d4c5db074_17 f = .opposed ↔ Opposed check_3b6d4c5db074_17 f :=
  opposed_iff _ _
example : probes check_3b6d4c5db074_17 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《北京市非机动车管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ae8b564019aed97bf5838b2
原文节选
第十八条（节选）　申请非机动车变更、转让、注销登记的，非机动车所有人应当配合将涉及该车辆的道路交通安全违法行为和交通事故处理完毕。
条件义务
-/
def check_3b6d4c5db074_18 : Clause := .duty "申请非机动车变更、转让、注销登记的" "非机动车所有人" "配合将涉及该车辆的道路交通安全违法行为和交通事故处理完毕"
theorem rule_3b6d4c5db074_18 (f : Key → Fact) :
    evaluate check_3b6d4c5db074_18 f = .opposed ↔ Opposed check_3b6d4c5db074_18 f :=
  opposed_iff _ _
example : probes check_3b6d4c5db074_18 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《北京市非机动车管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ae8b564019aed97bf5838b2
原文节选
第三十条（节选）　既有非机动车停车设施不能满足非机动车停放需求的，应当及时改建或者扩建。
条件义务
-/
def check_3b6d4c5db074_30 : Clause := .duty "既有非机动车停车设施不能满足非机动车停放需求的" "" "及时改建或者扩建"
theorem rule_3b6d4c5db074_30 (f : Key → Fact) :
    evaluate check_3b6d4c5db074_30 f = .opposed ↔ Opposed check_3b6d4c5db074_30 f :=
  opposed_iff _ _
example : probes check_3b6d4c5db074_30 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《北京市非机动车管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ae8b564019aed97bf5838b2
原文节选
第三十五条（节选）　市城市管理部门应当健全充电设施运营监管平台，并督促电动自行车充电换电设施的建设、运营单位上传相关安全监测数据。
并列义务
-/
def check_3b6d4c5db074_35 : Clause := .both "市城市管理部门" "健全充电设施运营监管平台" "督促电动自行车充电换电设施的建设、运营单位上传相关安全监测数据"
theorem rule_3b6d4c5db074_35 (f : Key → Fact) :
    evaluate check_3b6d4c5db074_35 f = .opposed ↔ Opposed check_3b6d4c5db074_35 f :=
  opposed_iff _ _
example : probes check_3b6d4c5db074_35 =
    (.aligned, .opposed, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《北京市非机动车管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ae8b564019aed97bf5838b2
原文节选
第五十三条（节选）　非机动车所有人、管理人将非机动车交由他人驾驶的，应当通知驾驶人按照规定期限接受处理。
条件义务
-/
def check_3b6d4c5db074_53 : Clause := .duty "非机动车所有人、管理人将非机动车交由他人驾驶的" "" "通知驾驶人按照规定期限接受处理"
theorem rule_3b6d4c5db074_53 (f : Key → Fact) :
    evaluate check_3b6d4c5db074_53 f = .opposed ↔ Opposed check_3b6d4c5db074_53 f :=
  opposed_iff _ _
example : probes check_3b6d4c5db074_53 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《北京市非机动车管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ae8b564019aed97bf5838b2
原文节选
第五十四条（节选）　有关行政主管部门依法对互联网租赁自行车采取行政措施的，应当告知互联网租赁自行车经营者及时接受处理。
条件义务
-/
def check_3b6d4c5db074_54 : Clause := .duty "有关行政主管部门依法对互联网租赁自行车采取行政措施的" "" "告知互联网租赁自行车经营者及时接受处理"
theorem rule_3b6d4c5db074_54 (f : Key → Fact) :
    evaluate check_3b6d4c5db074_54 f = .opposed ↔ Opposed check_3b6d4c5db074_54 f :=
  opposed_iff _ _
example : probes check_3b6d4c5db074_54 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《北京市非物质文化遗产条例》
https://flk.npc.gov.cn/detail?id=2c90e5b9692e8253016999f5c2896912
原文节选
第十六条（节选）　境外组织或者个人在本市行政区域内进行非物质文化遗产调查的，应当按照国家和本市有关规定执行。
条件义务
-/
def check_b5d83e6244aa_16 : Clause := .duty "境外组织或者个人在本市行政区域内进行非物质文化遗产调查的" "" "按照国家和本市有关规定执行"
theorem rule_b5d83e6244aa_16 (f : Key → Fact) :
    evaluate check_b5d83e6244aa_16 f = .opposed ↔ Opposed check_b5d83e6244aa_16 f :=
  opposed_iff _ _
example : probes check_b5d83e6244aa_16 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

end LocalLaw.Supplement

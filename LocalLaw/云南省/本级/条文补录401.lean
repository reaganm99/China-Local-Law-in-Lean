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

/- 《中国（云南）自由贸易试验区条例》
https://flk.npc.gov.cn/detail?id=ff808181987f0dd7019897e238250bc3
原文节选
第四条（节选）　各片区功能定位需要调整的，应当按程序报国务院批准后实施。
条件义务
-/
def check_91637a509686_4 : Clause := .duty "各片区功能定位需要调整的" "" "按程序报国务院批准后实施"
theorem rule_91637a509686_4 (f : Key → Fact) :
    evaluate check_91637a509686_4 f = .opposed ↔ Opposed check_91637a509686_4 f :=
  opposed_iff _ _
example : probes check_91637a509686_4 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《中国（云南）自由贸易试验区条例》
https://flk.npc.gov.cn/detail?id=ff808181987f0dd7019897e238250bc3
原文节选
第十八条（节选）　省、片区所在地州（市）人民政府及其有关部门应当对赋权承接实施工作履行指导、协调和监督职责，并根据行使情况对赋予的权限进行动态调整。
并列义务
-/
def check_91637a509686_18 : Clause := .both "省、片区所在地州（市）人民政府及其有关部门" "对赋权承接实施工作履行指导、协调和监督职责" "根据行使情况对赋予的权限进行动态调整"
theorem rule_91637a509686_18 (f : Key → Fact) :
    evaluate check_91637a509686_18 f = .opposed ↔ Opposed check_91637a509686_18 f :=
  opposed_iff _ _
example : probes check_91637a509686_18 =
    (.aligned, .opposed, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《云南省专利促进与保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c3e69a04ce
原文节选
第十四条（节选）　职务发明创造单位拟放弃专利申请权或者专利权的，应当告知发明人或者设计人。
条件义务
-/
def check_8db0bf5a8a17_14 : Clause := .duty "职务发明创造单位拟放弃专利申请权或者专利权的" "" "告知发明人或者设计人"
theorem rule_8db0bf5a8a17_14 (f : Key → Fact) :
    evaluate check_8db0bf5a8a17_14 f = .opposed ↔ Opposed check_8db0bf5a8a17_14 f :=
  opposed_iff _ _
example : probes check_8db0bf5a8a17_14 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《云南省个体工商户和私营企业权益保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d62def152b
原文节选
第十三条（节选）　因建设需要征用、拆迁的，建设单位应当按照国家有关规定给予妥善安置和合理补偿。
条件义务
-/
def check_0ba4a75d5e8c_13 : Clause := .duty "因建设需要征用、拆迁的" "建设单位" "按照国家有关规定给予妥善安置和合理补偿"
theorem rule_0ba4a75d5e8c_13 (f : Key → Fact) :
    evaluate check_0ba4a75d5e8c_13 f = .opposed ↔ Opposed check_0ba4a75d5e8c_13 f :=
  opposed_iff _ _
example : probes check_0ba4a75d5e8c_13 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《云南省乡村振兴促进条例》
https://flk.npc.gov.cn/detail?id=ff808181927f093101939ac41baf7c6b
原文节选
第五条（节选）　各级人民政府应当将乡村振兴促进工作纳入国民经济和社会发展规划，并建立乡村振兴考核评价制度、工作年度报告制度和监督检查制度。
并列义务
-/
def check_c42008274b45_5 : Clause := .both "各级人民政府" "将乡村振兴促进工作纳入国民经济和社会发展规划" "建立乡村振兴考核评价制度、工作年度报告制度和监督检查制度"
theorem rule_c42008274b45_5 (f : Key → Fact) :
    evaluate check_c42008274b45_5 f = .opposed ↔ Opposed check_c42008274b45_5 f :=
  opposed_iff _ _
example : probes check_c42008274b45_5 =
    (.aligned, .opposed, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《云南省云龙水库保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a13804417b2689
原文节选
第二十七条（节选）　省人民政府水行政主管部门应当制订目标责任制，并组织考核。
并列义务
-/
def check_59a511bca632_27 : Clause := .both "省人民政府水行政主管部门" "制订目标责任制" "组织考核"
theorem rule_59a511bca632_27 (f : Key → Fact) :
    evaluate check_59a511bca632_27 f = .opposed ↔ Opposed check_59a511bca632_27 f :=
  opposed_iff _ _
example : probes check_59a511bca632_27 =
    (.aligned, .opposed, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《云南省人民代表大会代表议案处理办法》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612838cb877848
原文节选
第十一条（节选）　代表提出的议案要求撤回的，应当填写《撤回代表议案登记表》。
条件义务
-/
def check_e9109e2158a0_11 : Clause := .duty "代表提出的议案要求撤回的" "" "填写《撤回代表议案登记表》"
theorem rule_e9109e2158a0_11 (f : Key → Fact) :
    evaluate check_e9109e2158a0_11 f = .opposed ↔ Opposed check_e9109e2158a0_11 f :=
  opposed_iff _ _
example : probes check_e9109e2158a0_11 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《云南省人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff8081818d736e08018dd37223b7249b
原文节选
第三十九条（节选）　法制委员会和有关委员会之间对地方性法规草案的重要问题意见不一致的，应当向主任会议报告。
条件义务
-/
def check_97c3cc85b930_39 : Clause := .duty "法制委员会和有关委员会之间对地方性法规草案的重要问题意见不一致的" "" "向主任会议报告"
theorem rule_97c3cc85b930_39 (f : Key → Fact) :
    evaluate check_97c3cc85b930_39 f = .opposed ↔ Opposed check_97c3cc85b930_39 f :=
  opposed_iff _ _
example : probes check_97c3cc85b930_39 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《云南省人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff8081818d736e08018dd37223b7249b
原文节选
第四十六条（节选）　地方性法规明确要求有关机关对专门事项作出配套具体规定的，有关机关应当自地方性法规施行之日起1年内作出规定。
条件义务
-/
def check_97c3cc85b930_46 : Clause := .duty "地方性法规明确要求有关机关对专门事项作出配套具体规定的" "有关机关" "自地方性法规施行之日起1年内作出规定"
theorem rule_97c3cc85b930_46 (f : Key → Fact) :
    evaluate check_97c3cc85b930_46 f = .opposed ↔ Opposed check_97c3cc85b930_46 f :=
  opposed_iff _ _
example : probes check_97c3cc85b930_46 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《云南省人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff8081818d736e08018dd37223b7249b
原文节选
第五十五条（节选）　省人民政府应当对该规章进行修改，并重新报请备案。
并列义务
-/
def check_97c3cc85b930_55 : Clause := .both "省人民政府" "对该规章进行修改" "重新报请备案"
theorem rule_97c3cc85b930_55 (f : Key → Fact) :
    evaluate check_97c3cc85b930_55 f = .opposed ↔ Opposed check_97c3cc85b930_55 f :=
  opposed_iff _ _
example : probes check_97c3cc85b930_55 =
    (.aligned, .opposed, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《云南省人民代表大会常务委员会任免地方国家机关工作人员办法》
https://flk.npc.gov.cn/detail?id=ff808181842c261c01846c4ac27920bb
原文节选
第十六条（节选）　提请省人大常委会任命的地方国家机关工作人员未获通过的，不得在同一次会议上再次进行表决。
条件禁止
-/
def check_07c036b9f43e_16 : Clause := .ban "提请省人大常委会任命的地方国家机关工作人员未获通过的" "" "在同一次会议上再次进行表决"
theorem rule_07c036b9f43e_16 (f : Key → Fact) :
    evaluate check_07c036b9f43e_16 f = .opposed ↔ Opposed check_07c036b9f43e_16 f :=
  opposed_iff _ _
example : probes check_07c036b9f43e_16 =
    (.opposed, .aligned, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《云南省人民代表大会常务委员会经济工作监督条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d230c6119b
原文节选
第九条（节选）　总体规划经中期评估需要调整的，省人民政府应当将调整方案提请省人大常委会审查和批准。
条件义务
-/
def check_45e8c844b237_9 : Clause := .duty "总体规划经中期评估需要调整的" "省人民政府" "将调整方案提请省人大常委会审查和批准"
theorem rule_45e8c844b237_9 (f : Key → Fact) :
    evaluate check_45e8c844b237_9 f = .opposed ↔ Opposed check_45e8c844b237_9 f :=
  opposed_iff _ _
example : probes check_45e8c844b237_9 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《云南省人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=ff808181889571e00188b8ea97290be1
原文节选
第二十四条（节选）　列席会议的人员因病或者其他特殊原因不能列席会议的，应当向大会秘书长书面请假。
条件义务
-/
def check_b8a7c30951b7_24 : Clause := .duty "列席会议的人员因病或者其他特殊原因不能列席会议的" "" "向大会秘书长书面请假"
theorem rule_b8a7c30951b7_24 (f : Key → Fact) :
    evaluate check_b8a7c30951b7_24 f = .opposed ↔ Opposed check_b8a7c30951b7_24 f :=
  opposed_iff _ _
example : probes check_b8a7c30951b7_24 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《云南省人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=ff808181889571e00188b8ea97290be1
原文节选
第六十八条（节选）　提供情况和材料的公民要求对情况、材料来源保密的，调查委员会应当予以保密。
条件义务
-/
def check_b8a7c30951b7_68 : Clause := .duty "提供情况和材料的公民要求对情况、材料来源保密的" "调查委员会" "予以保密"
theorem rule_b8a7c30951b7_68 (f : Key → Fact) :
    evaluate check_b8a7c30951b7_68 f = .opposed ↔ Opposed check_b8a7c30951b7_68 f :=
  opposed_iff _ _
example : probes check_b8a7c30951b7_68 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《云南省企业工会条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e7b65b26e6
原文节选
第二十条（节选）　企业应当就工资分配和调整机制、工资支付等劳动报酬事项与企业工会进行平等协商，并签订企业工资专项集体合同。
并列义务
-/
def check_7f8c9d6542a0_20 : Clause := .both "企业" "就工资分配和调整机制、工资支付等劳动报酬事项与企业工会进行平等协商" "签订企业工资专项集体合同"
theorem rule_7f8c9d6542a0_20 (f : Key → Fact) :
    evaluate check_7f8c9d6542a0_20 f = .opposed ↔ Opposed check_7f8c9d6542a0_20 f :=
  opposed_iff _ _
example : probes check_7f8c9d6542a0_20 =
    (.aligned, .opposed, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《云南省供用电条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282c5aee6f74
原文节选
第七条（节选）　植物生长进入架空电力线路设施重点保护区的，应当排除。
条件义务
-/
def check_84dfb87b5f1a_7 : Clause := .duty "植物生长进入架空电力线路设施重点保护区的" "" "排除"
theorem rule_84dfb87b5f1a_7 (f : Key → Fact) :
    evaluate check_84dfb87b5f1a_7 f = .opposed ↔ Opposed check_84dfb87b5f1a_7 f :=
  opposed_iff _ _
example : probes check_84dfb87b5f1a_7 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《云南省供用电条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282c5aee6f74
原文节选
第二十条（节选）　用电检查人员违规操作给用户造成损失的，应当承担赔偿责任。
条件义务
-/
def check_84dfb87b5f1a_20 : Clause := .duty "用电检查人员违规操作给用户造成损失的" "" "承担赔偿责任"
theorem rule_84dfb87b5f1a_20 (f : Key → Fact) :
    evaluate check_84dfb87b5f1a_20 f = .opposed ↔ Opposed check_84dfb87b5f1a_20 f :=
  opposed_iff _ _
example : probes check_84dfb87b5f1a_20 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《云南省供用电条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282c5aee6f74
原文节选
第二十八条（节选）　用户在约定的期限内未交清电费的，应当承担违约责任。
条件义务
-/
def check_84dfb87b5f1a_28 : Clause := .duty "用户在约定的期限内未交清电费的" "" "承担违约责任"
theorem rule_84dfb87b5f1a_28 (f : Key → Fact) :
    evaluate check_84dfb87b5f1a_28 f = .opposed ↔ Opposed check_84dfb87b5f1a_28 f :=
  opposed_iff _ _
example : probes check_84dfb87b5f1a_28 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《云南省促进科技成果转化条例》
https://flk.npc.gov.cn/detail?id=ff808081713927d1017162d442a33155
原文节选
第二十五条（节选）　单位和个人设立研发机构、孵化机构、中介机构、科技园区和产业基地开展科技成果转化活动的，自然资源、税务、财政等部门应当给予土地、税收、资金等政策支持。
条件义务
-/
def check_063ba18f75c9_25 : Clause := .duty "单位和个人设立研发机构、孵化机构、中介机构、科技园区和产业基地开展科技成果转化活动的" "自然资源、税务、财政等部门" "给予土地、税收、资金等政策支持"
theorem rule_063ba18f75c9_25 (f : Key → Fact) :
    evaluate check_063ba18f75c9_25 f = .opposed ↔ Opposed check_063ba18f75c9_25 f :=
  opposed_iff _ _
example : probes check_063ba18f75c9_25 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《云南省信息化促进条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128406fbd7ff0
原文节选
第十条（节选）　各机关、事业单位、社会团体和国有企业应当根据信息化发展规划制定具体计划，并组织实施。
并列义务
-/
def check_e153af2ce67c_10 : Clause := .both "各机关、事业单位、社会团体和国有企业" "根据信息化发展规划制定具体计划" "组织实施"
theorem rule_e153af2ce67c_10 (f : Key → Fact) :
    evaluate check_e153af2ce67c_10 f = .opposed ↔ Opposed check_e153af2ce67c_10 f :=
  opposed_iff _ _
example : probes check_e153af2ce67c_10 =
    (.aligned, .opposed, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《云南省信息化促进条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128406fbd7ff0
原文节选
第十一条（节选）　未经信息化主管部门审查的，不得立项和安排资金。
条件禁止
-/
def check_e153af2ce67c_11 : Clause := .ban "未经信息化主管部门审查的" "" "立项和安排资金"
theorem rule_e153af2ce67c_11 (f : Key → Fact) :
    evaluate check_e153af2ce67c_11 f = .opposed ↔ Opposed check_e153af2ce67c_11 f :=
  opposed_iff _ _
example : probes check_e153af2ce67c_11 =
    (.opposed, .aligned, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《云南省全民健身条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e8741527b3
原文节选
第十五条（节选）　新建、改建、扩建居民住宅区、公园、广场的，应当规划全民健身体育设施用地。
条件义务
-/
def check_f94b97ff836f_15 : Clause := .duty "新建、改建、扩建居民住宅区、公园、广场的" "" "规划全民健身体育设施用地"
theorem rule_f94b97ff836f_15 (f : Key → Fact) :
    evaluate check_f94b97ff836f_15 f = .opposed ↔ Opposed check_f94b97ff836f_15 f :=
  opposed_iff _ _
example : probes check_f94b97ff836f_15 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《云南省全民健身条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e8741527b3
原文节选
第十八条（节选）　社会公共体育设施健身项目需要收费的，应当对学生、老年人、残疾人等特殊人群实行优惠。
条件义务
-/
def check_f94b97ff836f_18 : Clause := .duty "社会公共体育设施健身项目需要收费的" "" "对学生、老年人、残疾人等特殊人群实行优惠"
theorem rule_f94b97ff836f_18 (f : Key → Fact) :
    evaluate check_f94b97ff836f_18 f = .opposed ↔ Opposed check_f94b97ff836f_18 f :=
  opposed_iff _ _
example : probes check_f94b97ff836f_18 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《云南省公共图书馆条例》
https://flk.npc.gov.cn/detail?id=ff8081819fad3f6e019fb5e57cb32bcf
原文节选
第三十条（节选）　公共图书馆提供文献复制、文本打印、即时付费数据库检索、专题信息咨询和检索等非基本服务收取费用的，应当报经县级以上人民政府有关部门批准。
条件义务
-/
def check_3da02191aee0_30 : Clause := .duty "公共图书馆提供文献复制、文本打印、即时付费数据库检索、专题信息咨询和检索等非基本服务收取费用的" "" "报经县级以上人民政府有关部门批准"
theorem rule_3da02191aee0_30 (f : Key → Fact) :
    evaluate check_3da02191aee0_30 f = .opposed ↔ Opposed check_3da02191aee0_30 f :=
  opposed_iff _ _
example : probes check_3da02191aee0_30 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《云南省公共文化服务保障条例》
https://flk.npc.gov.cn/detail?id=ff80818182258144018262b080c941fc
原文节选
第十一条（节选）　确需调整的，应当重新确定建设用地。
条件义务
-/
def check_e2cb45fe740c_11 : Clause := .duty "确需调整的" "" "重新确定建设用地"
theorem rule_e2cb45fe740c_11 (f : Key → Fact) :
    evaluate check_e2cb45fe740c_11 f = .opposed ↔ Opposed check_e2cb45fe740c_11 f :=
  opposed_iff _ _
example : probes check_e2cb45fe740c_11 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《云南省公安机关警务辅助人员管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819014e99a0190389da1c64849
原文节选
第三十一条（节选）　受理投诉、检举、控告的机关应当及时处置，并按照有关规定将查处结果告知投诉人、检举人、控告人。
并列义务
-/
def check_78a7762085a8_31 : Clause := .both "受理投诉、检举、控告的机关" "及时处置" "按照有关规定将查处结果告知投诉人、检举人、控告人"
theorem rule_78a7762085a8_31 (f : Key → Fact) :
    evaluate check_78a7762085a8_31 f = .opposed ↔ Opposed check_78a7762085a8_31 f :=
  opposed_iff _ _
example : probes check_78a7762085a8_31 =
    (.aligned, .opposed, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《云南省公安机关警务辅助人员管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819014e99a0190389da1c64849
原文节选
第三十五条（节选）　公安机关应当每年组织警务辅助人员体检，并建立健康档案。
并列义务
-/
def check_78a7762085a8_35 : Clause := .both "公安机关" "每年组织警务辅助人员体检" "建立健康档案"
theorem rule_78a7762085a8_35 (f : Key → Fact) :
    evaluate check_78a7762085a8_35 f = .opposed ↔ Opposed check_78a7762085a8_35 f :=
  opposed_iff _ _
example : probes check_78a7762085a8_35 =
    (.aligned, .opposed, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《云南省公路路政条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb64fa8313016556248cfa049e
原文节选
第三十三条（节选）　公路服务设施不符合设置规范的，应当按照规定进行整改完善。
条件义务
-/
def check_cf49fd4f3a54_33 : Clause := .duty "公路服务设施不符合设置规范的" "" "按照规定进行整改完善"
theorem rule_cf49fd4f3a54_33 (f : Key → Fact) :
    evaluate check_cf49fd4f3a54_33 f = .opposed ↔ Opposed check_cf49fd4f3a54_33 f :=
  opposed_iff _ _
example : probes check_cf49fd4f3a54_33 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《云南省农业机械管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d9b153189b
原文节选
第二十一条（节选）　因维修质量造成损失的，应当返修并赔偿经济损失。
条件义务
-/
def check_98bcad48424e_21 : Clause := .duty "因维修质量造成损失的" "" "返修并赔偿经济损失"
theorem rule_98bcad48424e_21 (f : Key → Fact) :
    evaluate check_98bcad48424e_21 f = .opposed ↔ Opposed check_98bcad48424e_21 f :=
  opposed_iff _ _
example : probes check_98bcad48424e_21 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《云南省农业环境保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127ddd6471c98
原文节选
第十二条（节选）　向农田灌溉渠道或者渔业水体排放工业废水和城市污水的，必须保证最近的灌溉取水点的水质或者最近渔业水域的水质符合农田灌溉水质标准或者渔业水质标准。
条件义务
-/
def check_5daa6db1bd0f_12 : Clause := .duty "向农田灌溉渠道或者渔业水体排放工业废水和城市污水的" "" "保证最近的灌溉取水点的水质或者最近渔业水域的水质符合农田灌溉水质标准或者渔业水质标准"
theorem rule_5daa6db1bd0f_12 (f : Key → Fact) :
    evaluate check_5daa6db1bd0f_12 f = .opposed ↔ Opposed check_5daa6db1bd0f_12 f :=
  opposed_iff _ _
example : probes check_5daa6db1bd0f_12 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《云南省农作物种子条例》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f588019d670d3639645e
原文节选
第十一条（节选）　涉及使用耕地和永久基本农田的，应当严格落实耕地种植用途管制相关要求。
条件义务
-/
def check_013ccef456ad_11 : Clause := .duty "涉及使用耕地和永久基本农田的" "" "严格落实耕地种植用途管制相关要求"
theorem rule_013ccef456ad_11 (f : Key → Fact) :
    evaluate check_013ccef456ad_11 f = .opposed ↔ Opposed check_013ccef456ad_11 f :=
  opposed_iff _ _
example : probes check_013ccef456ad_11 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《云南省农村扶贫开发条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612883f34b3c37
原文节选
第四条（节选）　县级人民政府扶贫开发行政主管部门应当建立农村扶贫开发对象确认机制，并实行动态管理。
并列义务
-/
def check_ec6f9c60497f_4 : Clause := .both "县级人民政府扶贫开发行政主管部门" "建立农村扶贫开发对象确认机制" "实行动态管理"
theorem rule_ec6f9c60497f_4 (f : Key → Fact) :
    evaluate check_ec6f9c60497f_4 f = .opposed ↔ Opposed check_ec6f9c60497f_4 f :=
  opposed_iff _ _
example : probes check_ec6f9c60497f_4 =
    (.aligned, .opposed, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《云南省农村扶贫开发条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612883f34b3c37
原文节选
第二十一条（节选）　确需变更的，应当报原批准部门审批。
条件义务
-/
def check_ec6f9c60497f_21 : Clause := .duty "确需变更的" "" "报原批准部门审批"
theorem rule_ec6f9c60497f_21 (f : Key → Fact) :
    evaluate check_ec6f9c60497f_21 f = .opposed ↔ Opposed check_ec6f9c60497f_21 f :=
  opposed_iff _ _
example : probes check_ec6f9c60497f_21 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《云南省农村扶贫开发条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612883f34b3c37
原文节选
第二十八条（节选）　财政、扶贫开发等行政主管部门应当建立财政专项扶贫资金绩效评价制度，并将绩效评价结果作为财政专项扶贫资金分配的重要依据。
并列义务
-/
def check_ec6f9c60497f_28 : Clause := .both "财政、扶贫开发等行政主管部门" "建立财政专项扶贫资金绩效评价制度" "将绩效评价结果作为财政专项扶贫资金分配的重要依据"
theorem rule_ec6f9c60497f_28 (f : Key → Fact) :
    evaluate check_ec6f9c60497f_28 f = .opposed ↔ Opposed check_ec6f9c60497f_28 f :=
  opposed_iff _ _
example : probes check_ec6f9c60497f_28 =
    (.aligned, .opposed, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《云南省动物防疫条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127ca750c0afc
原文节选
第十五条（节选）　实施强制扑杀给动物饲养者造成损失的，应当按照国家和省的有关规定给予补助。
条件义务
-/
def check_423421a802a5_15 : Clause := .duty "实施强制扑杀给动物饲养者造成损失的" "" "按照国家和省的有关规定给予补助"
theorem rule_423421a802a5_15 (f : Key → Fact) :
    evaluate check_423421a802a5_15 f = .opposed ↔ Opposed check_423421a802a5_15 f :=
  opposed_iff _ _
example : probes check_423421a802a5_15 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《云南省劳动就业条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612846fc8c0618
原文节选
第二十条（节选）　流动就业的，应当按照省政府的规定办理有关手续。
条件义务
-/
def check_1a799242c1e6_20 : Clause := .duty "流动就业的" "" "按照省政府的规定办理有关手续"
theorem rule_1a799242c1e6_20 (f : Key → Fact) :
    evaluate check_1a799242c1e6_20 f = .opposed ↔ Opposed check_1a799242c1e6_20 f :=
  opposed_iff _ _
example : probes check_1a799242c1e6_20 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《云南省医疗机构管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127da645d194b
原文节选
第十九条（节选）　医疗机构终止医疗执业活动的，应当向原登记机关办理《医疗机构执业许可证》注销手续。
条件义务
-/
def check_eb51bd8a8dac_19 : Clause := .duty "医疗机构终止医疗执业活动的" "" "向原登记机关办理《医疗机构执业许可证》注销手续"
theorem rule_eb51bd8a8dac_19 (f : Key → Fact) :
    evaluate check_eb51bd8a8dac_19 f = .opposed ↔ Opposed check_eb51bd8a8dac_19 f :=
  opposed_iff _ _
example : probes check_eb51bd8a8dac_19 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《云南省历史文化名城名镇名村名街保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128470252061d
原文节选
第十条（节选）　具备条件未申报的，上级人民政府规划（建设）、文物行政主管部门应当建议或者督促下级人民政府或者有关部门申报。
条件义务
-/
def check_de6d0d43c97f_10 : Clause := .duty "具备条件未申报的" "上级人民政府规划（建设）、文物行政主管部门" "建议或者督促下级人民政府或者有关部门申报"
theorem rule_de6d0d43c97f_10 (f : Key → Fact) :
    evaluate check_de6d0d43c97f_10 f = .opposed ↔ Opposed check_de6d0d43c97f_10 f :=
  opposed_iff _ _
example : probes check_de6d0d43c97f_10 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《云南省历史文化名城名镇名村名街保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128470252061d
原文节选
第二十条（节选）　确需对规划进行调整的，应当按照原审批程序报批。
条件义务
-/
def check_de6d0d43c97f_20 : Clause := .duty "确需对规划进行调整的" "" "按照原审批程序报批"
theorem rule_de6d0d43c97f_20 (f : Key → Fact) :
    evaluate check_de6d0d43c97f_20 f = .opposed ↔ Opposed check_de6d0d43c97f_20 f :=
  opposed_iff _ _
example : probes check_de6d0d43c97f_20 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《云南省历史文化名城名镇名村名街保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128470252061d
原文节选
第二十九条（节选）　县级以上人民政府规划（建设）、文物行政主管部门应当对本行政区域内历史文化名城、名镇、名村、名街保护工作进行监督检查，并将有关情况报同级人民政府。
并列义务
-/
def check_de6d0d43c97f_29 : Clause := .both "县级以上人民政府规划（建设）、文物行政主管部门" "对本行政区域内历史文化名城、名镇、名村、名街保护工作进行监督检查" "将有关情况报同级人民政府"
theorem rule_de6d0d43c97f_29 (f : Key → Fact) :
    evaluate check_de6d0d43c97f_29 f = .opposed ↔ Opposed check_de6d0d43c97f_29 f :=
  opposed_iff _ _
example : probes check_de6d0d43c97f_29 =
    (.aligned, .opposed, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《云南省历史文化名城名镇名村名街保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128470252061d
原文节选
第三十五条（节选）　未取得规划认可文件的，建设单位不得组织竣工验收。
条件禁止
-/
def check_de6d0d43c97f_35 : Clause := .ban "未取得规划认可文件的" "建设单位" "组织竣工验收"
theorem rule_de6d0d43c97f_35 (f : Key → Fact) :
    evaluate check_de6d0d43c97f_35 f = .opposed ↔ Opposed check_de6d0d43c97f_35 f :=
  opposed_iff _ _
example : probes check_de6d0d43c97f_35 =
    (.opposed, .aligned, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《云南省县乡两级人民代表大会代表选举实施细则》
https://flk.npc.gov.cn/detail?id=ff8081817a388fca017a66920eec391d
原文节选
第九条（节选）　选举委员会的组成人员为代表候选人的，应当辞去选举委员会的职务。
条件义务
-/
def check_dbd3652ddcc7_9 : Clause := .duty "选举委员会的组成人员为代表候选人的" "" "辞去选举委员会的职务"
theorem rule_dbd3652ddcc7_9 (f : Key → Fact) :
    evaluate check_dbd3652ddcc7_9 f = .opposed ↔ Opposed check_dbd3652ddcc7_9 f :=
  opposed_iff _ _
example : probes check_dbd3652ddcc7_9 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《云南省县乡两级人民代表大会代表选举实施细则》
https://flk.npc.gov.cn/detail?id=ff8081817a388fca017a66920eec391d
原文节选
第三十六条（节选）　提供的基本情况不实的，选举委员会应当向选民通报。
条件义务
-/
def check_dbd3652ddcc7_36 : Clause := .duty "提供的基本情况不实的" "选举委员会" "向选民通报"
theorem rule_dbd3652ddcc7_36 (f : Key → Fact) :
    evaluate check_dbd3652ddcc7_36 f = .opposed ↔ Opposed check_dbd3652ddcc7_36 f :=
  opposed_iff _ _
example : probes check_dbd3652ddcc7_36 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《云南省反家庭暴力条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d43017682e09ecf0ed9
原文节选
第五条（节选）　未成年人、老年人、残疾人、孕期和哺乳期的妇女、重病患者遭受家庭暴力的，应当给予特殊保护。
条件义务
-/
def check_169c35ea7c19_5 : Clause := .duty "未成年人、老年人、残疾人、孕期和哺乳期的妇女、重病患者遭受家庭暴力的" "" "给予特殊保护"
theorem rule_169c35ea7c19_5 (f : Key → Fact) :
    evaluate check_169c35ea7c19_5 f = .opposed ↔ Opposed check_169c35ea7c19_5 f :=
  opposed_iff _ _
example : probes check_169c35ea7c19_5 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《云南省发展新型墙体材料条例》
https://flk.npc.gov.cn/detail?id=ff8081817cea682c017cef6a6609161b
原文节选
第十五条（节选）　在距离粉煤灰、煤矸石、煤矿剥离土和其他工业废渣堆存量较大的场地20公里范围内新建、扩建新型墙体材料生产线的，应当将粉煤灰、煤矸石、煤矿剥离土和其他工业废渣作为新型墙体材料的主要原料。
条件义务
-/
def check_224995b3831f_15 : Clause := .duty "在距离粉煤灰、煤矸石、煤矿剥离土和其他工业废渣堆存量较大的场地20公里范围内新建、扩建新型墙体材料生产线的" "" "将粉煤灰、煤矸石、煤矿剥离土和其他工业废渣作为新型墙体材料的主要原料"
theorem rule_224995b3831f_15 (f : Key → Fact) :
    evaluate check_224995b3831f_15 f = .opposed ↔ Opposed check_224995b3831f_15 f :=
  opposed_iff _ _
example : probes check_224995b3831f_15 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《云南省发展规划条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e78ef626bf
原文节选
第十四条（节选）　发展规划草案未经征求意见、衔接协调、专家论证的，不得报送或者批准。
条件禁止
-/
def check_d41f376829e3_14 : Clause := .ban "发展规划草案未经征求意见、衔接协调、专家论证的" "" "报送或者批准"
theorem rule_d41f376829e3_14 (f : Key → Fact) :
    evaluate check_d41f376829e3_14 f = .opposed ↔ Opposed check_d41f376829e3_14 f :=
  opposed_iff _ _
example : probes check_d41f376829e3_14 =
    (.opposed, .aligned, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《云南省口岸服务条例》
https://flk.npc.gov.cn/detail?id=ff8081819ad93f33019adcebc4cf19ee
原文节选
第二十二条（节选）　口岸建设、查验保障和运行维护等经费按照规定由口岸所在地县级以上人民政府负担的，应当纳入本级人民政府财政预算。
条件义务
-/
def check_0d599cdc0152_22 : Clause := .duty "口岸建设、查验保障和运行维护等经费按照规定由口岸所在地县级以上人民政府负担的" "" "纳入本级人民政府财政预算"
theorem rule_0d599cdc0152_22 (f : Key → Fact) :
    evaluate check_0d599cdc0152_22 f = .opposed ↔ Opposed check_0d599cdc0152_22 f :=
  opposed_iff _ _
example : probes check_0d599cdc0152_22 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《云南省古茶树保护条例》
https://flk.npc.gov.cn/detail?id=ff808181844230ec018561040eb27303
原文节选
第二十条（节选）　因科学研究或者国家和省的重点工程建设、大型基础设施建设等特殊原因需要移植古茶树的，应当报有审批权的林业草原主管部门批准。
条件义务
-/
def check_7728ff36266a_20 : Clause := .duty "因科学研究或者国家和省的重点工程建设、大型基础设施建设等特殊原因需要移植古茶树的" "" "报有审批权的林业草原主管部门批准"
theorem rule_7728ff36266a_20 (f : Key → Fact) :
    evaluate check_7728ff36266a_20 f = .opposed ↔ Opposed check_7728ff36266a_20 f :=
  opposed_iff _ _
example : probes check_7728ff36266a_20 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《云南省司法鉴定管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f093101938f548c4f4601
原文节选
第三十七条（节选）　司法鉴定人确因法律规定的情形不能出庭作证的，应当经人民法院许可。
条件义务
-/
def check_1e78d0a27883_37 : Clause := .duty "司法鉴定人确因法律规定的情形不能出庭作证的" "" "经人民法院许可"
theorem rule_1e78d0a27883_37 (f : Key → Fact) :
    evaluate check_1e78d0a27883_37 f = .opposed ↔ Opposed check_1e78d0a27883_37 f :=
  opposed_iff _ _
example : probes check_1e78d0a27883_37 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《云南省各级人民代表大会常务委员会规范性文件备案审查条例》
https://flk.npc.gov.cn/detail?id=ff8081819228951601927000f9555e45
原文节选
第三十六条（节选）　制定机关同意对规范性文件予以修改或者废止的，应当提出书面处理计划。
条件义务
-/
def check_82e591382a37_36 : Clause := .duty "制定机关同意对规范性文件予以修改或者废止的" "" "提出书面处理计划"
theorem rule_82e591382a37_36 (f : Key → Fact) :
    evaluate check_82e591382a37_36 f = .opposed ↔ Opposed check_82e591382a37_36 f :=
  opposed_iff _ _
example : probes check_82e591382a37_36 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《云南省各级人民代表大会常务委员会规范性文件备案审查条例》
https://flk.npc.gov.cn/detail?id=ff8081819228951601927000f9555e45
原文节选
第四十四条（节选）　对移送的规范性文件开展审查的，备案审查工作机构应当及时将存在问题的规范性文件的审查结果反馈制定机关和移送机关。
条件义务
-/
def check_82e591382a37_44 : Clause := .duty "对移送的规范性文件开展审查的" "备案审查工作机构" "及时将存在问题的规范性文件的审查结果反馈制定机关和移送机关"
theorem rule_82e591382a37_44 (f : Key → Fact) :
    evaluate check_82e591382a37_44 f = .opposed ↔ Opposed check_82e591382a37_44 f :=
  opposed_iff _ _
example : probes check_82e591382a37_44 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《云南省园艺植物新品种注册保护条例》
https://flk.npc.gov.cn/detail?id=ff8081817f420ac8017f8baa4b144dc9
原文节选
第七条（节选）　申请园艺植物新品种注册登记的，应当向注册机关提交符合规定格式要求的请求书、说明书以及该品种照片等证明文件。
条件义务
-/
def check_d5fb545428a6_7 : Clause := .duty "申请园艺植物新品种注册登记的" "" "向注册机关提交符合规定格式要求的请求书、说明书以及该品种照片等证明文件"
theorem rule_d5fb545428a6_7 (f : Key → Fact) :
    evaluate check_d5fb545428a6_7 f = .opposed ↔ Opposed check_d5fb545428a6_7 f :=
  opposed_iff _ _
example : probes check_d5fb545428a6_7 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《云南省固体废物污染环境防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a13e6c19e4402c
原文节选
第十五条（节选）　转移固体废物出省贮存、处置的，应当向省人民政府生态环境主管部门提出申请。
条件义务
-/
def check_88f520676101_15 : Clause := .duty "转移固体废物出省贮存、处置的" "" "向省人民政府生态环境主管部门提出申请"
theorem rule_88f520676101_15 (f : Key → Fact) :
    evaluate check_88f520676101_15 f = .opposed ↔ Opposed check_88f520676101_15 f :=
  opposed_iff _ _
example : probes check_88f520676101_15 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《云南省固体废物污染环境防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a13e6c19e4402c
原文节选
第五十五条（节选）　转移危险废物出省的，应当向省人民政府生态环境主管部门申请。
条件义务
-/
def check_88f520676101_55 : Clause := .duty "转移危险废物出省的" "" "向省人民政府生态环境主管部门申请"
theorem rule_88f520676101_55 (f : Key → Fact) :
    evaluate check_88f520676101_55 f = .opposed ↔ Opposed check_88f520676101_55 f :=
  opposed_iff _ _
example : probes check_88f520676101_55 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《云南省固体废物污染环境防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a13e6c19e4402c
原文节选
第七十条（节选）　属于危险废物的，应当交由具备相应资质条件的单位集中处置。
条件义务
-/
def check_88f520676101_70 : Clause := .duty "属于危险废物的" "" "交由具备相应资质条件的单位集中处置"
theorem rule_88f520676101_70 (f : Key → Fact) :
    evaluate check_88f520676101_70 f = .opposed ↔ Opposed check_88f520676101_70 f :=
  opposed_iff _ _
example : probes check_88f520676101_70 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《云南省土地管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601939b2d93da2ce5
原文节选
第十四条（节选）　国土空间规划编制机关应当依法及时公布经依法批准的国土空间规划，并接受社会公众监督。
并列义务
-/
def check_05f6355fd45e_14 : Clause := .both "国土空间规划编制机关" "依法及时公布经依法批准的国土空间规划" "接受社会公众监督"
theorem rule_05f6355fd45e_14 (f : Key → Fact) :
    evaluate check_05f6355fd45e_14 f = .opposed ↔ Opposed check_05f6355fd45e_14 f :=
  opposed_iff _ _
example : probes check_05f6355fd45e_14 =
    (.aligned, .opposed, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《云南省土地管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601939b2d93da2ce5
原文节选
第二十五条（节选）　按照国家有关规定需要将耕地转为林地、草地、园地等其他农用地的，应当优先使用难以长期稳定利用的耕地。
条件义务
-/
def check_05f6355fd45e_25 : Clause := .duty "按照国家有关规定需要将耕地转为林地、草地、园地等其他农用地的" "" "优先使用难以长期稳定利用的耕地"
theorem rule_05f6355fd45e_25 (f : Key → Fact) :
    evaluate check_05f6355fd45e_25 f = .opposed ↔ Opposed check_05f6355fd45e_25 f :=
  opposed_iff _ _
example : probes check_05f6355fd45e_25 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《云南省土地管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601939b2d93da2ce5
原文节选
第三十一条（节选）　涉及成片开发建设需要征收土地的，应当经依法批准后方可实施土地征收。
条件义务
-/
def check_05f6355fd45e_31 : Clause := .duty "涉及成片开发建设需要征收土地的" "" "经依法批准后方可实施土地征收"
theorem rule_05f6355fd45e_31 (f : Key → Fact) :
    evaluate check_05f6355fd45e_31 f = .opposed ↔ Opposed check_05f6355fd45e_31 f :=
  opposed_iff _ _
example : probes check_05f6355fd45e_31 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《云南省土地管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601939b2d93da2ce5
原文节选
第三十七条（节选）　对个别确实难以达成征地补偿安置协议的，县级以上人民政府应当在申请征收土地时如实说明。
条件义务
-/
def check_05f6355fd45e_37 : Clause := .duty "对个别确实难以达成征地补偿安置协议的" "县级以上人民政府" "在申请征收土地时如实说明"
theorem rule_05f6355fd45e_37 (f : Key → Fact) :
    evaluate check_05f6355fd45e_37 f = .opposed ↔ Opposed check_05f6355fd45e_37 f :=
  opposed_iff _ _
example : probes check_05f6355fd45e_37 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《云南省土地管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601939b2d93da2ce5
原文节选
第三十八条（节选）　有关费用未足额到位的，不得批准征收土地。
条件禁止
-/
def check_05f6355fd45e_38 : Clause := .ban "有关费用未足额到位的" "" "批准征收土地"
theorem rule_05f6355fd45e_38 (f : Key → Fact) :
    evaluate check_05f6355fd45e_38 f = .opposed ↔ Opposed check_05f6355fd45e_38 f :=
  opposed_iff _ _
example : probes check_05f6355fd45e_38 =
    (.opposed, .aligned, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《云南省土地管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601939b2d93da2ce5
原文节选
第四十九条（节选）　以划拨方式取得的国有土地使用权依法出租的，应当按照有关规定申报并缴纳租金中所含土地收益。
条件义务
-/
def check_05f6355fd45e_49 : Clause := .duty "以划拨方式取得的国有土地使用权依法出租的" "" "按照有关规定申报并缴纳租金中所含土地收益"
theorem rule_05f6355fd45e_49 (f : Key → Fact) :
    evaluate check_05f6355fd45e_49 f = .opposed ↔ Opposed check_05f6355fd45e_49 f :=
  opposed_iff _ _
example : probes check_05f6355fd45e_49 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《云南省土地管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601939b2d93da2ce5
原文节选
第五十二条（节选）　矿山建设项目施工需要临时使用国有土地或者农民集体所有土地的，应当依法办理临时用地手续。
条件义务
-/
def check_05f6355fd45e_52 : Clause := .duty "矿山建设项目施工需要临时使用国有土地或者农民集体所有土地的" "" "依法办理临时用地手续"
theorem rule_05f6355fd45e_52 (f : Key → Fact) :
    evaluate check_05f6355fd45e_52 f = .opposed ↔ Opposed check_05f6355fd45e_52 f :=
  opposed_iff _ _
example : probes check_05f6355fd45e_52 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《云南省土壤污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a13808703226df
原文节选
第十八条（节选）　企业事业单位和其他生产经营者拆除设施、设备或者建筑物、构筑物的，应当采取相应的土壤污染防治措施。
条件义务
-/
def check_ab2f3d2a2ddd_18 : Clause := .duty "企业事业单位和其他生产经营者拆除设施、设备或者建筑物、构筑物的" "" "采取相应的土壤污染防治措施"
theorem rule_ab2f3d2a2ddd_18 (f : Key → Fact) :
    evaluate check_ab2f3d2a2ddd_18 f = .opposed ↔ Opposed check_ab2f3d2a2ddd_18 f :=
  opposed_iff _ _
example : probes check_ab2f3d2a2ddd_18 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《云南省土壤污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a13808703226df
原文节选
第三十一条（节选）　土壤污染责任人、土地使用权人都无法认定的，县级以上人民政府及其有关部门应当组织实施土壤污染风险管控和修复。
条件义务
-/
def check_ab2f3d2a2ddd_31 : Clause := .duty "土壤污染责任人、土地使用权人都无法认定的" "县级以上人民政府及其有关部门" "组织实施土壤污染风险管控和修复"
theorem rule_ab2f3d2a2ddd_31 (f : Key → Fact) :
    evaluate check_ab2f3d2a2ddd_31 f = .opposed ↔ Opposed check_ab2f3d2a2ddd_31 f :=
  opposed_iff _ _
example : probes check_ab2f3d2a2ddd_31 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《云南省土壤污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a13808703226df
原文节选
第五十四条（节选）　举报人举报所在单位的，该单位不得以解除、变更劳动合同或者其他方式对举报人进行打击报复。
条件禁止
-/
def check_ab2f3d2a2ddd_54 : Clause := .ban "举报人举报所在单位的" "该单位" "以解除、变更劳动合同或者其他方式对举报人进行打击报复"
theorem rule_ab2f3d2a2ddd_54 (f : Key → Fact) :
    evaluate check_ab2f3d2a2ddd_54 f = .opposed ↔ Opposed check_ab2f3d2a2ddd_54 f :=
  opposed_iff _ _
example : probes check_ab2f3d2a2ddd_54 =
    (.opposed, .aligned, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《云南省地热水资源管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161283a91207a0b
原文节选
第十五条（节选）　已经造成污染的，应当按照环境保护的有关规定进行治理。
条件义务
-/
def check_edc736bcaab6_15 : Clause := .duty "已经造成污染的" "" "按照环境保护的有关规定进行治理"
theorem rule_edc736bcaab6_15 (f : Key → Fact) :
    evaluate check_edc736bcaab6_15 f = .opposed ↔ Opposed check_edc736bcaab6_15 f :=
  opposed_iff _ _
example : probes check_edc736bcaab6_15 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《云南省城乡规划条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127cc23d50c72
原文节选
第三十三条（节选）　城乡规划主管部门应当对建设工程是否符合规划条件和建设工程规划许可要求予以核实，并书面告知核实结论。
并列义务
-/
def check_bba0e05a6b9b_33 : Clause := .both "城乡规划主管部门" "对建设工程是否符合规划条件和建设工程规划许可要求予以核实" "书面告知核实结论"
theorem rule_bba0e05a6b9b_33 (f : Key → Fact) :
    evaluate check_bba0e05a6b9b_33 f = .opposed ↔ Opposed check_bba0e05a6b9b_33 f :=
  opposed_iff _ _
example : probes check_bba0e05a6b9b_33 =
    (.aligned, .opposed, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《云南省城市房地产开发交易管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817d2837d2017d46afeb2777fd
原文节选
第四条（节选）　住房城乡建设行政主管部门应当认真处理，并负责答复举报人。
并列义务
-/
def check_0b2ce50a859b_4 : Clause := .both "住房城乡建设行政主管部门" "认真处理" "负责答复举报人"
theorem rule_0b2ce50a859b_4 (f : Key → Fact) :
    evaluate check_0b2ce50a859b_4 f = .opposed ↔ Opposed check_0b2ce50a859b_4 f :=
  opposed_iff _ _
example : probes check_0b2ce50a859b_4 =
    (.aligned, .opposed, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《云南省城市房地产开发交易管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817d2837d2017d46afeb2777fd
原文节选
第七条（节选）　取得资质证书的单位分立、合并后需要继续从事房地产业务的，应当重新申请办理资质证书。
条件义务
-/
def check_0b2ce50a859b_7 : Clause := .duty "取得资质证书的单位分立、合并后需要继续从事房地产业务的" "" "重新申请办理资质证书"
theorem rule_0b2ce50a859b_7 (f : Key → Fact) :
    evaluate check_0b2ce50a859b_7 f = .opposed ↔ Opposed check_0b2ce50a859b_7 f :=
  opposed_iff _ _
example : probes check_0b2ce50a859b_7 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《云南省城市房地产开发交易管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817d2837d2017d46afeb2777fd
原文节选
第十五条（节选）　转让以划拨方式取得土地使用权用于经济适用住房建设的，应当经有批准权的人民政府批准。
条件义务
-/
def check_0b2ce50a859b_15 : Clause := .duty "转让以划拨方式取得土地使用权用于经济适用住房建设的" "" "经有批准权的人民政府批准"
theorem rule_0b2ce50a859b_15 (f : Key → Fact) :
    evaluate check_0b2ce50a859b_15 f = .opposed ↔ Opposed check_0b2ce50a859b_15 f :=
  opposed_iff _ _
example : probes check_0b2ce50a859b_15 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《云南省城市房地产开发交易管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817d2837d2017d46afeb2777fd
原文节选
第二十二条（节选）　房地产中介服务机构代理销售、预售商品房的，应当取得委托书。
条件义务
-/
def check_0b2ce50a859b_22 : Clause := .duty "房地产中介服务机构代理销售、预售商品房的" "" "取得委托书"
theorem rule_0b2ce50a859b_22 (f : Key → Fact) :
    evaluate check_0b2ce50a859b_22 f = .opposed ↔ Opposed check_0b2ce50a859b_22 f :=
  opposed_iff _ _
example : probes check_0b2ce50a859b_22 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《云南省基本农田保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161284761a00676
原文节选
第十四条（节选）　经批准的建设项目占用基本农田1年以上未动工建设的，应当按照闲置基本农田前3年平均年产值的六倍向县级以上人民政府土地行政主管部门缴纳闲置费。
条件义务
-/
def check_9db4b5cfef9b_14 : Clause := .duty "经批准的建设项目占用基本农田1年以上未动工建设的" "" "按照闲置基本农田前3年平均年产值的六倍向县级以上人民政府土地行政主管部门缴纳闲置费"
theorem rule_9db4b5cfef9b_14 (f : Key → Fact) :
    evaluate check_9db4b5cfef9b_14 f = .opposed ↔ Opposed check_9db4b5cfef9b_14 f :=
  opposed_iff _ _
example : probes check_9db4b5cfef9b_14 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《云南省外来投资促进条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127eb60472afc
原文节选
第十五条（节选）　商务部门应当为外来投资企业产品进出口、参与国际贸易提供指导和帮助，并对外来投资企业到境外投资给予支持。
并列义务
-/
def check_29ddc9b31494_15 : Clause := .both "商务部门" "为外来投资企业产品进出口、参与国际贸易提供指导和帮助" "对外来投资企业到境外投资给予支持"
theorem rule_29ddc9b31494_15 (f : Key → Fact) :
    evaluate check_29ddc9b31494_15 f = .opposed ↔ Opposed check_29ddc9b31494_15 f :=
  opposed_iff _ _
example : probes check_29ddc9b31494_15 =
    (.aligned, .opposed, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《云南省外来投资促进条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127eb60472afc
原文节选
第二十七条（节选）　省有关部门对外来投资企业依法上市或者重组省内上市公司的，应当在费用减免、债务剥离、优质资产注入和富余职工安置等方面给予支持。
条件义务
-/
def check_29ddc9b31494_27 : Clause := .duty "省有关部门对外来投资企业依法上市或者重组省内上市公司的" "" "在费用减免、债务剥离、优质资产注入和富余职工安置等方面给予支持"
theorem rule_29ddc9b31494_27 (f : Key → Fact) :
    evaluate check_29ddc9b31494_27 f = .opposed ↔ Opposed check_29ddc9b31494_27 f :=
  opposed_iff _ _
example : probes check_29ddc9b31494_27 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《云南省大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff808181a0bc9b0a01a13806c4530999
原文节选
第三十七条（节选）　企业事业单位和其他生产经营者在生产经营活动中产生恶臭气体的，应当安装净化装置或者采取其他措施防止恶臭气体排放。
条件义务
-/
def check_7174976d2d29_37 : Clause := .duty "企业事业单位和其他生产经营者在生产经营活动中产生恶臭气体的" "" "安装净化装置或者采取其他措施防止恶臭气体排放"
theorem rule_7174976d2d29_37 (f : Key → Fact) :
    evaluate check_7174976d2d29_37 f = .opposed ↔ Opposed check_7174976d2d29_37 f :=
  opposed_iff _ _
example : probes check_7174976d2d29_37 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《云南省大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff808181a0bc9b0a01a13806c4530999
原文节选
第四十三条（节选）　生态环境主管部门应当及时对突发环境事件产生的大气污染物进行监测，并按照有关要求向社会公布监测信息。
并列义务
-/
def check_7174976d2d29_43 : Clause := .both "生态环境主管部门" "及时对突发环境事件产生的大气污染物进行监测" "按照有关要求向社会公布监测信息"
theorem rule_7174976d2d29_43 (f : Key → Fact) :
    evaluate check_7174976d2d29_43 f = .opposed ↔ Opposed check_7174976d2d29_43 f :=
  opposed_iff _ _
example : probes check_7174976d2d29_43 =
    (.aligned, .opposed, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《云南省失业保险条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd40176b15150292eab
原文节选
第十条（节选）　用人单位变更或者终止的，应当依法缴清失业保险费。
条件义务
-/
def check_5613db692789_10 : Clause := .duty "用人单位变更或者终止的" "" "依法缴清失业保险费"
theorem rule_5613db692789_10 (f : Key → Fact) :
    evaluate check_5613db692789_10 f = .opposed ↔ Opposed check_5613db692789_10 f :=
  opposed_iff _ _
example : probes check_5613db692789_10 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《云南省学前教育条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127efebeb2fbc
原文节选
第十六条（节选）　学前教育机构工作人员应当取得健康合格证明，并每年进行健康检查。
并列义务
-/
def check_f8a63c1ff232_16 : Clause := .both "学前教育机构工作人员" "取得健康合格证明" "每年进行健康检查"
theorem rule_f8a63c1ff232_16 (f : Key → Fact) :
    evaluate check_f8a63c1ff232_16 f = .opposed ↔ Opposed check_f8a63c1ff232_16 f :=
  opposed_iff _ _
example : probes check_f8a63c1ff232_16 =
    (.aligned, .opposed, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《云南省学前教育条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127efebeb2fbc
原文节选
第二十三条（节选）　学龄前儿童新入园的，应当有县级以上卫生行政部门指定的医疗保健机构出具的体检合格证和儿童保健手册。
条件义务
-/
def check_f8a63c1ff232_23 : Clause := .duty "学龄前儿童新入园的" "" "有县级以上卫生行政部门指定的医疗保健机构出具的体检合格证和儿童保健手册"
theorem rule_f8a63c1ff232_23 (f : Key → Fact) :
    evaluate check_f8a63c1ff232_23 f = .opposed ↔ Opposed check_f8a63c1ff232_23 f :=
  opposed_iff _ _
example : probes check_f8a63c1ff232_23 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《云南省学校安全条例》
https://flk.npc.gov.cn/detail?id=ff808181971b86bf01975dbbdd1d6b47
原文节选
第三十八条（节选）　发现教职员工患有精神疾病、传染性疾病或者其他可能影响学生身心健康疾病的，应当按照有关规定安排其离岗治疗或者调整其工作岗位。
条件义务
-/
def check_97b28c9ae061_38 : Clause := .duty "发现教职员工患有精神疾病、传染性疾病或者其他可能影响学生身心健康疾病的" "" "按照有关规定安排其离岗治疗或者调整其工作岗位"
theorem rule_97b28c9ae061_38 (f : Key → Fact) :
    evaluate check_97b28c9ae061_38 f = .opposed ↔ Opposed check_97b28c9ae061_38 f :=
  opposed_iff _ _
example : probes check_97b28c9ae061_38 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《云南省宗教事务条例》
https://flk.npc.gov.cn/detail?id=ff8081817d556746017d7933523823bc
原文节选
第二十条（节选）　未取得《宗教活动场所登记证》的，不得开展宗教活动。
条件禁止
-/
def check_e4e4c62831a2_20 : Clause := .ban "未取得《宗教活动场所登记证》的" "" "开展宗教活动"
theorem rule_e4e4c62831a2_20 (f : Key → Fact) :
    evaluate check_e4e4c62831a2_20 f = .opposed ↔ Opposed check_e4e4c62831a2_20 f :=
  opposed_iff _ _
example : probes check_e4e4c62831a2_20 =
    (.opposed, .aligned, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《云南省实施《中华人民共和国义务教育法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128500adc0fd8
原文节选
第八条（节选）　学校应当按照省教育行政部门确定的班额标准招收适龄儿童、少年入学，并将招收结果向社会公布。
并列义务
-/
def check_e8176409a317_8 : Clause := .both "学校" "按照省教育行政部门确定的班额标准招收适龄儿童、少年入学" "将招收结果向社会公布"
theorem rule_e8176409a317_8 (f : Key → Fact) :
    evaluate check_e8176409a317_8 f = .opposed ↔ Opposed check_e8176409a317_8 f :=
  opposed_iff _ _
example : probes check_e8176409a317_8 =
    (.aligned, .opposed, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《云南省实施《中华人民共和国义务教育法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128500adc0fd8
原文节选
第十三条（节选）　县级人民政府委托民办学校承担义务教育的，应当根据接受义务教育学生的数量和当地公办学校学生人均公用经费的标准拨付教育经费。
条件义务
-/
def check_e8176409a317_13 : Clause := .duty "县级人民政府委托民办学校承担义务教育的" "" "根据接受义务教育学生的数量和当地公办学校学生人均公用经费的标准拨付教育经费"
theorem rule_e8176409a317_13 (f : Key → Fact) :
    evaluate check_e8176409a317_13 f = .opposed ↔ Opposed check_e8176409a317_13 f :=
  opposed_iff _ _
example : probes check_e8176409a317_13 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《云南省实施《中华人民共和国人民防空法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161285292031240
原文节选
第十九条（节选）　因建设或者其他原因确须拆除防空通信、警报设施的，必须经人民防空主管部门批准。
条件义务
-/
def check_18edefbcb7cf_19 : Clause := .duty "因建设或者其他原因确须拆除防空通信、警报设施的" "" "经人民防空主管部门批准"
theorem rule_18edefbcb7cf_19 (f : Key → Fact) :
    evaluate check_18edefbcb7cf_19 f = .opposed ↔ Opposed check_18edefbcb7cf_19 f :=
  opposed_iff _ _
example : probes check_18edefbcb7cf_19 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《云南省实施《中华人民共和国全国人民代表大会和地方各级人民代表大会代表法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819e48b44c019e95597e482111
原文节选
第二十一条（节选）　代表因故不能参加闭会期间活动的，应当向活动的组织者请假。
条件义务
-/
def check_45c62a798ac7_21 : Clause := .duty "代表因故不能参加闭会期间活动的" "" "向活动的组织者请假"
theorem rule_45c62a798ac7_21 (f : Key → Fact) :
    evaluate check_45c62a798ac7_21 f = .opposed ↔ Opposed check_45c62a798ac7_21 f :=
  opposed_iff _ _
example : probes check_45c62a798ac7_21 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《云南省实施《中华人民共和国全国人民代表大会和地方各级人民代表大会代表法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819e48b44c019e95597e482111
原文节选
第五十一条（节选）　县、自治县、不设区的市、市辖区的人民代表大会代表或者乡、民族乡、镇的人民代表大会代表在任期内迁出或者调离本行政区域的，应当书面报告本级人民代表大会常务委员会或者乡、民族乡、镇的人民代表大会主席团。
条件义务
-/
def check_45c62a798ac7_51 : Clause := .duty "县、自治县、不设区的市、市辖区的人民代表大会代表或者乡、民族乡、镇的人民代表大会代表在任期内迁出或者调离本行政区域的" "" "书面报告本级人民代表大会常务委员会或者乡、民族乡、镇的人民代表大会主席团"
theorem rule_45c62a798ac7_51 (f : Key → Fact) :
    evaluate check_45c62a798ac7_51 f = .opposed ↔ Opposed check_45c62a798ac7_51 f :=
  opposed_iff _ _
example : probes check_45c62a798ac7_51 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《云南省实施《中华人民共和国反恐怖主义法》办法》
https://flk.npc.gov.cn/detail?id=ff808181987f0d79019897eb1ea00522
原文节选
第三十五条（节选）　对身份不明、拒绝身份查验的，不得提供服务。
条件禁止
-/
def check_476f89d34f92_35 : Clause := .ban "对身份不明、拒绝身份查验的" "" "提供服务"
theorem rule_476f89d34f92_35 (f : Key → Fact) :
    evaluate check_476f89d34f92_35 f = .opposed ↔ Opposed check_476f89d34f92_35 f :=
  opposed_iff _ _
example : probes check_476f89d34f92_35 =
    (.opposed, .aligned, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《云南省实施《中华人民共和国各级人民代表大会常务委员会监督法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819ad9400b019adcd1f15a1845
原文节选
第十条（节选）　人民政府、监察委员会、人民法院和人民检察院向本级人民代表大会常务委员会要求报告专项工作的，应当于每年11月底前书面提出议题建议并说明理由。
条件义务
-/
def check_3bc990566fe4_10 : Clause := .duty "人民政府、监察委员会、人民法院和人民检察院向本级人民代表大会常务委员会要求报告专项工作的" "" "于每年11月底前书面提出议题建议并说明理由"
theorem rule_3bc990566fe4_10 (f : Key → Fact) :
    evaluate check_3bc990566fe4_10 f = .opposed ↔ Opposed check_3bc990566fe4_10 f :=
  opposed_iff _ _
example : probes check_3bc990566fe4_10 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《云南省实施《中华人民共和国各级人民代表大会常务委员会监督法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819ad9400b019adcd1f15a1845
原文节选
第二十八条（节选）　县级以上审计机关应当加强对本级预算执行、国有资产和政府债务的审计工作，并在审计工作报告中反映审计情况。
并列义务
-/
def check_3bc990566fe4_28 : Clause := .both "县级以上审计机关" "加强对本级预算执行、国有资产和政府债务的审计工作" "在审计工作报告中反映审计情况"
theorem rule_3bc990566fe4_28 (f : Key → Fact) :
    evaluate check_3bc990566fe4_28 f = .opposed ↔ Opposed check_3bc990566fe4_28 f :=
  opposed_iff _ _
example : probes check_3bc990566fe4_28 =
    (.aligned, .opposed, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《云南省实施《中华人民共和国各级人民代表大会常务委员会监督法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819ad9400b019adcd1f15a1845
原文节选
第三十条（节选）　规划纲要经中期评估需要调整的，县级以上人民政府应当将调整方案提请本级人民代表大会常务委员会审查和批准。
条件义务
-/
def check_3bc990566fe4_30 : Clause := .duty "规划纲要经中期评估需要调整的" "县级以上人民政府" "将调整方案提请本级人民代表大会常务委员会审查和批准"
theorem rule_3bc990566fe4_30 (f : Key → Fact) :
    evaluate check_3bc990566fe4_30 f = .opposed ↔ Opposed check_3bc990566fe4_30 f :=
  opposed_iff _ _
example : probes check_3bc990566fe4_30 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《云南省实施《中华人民共和国各级人民代表大会常务委员会监督法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819ad9400b019adcd1f15a1845
原文节选
第六十一条（节选）　调查中涉及国家秘密、商业秘密、个人隐私或者提供材料的公民要求对材料来源保密的，调查委员会应当依法予以保密。
条件义务
-/
def check_3bc990566fe4_61 : Clause := .duty "调查中涉及国家秘密、商业秘密、个人隐私或者提供材料的公民要求对材料来源保密的" "调查委员会" "依法予以保密"
theorem rule_3bc990566fe4_61 (f : Key → Fact) :
    evaluate check_3bc990566fe4_61 f = .opposed ↔ Opposed check_3bc990566fe4_61 f :=
  opposed_iff _ _
example : probes check_3bc990566fe4_61 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《云南省实施《中华人民共和国城市居民委员会组织法》办法》
https://flk.npc.gov.cn/detail?id=ff808081752b7d430176b2d285094159
原文节选
第十六条（节选）　离休、退休人员和有其他固定收入的人员担任居民委员会成员的，应当同样享受政府的生活补贴费和居民委员会的补助。
条件义务
-/
def check_ec663dc1983d_16 : Clause := .duty "离休、退休人员和有其他固定收入的人员担任居民委员会成员的" "" "同样享受政府的生活补贴费和居民委员会的补助"
theorem rule_ec663dc1983d_16 (f : Key → Fact) :
    evaluate check_ec663dc1983d_16 f = .opposed ↔ Opposed check_ec663dc1983d_16 f :=
  opposed_iff _ _
example : probes check_ec663dc1983d_16 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《云南省实施《中华人民共和国妇女权益保障法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161284243d201c7
原文节选
第十五条（节选）　村（居）民会议或者村民代表会议制定村规民约（居民公约）和讨论的事项涉及妇女权益的，应当听取村（居）民委员会妇女组织和妇女的意见。
条件义务
-/
def check_8db231baf677_15 : Clause := .duty "村（居）民会议或者村民代表会议制定村规民约（居民公约）和讨论的事项涉及妇女权益的" "" "听取村（居）民委员会妇女组织和妇女的意见"
theorem rule_8db231baf677_15 (f : Key → Fact) :
    evaluate check_8db231baf677_15 f = .opposed ↔ Opposed check_8db231baf677_15 f :=
  opposed_iff _ _
example : probes check_8db231baf677_15 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《云南省实施《中华人民共和国归侨侨眷权益保护法》办法》
https://flk.npc.gov.cn/detail?id=ff808181844232f701856223ffcc466b
原文节选
第十六条（节选）　归侨、侨眷及其社会团体引荐境外亲友、社团、企业捐赠本省公益事业的，各级人民政府和有关部门应当给予鼓励和表彰。
条件义务
-/
def check_e50a3e8d0d6a_16 : Clause := .duty "归侨、侨眷及其社会团体引荐境外亲友、社团、企业捐赠本省公益事业的" "各级人民政府和有关部门" "给予鼓励和表彰"
theorem rule_e50a3e8d0d6a_16 (f : Key → Fact) :
    evaluate check_e50a3e8d0d6a_16 f = .opposed ↔ Opposed check_e50a3e8d0d6a_16 f :=
  opposed_iff _ _
example : probes check_e50a3e8d0d6a_16 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《云南省实施《中华人民共和国未成年人保护法》办法》
https://flk.npc.gov.cn/detail?id=ff80818182257d32018262cd31143366
原文节选
第二十八条（节选）　网络服务提供者发现上述内容的，应当及时删除并依法对相关账号进行处理。
条件义务
-/
def check_56303d26da9f_28 : Clause := .duty "网络服务提供者发现上述内容的" "" "及时删除并依法对相关账号进行处理"
theorem rule_56303d26da9f_28 (f : Key → Fact) :
    evaluate check_56303d26da9f_28 f = .opposed ↔ Opposed check_56303d26da9f_28 f :=
  opposed_iff _ _
example : probes check_56303d26da9f_28 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《云南省实施《中华人民共和国未成年人保护法》办法》
https://flk.npc.gov.cn/detail?id=ff80818182257d32018262cd31143366
原文节选
第四十条（节选）　性侵害案件中被害人为未成年女性的，应当指派女性律师承办。
条件义务
-/
def check_56303d26da9f_40 : Clause := .duty "性侵害案件中被害人为未成年女性的" "" "指派女性律师承办"
theorem rule_56303d26da9f_40 (f : Key → Fact) :
    evaluate check_56303d26da9f_40 f = .opposed ↔ Opposed check_56303d26da9f_40 f :=
  opposed_iff _ _
example : probes check_56303d26da9f_40 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《云南省实施《中华人民共和国民族区域自治法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e8cf7c281c
原文节选
第十八条（节选）　上级城乡建设、规划等行政部门应当帮助和指导民族自治地方编制和修编区域城镇体系规划、城镇总体规划、专业规划和历史文化名城（镇、村）保护规划，并在资金、技术上给予支持。
并列义务
-/
def check_f6470282491c_18 : Clause := .both "上级城乡建设、规划等行政部门" "帮助和指导民族自治地方编制和修编区域城镇体系规划、城镇总体规划、专业规划和历史文化名城（镇、村）保护规划" "在资金、技术上给予支持"
theorem rule_f6470282491c_18 (f : Key → Fact) :
    evaluate check_f6470282491c_18 f = .opposed ↔ Opposed check_f6470282491c_18 f :=
  opposed_iff _ _
example : probes check_f6470282491c_18 =
    (.aligned, .opposed, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《云南省实施《中华人民共和国民族区域自治法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e8cf7c281c
原文节选
第二十五条（节选）　民族自治地方为维护生态平衡和执行环境保护政策而影响财政收入和群众生产生活的，上级人民政府及其有关行政部门应当给予相应的补偿。
条件义务
-/
def check_f6470282491c_25 : Clause := .duty "民族自治地方为维护生态平衡和执行环境保护政策而影响财政收入和群众生产生活的" "上级人民政府及其有关行政部门" "给予相应的补偿"
theorem rule_f6470282491c_25 (f : Key → Fact) :
    evaluate check_f6470282491c_25 f = .opposed ↔ Opposed check_f6470282491c_25 f :=
  opposed_iff _ _
example : probes check_f6470282491c_25 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《云南省工会劳动法律监督条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127dc9fc81b69
原文节选
第十九条（节选）　对需要签章确认有关情况的，用人单位应当配合。
条件义务
-/
def check_b1b055269ebd_19 : Clause := .duty "对需要签章确认有关情况的" "用人单位" "配合"
theorem rule_b1b055269ebd_19 (f : Key → Fact) :
    evaluate check_b1b055269ebd_19 f = .opposed ↔ Opposed check_b1b055269ebd_19 f :=
  opposed_iff _ _
example : probes check_b1b055269ebd_19 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《云南省广播电视管理条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d430176b144b3753bf3
原文节选
第八条（节选）　确需变更的，应当事先报经原审批部门批准。
条件义务
-/
def check_729dd2e81900_8 : Clause := .duty "确需变更的" "" "事先报经原审批部门批准"
theorem rule_729dd2e81900_8 (f : Key → Fact) :
    evaluate check_729dd2e81900_8 f = .opposed ↔ Opposed check_729dd2e81900_8 f :=
  opposed_iff _ _
example : probes check_729dd2e81900_8 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《云南省广播电视管理条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d430176b144b3753bf3
原文节选
第二十五条（节选）　有线电视用户申请安装、移装有线电视传输装置的，有线电视播出机构应当在其公布的时限内保证开通。
条件义务
-/
def check_729dd2e81900_25 : Clause := .duty "有线电视用户申请安装、移装有线电视传输装置的" "有线电视播出机构" "在其公布的时限内保证开通"
theorem rule_729dd2e81900_25 (f : Key → Fact) :
    evaluate check_729dd2e81900_25 f = .opposed ↔ Opposed check_729dd2e81900_25 f :=
  opposed_iff _ _
example : probes check_729dd2e81900_25 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《云南省广播电视管理条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d430176b144b3753bf3
原文节选
第二十七条（节选）　农村、边远山区采用小片有线网、小型卫星收转站及其他方式接收广播电视节目的，应当接受当地广播电视行政主管部门的管理。
条件义务
-/
def check_729dd2e81900_27 : Clause := .duty "农村、边远山区采用小片有线网、小型卫星收转站及其他方式接收广播电视节目的" "" "接受当地广播电视行政主管部门的管理"
theorem rule_729dd2e81900_27 (f : Key → Fact) :
    evaluate check_729dd2e81900_27 f = .opposed ↔ Opposed check_729dd2e81900_27 f :=
  opposed_iff _ _
example : probes check_729dd2e81900_27 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《云南省建筑市场管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f09310193b88563814646
原文节选
第二十五条（节选）　因中介服务机构的过失对委托方造成损失的，中介服务机构应当依照有关规定承担赔偿责任。
条件义务
-/
def check_5ef6de54a6c4_25 : Clause := .duty "因中介服务机构的过失对委托方造成损失的" "中介服务机构" "依照有关规定承担赔偿责任"
theorem rule_5ef6de54a6c4_25 (f : Key → Fact) :
    evaluate check_5ef6de54a6c4_25 f = .opposed ↔ Opposed check_5ef6de54a6c4_25 f :=
  opposed_iff _ _
example : probes check_5ef6de54a6c4_25 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《云南省建筑市场管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f09310193b88563814646
原文节选
第三十三条（节选）　未经验收或者验收不合格的，不得擅自使用。
条件禁止
-/
def check_5ef6de54a6c4_33 : Clause := .ban "未经验收或者验收不合格的" "" "擅自使用"
theorem rule_5ef6de54a6c4_33 (f : Key → Fact) :
    evaluate check_5ef6de54a6c4_33 f = .opposed ↔ Opposed check_5ef6de54a6c4_33 f :=
  opposed_iff _ _
example : probes check_5ef6de54a6c4_33 =
    (.opposed, .aligned, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《云南省建设工程勘察设计管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f09310193b88631f54656
原文节选
第十六条（节选）　单项勘察、设计合同估算价在20万元以上50万元以下实行直接发包的，应当采用方案竞选形式。
条件义务
-/
def check_15849bb47fa9_16 : Clause := .duty "单项勘察、设计合同估算价在20万元以上50万元以下实行直接发包的" "" "采用方案竞选形式"
theorem rule_15849bb47fa9_16 (f : Key → Fact) :
    evaluate check_15849bb47fa9_16 f = .opposed ↔ Opposed check_15849bb47fa9_16 f :=
  opposed_iff _ _
example : probes check_15849bb47fa9_16 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《云南省建设工程勘察设计管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f09310193b88631f54656
原文节选
第三十三条（节选）　施工图审查机构人员发现未按审查批准图纸进行交底和施工的，应当向当地住房城乡建设行政主管部门报告。
条件义务
-/
def check_15849bb47fa9_33 : Clause := .duty "施工图审查机构人员发现未按审查批准图纸进行交底和施工的" "" "向当地住房城乡建设行政主管部门报告"
theorem rule_15849bb47fa9_33 (f : Key → Fact) :
    evaluate check_15849bb47fa9_33 f = .opposed ↔ Opposed check_15849bb47fa9_33 f :=
  opposed_iff _ _
example : probes check_15849bb47fa9_33 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《云南省建设工程造价管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612848105a0721
原文节选
第十五条（节选）　建设过程中确需超额调整概算的，应当由原审批部门审批。
条件义务
-/
def check_1822cd00a144_15 : Clause := .duty "建设过程中确需超额调整概算的" "" "由原审批部门审批"
theorem rule_1822cd00a144_15 (f : Key → Fact) :
    evaluate check_1822cd00a144_15 f = .opposed ↔ Opposed check_1822cd00a144_15 f :=
  opposed_iff _ _
example : probes check_1822cd00a144_15 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《云南省征兵工作条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612844562b03c5
原文节选
第二十一条（节选）　应征公民应当按照县级人民政府征兵办公室的要求参加体格检查，并如实反映既往病史及家族病史。
并列义务
-/
def check_4cf538d97d2c_21 : Clause := .both "应征公民" "按照县级人民政府征兵办公室的要求参加体格检查" "如实反映既往病史及家族病史"
theorem rule_4cf538d97d2c_21 (f : Key → Fact) :
    evaluate check_4cf538d97d2c_21 f = .opposed ↔ Opposed check_4cf538d97d2c_21 f :=
  opposed_iff _ _
example : probes check_4cf538d97d2c_21 =
    (.aligned, .opposed, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《云南省慈善事业促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a01d2d7a3636a9
原文节选
第七条（节选）　慈善组织有业务主管单位的，业务主管单位应当对其进行指导、监督。
条件义务
-/
def check_df51939f6279_7 : Clause := .duty "慈善组织有业务主管单位的" "业务主管单位" "对其进行指导、监督"
theorem rule_df51939f6279_7 (f : Key → Fact) :
    evaluate check_df51939f6279_7 f = .opposed ↔ Opposed check_df51939f6279_7 f :=
  opposed_iff _ _
example : probes check_df51939f6279_7 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《云南省抚仙湖保护条例》
https://flk.npc.gov.cn/detail?id=ff808181a0bc9b0a01a1380dc5450a11
原文节选
第十九条（节选）　开展科研、考古、影视拍摄和大型水上体育等活动的，应当报玉溪市人民政府湖泊管理机构批准后方可进行。
条件义务
-/
def check_825220ef7a38_19 : Clause := .duty "开展科研、考古、影视拍摄和大型水上体育等活动的" "" "报玉溪市人民政府湖泊管理机构批准后方可进行"
theorem rule_825220ef7a38_19 (f : Key → Fact) :
    evaluate check_825220ef7a38_19 f = .opposed ↔ Opposed check_825220ef7a38_19 f :=
  opposed_iff _ _
example : probes check_825220ef7a38_19 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《云南省抚仙湖保护条例》
https://flk.npc.gov.cn/detail?id=ff808181a0bc9b0a01a1380dc5450a11
原文节选
第三十四条（节选）　从事工业、建筑、餐饮、医疗等活动的企业事业单位、个体工商户向城镇排水设施排放污水的，应当按照有关规定申请取得污水排入排水管网许可证。
条件义务
-/
def check_825220ef7a38_34 : Clause := .duty "从事工业、建筑、餐饮、医疗等活动的企业事业单位、个体工商户向城镇排水设施排放污水的" "" "按照有关规定申请取得污水排入排水管网许可证"
theorem rule_825220ef7a38_34 (f : Key → Fact) :
    evaluate check_825220ef7a38_34 f = .opposed ↔ Opposed check_825220ef7a38_34 f :=
  opposed_iff _ _
example : probes check_825220ef7a38_34 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《云南省抚仙湖保护条例》
https://flk.npc.gov.cn/detail?id=ff808181a0bc9b0a01a1380dc5450a11
原文节选
第四十二条（节选）　因特殊情况需要采取补水措施的，应当科学论证、严格审批。
条件义务
-/
def check_825220ef7a38_42 : Clause := .duty "因特殊情况需要采取补水措施的" "" "科学论证、严格审批"
theorem rule_825220ef7a38_42 (f : Key → Fact) :
    evaluate check_825220ef7a38_42 f = .opposed ↔ Opposed check_825220ef7a38_42 f :=
  opposed_iff _ _
example : probes check_825220ef7a38_42 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《云南省招标投标条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127da31ae1918
原文节选
第十七条（节选）　需要投标人缴纳投标保证金或者提供其他形式担保的，应当在招标文件中载明。
条件义务
-/
def check_9f542fa7761f_17 : Clause := .duty "需要投标人缴纳投标保证金或者提供其他形式担保的" "" "在招标文件中载明"
theorem rule_9f542fa7761f_17 (f : Key → Fact) :
    evaluate check_9f542fa7761f_17 f = .opposed ↔ Opposed check_9f542fa7761f_17 f :=
  opposed_iff _ _
example : probes check_9f542fa7761f_17 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《云南省散装水泥促进条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0931019292f9fe8430b7
原文节选
第七条（节选）　现有水泥生产企业散装水泥发放能力未达到总生产能力70%的，应当采取措施逐步达到。
条件义务
-/
def check_8d5c6e2b6953_7 : Clause := .duty "现有水泥生产企业散装水泥发放能力未达到总生产能力70%的" "" "采取措施逐步达到"
theorem rule_8d5c6e2b6953_7 (f : Key → Fact) :
    evaluate check_8d5c6e2b6953_7 f = .opposed ↔ Opposed check_8d5c6e2b6953_7 f :=
  opposed_iff _ _
example : probes check_8d5c6e2b6953_7 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《云南省旅游条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0931019294044d8b3567
原文节选
第二十四条（节选）　利用民族文化资源、历史建筑和历史人文资源开展旅游经营的，应当保持其民族特色、传统格局和历史风貌。
条件义务
-/
def check_2b4b74dd4243_24 : Clause := .duty "利用民族文化资源、历史建筑和历史人文资源开展旅游经营的" "" "保持其民族特色、传统格局和历史风貌"
theorem rule_2b4b74dd4243_24 (f : Key → Fact) :
    evaluate check_2b4b74dd4243_24 f = .opposed ↔ Opposed check_2b4b74dd4243_24 f :=
  opposed_iff _ _
example : probes check_2b4b74dd4243_24 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《云南省旅游条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0931019294044d8b3567
原文节选
第二十七条（节选）　旅行社委托其他旅行社或者在旅游行业组织注册的导游承担临时带团工作的，应当及时向导游全额支付完成本次带团任务的导游服务费用。
条件义务
-/
def check_2b4b74dd4243_27 : Clause := .duty "旅行社委托其他旅行社或者在旅游行业组织注册的导游承担临时带团工作的" "" "及时向导游全额支付完成本次带团任务的导游服务费用"
theorem rule_2b4b74dd4243_27 (f : Key → Fact) :
    evaluate check_2b4b74dd4243_27 f = .opposed ↔ Opposed check_2b4b74dd4243_27 f :=
  opposed_iff _ _
example : probes check_2b4b74dd4243_27 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《云南省无线电电磁环境保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612849db9b08c8
原文节选
第十四条（节选）　无线电台（站）不符合无线电电磁环境保护规划和无线电频率规划的、未依法取得无线电频率许可和无线电台（站）许可的，不得列为保护区。
条件禁止
-/
def check_7de1530649c5_14 : Clause := .ban "无线电台（站）不符合无线电电磁环境保护规划和无线电频率规划的、未依法取得无线电频率许可和无线电台（站）许可的" "" "列为保护区"
theorem rule_7de1530649c5_14 (f : Key → Fact) :
    evaluate check_7de1530649c5_14 f = .opposed ↔ Opposed check_7de1530649c5_14 f :=
  opposed_iff _ _
example : probes check_7de1530649c5_14 =
    (.opposed, .aligned, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《云南省无线电电磁环境保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612849db9b08c8
原文节选
第三十条（节选）　设置、使用无线电台（站）的单位应当对其使用的无线电发射设备进行定期检测维护，并将检测维护情况报当地无线电管理机构备案。
并列义务
-/
def check_7de1530649c5_30 : Clause := .both "设置、使用无线电台（站）的单位" "对其使用的无线电发射设备进行定期检测维护" "将检测维护情况报当地无线电管理机构备案"
theorem rule_7de1530649c5_30 (f : Key → Fact) :
    evaluate check_7de1530649c5_30 f = .opposed ↔ Opposed check_7de1530649c5_30 f :=
  opposed_iff _ _
example : probes check_7de1530649c5_30 =
    (.aligned, .opposed, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《云南省无线电电磁环境保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612849db9b08c8
原文节选
第三十一条（节选）　辐射无线电波的非无线电设施、设备对无线电台（站）产生有害干扰的，其所有人或者使用人应当及时采取措施消除干扰或者停止使用。
条件义务
-/
def check_7de1530649c5_31 : Clause := .duty "辐射无线电波的非无线电设施、设备对无线电台（站）产生有害干扰的" "其所有人或者使用人" "及时采取措施消除干扰或者停止使用"
theorem rule_7de1530649c5_31 (f : Key → Fact) :
    evaluate check_7de1530649c5_31 f = .opposed ↔ Opposed check_7de1530649c5_31 f :=
  opposed_iff _ _
example : probes check_7de1530649c5_31 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《云南省无线电电磁环境保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612849db9b08c8
原文节选
第三十三条（节选）　设置使用发射功率大于100瓦（W）的无线电台（站）的单位应当制定无线电干扰事件应急预案，并向当地无线电管理机构备案。
并列义务
-/
def check_7de1530649c5_33 : Clause := .both "设置使用发射功率大于100瓦（W）的无线电台（站）的单位" "制定无线电干扰事件应急预案" "向当地无线电管理机构备案"
theorem rule_7de1530649c5_33 (f : Key → Fact) :
    evaluate check_7de1530649c5_33 f = .opposed ↔ Opposed check_7de1530649c5_33 f :=
  opposed_iff _ _
example : probes check_7de1530649c5_33 =
    (.aligned, .opposed, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《云南省无线电管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612849a1ec0894
原文节选
第十三条（节选）　无线电台停用、撤销的，应当向原批准的无线电管理机构办理无线电台执照的注销手续。
条件义务
-/
def check_aeea00442006_13 : Clause := .duty "无线电台停用、撤销的" "" "向原批准的无线电管理机构办理无线电台执照的注销手续"
theorem rule_aeea00442006_13 (f : Key → Fact) :
    evaluate check_aeea00442006_13 f = .opposed ↔ Opposed check_aeea00442006_13 f :=
  opposed_iff _ _
example : probes check_aeea00442006_13 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《云南省无线电管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612849a1ec0894
原文节选
第十四条（节选）　确需变更台址、工作频率和发射功率等技术参数以及核准项目的，应当报原批准的无线电管理机构审批。
条件义务
-/
def check_aeea00442006_14 : Clause := .duty "确需变更台址、工作频率和发射功率等技术参数以及核准项目的" "" "报原批准的无线电管理机构审批"
theorem rule_aeea00442006_14 (f : Key → Fact) :
    evaluate check_aeea00442006_14 f = .opposed ↔ Opposed check_aeea00442006_14 f :=
  opposed_iff _ _
example : probes check_aeea00442006_14 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《云南省无线电管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612849a1ec0894
原文节选
第二十条（节选）　省无线电管理机构确定调整或者撤回指配频率造成经济损失的，应当给予补偿。
条件义务
-/
def check_aeea00442006_20 : Clause := .duty "省无线电管理机构确定调整或者撤回指配频率造成经济损失的" "" "给予补偿"
theorem rule_aeea00442006_20 (f : Key → Fact) :
    evaluate check_aeea00442006_20 f = .opposed ↔ Opposed check_aeea00442006_20 f :=
  opposed_iff _ _
example : probes check_aeea00442006_20 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《云南省无线电管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612849a1ec0894
原文节选
第二十四条（节选）　研制、生产无线电发射设备进行实效发射实验的，应当向省无线电管理机构办理临时设置、使用无线电台手续。
条件义务
-/
def check_aeea00442006_24 : Clause := .duty "研制、生产无线电发射设备进行实效发射实验的" "" "向省无线电管理机构办理临时设置、使用无线电台手续"
theorem rule_aeea00442006_24 (f : Key → Fact) :
    evaluate check_aeea00442006_24 f = .opposed ↔ Opposed check_aeea00442006_24 f :=
  opposed_iff _ _
example : probes check_aeea00442006_24 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《云南省普洱城市管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d314ea1250
原文节选
第六条（节选）　确需变更的，应当按照法定程序进行。
条件义务
-/
def check_9374027db797_6 : Clause := .duty "确需变更的" "" "按照法定程序进行"
theorem rule_9374027db797_6 (f : Key → Fact) :
    evaluate check_9374027db797_6 f = .opposed ↔ Opposed check_9374027db797_6 f :=
  opposed_iff _ _
example : probes check_9374027db797_6 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《云南省普洱城市管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d314ea1250
原文节选
第二十条（节选）　无法避让的，应当报经区城市园林绿化管理部门同意。
条件义务
-/
def check_9374027db797_20 : Clause := .duty "无法避让的" "" "报经区城市园林绿化管理部门同意"
theorem rule_9374027db797_20 (f : Key → Fact) :
    evaluate check_9374027db797_20 f = .opposed ↔ Opposed check_9374027db797_20 f :=
  opposed_iff _ _
example : probes check_9374027db797_20 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《云南省普洱城市管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d314ea1250
原文节选
第二十七条（节选）　建（构）筑物破损的，产权单位应当及时整修。
条件义务
-/
def check_9374027db797_27 : Clause := .duty "建（构）筑物破损的" "产权单位" "及时整修"
theorem rule_9374027db797_27 (f : Key → Fact) :
    evaluate check_9374027db797_27 f = .opposed ↔ Opposed check_9374027db797_27 f :=
  opposed_iff _ _
example : probes check_9374027db797_27 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《云南省曲靖城市管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161283ec6037e41
原文节选
第二十三条（节选）　破损、色彩剥蚀、不清洁、不安全的，产权单位或者个人应当及时清洗、维修和更换。
条件义务
-/
def check_1b5e79f708cb_23 : Clause := .duty "破损、色彩剥蚀、不清洁、不安全的" "产权单位或者个人" "及时清洗、维修和更换"
theorem rule_1b5e79f708cb_23 (f : Key → Fact) :
    evaluate check_1b5e79f708cb_23 f = .opposed ↔ Opposed check_1b5e79f708cb_23 f :=
  opposed_iff _ _
example : probes check_1b5e79f708cb_23 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《云南省曲靖城市管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161283ec6037e41
原文节选
第二十五条（节选）　临时占用城市建成区道路两侧和公共场所举行活动的，应当经县（市、区）城市管理综合行政执法部门批准。
条件义务
-/
def check_1b5e79f708cb_25 : Clause := .duty "临时占用城市建成区道路两侧和公共场所举行活动的" "" "经县（市、区）城市管理综合行政执法部门批准"
theorem rule_1b5e79f708cb_25 (f : Key → Fact) :
    evaluate check_1b5e79f708cb_25 f = .opposed ↔ Opposed check_1b5e79f708cb_25 f :=
  opposed_iff _ _
example : probes check_1b5e79f708cb_25 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《云南省机构编制管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127dccdfe1b95
原文节选
第二十九条（节选）　事业单位经批准设置、调整或者撤销的，应当依法进行登记或者注销。
条件义务
-/
def check_9e3bf129cc3b_29 : Clause := .duty "事业单位经批准设置、调整或者撤销的" "" "依法进行登记或者注销"
theorem rule_9e3bf129cc3b_29 (f : Key → Fact) :
    evaluate check_9e3bf129cc3b_29 f = .opposed ↔ Opposed check_9e3bf129cc3b_29 f :=
  opposed_iff _ _
example : probes check_9e3bf129cc3b_29 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《云南省村民委员会选举办法》
https://flk.npc.gov.cn/detail?id=ff80808175265dd40176b12c889e2d8e
原文节选
第八条（节选）　村民选举委员会成员被提名为村民委员会成员候选人的，应当退出村民选举委员会。
条件义务
-/
def check_b17795a7fa49_8 : Clause := .duty "村民选举委员会成员被提名为村民委员会成员候选人的" "" "退出村民选举委员会"
theorem rule_b17795a7fa49_8 (f : Key → Fact) :
    evaluate check_b17795a7fa49_8 f = .opposed ↔ Opposed check_b17795a7fa49_8 f :=
  opposed_iff _ _
example : probes check_b17795a7fa49_8 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《云南省林地管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c610a506df
原文节选
第二十条（节选）　林权证记载的权利人书面同意更正或者有证据证明登记确有错误的，登记机关应当予以更正。
条件义务
-/
def check_728fa0ad8392_20 : Clause := .duty "林权证记载的权利人书面同意更正或者有证据证明登记确有错误的" "登记机关" "予以更正"
theorem rule_728fa0ad8392_20 (f : Key → Fact) :
    evaluate check_728fa0ad8392_20 f = .opposed ↔ Opposed check_728fa0ad8392_20 f :=
  opposed_iff _ _
example : probes check_728fa0ad8392_20 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《云南省林木种子条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c6151206e4
原文节选
第十条（节选）　因科研、教学、人工繁育等需要在林木种质资源库、林木种质资源保护区或者林木种质资源保护地内采集、采伐林木种质资源的，应当依法审批。
条件义务
-/
def check_b940776861cd_10 : Clause := .duty "因科研、教学、人工繁育等需要在林木种质资源库、林木种质资源保护区或者林木种质资源保护地内采集、采伐林木种质资源的" "" "依法审批"
theorem rule_b940776861cd_10 (f : Key → Fact) :
    evaluate check_b940776861cd_10 f = .opposed ↔ Opposed check_b940776861cd_10 f :=
  opposed_iff _ _
example : probes check_b940776861cd_10 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《云南省林木种子条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c6151206e4
原文节选
第十一条（节选）　省林木种子管理机构应当对引进的林木种质资源的引种试验、推广使用等实施跟踪评价，并公布评价结果。
并列义务
-/
def check_b940776861cd_11 : Clause := .both "省林木种子管理机构" "对引进的林木种质资源的引种试验、推广使用等实施跟踪评价" "公布评价结果"
theorem rule_b940776861cd_11 (f : Key → Fact) :
    evaluate check_b940776861cd_11 f = .opposed ↔ Opposed check_b940776861cd_11 f :=
  opposed_iff _ _
example : probes check_b940776861cd_11 =
    (.aligned, .opposed, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《云南省林木种子条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c6151206e4
原文节选
第十六条（节选）　县级以上人民政府应当将林木良种补贴纳入财政补贴范围，并按照分级负担的原则对良种生产者和使用者予以补贴。
并列义务
-/
def check_b940776861cd_16 : Clause := .both "县级以上人民政府" "将林木良种补贴纳入财政补贴范围" "按照分级负担的原则对良种生产者和使用者予以补贴"
theorem rule_b940776861cd_16 (f : Key → Fact) :
    evaluate check_b940776861cd_16 f = .opposed ↔ Opposed check_b940776861cd_16 f :=
  opposed_iff _ _
example : probes check_b940776861cd_16 =
    (.aligned, .opposed, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《云南省档案条例》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f396019d67146f8c7f9c
原文节选
第二十九条（节选）　档案馆馆舍条件无法保障档案接收和安全保管要求的，同级人民政府或者有关主管部门应当采取措施予以解决。
条件义务
-/
def check_771023c484ae_29 : Clause := .duty "档案馆馆舍条件无法保障档案接收和安全保管要求的" "同级人民政府或者有关主管部门" "采取措施予以解决"
theorem rule_771023c484ae_29 (f : Key → Fact) :
    evaluate check_771023c484ae_29 f = .opposed ↔ Opposed check_771023c484ae_29 f :=
  opposed_iff _ _
example : probes check_771023c484ae_29 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《云南省森林防火条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127cadc3f0b44
原文节选
第二十六条（节选）　工程造林或者成片造林的，建设单位应当将森林防火设施和防火林带与该造林项目同步规划、同步设计、同步实施、同步验收。
条件义务
-/
def check_329dec0875f5_26 : Clause := .duty "工程造林或者成片造林的" "建设单位" "将森林防火设施和防火林带与该造林项目同步规划、同步设计、同步实施、同步验收"
theorem rule_329dec0875f5_26 (f : Key → Fact) :
    evaluate check_329dec0875f5_26 f = .opposed ↔ Opposed check_329dec0875f5_26 f :=
  opposed_iff _ _
example : probes check_329dec0875f5_26 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《云南省森林防火条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127cadc3f0b44
原文节选
第三十二条（节选）　接到报告的森林防火指挥机构应当立即核实情况，并迅速处置。
并列义务
-/
def check_329dec0875f5_32 : Clause := .both "接到报告的森林防火指挥机构" "立即核实情况" "迅速处置"
theorem rule_329dec0875f5_32 (f : Key → Fact) :
    evaluate check_329dec0875f5_32 f = .opposed ↔ Opposed check_329dec0875f5_32 f :=
  opposed_iff _ _
example : probes check_329dec0875f5_32 =
    (.aligned, .opposed, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《云南省殡葬管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161288efaca4547
原文节选
第九条（节选）　因特殊情况需将遗体运往异地的，应当经死亡所在地县级以上人民政府民政部门依照国家有关规定审批。
条件义务
-/
def check_4491ad461c80_9 : Clause := .duty "因特殊情况需将遗体运往异地的" "" "经死亡所在地县级以上人民政府民政部门依照国家有关规定审批"
theorem rule_4491ad461c80_9 (f : Key → Fact) :
    evaluate check_4491ad461c80_9 f = .opposed ↔ Opposed check_4491ad461c80_9 f :=
  opposed_iff _ _
example : probes check_4491ad461c80_9 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《云南省殡葬管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161288efaca4547
原文节选
第二十条（节选）　公民死亡后进行土葬的，应当将遗体埋入公墓。
条件义务
-/
def check_4491ad461c80_20 : Clause := .duty "公民死亡后进行土葬的" "" "将遗体埋入公墓"
theorem rule_4491ad461c80_20 (f : Key → Fact) :
    evaluate check_4491ad461c80_20 f = .opposed ↔ Opposed check_4491ad461c80_20 f :=
  opposed_iff _ _
example : probes check_4491ad461c80_20 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

end LocalLaw.Supplement

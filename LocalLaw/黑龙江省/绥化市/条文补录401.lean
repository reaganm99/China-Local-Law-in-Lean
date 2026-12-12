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

/- 《绥化市中小学校校园周边环境管理条例》
https://flk.npc.gov.cn/detail?id=ff808181857bc62f018594dfce542cd6
原文节选
第八条（节选）　有关部门应当依法受理、调查投诉和举报事项，并将处理结果及时反馈给投诉举报人。
并列义务
-/
def check_3b7ebb80b7b3_8 : Clause := .both "有关部门" "依法受理、调查投诉和举报事项" "将处理结果及时反馈给投诉举报人"
theorem rule_3b7ebb80b7b3_8 (f : Key → Fact) :
    evaluate check_3b7ebb80b7b3_8 f = .opposed ↔ Opposed check_3b7ebb80b7b3_8 f :=
  opposed_iff _ _
example : probes check_3b7ebb80b7b3_8 =
    (.aligned, .opposed, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《绥化市中小学校校园周边环境管理条例》
https://flk.npc.gov.cn/detail?id=ff808181857bc62f018594dfce542cd6
原文节选
第九条（节选）　接到报告的有关部门应当依法及时受理、处置，并以适当方式将处理结果告知相关单位和人员。
并列义务
-/
def check_3b7ebb80b7b3_9 : Clause := .both "接到报告的有关部门" "依法及时受理、处置" "以适当方式将处理结果告知相关单位和人员"
theorem rule_3b7ebb80b7b3_9 (f : Key → Fact) :
    evaluate check_3b7ebb80b7b3_9 f = .opposed ↔ Opposed check_3b7ebb80b7b3_9 f :=
  opposed_iff _ _
example : probes check_3b7ebb80b7b3_9 =
    (.aligned, .opposed, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《绥化市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0196a36d45192a79
原文节选
第二十条（节选）　单位提出立法建议项目的，应当提供法规草案。
条件义务
-/
def check_6afa2c987780_20 : Clause := .duty "单位提出立法建议项目的" "" "提供法规草案"
theorem rule_6afa2c987780_20 (f : Key → Fact) :
    evaluate check_6afa2c987780_20 f = .opposed ↔ Opposed check_6afa2c987780_20 f :=
  opposed_iff _ _
example : probes check_6afa2c987780_20 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《绥化市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0196a36d45192a79
原文节选
第四十六条（节选）　不列入常务委员会会议议程的，应当向提案人说明。
条件义务
-/
def check_6afa2c987780_46 : Clause := .duty "不列入常务委员会会议议程的" "" "向提案人说明"
theorem rule_6afa2c987780_46 (f : Key → Fact) :
    evaluate check_6afa2c987780_46 f = .opposed ↔ Opposed check_6afa2c987780_46 f :=
  opposed_iff _ _
example : probes check_6afa2c987780_46 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《绥化市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0196a36d45192a79
原文节选
第五十六条（节选）　涉及改革发展稳定大局、关系人民群众切身利益的，应当组织开展社会稳定风险评估。
条件义务
-/
def check_6afa2c987780_56 : Clause := .duty "涉及改革发展稳定大局、关系人民群众切身利益的" "" "组织开展社会稳定风险评估"
theorem rule_6afa2c987780_56 (f : Key → Fact) :
    evaluate check_6afa2c987780_56 f = .opposed ↔ Opposed check_6afa2c987780_56 f :=
  opposed_iff _ _
example : probes check_6afa2c987780_56 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《绥化市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0196a36d45192a79
原文节选
第六十条（节选）　对有关专门委员会的审议意见和常务委员会组成人员的重要意见未被采纳的，应当给予反馈。
条件义务
-/
def check_6afa2c987780_60 : Clause := .duty "对有关专门委员会的审议意见和常务委员会组成人员的重要意见未被采纳的" "" "给予反馈"
theorem rule_6afa2c987780_60 (f : Key → Fact) :
    evaluate check_6afa2c987780_60 f = .opposed ↔ Opposed check_6afa2c987780_60 f :=
  opposed_iff _ _
example : probes check_6afa2c987780_60 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《绥化市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0196a36d45192a79
原文节选
第八十三条（节选）　市人民政府及其有关部门未能在期限内作出配套的具体规定的，应当向常务委员会书面说明情况。
条件义务
-/
def check_6afa2c987780_83 : Clause := .duty "市人民政府及其有关部门未能在期限内作出配套的具体规定的" "" "向常务委员会书面说明情况"
theorem rule_6afa2c987780_83 (f : Key → Fact) :
    evaluate check_6afa2c987780_83 f = .opposed ↔ Opposed check_6afa2c987780_83 f :=
  opposed_iff _ _
example : probes check_6afa2c987780_83 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《绥化市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0196a36d45192a79
原文节选
第八十四条（节选）　地方性法规实施后的社会环境发生重大变化的，有关的专门委员会、常务委员会工作机构应当对地方性法规进行立法后评估。
条件义务
-/
def check_6afa2c987780_84 : Clause := .duty "地方性法规实施后的社会环境发生重大变化的" "有关的专门委员会、常务委员会工作机构" "对地方性法规进行立法后评估"
theorem rule_6afa2c987780_84 (f : Key → Fact) :
    evaluate check_6afa2c987780_84 f = .opposed ↔ Opposed check_6afa2c987780_84 f :=
  opposed_iff _ _
example : probes check_6afa2c987780_84 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《绥化市城市供水用水管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24e05b018d0acd229f39d9
原文节选
第十条（节选）　卫生健康行政主管部门应当加强对本行政区域内涉及生活饮用水的卫生监测，并定期向社会公布监测信息。
并列义务
-/
def check_d8e0969f6ada_10 : Clause := .both "卫生健康行政主管部门" "加强对本行政区域内涉及生活饮用水的卫生监测" "定期向社会公布监测信息"
theorem rule_d8e0969f6ada_10 (f : Key → Fact) :
    evaluate check_d8e0969f6ada_10 f = .opposed ↔ Opposed check_d8e0969f6ada_10 f :=
  opposed_iff _ _
example : probes check_d8e0969f6ada_10 =
    (.aligned, .opposed, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《绥化市城市供水用水管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24e05b018d0acd229f39d9
原文节选
第十三条（节选）　已建建筑供水设施未分户的，应当进行一户一表出户改造。
条件义务
-/
def check_d8e0969f6ada_13 : Clause := .duty "已建建筑供水设施未分户的" "" "进行一户一表出户改造"
theorem rule_d8e0969f6ada_13 (f : Key → Fact) :
    evaluate check_d8e0969f6ada_13 f = .opposed ↔ Opposed check_d8e0969f6ada_13 f :=
  opposed_iff _ _
example : probes check_d8e0969f6ada_13 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《绥化市城市供水用水管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24e05b018d0acd229f39d9
原文节选
第二十九条（节选）　二次供水单位不符合条件的，城市供水行政主管部门应当要求其限期整改。
条件义务
-/
def check_d8e0969f6ada_29 : Clause := .duty "二次供水单位不符合条件的" "城市供水行政主管部门" "要求其限期整改"
theorem rule_d8e0969f6ada_29 (f : Key → Fact) :
    evaluate check_d8e0969f6ada_29 f = .opposed ↔ Opposed check_d8e0969f6ada_29 f :=
  opposed_iff _ _
example : probes check_d8e0969f6ada_29 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《绥化市城市公园条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb681ce12801682749d2a00163
原文节选
第五条（节选）　市、县(市、区)两级人民政府应当将城市公园规划、建设、保护和管理纳入国民经济和社会发展规划，并将政府投资建设管理的城市公园所需经费纳入本级财政预算。
并列义务
-/
def check_e1337683b5ad_5 : Clause := .both "市、县(市、区)两级人民政府" "将城市公园规划、建设、保护和管理纳入国民经济和社会发展规划" "将政府投资建设管理的城市公园所需经费纳入本级财政预算"
theorem rule_e1337683b5ad_5 (f : Key → Fact) :
    evaluate check_e1337683b5ad_5 f = .opposed ↔ Opposed check_e1337683b5ad_5 f :=
  opposed_iff _ _
example : probes check_e1337683b5ad_5 =
    (.aligned, .opposed, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《绥化市城市公园条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb681ce12801682749d2a00163
原文节选
第八条（节选）　确需变更的，应当按照法定程序报批。
条件义务
-/
def check_e1337683b5ad_8 : Clause := .duty "确需变更的" "" "按照法定程序报批"
theorem rule_e1337683b5ad_8 (f : Key → Fact) :
    evaluate check_e1337683b5ad_8 f = .opposed ↔ Opposed check_e1337683b5ad_8 f :=
  opposed_iff _ _
example : probes check_e1337683b5ad_8 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《绥化市城市公园条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb681ce12801682749d2a00163
原文节选
第十四条（节选）　确需改变的，应当经法定程序批准后方可变更。
条件义务
-/
def check_e1337683b5ad_14 : Clause := .duty "确需改变的" "" "经法定程序批准后方可变更"
theorem rule_e1337683b5ad_14 (f : Key → Fact) :
    evaluate check_e1337683b5ad_14 f = .opposed ↔ Opposed check_e1337683b5ad_14 f :=
  opposed_iff _ _
example : probes check_e1337683b5ad_14 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《绥化市城市公园条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb681ce12801682749d2a00163
原文节选
第十六条（节选）　城市公园内有河流经过的，城市公园管理单位应当配合水务部门做好园内河流两岸防汛工作。
条件义务
-/
def check_e1337683b5ad_16 : Clause := .duty "城市公园内有河流经过的" "城市公园管理单位" "配合水务部门做好园内河流两岸防汛工作"
theorem rule_e1337683b5ad_16 (f : Key → Fact) :
    evaluate check_e1337683b5ad_16 f = .opposed ↔ Opposed check_e1337683b5ad_16 f :=
  opposed_iff _ _
example : probes check_e1337683b5ad_16 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《绥化市城市公园条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb681ce12801682749d2a00163
原文节选
第三十一条（节选）　对发生地震等重大灾害或者其他突发事件需要进入城市公园防灾避难的，城市公园管理单位应当按照有关要求及时、有序地引导避难人员到指定的应急避难场所。
条件义务
-/
def check_e1337683b5ad_31 : Clause := .duty "对发生地震等重大灾害或者其他突发事件需要进入城市公园防灾避难的" "城市公园管理单位" "按照有关要求及时、有序地引导避难人员到指定的应急避难场所"
theorem rule_e1337683b5ad_31 (f : Key → Fact) :
    evaluate check_e1337683b5ad_31 f = .opposed ↔ Opposed check_e1337683b5ad_31 f :=
  opposed_iff _ _
example : probes check_e1337683b5ad_31 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《绥化市城市公园条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb681ce12801682749d2a00163
原文节选
第三十三条（节选）　造成损失的，应当依法承担赔偿责任。
条件义务
-/
def check_e1337683b5ad_33 : Clause := .duty "造成损失的" "" "依法承担赔偿责任"
theorem rule_e1337683b5ad_33 (f : Key → Fact) :
    evaluate check_e1337683b5ad_33 f = .opposed ↔ Opposed check_e1337683b5ad_33 f :=
  opposed_iff _ _
example : probes check_e1337683b5ad_33 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《绥化市城市公园条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb681ce12801682749d2a00163
原文节选
第三十四条（节选）　造成损失的，应当依法承担赔偿责任。
条件义务
-/
def check_e1337683b5ad_34 : Clause := .duty "造成损失的" "" "依法承担赔偿责任"
theorem rule_e1337683b5ad_34 (f : Key → Fact) :
    evaluate check_e1337683b5ad_34 f = .opposed ↔ Opposed check_e1337683b5ad_34 f :=
  opposed_iff _ _
example : probes check_e1337683b5ad_34 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《绥化市城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff808081736ba74201736ffd072a03ff
原文节选
第十六条（节选）　机动车驾驶人应当在停车设施上按照停车标识有序停放车辆，并且排列整齐。
并列义务
-/
def check_210b5451dcb0_16 : Clause := .both "机动车驾驶人" "在停车设施上按照停车标识有序停放车辆" "排列整齐"
theorem rule_210b5451dcb0_16 (f : Key → Fact) :
    evaluate check_210b5451dcb0_16 f = .opposed ↔ Opposed check_210b5451dcb0_16 f :=
  opposed_iff _ _
example : probes check_210b5451dcb0_16 =
    (.aligned, .opposed, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《绥化市安肇新河流域水污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b44c019e8734ed58459e
原文节选
第三十三条（节选）　对实名举报、投诉的，应当将调查处理结果告知举报人、投诉人。
条件义务
-/
def check_3807ba8aef1f_33 : Clause := .duty "对实名举报、投诉的" "" "将调查处理结果告知举报人、投诉人"
theorem rule_3807ba8aef1f_33 (f : Key → Fact) :
    evaluate check_3807ba8aef1f_33 f = .opposed ↔ Opposed check_3807ba8aef1f_33 f :=
  opposed_iff _ _
example : probes check_3807ba8aef1f_33 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《绥化市机动车停车管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818bd2739d018bf0b058ac73a3
原文节选
第二十五条（节选）　已备案的信息发生变更的，应当将变更内容重新备案。
条件义务
-/
def check_ccd3b0747a7a_25 : Clause := .duty "已备案的信息发生变更的" "" "将变更内容重新备案"
theorem rule_ccd3b0747a7a_25 (f : Key → Fact) :
    evaluate check_ccd3b0747a7a_25 f = .opposed ↔ Opposed check_ccd3b0747a7a_25 f :=
  opposed_iff _ _
example : probes check_ccd3b0747a7a_25 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《绥化市机动车停车管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818bd2739d018bf0b058ac73a3
原文节选
第三十条（节选）　新建、改建、扩建、大中修道路将要设置电子收费设施的，应当预留建设安装条件。
条件义务
-/
def check_ccd3b0747a7a_30 : Clause := .duty "新建、改建、扩建、大中修道路将要设置电子收费设施的" "" "预留建设安装条件"
theorem rule_ccd3b0747a7a_30 (f : Key → Fact) :
    evaluate check_ccd3b0747a7a_30 f = .opposed ↔ Opposed check_ccd3b0747a7a_30 f :=
  opposed_iff _ _
example : probes check_ccd3b0747a7a_30 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《绥化市机动车停车管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818bd2739d018bf0b058ac73a3
原文节选
第三十五条（节选）　在道路路内停车位停放机动车的，应当在划定的停车位内按照规定的标线、方向、时段、时限、准停车型停放。
条件义务
-/
def check_ccd3b0747a7a_35 : Clause := .duty "在道路路内停车位停放机动车的" "" "在划定的停车位内按照规定的标线、方向、时段、时限、准停车型停放"
theorem rule_ccd3b0747a7a_35 (f : Key → Fact) :
    evaluate check_ccd3b0747a7a_35 f = .opposed ↔ Opposed check_ccd3b0747a7a_35 f :=
  opposed_iff _ _
example : probes check_ccd3b0747a7a_35 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《绥化市规模以下畜禽养殖污染防治条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b019467bb0e5e6014
原文节选
第六条（节选）　发现本区域内畜禽养殖废弃物直接排放、随意弃置和处理染疫畜禽或者病死畜禽等污染环境行为的，村（居）民委员会应当及时制止并向乡（镇）人民政府、街道办事处或者县（市、区）人民政府有关行政主管部门报告。
条件义务
-/
def check_7b4c070c6a9b_6 : Clause := .duty "发现本区域内畜禽养殖废弃物直接排放、随意弃置和处理染疫畜禽或者病死畜禽等污染环境行为的" "村（居）民委员会" "及时制止并向乡（镇）人民政府、街道办事处或者县（市、区）人民政府有关行政主管部门报告"
theorem rule_7b4c070c6a9b_6 (f : Key → Fact) :
    evaluate check_7b4c070c6a9b_6 f = .opposed ↔ Opposed check_7b4c070c6a9b_6 f :=
  opposed_iff _ _
example : probes check_7b4c070c6a9b_6 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《绥化市规模以下畜禽养殖污染防治条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b019467bb0e5e6014
原文节选
第十四条（节选）　用于农田灌溉的，应当符合农田灌溉水质标准。
条件义务
-/
def check_7b4c070c6a9b_14 : Clause := .duty "用于农田灌溉的" "" "符合农田灌溉水质标准"
theorem rule_7b4c070c6a9b_14 (f : Key → Fact) :
    evaluate check_7b4c070c6a9b_14 f = .opposed ↔ Opposed check_7b4c070c6a9b_14 f :=
  opposed_iff _ _
example : probes check_7b4c070c6a9b_14 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

end LocalLaw.Supplement

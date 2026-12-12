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

/- 《河南省中医药条例》
https://flk.npc.gov.cn/detail?id=ff8081818180a22501818e9ee8dd666b
原文节选
第二十一条（节选）　举办中医养生保健机构应当符合国家有关规定，并向市场监督管理部门申领营业执照。
并列义务
-/
def check_43f39eac41b4_21 : Clause := .both "举办中医养生保健机构" "符合国家有关规定" "向市场监督管理部门申领营业执照"
theorem rule_43f39eac41b4_21 (f : Key → Fact) :
    evaluate check_43f39eac41b4_21 f = .opposed ↔ Opposed check_43f39eac41b4_21 f :=
  opposed_iff _ _
example : probes check_43f39eac41b4_21 =
    (.aligned, .opposed, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《河南省中小微企业发展促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818e750bc6018f03d2736a4fc7
原文节选
第四十二条（节选）　确需查封、扣押、冻结的，应当最大限度降低对中小微企业正常生产经营活动的影响。
条件义务
-/
def check_5c94361fb9ef_42 : Clause := .duty "确需查封、扣押、冻结的" "" "最大限度降低对中小微企业正常生产经营活动的影响"
theorem rule_5c94361fb9ef_42 (f : Key → Fact) :
    evaluate check_5c94361fb9ef_42 f = .opposed ↔ Opposed check_5c94361fb9ef_42 f :=
  opposed_iff _ _
example : probes check_5c94361fb9ef_42 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《河南省产品质量监督管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161284031007fb0
原文节选
第五条（节选）　产品质量监督部门和有关部门应当为检举人保密，并按照省人民政府的规定给予奖励。
并列义务
-/
def check_b58a1ca4ad30_5 : Clause := .both "产品质量监督部门和有关部门" "为检举人保密" "按照省人民政府的规定给予奖励"
theorem rule_b58a1ca4ad30_5 (f : Key → Fact) :
    evaluate check_b58a1ca4ad30_5 f = .opposed ↔ Opposed check_b58a1ca4ad30_5 f :=
  opposed_iff _ _
example : probes check_b58a1ca4ad30_5 =
    (.aligned, .opposed, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《河南省人工影响天气管理条例》
https://flk.npc.gov.cn/detail?id=ff808181971b897301975ddbe25a7154
原文节选
第十五条（节选）　作业组织必须在批准的空域和作业时限内进行作业，并在作业结束后及时通过气象主管机构向飞行管制部门报告。
并列义务
-/
def check_8d38401746cb_15 : Clause := .both "作业组织" "在批准的空域和作业时限内进行作业" "在作业结束后及时通过气象主管机构向飞行管制部门报告"
theorem rule_8d38401746cb_15 (f : Key → Fact) :
    evaluate check_8d38401746cb_15 f = .opposed ↔ Opposed check_8d38401746cb_15 f :=
  opposed_iff _ _
example : probes check_8d38401746cb_15 =
    (.aligned, .opposed, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《河南省人民代表大会代表建议、批评和意见办理办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282ed230723b
原文节选
第十一条（节选）　代表在省人民代表大会会议期间提出建议、批评和意见的，应当先提交到所在的代表团。
条件义务
-/
def check_399f28a2a29b_11 : Clause := .duty "代表在省人民代表大会会议期间提出建议、批评和意见的" "" "先提交到所在的代表团"
theorem rule_399f28a2a29b_11 (f : Key → Fact) :
    evaluate check_399f28a2a29b_11 f = .opposed ↔ Opposed check_399f28a2a29b_11 f :=
  opposed_iff _ _
example : probes check_399f28a2a29b_11 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《河南省人民代表大会常务委员会任免地方国家机关工作人员办法》
https://flk.npc.gov.cn/detail?id=ff80818188c8b06b018900e012563ac5
原文节选
第三十四条（节选）　提请批准辞职的，应当附设区的市、济源市人民代表大会或者人民代表大会常务委员会接受辞职的决定及表决结果报告。
条件义务
-/
def check_a3d9d05d8c08_34 : Clause := .duty "提请批准辞职的" "" "附设区的市、济源市人民代表大会或者人民代表大会常务委员会接受辞职的决定及表决结果报告"
theorem rule_a3d9d05d8c08_34 (f : Key → Fact) :
    evaluate check_a3d9d05d8c08_34 f = .opposed ↔ Opposed check_a3d9d05d8c08_34 f :=
  opposed_iff _ _
example : probes check_a3d9d05d8c08_34 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《河南省人民代表大会常务委员会任免地方国家机关工作人员办法》
https://flk.npc.gov.cn/detail?id=ff80818188c8b06b018900e012563ac5
原文节选
第三十七条（节选）　由主任会议提名的，应当确定一名主任会议组成人员作提请说明。
条件义务
-/
def check_a3d9d05d8c08_37 : Clause := .duty "由主任会议提名的" "" "确定一名主任会议组成人员作提请说明"
theorem rule_a3d9d05d8c08_37 (f : Key → Fact) :
    evaluate check_a3d9d05d8c08_37 f = .opposed ↔ Opposed check_a3d9d05d8c08_37 f :=
  opposed_iff _ _
example : probes check_a3d9d05d8c08_37 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《河南省人民代表大会常务委员会讨论决定重大事项的规定》
https://flk.npc.gov.cn/detail?id=ff80818187c296200187c5d0b46b12e2
原文节选
第十二条（节选）　经审议认为需要提交省人民代表大会讨论、决定的，应当提交省人民代表大会讨论、决定。
条件义务
-/
def check_3f32698cdd79_12 : Clause := .duty "经审议认为需要提交省人民代表大会讨论、决定的" "" "提交省人民代表大会讨论、决定"
theorem rule_3f32698cdd79_12 (f : Key → Fact) :
    evaluate check_3f32698cdd79_12 f = .opposed ↔ Opposed check_3f32698cdd79_12 f :=
  opposed_iff _ _
example : probes check_3f32698cdd79_12 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《河南省人民代表大会常务委员会议事规则》
https://flk.npc.gov.cn/detail?id=ff80818189e35e49018a1c6903b80905
原文节选
第四十条（节选）　在省人大专门委员会会议上答复的，有关专门委员会应当向省人大常委会或者主任会议提出报告。
条件义务
-/
def check_eeb93629a5ec_40 : Clause := .duty "在省人大专门委员会会议上答复的" "有关专门委员会" "向省人大常委会或者主任会议提出报告"
theorem rule_eeb93629a5ec_40 (f : Key → Fact) :
    evaluate check_eeb93629a5ec_40 f = .opposed ↔ Opposed check_eeb93629a5ec_40 f :=
  opposed_iff _ _
example : probes check_eeb93629a5ec_40 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《河南省人民代表大会常务委员会议事规则》
https://flk.npc.gov.cn/detail?id=ff80818189e35e49018a1c6903b80905
原文节选
第四十一条（节选）　在全体会议和联组会议上临时要求发言的，应当经会议主持人同意。
条件义务
-/
def check_eeb93629a5ec_41 : Clause := .duty "在全体会议和联组会议上临时要求发言的" "" "经会议主持人同意"
theorem rule_eeb93629a5ec_41 (f : Key → Fact) :
    evaluate check_eeb93629a5ec_41 f = .opposed ↔ Opposed check_eeb93629a5ec_41 f :=
  opposed_iff _ _
example : probes check_eeb93629a5ec_41 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《河南省人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=ff8081818d736dae018dc478328b48dc
原文节选
第六十一条（节选）　在省人民代表大会专门委员会会议上答复的，有关的省人民代表大会专门委员会应当将答复质询案的情况向主席团报告。
条件义务
-/
def check_f58f26040028_61 : Clause := .duty "在省人民代表大会专门委员会会议上答复的" "有关的省人民代表大会专门委员会" "将答复质询案的情况向主席团报告"
theorem rule_f58f26040028_61 (f : Key → Fact) :
    evaluate check_f58f26040028_61 f = .opposed ↔ Opposed check_f58f26040028_61 f :=
  opposed_iff _ _
example : probes check_f58f26040028_61 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《河南省人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=ff8081818d736dae018dc478328b48dc
原文节选
第六十五条（节选）　提供情况的公民要求调查委员会对情况来源保密的，调查委员会应当保密。
条件义务
-/
def check_f58f26040028_65 : Clause := .duty "提供情况的公民要求调查委员会对情况来源保密的" "调查委员会" "保密"
theorem rule_f58f26040028_65 (f : Key → Fact) :
    evaluate check_f58f26040028_65 f = .opposed ↔ Opposed check_f58f26040028_65 f :=
  opposed_iff _ _
example : probes check_f58f26040028_65 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《河南省企业工资集体协商条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127ec05092bb6
原文节选
第二十七条（节选）　草案未通过的，应当重新协商。
条件义务
-/
def check_1cd99d1303c2_27 : Clause := .duty "草案未通过的" "" "重新协商"
theorem rule_1cd99d1303c2_27 (f : Key → Fact) :
    evaluate check_1cd99d1303c2_27 f = .opposed ↔ Opposed check_1cd99d1303c2_27 f :=
  opposed_iff _ _
example : probes check_1cd99d1303c2_27 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《河南省优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd63e019b4e05f1ab0e20
原文节选
第二十八条（节选）　省人民政府及有关部门应当将国家机关、事业单位和大型企业违约失信情况纳入营商环境评价内容，并建立失信责任追究制度。
并列义务
-/
def check_691b26ad3739_28 : Clause := .both "省人民政府及有关部门" "将国家机关、事业单位和大型企业违约失信情况纳入营商环境评价内容" "建立失信责任追究制度"
theorem rule_691b26ad3739_28 (f : Key → Fact) :
    evaluate check_691b26ad3739_28 f = .opposed ↔ Opposed check_691b26ad3739_28 f :=
  opposed_iff _ _
example : probes check_691b26ad3739_28 =
    (.aligned, .opposed, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《河南省优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd63e019b4e05f1ab0e20
原文节选
第六十五条（节选）　予以行政处罚的，应当坚持过罚相当原则。
条件义务
-/
def check_691b26ad3739_65 : Clause := .duty "予以行政处罚的" "" "坚持过罚相当原则"
theorem rule_691b26ad3739_65 (f : Key → Fact) :
    evaluate check_691b26ad3739_65 f = .opposed ↔ Opposed check_691b26ad3739_65 f :=
  opposed_iff _ _
example : probes check_691b26ad3739_65 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《河南省优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd63e019b4e05f1ab0e20
原文节选
第九十一条（节选）　媒体发布内容失实的，应当依法承担消除影响、恢复名誉、赔礼道歉以及赔偿损失等责任。
条件义务
-/
def check_691b26ad3739_91 : Clause := .duty "媒体发布内容失实的" "" "依法承担消除影响、恢复名誉、赔礼道歉以及赔偿损失等责任"
theorem rule_691b26ad3739_91 (f : Key → Fact) :
    evaluate check_691b26ad3739_91 f = .opposed ↔ Opposed check_691b26ad3739_91 f :=
  opposed_iff _ _
example : probes check_691b26ad3739_91 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《河南省体育发展条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd494019b4e0f059f30e1
原文节选
第四十七条（节选）　经批准拆除公共体育场地设施或者改变其功能、用途的，应当依照国家有关法律、行政法规的规定先行择地重建。
条件义务
-/
def check_4568346432a9_47 : Clause := .duty "经批准拆除公共体育场地设施或者改变其功能、用途的" "" "依照国家有关法律、行政法规的规定先行择地重建"
theorem rule_4568346432a9_47 (f : Key → Fact) :
    evaluate check_4568346432a9_47 f = .opposed ↔ Opposed check_4568346432a9_47 f :=
  opposed_iff _ _
example : probes check_4568346432a9_47 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《河南省供用电条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd63e019b4e0e1f8a0ea2
原文节选
第三十四条（节选）　擅自施工造成损害的，应当承担赔偿责任。
条件义务
-/
def check_257d9f1ff3e6_34 : Clause := .duty "擅自施工造成损害的" "" "承担赔偿责任"
theorem rule_257d9f1ff3e6_34 (f : Key → Fact) :
    evaluate check_257d9f1ff3e6_34 f = .opposed ↔ Opposed check_257d9f1ff3e6_34 f :=
  opposed_iff _ _
example : probes check_257d9f1ff3e6_34 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《河南省供用电条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd63e019b4e0e1f8a0ea2
原文节选
第四十三条（节选）　供电企业维护或者抢修供用电设施利用相邻不动产的，不动产权利人应当提供必要的便利。
条件义务
-/
def check_257d9f1ff3e6_43 : Clause := .duty "供电企业维护或者抢修供用电设施利用相邻不动产的" "不动产权利人" "提供必要的便利"
theorem rule_257d9f1ff3e6_43 (f : Key → Fact) :
    evaluate check_257d9f1ff3e6_43 f = .opposed ↔ Opposed check_257d9f1ff3e6_43 f :=
  opposed_iff _ _
example : probes check_257d9f1ff3e6_43 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《河南省供用电条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd63e019b4e0e1f8a0ea2
原文节选
第四十六条（节选）　不能及时恢复供电的，应当向用电人说明理由。
条件义务
-/
def check_257d9f1ff3e6_46 : Clause := .duty "不能及时恢复供电的" "" "向用电人说明理由"
theorem rule_257d9f1ff3e6_46 (f : Key → Fact) :
    evaluate check_257d9f1ff3e6_46 f = .opposed ↔ Opposed check_257d9f1ff3e6_46 f :=
  opposed_iff _ _
example : probes check_257d9f1ff3e6_46 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《河南省促进科技成果转化条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96c128b4c016dd83276b549b5
原文节选
第二十条（节选）　受让方是职务科技成果完成人或者其利害关系人的，应当予以注明。
条件义务
-/
def check_42ea0b1b1720_20 : Clause := .duty "受让方是职务科技成果完成人或者其利害关系人的" "" "予以注明"
theorem rule_42ea0b1b1720_20 (f : Key → Fact) :
    evaluate check_42ea0b1b1720_20 f = .opposed ↔ Opposed check_42ea0b1b1720_20 f :=
  opposed_iff _ _
example : probes check_42ea0b1b1720_20 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《河南省促进科技成果转化条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96c128b4c016dd83276b549b5
原文节选
第三十九条（节选）　科技成果完成单位与其他单位合作进行科技成果转化的，应当依法由合同约定该科技成果有关权益的归属。
条件义务
-/
def check_42ea0b1b1720_39 : Clause := .duty "科技成果完成单位与其他单位合作进行科技成果转化的" "" "依法由合同约定该科技成果有关权益的归属"
theorem rule_42ea0b1b1720_39 (f : Key → Fact) :
    evaluate check_42ea0b1b1720_39 f = .opposed ↔ Opposed check_42ea0b1b1720_39 f :=
  opposed_iff _ _
example : probes check_42ea0b1b1720_39 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《河南省促进高新技术产业发展条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d883b11777
原文节选
第二十二条（节选）　从事高新技术产业发展活动的企业根据需要在境外设立机构的，县级以上人民政府以及有关单位应当予以支持和帮助。
条件义务
-/
def check_5e5278600723_22 : Clause := .duty "从事高新技术产业发展活动的企业根据需要在境外设立机构的" "县级以上人民政府以及有关单位" "予以支持和帮助"
theorem rule_5e5278600723_22 (f : Key → Fact) :
    evaluate check_5e5278600723_22 f = .opposed ↔ Opposed check_5e5278600723_22 f :=
  opposed_iff _ _
example : probes check_5e5278600723_22 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《河南省促进高新技术产业发展条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d883b11777
原文节选
第三十二条（节选）　高新技术企业应当加强在职科技人员的继续教育工作，并把高新技术知识作为继续教育的重要内容。
并列义务
-/
def check_5e5278600723_32 : Clause := .both "高新技术企业" "加强在职科技人员的继续教育工作" "把高新技术知识作为继续教育的重要内容"
theorem rule_5e5278600723_32 (f : Key → Fact) :
    evaluate check_5e5278600723_32 f = .opposed ↔ Opposed check_5e5278600723_32 f :=
  opposed_iff _ _
example : probes check_5e5278600723_32 =
    (.aligned, .opposed, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《河南省保障税收服务发展条例》
https://flk.npc.gov.cn/detail?id=ff8081818b2884d0018b4072373550bb
原文节选
第十二条（节选）　税务机关因履行税收征收管理职责需要有关部门和单位协助的，有关部门和单位应当在职责范围内依法予以协助。
条件义务
-/
def check_79443357d75e_12 : Clause := .duty "税务机关因履行税收征收管理职责需要有关部门和单位协助的" "有关部门和单位" "在职责范围内依法予以协助"
theorem rule_79443357d75e_12 (f : Key → Fact) :
    evaluate check_79443357d75e_12 f = .opposed ↔ Opposed check_79443357d75e_12 f :=
  opposed_iff _ _
example : probes check_79443357d75e_12 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《河南省保障税收服务发展条例》
https://flk.npc.gov.cn/detail?id=ff8081818b2884d0018b4072373550bb
原文节选
第二十二条（节选）　税务机关在税收管理中发现纳税人存在会计违法行为的，应当告知财政部门。
条件义务
-/
def check_79443357d75e_22 : Clause := .duty "税务机关在税收管理中发现纳税人存在会计违法行为的" "" "告知财政部门"
theorem rule_79443357d75e_22 (f : Key → Fact) :
    evaluate check_79443357d75e_22 f = .opposed ↔ Opposed check_79443357d75e_22 f :=
  opposed_iff _ _
example : probes check_79443357d75e_22 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《河南省信息化条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127efefe62fc0
原文节选
第二十五条（节选）　从事电子信息产品设计、制造、软件开发的，应当按照《中华人民共和国标准化法》的有关规定组织生产和开发。
条件义务
-/
def check_87e005b3f4a7_25 : Clause := .duty "从事电子信息产品设计、制造、软件开发的" "" "按照《中华人民共和国标准化法》的有关规定组织生产和开发"
theorem rule_87e005b3f4a7_25 (f : Key → Fact) :
    evaluate check_87e005b3f4a7_25 f = .opposed ↔ Opposed check_87e005b3f4a7_25 f :=
  opposed_iff _ _
example : probes check_87e005b3f4a7_25 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《河南省信阳南湾水库饮用水水源保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a040e2250046dd
原文节选
第十二条（节选）　在一级保护区外的其他保护区从事旅游业、种植业、养殖业或者其他生产经营活动的，应当遵守保护区总体规划和专项规划。
条件义务
-/
def check_396681e8ad0c_12 : Clause := .duty "在一级保护区外的其他保护区从事旅游业、种植业、养殖业或者其他生产经营活动的" "" "遵守保护区总体规划和专项规划"
theorem rule_396681e8ad0c_12 (f : Key → Fact) :
    evaluate check_396681e8ad0c_12 f = .opposed ↔ Opposed check_396681e8ad0c_12 f :=
  opposed_iff _ _
example : probes check_396681e8ad0c_12 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《河南省公共安全技术防范管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612842e3a2025f
原文节选
第十条（节选）　在公共场所安装视频监控系统的，应当设置明显标识。
条件义务
-/
def check_c5560bdb8e23_10 : Clause := .duty "在公共场所安装视频监控系统的" "" "设置明显标识"
theorem rule_c5560bdb8e23_10 (f : Key → Fact) :
    evaluate check_c5560bdb8e23_10 f = .opposed ↔ Opposed check_c5560bdb8e23_10 f :=
  opposed_iff _ _
example : probes check_c5560bdb8e23_10 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《河南省公路管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd759019b4e0dfe41389b
原文节选
第三十三条（节选）　发生公路交通事故并给公路造成损失的，公安机关应当及时通知县级以上交通运输主管部门查验损失。
条件义务
-/
def check_23b4da955db5_33 : Clause := .duty "发生公路交通事故并给公路造成损失的" "公安机关" "及时通知县级以上交通运输主管部门查验损失"
theorem rule_23b4da955db5_33 (f : Key → Fact) :
    evaluate check_23b4da955db5_33 f = .opposed ↔ Opposed check_23b4da955db5_33 f :=
  opposed_iff _ _
example : probes check_23b4da955db5_33 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《河南省内河航运条例》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f588019d99382ada1913
原文节选
第十七条（节选）　在港口规划区内建设港口设施需要使用港口岸线的，申请人应当在报送项目申请报告或者可行性研究报告前依法提出港口岸线使用申请。
条件义务
-/
def check_35f68b6191dd_17 : Clause := .duty "在港口规划区内建设港口设施需要使用港口岸线的" "申请人" "在报送项目申请报告或者可行性研究报告前依法提出港口岸线使用申请"
theorem rule_35f68b6191dd_17 (f : Key → Fact) :
    evaluate check_35f68b6191dd_17 f = .opposed ↔ Opposed check_35f68b6191dd_17 f :=
  opposed_iff _ _
example : probes check_35f68b6191dd_17 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《河南省内河航运条例》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f588019d99382ada1913
原文节选
第四十九条（节选）　船舶需要护航的，应当向交通运输主管部门申请护航。
条件义务
-/
def check_35f68b6191dd_49 : Clause := .duty "船舶需要护航的" "" "向交通运输主管部门申请护航"
theorem rule_35f68b6191dd_49 (f : Key → Fact) :
    evaluate check_35f68b6191dd_49 f = .opposed ↔ Opposed check_35f68b6191dd_49 f :=
  opposed_iff _ _
example : probes check_35f68b6191dd_49 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《河南省内河航运条例》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f588019d99382ada1913
原文节选
第六十一条（节选）　发生港口生产安全事故的，港口经营人应当立即启动应急预案并向事故发生地县级以上人民政府交通运输主管部门和应急管理部门报告。
条件义务
-/
def check_35f68b6191dd_61 : Clause := .duty "发生港口生产安全事故的" "港口经营人" "立即启动应急预案并向事故发生地县级以上人民政府交通运输主管部门和应急管理部门报告"
theorem rule_35f68b6191dd_61 (f : Key → Fact) :
    evaluate check_35f68b6191dd_61 f = .opposed ↔ Opposed check_35f68b6191dd_61 f :=
  opposed_iff _ _
example : probes check_35f68b6191dd_61 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《河南省内河航运条例》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f588019d99382ada1913
原文节选
第六十二条（节选）　发生船舶污染事故的，船舶所有人、经营人或者管理人和船舶有关作业活动单位应当及时消除污染影响。
条件义务
-/
def check_35f68b6191dd_62 : Clause := .duty "发生船舶污染事故的" "船舶所有人、经营人或者管理人和船舶有关作业活动单位" "及时消除污染影响"
theorem rule_35f68b6191dd_62 (f : Key → Fact) :
    evaluate check_35f68b6191dd_62 f = .opposed ↔ Opposed check_35f68b6191dd_62 f :=
  opposed_iff _ _
example : probes check_35f68b6191dd_62 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《河南省军人地位和权益保障条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24da9e018ca50d80906a91
原文节选
第五条（节选）　乡镇人民政府、街道办事处、村（居）民委员会应当按照职责做好军人地位和权益保障工作，并指定专人负责具体工作。
并列义务
-/
def check_8de74ae6bae2_5 : Clause := .both "乡镇人民政府、街道办事处、村（居）民委员会" "按照职责做好军人地位和权益保障工作" "指定专人负责具体工作"
theorem rule_8de74ae6bae2_5 (f : Key → Fact) :
    evaluate check_8de74ae6bae2_5 f = .opposed ↔ Opposed check_8de74ae6bae2_5 f :=
  opposed_iff _ _
example : probes check_8de74ae6bae2_5 =
    (.aligned, .opposed, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《河南省农业机械化促进条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f1fd1f31c7
原文节选
第二十七条（节选）　尚未登记需要临时投入使用的，应当取得临时牌证。
条件义务
-/
def check_479d8f8e07ee_27 : Clause := .duty "尚未登记需要临时投入使用的" "" "取得临时牌证"
theorem rule_479d8f8e07ee_27 (f : Key → Fact) :
    evaluate check_479d8f8e07ee_27 f = .opposed ↔ Opposed check_479d8f8e07ee_27 f :=
  opposed_iff _ _
example : probes check_479d8f8e07ee_27 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《河南省农村公路条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd63e019b4e0e91060eb2
原文节选
第十五条（节选）　农村公路建设项目符合法定招标条件的，应当依法进行公开招标。
条件义务
-/
def check_9104310cc12f_15 : Clause := .duty "农村公路建设项目符合法定招标条件的" "" "依法进行公开招标"
theorem rule_9104310cc12f_15 (f : Key → Fact) :
    evaluate check_9104310cc12f_15 f = .opposed ↔ Opposed check_9104310cc12f_15 f :=
  opposed_iff _ _
example : probes check_9104310cc12f_15 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《河南省农村公路条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd63e019b4e0e91060eb2
原文节选
第四十条（节选）　对农村公路造成损坏的，应当及时予以修复、改建或者给予相应的经济补偿。
条件义务
-/
def check_9104310cc12f_40 : Clause := .duty "对农村公路造成损坏的" "" "及时予以修复、改建或者给予相应的经济补偿"
theorem rule_9104310cc12f_40 (f : Key → Fact) :
    evaluate check_9104310cc12f_40 f = .opposed ↔ Opposed check_9104310cc12f_40 f :=
  opposed_iff _ _
example : probes check_9104310cc12f_40 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《河南省农民专业合作社条例》
https://flk.npc.gov.cn/detail?id=ff80818198a7eafa0198ef818ff756c6
原文节选
第十一条（节选）　农民专业合作社法定登记事项发生变更或者解散、破产的，应当依法向原登记机关申请变更或者注销登记。
条件义务
-/
def check_7d6005b5c16f_11 : Clause := .duty "农民专业合作社法定登记事项发生变更或者解散、破产的" "" "依法向原登记机关申请变更或者注销登记"
theorem rule_7d6005b5c16f_11 (f : Key → Fact) :
    evaluate check_7d6005b5c16f_11 f = .opposed ↔ Opposed check_7d6005b5c16f_11 f :=
  opposed_iff _ _
example : probes check_7d6005b5c16f_11 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《河南省农民专业合作社条例》
https://flk.npc.gov.cn/detail?id=ff80818198a7eafa0198ef818ff756c6
原文节选
第十九条（节选）　不具备会计人员配备条件的，应当委托具有会计代理记账资质的机构代理记账或者聘任兼职会计人员。
条件义务
-/
def check_7d6005b5c16f_19 : Clause := .duty "不具备会计人员配备条件的" "" "委托具有会计代理记账资质的机构代理记账或者聘任兼职会计人员"
theorem rule_7d6005b5c16f_19 (f : Key → Fact) :
    evaluate check_7d6005b5c16f_19 f = .opposed ↔ Opposed check_7d6005b5c16f_19 f :=
  opposed_iff _ _
example : probes check_7d6005b5c16f_19 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《河南省农民专业合作社条例》
https://flk.npc.gov.cn/detail?id=ff80818198a7eafa0198ef818ff756c6
原文节选
第三十八条（节选）　农民专业合作社存在法定代表人宣告失踪、死亡等情况需办理简易注销登记的，市场监管部门应当依法依规提供便利。
条件义务
-/
def check_7d6005b5c16f_38 : Clause := .duty "农民专业合作社存在法定代表人宣告失踪、死亡等情况需办理简易注销登记的" "市场监管部门" "依法依规提供便利"
theorem rule_7d6005b5c16f_38 (f : Key → Fact) :
    evaluate check_7d6005b5c16f_38 f = .opposed ↔ Opposed check_7d6005b5c16f_38 f :=
  opposed_iff _ _
example : probes check_7d6005b5c16f_38 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《河南省劳动保障监察条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612840a4e10026
原文节选
第十八条（节选）　劳动和社会保障法律、法规对用人单位的违法行为有行政处罚规定的，劳动保障行政部门应当依照有关法律、法规的规定予以处罚。
条件义务
-/
def check_693524add130_18 : Clause := .duty "劳动和社会保障法律、法规对用人单位的违法行为有行政处罚规定的" "劳动保障行政部门" "依照有关法律、法规的规定予以处罚"
theorem rule_693524add130_18 (f : Key → Fact) :
    evaluate check_693524add130_18 f = .opposed ↔ Opposed check_693524add130_18 f :=
  opposed_iff _ _
example : probes check_693524add130_18 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《河南省劳动保障监察条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612840a4e10026
原文节选
第二十条（节选）　用人单位自用工之日起超过一个月不满一年未与劳动者订立书面劳动合同的，应当向劳动者每月支付二倍的工资。
条件义务
-/
def check_693524add130_20 : Clause := .duty "用人单位自用工之日起超过一个月不满一年未与劳动者订立书面劳动合同的" "" "向劳动者每月支付二倍的工资"
theorem rule_693524add130_20 (f : Key → Fact) :
    evaluate check_693524add130_20 f = .opposed ↔ Opposed check_693524add130_20 f :=
  opposed_iff _ _
example : probes check_693524add130_20 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《河南省反不正当竞争条例》
https://flk.npc.gov.cn/detail?id=ff8081818e750883018f03c5dbea1ecc
原文节选
第三十九条（节选）　对已经被处罚而又在十二个月内重复同一违法行为的，应当依法从重处罚。
条件义务
-/
def check_3f887d66067d_39 : Clause := .duty "对已经被处罚而又在十二个月内重复同一违法行为的" "" "依法从重处罚"
theorem rule_3f887d66067d_39 (f : Key → Fact) :
    evaluate check_3f887d66067d_39 f = .opposed ↔ Opposed check_3f887d66067d_39 f :=
  opposed_iff _ _
example : probes check_3f887d66067d_39 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《河南省反家庭暴力条例》
https://flk.npc.gov.cn/detail?id=ff80818182ee3a4d0182ee735dcd00a5
原文节选
第二十六条（节选）　受害人为无民事行为能力人或者限制行为能力人的，应当将告诫书送达其监护人。
条件义务
-/
def check_88c8522c2377_26 : Clause := .duty "受害人为无民事行为能力人或者限制行为能力人的" "" "将告诫书送达其监护人"
theorem rule_88c8522c2377_26 (f : Key → Fact) :
    evaluate check_88c8522c2377_26 f = .opposed ↔ Opposed check_88c8522c2377_26 f :=
  opposed_iff _ _
example : probes check_88c8522c2377_26 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《河南省反家庭暴力条例》
https://flk.npc.gov.cn/detail?id=ff80818182ee3a4d0182ee735dcd00a5
原文节选
第三十条（节选）　设立临时庇护场所的，应当有必要的经费、设施、专业人员、固定场所和安全保障措施。
条件义务
-/
def check_88c8522c2377_30 : Clause := .duty "设立临时庇护场所的" "" "有必要的经费、设施、专业人员、固定场所和安全保障措施"
theorem rule_88c8522c2377_30 (f : Key → Fact) :
    evaluate check_88c8522c2377_30 f = .opposed ↔ Opposed check_88c8522c2377_30 f :=
  opposed_iff _ _
example : probes check_88c8522c2377_30 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《河南省发展老年助餐服务规定》
https://flk.npc.gov.cn/detail?id=ff8081819b5e239c019b67e31eb624f9
原文节选
第七条（节选）　县（市、区）人民政府民政部门应当对老年助餐服务场所统一编号、统一标识，并向社会公示。
并列义务
-/
def check_29f7a5152ef7_7 : Clause := .both "县（市、区）人民政府民政部门" "对老年助餐服务场所统一编号、统一标识" "向社会公示"
theorem rule_29f7a5152ef7_7 (f : Key → Fact) :
    evaluate check_29f7a5152ef7_7 f = .opposed ↔ Opposed check_29f7a5152ef7_7 f :=
  opposed_iff _ _
example : probes check_29f7a5152ef7_7 =
    (.aligned, .opposed, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《河南省各级人民代表大会常务委员会规范性文件备案审查条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b019402286b2f1501
原文节选
第二十条（节选）　内容不完整的，备案审查工作机构应当及时告知审查要求、审查建议的提请人（以下统称提请人）补充完善。
条件义务
-/
def check_d76a9909748f_20 : Clause := .duty "内容不完整的" "备案审查工作机构" "及时告知审查要求、审查建议的提请人（以下统称提请人）补充完善"
theorem rule_d76a9909748f_20 (f : Key → Fact) :
    evaluate check_d76a9909748f_20 f = .opposed ↔ Opposed check_d76a9909748f_20 f :=
  opposed_iff _ _
example : probes check_d76a9909748f_20 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《河南省固体废物污染环境防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a040dcec2c466c
原文节选
第十三条（节选）　造成固体废物污染环境的，应当进行环境治理与修复。
条件义务
-/
def check_044d9136fc0b_13 : Clause := .duty "造成固体废物污染环境的" "" "进行环境治理与修复"
theorem rule_044d9136fc0b_13 (f : Key → Fact) :
    evaluate check_044d9136fc0b_13 f = .opposed ↔ Opposed check_044d9136fc0b_13 f :=
  opposed_iff _ _
example : probes check_044d9136fc0b_13 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《河南省土地监察条例》
https://flk.npc.gov.cn/detail?id=ff8081818e750aac018f03c823564b08
原文节选
第二十一条（节选）　当事人要求听证的，土地管理部门应当组织听证。
条件义务
-/
def check_da4667a964d0_21 : Clause := .duty "当事人要求听证的" "土地管理部门" "组织听证"
theorem rule_da4667a964d0_21 (f : Key → Fact) :
    evaluate check_da4667a964d0_21 f = .opposed ↔ Opposed check_da4667a964d0_21 f :=
  opposed_iff _ _
example : probes check_da4667a964d0_21 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《河南省土壤污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a040dc92fc7ebc
原文节选
第十九条（节选）　企业事业单位和其他生产经营者拆除设施、设备或者建筑物、构筑物的，应当采取相应的土壤污染防治措施。
条件义务
-/
def check_e299141fd178_19 : Clause := .duty "企业事业单位和其他生产经营者拆除设施、设备或者建筑物、构筑物的" "" "采取相应的土壤污染防治措施"
theorem rule_e299141fd178_19 (f : Key → Fact) :
    evaluate check_e299141fd178_19 f = .opposed ↔ Opposed check_e299141fd178_19 f :=
  opposed_iff _ _
example : probes check_e299141fd178_19 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《河南省土壤污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a040dc92fc7ebc
原文节选
第三十五条（节选）　受委托从事上述活动的单位应当对相关报告的真实性、准确性、完整性负责，并按照约定对风险管控、修复、后期管理等活动结果负责。
并列义务
-/
def check_e299141fd178_35 : Clause := .both "受委托从事上述活动的单位" "对相关报告的真实性、准确性、完整性负责" "按照约定对风险管控、修复、后期管理等活动结果负责"
theorem rule_e299141fd178_35 (f : Key → Fact) :
    evaluate check_e299141fd178_35 f = .opposed ↔ Opposed check_e299141fd178_35 f :=
  opposed_iff _ _
example : probes check_e299141fd178_35 =
    (.aligned, .opposed, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《河南省土壤污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a040dc92fc7ebc
原文节选
第三十六条（节选）　土壤污染责任人和土地使用权人都无法认定的，县级以上人民政府及其有关部门应当组织实施土壤污染风险管控和修复。
条件义务
-/
def check_e299141fd178_36 : Clause := .duty "土壤污染责任人和土地使用权人都无法认定的" "县级以上人民政府及其有关部门" "组织实施土壤污染风险管控和修复"
theorem rule_e299141fd178_36 (f : Key → Fact) :
    evaluate check_e299141fd178_36 f = .opposed ↔ Opposed check_e299141fd178_36 f :=
  opposed_iff _ _
example : probes check_e299141fd178_36 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《河南省土壤污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a040dc92fc7ebc
原文节选
第五十一条（节选）　土地使用权人未送交土壤污染状况调查报告的，县级人民政府不动产登记机构应当要求其补充提供。
条件义务
-/
def check_e299141fd178_51 : Clause := .duty "土地使用权人未送交土壤污染状况调查报告的" "县级人民政府不动产登记机构" "要求其补充提供"
theorem rule_e299141fd178_51 (f : Key → Fact) :
    evaluate check_e299141fd178_51 f = .opposed ↔ Opposed check_e299141fd178_51 f :=
  opposed_iff _ _
example : probes check_e299141fd178_51 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《河南省地方立法条例》
https://flk.npc.gov.cn/detail?id=ff8081818d736dae018dc48c44085066
原文节选
第三十七条（节选）　不列入常务委员会会议议程的，应当向常务委员会会议报告或者向提案人说明。
条件义务
-/
def check_8f72b9c1c125_37 : Clause := .duty "不列入常务委员会会议议程的" "" "向常务委员会会议报告或者向提案人说明"
theorem rule_8f72b9c1c125_37 (f : Key → Fact) :
    evaluate check_8f72b9c1c125_37 f = .opposed ↔ Opposed check_8f72b9c1c125_37 f :=
  opposed_iff _ _
example : probes check_8f72b9c1c125_37 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《河南省地方立法条例》
https://flk.npc.gov.cn/detail?id=ff8081818d736dae018dc48c44085066
原文节选
第四十六条（节选）　对有关专门委员会的审议意见没有采纳的，应当向有关专门委员会反馈。
条件义务
-/
def check_8f72b9c1c125_46 : Clause := .duty "对有关专门委员会的审议意见没有采纳的" "" "向有关专门委员会反馈"
theorem rule_8f72b9c1c125_46 (f : Key → Fact) :
    evaluate check_8f72b9c1c125_46 f = .opposed ↔ Opposed check_8f72b9c1c125_46 f :=
  opposed_iff _ _
example : probes check_8f72b9c1c125_46 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《河南省地方立法条例》
https://flk.npc.gov.cn/detail?id=ff8081818d736dae018dc48c44085066
原文节选
第六十条（节选）　有关国家机关未能在期限内作出配套的具体规定的，应当向省人民代表大会常务委员会说明情况。
条件义务
-/
def check_8f72b9c1c125_60 : Clause := .duty "有关国家机关未能在期限内作出配套的具体规定的" "" "向省人民代表大会常务委员会说明情况"
theorem rule_8f72b9c1c125_60 (f : Key → Fact) :
    evaluate check_8f72b9c1c125_60 f = .opposed ↔ Opposed check_8f72b9c1c125_60 f :=
  opposed_iff _ _
example : probes check_8f72b9c1c125_60 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《河南省地质环境保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd63e019b4e0d29aa0e8d
原文节选
第十九条（节选）　矿区生态修复分区、分期进行的，应当分区、分期验收。
条件义务
-/
def check_c9dd69faef50_19 : Clause := .duty "矿区生态修复分区、分期进行的" "" "分区、分期验收"
theorem rule_c9dd69faef50_19 (f : Key → Fact) :
    evaluate check_c9dd69faef50_19 f = .opposed ↔ Opposed check_c9dd69faef50_19 f :=
  opposed_iff _ _
example : probes check_c9dd69faef50_19 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《河南省城市房地产开发经营管理条例》
https://flk.npc.gov.cn/detail?id=ff808181971b86bf01975dd71cf06c9e
原文节选
第十七条（节选）　以划拨方式取得国有土地使用权作价入股、合资、合作开发经营房地产的，应当按照国家法律、法规的规定办理有关手续。
条件义务
-/
def check_05959a896a9e_17 : Clause := .duty "以划拨方式取得国有土地使用权作价入股、合资、合作开发经营房地产的" "" "按照国家法律、法规的规定办理有关手续"
theorem rule_05959a896a9e_17 (f : Key → Fact) :
    evaluate check_05959a896a9e_17 f = .opposed ↔ Opposed check_05959a896a9e_17 f :=
  opposed_iff _ _
example : probes check_05959a896a9e_17 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《河南省城市房地产开发经营管理条例》
https://flk.npc.gov.cn/detail?id=ff808181971b86bf01975dd71cf06c9e
原文节选
第二十六条（节选）　房地产开发企业将商品房设置抵押的，应当到当地自然资源主管部门进行登记。
条件义务
-/
def check_05959a896a9e_26 : Clause := .duty "房地产开发企业将商品房设置抵押的" "" "到当地自然资源主管部门进行登记"
theorem rule_05959a896a9e_26 (f : Key → Fact) :
    evaluate check_05959a896a9e_26 f = .opposed ↔ Opposed check_05959a896a9e_26 f :=
  opposed_iff _ _
example : probes check_05959a896a9e_26 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《河南省城市房地产开发经营管理条例》
https://flk.npc.gov.cn/detail?id=ff808181971b86bf01975dd71cf06c9e
原文节选
第三十条（节选）　房地产开发企业委托中介服务机构销售商品房的，应当与受托方签订委托合同。
条件义务
-/
def check_05959a896a9e_30 : Clause := .duty "房地产开发企业委托中介服务机构销售商品房的" "" "与受托方签订委托合同"
theorem rule_05959a896a9e_30 (f : Key → Fact) :
    evaluate check_05959a896a9e_30 f = .opposed ↔ Opposed check_05959a896a9e_30 f :=
  opposed_iff _ _
example : probes check_05959a896a9e_30 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《河南省城镇国有土地使用权出让和转让管理规定》
https://flk.npc.gov.cn/detail?id=ff8081818e750bc6018f03c7ed6c4f32
原文节选
第五十四条（节选）　法律、法规、规章没有规定的，不得罚款和收费。
条件禁止
-/
def check_169e13b00238_54 : Clause := .ban "法律、法规、规章没有规定的" "" "罚款和收费"
theorem rule_169e13b00238_54 (f : Key → Fact) :
    evaluate check_169e13b00238_54 f = .opposed ↔ Opposed check_169e13b00238_54 f :=
  opposed_iff _ _
example : probes check_169e13b00238_54 =
    (.opposed, .aligned, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《河南省城镇排水与污水处理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a040e1550252ff
原文节选
第十三条（节选）　新建、改建、扩建建设项目需要配套建设或者改造排水设施的，建设单位应当将排水设施与主体工程同时设计、同时施工、同时投入使用。
条件义务
-/
def check_3cca5c803ff5_13 : Clause := .duty "新建、改建、扩建建设项目需要配套建设或者改造排水设施的" "建设单位" "将排水设施与主体工程同时设计、同时施工、同时投入使用"
theorem rule_3cca5c803ff5_13 (f : Key → Fact) :
    evaluate check_3cca5c803ff5_13 f = .opposed ↔ Opposed check_3cca5c803ff5_13 f :=
  opposed_iff _ _
example : probes check_3cca5c803ff5_13 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《河南省城镇排水与污水处理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a040e1550252ff
原文节选
第三十四条（节选）　市、县级人民政府应当逐步建立城镇污水处理设施运营服务费与处理效果挂钩的付费机制，并及时、足额拨付城镇污水处理设施运营服务费。
并列义务
-/
def check_3cca5c803ff5_34 : Clause := .both "市、县级人民政府" "逐步建立城镇污水处理设施运营服务费与处理效果挂钩的付费机制" "及时、足额拨付城镇污水处理设施运营服务费"
theorem rule_3cca5c803ff5_34 (f : Key → Fact) :
    evaluate check_3cca5c803ff5_34 f = .opposed ↔ Opposed check_3cca5c803ff5_34 f :=
  opposed_iff _ _
example : probes check_3cca5c803ff5_34 =
    (.aligned, .opposed, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《河南省基本农田保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161283a843579fe
原文节选
第二十二条（节选）　经批准占用基本农田兴建重点建设项目的，必须遵守国家有关建设项目环境保护管理的规定。
条件义务
-/
def check_f35c2731f1ab_22 : Clause := .duty "经批准占用基本农田兴建重点建设项目的" "" "遵守国家有关建设项目环境保护管理的规定"
theorem rule_f35c2731f1ab_22 (f : Key → Fact) :
    evaluate check_f35c2731f1ab_22 f = .opposed ↔ Opposed check_f35c2731f1ab_22 f :=
  opposed_iff _ _
example : probes check_f35c2731f1ab_22 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《河南省大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a040cee9ad7d67
原文节选
第三十六条（节选）　已建成的，应当逐步搬迁或者升级改造。
条件义务
-/
def check_770015c23e98_36 : Clause := .duty "已建成的" "" "逐步搬迁或者升级改造"
theorem rule_770015c23e98_36 (f : Key → Fact) :
    evaluate check_770015c23e98_36 f = .opposed ↔ Opposed check_770015c23e98_36 f :=
  opposed_iff _ _
example : probes check_770015c23e98_36 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《河南省大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a040cee9ad7d67
原文节选
第四十条（节选）　未经检验合格的，公安机关交通管理部门不得核发安全技术检验合格标志。
条件禁止
-/
def check_770015c23e98_40 : Clause := .ban "未经检验合格的" "公安机关交通管理部门" "核发安全技术检验合格标志"
theorem rule_770015c23e98_40 (f : Key → Fact) :
    evaluate check_770015c23e98_40 f = .opposed ↔ Opposed check_770015c23e98_40 f :=
  opposed_iff _ _
example : probes check_770015c23e98_40 =
    (.opposed, .aligned, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《河南省安全生产条例》
https://flk.npc.gov.cn/detail?id=ff80818187c29b500187c5bb30701280
原文节选
第三十三条（节选）　施工单位必须按照安全设施设计、施工组织设计施工，并对安全设施的工程质量负责。
并列义务
-/
def check_7112b0c8b543_33 : Clause := .both "施工单位" "按照安全设施设计、施工组织设计施工" "对安全设施的工程质量负责"
theorem rule_7112b0c8b543_33 (f : Key → Fact) :
    evaluate check_7112b0c8b543_33 f = .opposed ↔ Opposed check_7112b0c8b543_33 f :=
  opposed_iff _ _
example : probes check_7112b0c8b543_33 =
    (.aligned, .opposed, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《河南省安阳殷墟保护条例》
https://flk.npc.gov.cn/detail?id=ff8081817b2f45b2017b33409fdc0704
原文节选
第十三条（节选）　因迁建造成单位或者个人合法权益损失的，应当依法给予补偿。
条件义务
-/
def check_76fb7f13717f_13 : Clause := .duty "因迁建造成单位或者个人合法权益损失的" "" "依法给予补偿"
theorem rule_76fb7f13717f_13 (f : Key → Fact) :
    evaluate check_76fb7f13717f_13 f = .opposed ↔ Opposed check_76fb7f13717f_13 f :=
  opposed_iff _ _
example : probes check_76fb7f13717f_13 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《河南省宗教事务条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c1016fcc4a49ce1e9a
原文节选
第二十条（节选）　宗教活动场所未取得《宗教活动场所登记证》的，不得开展宗教活动。
条件禁止
-/
def check_8ac7202f8442_20 : Clause := .ban "宗教活动场所未取得《宗教活动场所登记证》的" "" "开展宗教活动"
theorem rule_8ac7202f8442_20 (f : Key → Fact) :
    evaluate check_8ac7202f8442_20 f = .opposed ↔ Opposed check_8ac7202f8442_20 f :=
  opposed_iff _ _
example : probes check_8ac7202f8442_20 =
    (.opposed, .aligned, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《河南省宗教事务条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c1016fcc4a49ce1e9a
原文节选
第三十条（节选）　宗教活动场所终止或者变更登记内容的，应当到原登记管理机关办理相应的注销或者变更登记手续。
条件义务
-/
def check_8ac7202f8442_30 : Clause := .duty "宗教活动场所终止或者变更登记内容的" "" "到原登记管理机关办理相应的注销或者变更登记手续"
theorem rule_8ac7202f8442_30 (f : Key → Fact) :
    evaluate check_8ac7202f8442_30 f = .opposed ↔ Opposed check_8ac7202f8442_30 f :=
  opposed_iff _ _
example : probes check_8ac7202f8442_30 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《河南省宗教事务条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c1016fcc4a49ce1e9a
原文节选
第三十一条（节选）　未取得或者由于被取消、被解除、本人放弃等原因丧失宗教教职人员资格的，不得以宗教教职人员的身份从事活动。
条件禁止
-/
def check_8ac7202f8442_31 : Clause := .ban "未取得或者由于被取消、被解除、本人放弃等原因丧失宗教教职人员资格的" "" "以宗教教职人员的身份从事活动"
theorem rule_8ac7202f8442_31 (f : Key → Fact) :
    evaluate check_8ac7202f8442_31 f = .opposed ↔ Opposed check_8ac7202f8442_31 f :=
  opposed_iff _ _
example : probes check_8ac7202f8442_31 =
    (.opposed, .aligned, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《河南省宗教事务条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c1016fcc4a49ce1e9a
原文节选
第三十三条（节选）　宗教教职人员到省外或者省外宗教教职人员到本省主持宗教活动的，应当逐级报省人民政府宗教事务部门备案。
条件义务
-/
def check_8ac7202f8442_33 : Clause := .duty "宗教教职人员到省外或者省外宗教教职人员到本省主持宗教活动的" "" "逐级报省人民政府宗教事务部门备案"
theorem rule_8ac7202f8442_33 (f : Key → Fact) :
    evaluate check_8ac7202f8442_33 f = .opposed ↔ Opposed check_8ac7202f8442_33 f :=
  opposed_iff _ _
example : probes check_8ac7202f8442_33 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《河南省宗教事务条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c1016fcc4a49ce1e9a
原文节选
第四十五条（节选）　非宗教出版物涉及宗教内容的，应当遵守法律、法规及有关规定。
条件义务
-/
def check_8ac7202f8442_45 : Clause := .duty "非宗教出版物涉及宗教内容的" "" "遵守法律、法规及有关规定"
theorem rule_8ac7202f8442_45 (f : Key → Fact) :
    evaluate check_8ac7202f8442_45 f = .opposed ↔ Opposed check_8ac7202f8442_45 f :=
  opposed_iff _ _
example : probes check_8ac7202f8442_45 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《河南省宗教事务条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c1016fcc4a49ce1e9a
原文节选
第四十九条（节选）　从事互联网宗教信息服务的，应当加强对服务内容和传播平台的管理。
条件义务
-/
def check_8ac7202f8442_49 : Clause := .duty "从事互联网宗教信息服务的" "" "加强对服务内容和传播平台的管理"
theorem rule_8ac7202f8442_49 (f : Key → Fact) :
    evaluate check_8ac7202f8442_49 f = .opposed ↔ Opposed check_8ac7202f8442_49 f :=
  opposed_iff _ _
example : probes check_8ac7202f8442_49 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《河南省宗教事务条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c1016fcc4a49ce1e9a
原文节选
第五十二条（节选）　涉及土地使用权变更或者转移的，不动产登记机构应当征求同级人民政府宗教事务部门的意见。
条件义务
-/
def check_8ac7202f8442_52 : Clause := .duty "涉及土地使用权变更或者转移的" "不动产登记机构" "征求同级人民政府宗教事务部门的意见"
theorem rule_8ac7202f8442_52 (f : Key → Fact) :
    evaluate check_8ac7202f8442_52 f = .opposed ↔ Opposed check_8ac7202f8442_52 f :=
  opposed_iff _ _
example : probes check_8ac7202f8442_52 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《河南省宗教事务条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c1016fcc4a49ce1e9a
原文节选
第五十四条（节选）　宗教团体、宗教院校、宗教活动场所接受境外组织或者个人捐赠金额超过十万元的，应当报县级以上人民政府宗教事务部门审批。
条件义务
-/
def check_8ac7202f8442_54 : Clause := .duty "宗教团体、宗教院校、宗教活动场所接受境外组织或者个人捐赠金额超过十万元的" "" "报县级以上人民政府宗教事务部门审批"
theorem rule_8ac7202f8442_54 (f : Key → Fact) :
    evaluate check_8ac7202f8442_54 f = .opposed ↔ Opposed check_8ac7202f8442_54 f :=
  opposed_iff _ _
example : probes check_8ac7202f8442_54 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《河南省实施《中华人民共和国义务教育法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c67af40744
原文节选
第十七条（节选）　城市新区开发、城乡新建居民区或者旧城区改造按照规划需要设置学校的，应当与居民区同时规划、同时建设、同时交付使用。
条件义务
-/
def check_4f5560a58513_17 : Clause := .duty "城市新区开发、城乡新建居民区或者旧城区改造按照规划需要设置学校的" "" "与居民区同时规划、同时建设、同时交付使用"
theorem rule_4f5560a58513_17 (f : Key → Fact) :
    evaluate check_4f5560a58513_17 f = .opposed ↔ Opposed check_4f5560a58513_17 f :=
  opposed_iff _ _
example : probes check_4f5560a58513_17 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《河南省实施《中华人民共和国全国人民代表大会和地方各级人民代表大会代表法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a040edd7ac55ec
原文节选
第五十条（节选）　代表迁出、调离本行政区域或者居住地、工作单位、联系方式等发生变化的，应当及时告知本级和原选举单位的人民代表大会常务委员会有关工作机构或者乡、民族乡、镇的人民代表大会主席或者副主席。
条件义务
-/
def check_f1c7849e8b92_50 : Clause := .duty "代表迁出、调离本行政区域或者居住地、工作单位、联系方式等发生变化的" "" "及时告知本级和原选举单位的人民代表大会常务委员会有关工作机构或者乡、民族乡、镇的人民代表大会主席或者副主席"
theorem rule_f1c7849e8b92_50 (f : Key → Fact) :
    evaluate check_f1c7849e8b92_50 f = .opposed ↔ Opposed check_f1c7849e8b92_50 f :=
  opposed_iff _ _
example : probes check_f1c7849e8b92_50 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《河南省实施《中华人民共和国全国人民代表大会和地方各级人民代表大会选举法》细则》
https://flk.npc.gov.cn/detail?id=ff8081817ca258e9017ca71998200ff0
原文节选
第十条（节选）　选举委员会的组成人员为代表候选人的，应当辞去选举委员会的职务。
条件义务
-/
def check_e172c3ca7463_10 : Clause := .duty "选举委员会的组成人员为代表候选人的" "" "辞去选举委员会的职务"
theorem rule_e172c3ca7463_10 (f : Key → Fact) :
    evaluate check_e172c3ca7463_10 f = .opposed ↔ Opposed check_e172c3ca7463_10 f :=
  opposed_iff _ _
example : probes check_e172c3ca7463_10 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《河南省实施《中华人民共和国全国人民代表大会和地方各级人民代表大会选举法》细则》
https://flk.npc.gov.cn/detail?id=ff8081817ca258e9017ca71998200ff0
原文节选
第二十六条（节选）　单位下属机构分散数地的，应当分别参加所在地的选举。
条件义务
-/
def check_e172c3ca7463_26 : Clause := .duty "单位下属机构分散数地的" "" "分别参加所在地的选举"
theorem rule_e172c3ca7463_26 (f : Key → Fact) :
    evaluate check_e172c3ca7463_26 f = .opposed ↔ Opposed check_e172c3ca7463_26 f :=
  opposed_iff _ _
example : probes check_e172c3ca7463_26 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《河南省实施《中华人民共和国农产品质量安全法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c677450740
原文节选
第十四条（节选）　取得无公害农产品、绿色食品、有机农产品标志证书的，不得擅自变更其名称、范围、面积、生产种类。
条件禁止
-/
def check_b94ffa642ef2_14 : Clause := .ban "取得无公害农产品、绿色食品、有机农产品标志证书的" "" "擅自变更其名称、范围、面积、生产种类"
theorem rule_b94ffa642ef2_14 (f : Key → Fact) :
    evaluate check_b94ffa642ef2_14 f = .opposed ↔ Opposed check_b94ffa642ef2_14 f :=
  opposed_iff _ _
example : probes check_b94ffa642ef2_14 =
    (.opposed, .aligned, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《河南省实施《中华人民共和国反恐怖主义法》办法》
https://flk.npc.gov.cn/detail?id=ff8081818c24da9e018ca5091be56a5d
原文节选
第十八条（节选）　对身份不明或者拒绝身份查验的，不得提供服务。
条件禁止
-/
def check_0534e4eb8b9b_18 : Clause := .ban "对身份不明或者拒绝身份查验的" "" "提供服务"
theorem rule_0534e4eb8b9b_18 (f : Key → Fact) :
    evaluate check_0534e4eb8b9b_18 f = .opposed ↔ Opposed check_0534e4eb8b9b_18 f :=
  opposed_iff _ _
example : probes check_0534e4eb8b9b_18 =
    (.opposed, .aligned, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《河南省实施《中华人民共和国反恐怖主义法》办法》
https://flk.npc.gov.cn/detail?id=ff8081818c24da9e018ca5091be56a5d
原文节选
第十九条（节选）　对身份不明或者拒绝身份查验的，不得提供服务。
条件禁止
-/
def check_0534e4eb8b9b_19 : Clause := .ban "对身份不明或者拒绝身份查验的" "" "提供服务"
theorem rule_0534e4eb8b9b_19 (f : Key → Fact) :
    evaluate check_0534e4eb8b9b_19 f = .opposed ↔ Opposed check_0534e4eb8b9b_19 f :=
  opposed_iff _ _
example : probes check_0534e4eb8b9b_19 =
    (.opposed, .aligned, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《河南省实施《中华人民共和国反恐怖主义法》办法》
https://flk.npc.gov.cn/detail?id=ff8081818c24da9e018ca5091be56a5d
原文节选
第二十条（节选）　对身份不明或者拒绝身份查验的，不得提供服务。
条件禁止
-/
def check_0534e4eb8b9b_20 : Clause := .ban "对身份不明或者拒绝身份查验的" "" "提供服务"
theorem rule_0534e4eb8b9b_20 (f : Key → Fact) :
    evaluate check_0534e4eb8b9b_20 f = .opposed ↔ Opposed check_0534e4eb8b9b_20 f :=
  opposed_iff _ _
example : probes check_0534e4eb8b9b_20 =
    (.opposed, .aligned, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《河南省实施《中华人民共和国各级人民代表大会常务委员会监督法》办法》
https://flk.npc.gov.cn/detail?id=ff80818198a7ecd40198eecff867741d
原文节选
第十六条（节选）　人民政府、监察委员会、人民法院和人民检察院向本级人民代表大会常务委员会要求报告专项工作的，应当以书面形式向常务委员会提出建议并说明理由。
条件义务
-/
def check_139da42093eb_16 : Clause := .duty "人民政府、监察委员会、人民法院和人民检察院向本级人民代表大会常务委员会要求报告专项工作的" "" "以书面形式向常务委员会提出建议并说明理由"
theorem rule_139da42093eb_16 (f : Key → Fact) :
    evaluate check_139da42093eb_16 f = .opposed ↔ Opposed check_139da42093eb_16 f :=
  opposed_iff _ _
example : probes check_139da42093eb_16 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《河南省实施《中华人民共和国各级人民代表大会常务委员会监督法》办法》
https://flk.npc.gov.cn/detail?id=ff80818198a7ecd40198eecff867741d
原文节选
第三十一条（节选）　规划纲要经中期评估需要调整的，人民政府应当将调整方案提请本级人民代表大会常务委员会审查和批准。
条件义务
-/
def check_139da42093eb_31 : Clause := .duty "规划纲要经中期评估需要调整的" "人民政府" "将调整方案提请本级人民代表大会常务委员会审查和批准"
theorem rule_139da42093eb_31 (f : Key → Fact) :
    evaluate check_139da42093eb_31 f = .opposed ↔ Opposed check_139da42093eb_31 f :=
  opposed_iff _ _
example : probes check_139da42093eb_31 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《河南省实施《中华人民共和国各级人民代表大会常务委员会监督法》办法》
https://flk.npc.gov.cn/detail?id=ff80818198a7ecd40198eecff867741d
原文节选
第六十七条（节选）　提供材料的公民要求对材料来源保密的，调查委员会应当予以保密。
条件义务
-/
def check_139da42093eb_67 : Clause := .duty "提供材料的公民要求对材料来源保密的" "调查委员会" "予以保密"
theorem rule_139da42093eb_67 (f : Key → Fact) :
    evaluate check_139da42093eb_67 f = .opposed ↔ Opposed check_139da42093eb_67 f :=
  opposed_iff _ _
example : probes check_139da42093eb_67 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《河南省实施《中华人民共和国土地管理法》办法》
https://flk.npc.gov.cn/detail?id=ff8081818c24df58018ca3f57671398e
原文节选
第十三条（节选）　因国家和本省重大战略调整、重大项目建设、行政区划调整或者经规划实施评估等确需修改的，应当经原审批机关同意后按照法定程序修改。
条件义务
-/
def check_c587b7d92cc5_13 : Clause := .duty "因国家和本省重大战略调整、重大项目建设、行政区划调整或者经规划实施评估等确需修改的" "" "经原审批机关同意后按照法定程序修改"
theorem rule_c587b7d92cc5_13 (f : Key → Fact) :
    evaluate check_c587b7d92cc5_13 f = .opposed ↔ Opposed check_c587b7d92cc5_13 f :=
  opposed_iff _ _
example : probes check_c587b7d92cc5_13 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《河南省实施《中华人民共和国城乡规划法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e9acf72914
原文节选
第三十七条（节选）　建设项目经审查符合规定要求的，城乡规划主管部门应当在法定期限内核发选址意见书。
条件义务
-/
def check_dfa23be1148e_37 : Clause := .duty "建设项目经审查符合规定要求的" "城乡规划主管部门" "在法定期限内核发选址意见书"
theorem rule_dfa23be1148e_37 (f : Key → Fact) :
    evaluate check_dfa23be1148e_37 f = .opposed ↔ Opposed check_dfa23be1148e_37 f :=
  opposed_iff _ _
example : probes check_dfa23be1148e_37 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《河南省实施《中华人民共和国城乡规划法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e9acf72914
原文节选
第三十九条（节选）　经审查符合规划要求的，城市、县人民政府城乡规划主管部门应当在法定期限内核发建设用地规划许可证。
条件义务
-/
def check_dfa23be1148e_39 : Clause := .duty "经审查符合规划要求的" "城市、县人民政府城乡规划主管部门" "在法定期限内核发建设用地规划许可证"
theorem rule_dfa23be1148e_39 (f : Key → Fact) :
    evaluate check_dfa23be1148e_39 f = .opposed ↔ Opposed check_dfa23be1148e_39 f :=
  opposed_iff _ _
example : probes check_dfa23be1148e_39 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《河南省实施《中华人民共和国城乡规划法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e9acf72914
原文节选
第四十条（节选）　经审查符合规划要求的，城市、县人民政府城乡规划主管部门应当在法定期限内核发建设用地规划许可证。
条件义务
-/
def check_dfa23be1148e_40 : Clause := .duty "经审查符合规划要求的" "城市、县人民政府城乡规划主管部门" "在法定期限内核发建设用地规划许可证"
theorem rule_dfa23be1148e_40 (f : Key → Fact) :
    evaluate check_dfa23be1148e_40 f = .opposed ↔ Opposed check_dfa23be1148e_40 f :=
  opposed_iff _ _
example : probes check_dfa23be1148e_40 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《河南省实施《中华人民共和国城乡规划法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e9acf72914
原文节选
第四十六条（节选）　经审查符合规划要求的，城市、县人民政府城乡规划主管部门应当在法定期限内核发乡村建设规划许可证。
条件义务
-/
def check_dfa23be1148e_46 : Clause := .duty "经审查符合规划要求的" "城市、县人民政府城乡规划主管部门" "在法定期限内核发乡村建设规划许可证"
theorem rule_dfa23be1148e_46 (f : Key → Fact) :
    evaluate check_dfa23be1148e_46 f = .opposed ↔ Opposed check_dfa23be1148e_46 f :=
  opposed_iff _ _
example : probes check_dfa23be1148e_46 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《河南省实施《中华人民共和国城乡规划法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e9acf72914
原文节选
第五十条（节选）　在城市、镇规划区内确需进行临时建设的，建设单位或者个人应当向城市、县人民政府城乡规划主管部门申请取得临时用地规划许可证和临时建设工程规划许可证。
条件义务
-/
def check_dfa23be1148e_50 : Clause := .duty "在城市、镇规划区内确需进行临时建设的" "建设单位或者个人" "向城市、县人民政府城乡规划主管部门申请取得临时用地规划许可证和临时建设工程规划许可证"
theorem rule_dfa23be1148e_50 (f : Key → Fact) :
    evaluate check_dfa23be1148e_50 f = .opposed ↔ Opposed check_dfa23be1148e_50 f :=
  opposed_iff _ _
example : probes check_dfa23be1148e_50 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《河南省实施《中华人民共和国城乡规划法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e9acf72914
原文节选
第五十一条（节选）　临时建设影响近期建设规划或者控制性详细规划的实施以及交通、市容、安全、文物保护的，不得批准。
条件禁止
-/
def check_dfa23be1148e_51 : Clause := .ban "临时建设影响近期建设规划或者控制性详细规划的实施以及交通、市容、安全、文物保护的" "" "批准"
theorem rule_dfa23be1148e_51 (f : Key → Fact) :
    evaluate check_dfa23be1148e_51 f = .opposed ↔ Opposed check_dfa23be1148e_51 f :=
  opposed_iff _ _
example : probes check_dfa23be1148e_51 =
    (.opposed, .aligned, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《河南省实施《中华人民共和国城乡规划法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e9acf72914
原文节选
第五十四条（节选）　当事人合法权益受到损害的，应当给予适当补偿。
条件义务
-/
def check_dfa23be1148e_54 : Clause := .duty "当事人合法权益受到损害的" "" "给予适当补偿"
theorem rule_dfa23be1148e_54 (f : Key → Fact) :
    evaluate check_dfa23be1148e_54 f = .opposed ↔ Opposed check_dfa23be1148e_54 f :=
  opposed_iff _ _
example : probes check_dfa23be1148e_54 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《河南省实施《中华人民共和国城乡规划法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e9acf72914
原文节选
第六十六条（节选）　上级人民政府或者城乡规划主管部门发现下级人民政府或者城乡规划主管部门违反城乡规划的，应当责令改正。
条件义务
-/
def check_dfa23be1148e_66 : Clause := .duty "上级人民政府或者城乡规划主管部门发现下级人民政府或者城乡规划主管部门违反城乡规划的" "" "责令改正"
theorem rule_dfa23be1148e_66 (f : Key → Fact) :
    evaluate check_dfa23be1148e_66 f = .opposed ↔ Opposed check_dfa23be1148e_66 f :=
  opposed_iff _ _
example : probes check_dfa23be1148e_66 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《河南省实施《中华人民共和国城市居民委员会组织法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a040f236ce5633
原文节选
第十四条（节选）　居民选举委员会成员或者其近亲属被提名为居民委员会成员候选人的，应当退出居民选举委员会。
条件义务
-/
def check_d2dd28b37cc8_14 : Clause := .duty "居民选举委员会成员或者其近亲属被提名为居民委员会成员候选人的" "" "退出居民选举委员会"
theorem rule_d2dd28b37cc8_14 (f : Key → Fact) :
    evaluate check_d2dd28b37cc8_14 f = .opposed ↔ Opposed check_d2dd28b37cc8_14 f :=
  opposed_iff _ _
example : probes check_d2dd28b37cc8_14 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《河南省实施《中华人民共和国城市居民委员会组织法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a040f236ce5633
原文节选
第三十六条（节选）　居务监督委员会在履行职责过程中发现有侵害群众利益等违纪违法行为的，应当向街道办事处或者不设区的市、市辖区的人民政府和监察机关反映。
条件义务
-/
def check_d2dd28b37cc8_36 : Clause := .duty "居务监督委员会在履行职责过程中发现有侵害群众利益等违纪违法行为的" "" "向街道办事处或者不设区的市、市辖区的人民政府和监察机关反映"
theorem rule_d2dd28b37cc8_36 (f : Key → Fact) :
    evaluate check_d2dd28b37cc8_36 f = .opposed ↔ Opposed check_d2dd28b37cc8_36 f :=
  opposed_iff _ _
example : probes check_d2dd28b37cc8_36 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《河南省实施《中华人民共和国归侨侨眷权益保护法》办法》
https://flk.npc.gov.cn/detail?id=ff808181857bca5e018594c9aabf3323
原文节选
第七条（节选）　华侨经批准来本省定居的，当地人民政府和有关部门应当按照国家有关规定妥善安置。
条件义务
-/
def check_89606e9ec8ea_7 : Clause := .duty "华侨经批准来本省定居的" "当地人民政府和有关部门" "按照国家有关规定妥善安置"
theorem rule_89606e9ec8ea_7 (f : Key → Fact) :
    evaluate check_89606e9ec8ea_7 f = .opposed ↔ Opposed check_89606e9ec8ea_7 f :=
  opposed_iff _ _
example : probes check_89606e9ec8ea_7 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《河南省实施《中华人民共和国归侨侨眷权益保护法》办法》
https://flk.npc.gov.cn/detail?id=ff808181857bca5e018594c9aabf3323
原文节选
第十四条（节选）　依法征收、征用、拆迁归侨、侨眷私有房屋的，征收、征用或者建设单位应当按照国家和本省的有关规定给予相应补偿和优先安置。
条件义务
-/
def check_89606e9ec8ea_14 : Clause := .duty "依法征收、征用、拆迁归侨、侨眷私有房屋的" "征收、征用或者建设单位" "按照国家和本省的有关规定给予相应补偿和优先安置"
theorem rule_89606e9ec8ea_14 (f : Key → Fact) :
    evaluate check_89606e9ec8ea_14 f = .opposed ↔ Opposed check_89606e9ec8ea_14 f :=
  opposed_iff _ _
example : probes check_89606e9ec8ea_14 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《河南省实施《中华人民共和国归侨侨眷权益保护法》办法》
https://flk.npc.gov.cn/detail?id=ff808181857bca5e018594c9aabf3323
原文节选
第二十一条（节选）　归侨、侨眷的给据邮件丢失、损毁、内件短少的，邮政部门应当依法采取补救措施或者赔偿。
条件义务
-/
def check_89606e9ec8ea_21 : Clause := .duty "归侨、侨眷的给据邮件丢失、损毁、内件短少的" "邮政部门" "依法采取补救措施或者赔偿"
theorem rule_89606e9ec8ea_21 (f : Key → Fact) :
    evaluate check_89606e9ec8ea_21 f = .opposed ↔ Opposed check_89606e9ec8ea_21 f :=
  opposed_iff _ _
example : probes check_89606e9ec8ea_21 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《河南省实施《中华人民共和国归侨侨眷权益保护法》办法》
https://flk.npc.gov.cn/detail?id=ff808181857bca5e018594c9aabf3323
原文节选
第二十四条（节选）　归侨、侨眷职工经批准出境定居的，任何组织或者个人不得损害其合法权益。
条件禁止
-/
def check_89606e9ec8ea_24 : Clause := .ban "归侨、侨眷职工经批准出境定居的" "任何组织或者个人" "损害其合法权益"
theorem rule_89606e9ec8ea_24 (f : Key → Fact) :
    evaluate check_89606e9ec8ea_24 f = .opposed ↔ Opposed check_89606e9ec8ea_24 f :=
  opposed_iff _ _
example : probes check_89606e9ec8ea_24 =
    (.opposed, .aligned, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《河南省实施《中华人民共和国招标投标法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127dc981f1b61
原文节选
第十五条（节选）　拟采用自行招标、邀请招标的，应当以书面形式说明理由。
条件义务
-/
def check_25a91bd07b24_15 : Clause := .duty "拟采用自行招标、邀请招标的" "" "以书面形式说明理由"
theorem rule_25a91bd07b24_15 (f : Key → Fact) :
    evaluate check_25a91bd07b24_15 f = .opposed ↔ Opposed check_25a91bd07b24_15 f :=
  opposed_iff _ _
example : probes check_25a91bd07b24_15 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《河南省实施《中华人民共和国招标投标法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127dc981f1b61
原文节选
第十八条（节选）　招标代理机构超越代理权限给招标人造成损失的，应当依法承担赔偿责任。
条件义务
-/
def check_25a91bd07b24_18 : Clause := .duty "招标代理机构超越代理权限给招标人造成损失的" "" "依法承担赔偿责任"
theorem rule_25a91bd07b24_18 (f : Key → Fact) :
    evaluate check_25a91bd07b24_18 f = .opposed ↔ Opposed check_25a91bd07b24_18 f :=
  opposed_iff _ _
example : probes check_25a91bd07b24_18 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《河南省实施《中华人民共和国招标投标法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127dc981f1b61
原文节选
第二十一条（节选）　省发展计划部门应当按照适度竞争、受众分布合理、经济方便的原则指定招标公告发布媒介，并予以公告。
并列义务
-/
def check_25a91bd07b24_21 : Clause := .both "省发展计划部门" "按照适度竞争、受众分布合理、经济方便的原则指定招标公告发布媒介" "予以公告"
theorem rule_25a91bd07b24_21 (f : Key → Fact) :
    evaluate check_25a91bd07b24_21 f = .opposed ↔ Opposed check_25a91bd07b24_21 f :=
  opposed_iff _ _
example : probes check_25a91bd07b24_21 =
    (.aligned, .opposed, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《河南省实施《中华人民共和国招标投标法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127dc981f1b61
原文节选
第二十三条（节选）　招标人对潜在投标人实行资格预审的，应当将资格预审条件、标准、淘汰方法、拟选定的投标人的数量载入资格预审文件或在招标公告中载明。
条件义务
-/
def check_25a91bd07b24_23 : Clause := .duty "招标人对潜在投标人实行资格预审的" "" "将资格预审条件、标准、淘汰方法、拟选定的投标人的数量载入资格预审文件或在招标公告中载明"
theorem rule_25a91bd07b24_23 (f : Key → Fact) :
    evaluate check_25a91bd07b24_23 f = .opposed ↔ Opposed check_25a91bd07b24_23 f :=
  opposed_iff _ _
example : probes check_25a91bd07b24_23 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《河南省实施《中华人民共和国招标投标法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127dc981f1b61
原文节选
第三十条（节选）　招标人发放招标文件或者资格预审文件收费的，不得超出编制和印刷该文件的成本。
条件禁止
-/
def check_25a91bd07b24_30 : Clause := .ban "招标人发放招标文件或者资格预审文件收费的" "" "超出编制和印刷该文件的成本"
theorem rule_25a91bd07b24_30 (f : Key → Fact) :
    evaluate check_25a91bd07b24_30 f = .opposed ↔ Opposed check_25a91bd07b24_30 f :=
  opposed_iff _ _
example : probes check_25a91bd07b24_30 =
    (.opposed, .aligned, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《河南省实施《中华人民共和国招标投标法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127dc981f1b61
原文节选
第三十一条（节选）　投标人对招标文件有疑问的，应当在提交投标文件截止时间十七日前向招标人提出。
条件义务
-/
def check_25a91bd07b24_31 : Clause := .duty "投标人对招标文件有疑问的" "" "在提交投标文件截止时间十七日前向招标人提出"
theorem rule_25a91bd07b24_31 (f : Key → Fact) :
    evaluate check_25a91bd07b24_31 f = .opposed ↔ Opposed check_25a91bd07b24_31 f :=
  opposed_iff _ _
example : probes check_25a91bd07b24_31 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《河南省实施《中华人民共和国招标投标法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127dc981f1b61
原文节选
第三十五条（节选）　施工单位和建设监理单位之间存在隶属关系的，不得同时参与同一建设工程的投标。
条件禁止
-/
def check_25a91bd07b24_35 : Clause := .ban "施工单位和建设监理单位之间存在隶属关系的" "" "同时参与同一建设工程的投标"
theorem rule_25a91bd07b24_35 (f : Key → Fact) :
    evaluate check_25a91bd07b24_35 f = .opposed ↔ Opposed check_25a91bd07b24_35 f :=
  opposed_iff _ _
example : probes check_25a91bd07b24_35 =
    (.opposed, .aligned, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《河南省实施《中华人民共和国文物保护法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128508f17104c
原文节选
第四十九条（节选）　国内新闻单位对考古发掘现场进行专题类拍摄或者电视直播的，应当经省文物行政部门批准。
条件义务
-/
def check_25ba3f7da0ea_49 : Clause := .duty "国内新闻单位对考古发掘现场进行专题类拍摄或者电视直播的" "" "经省文物行政部门批准"
theorem rule_25ba3f7da0ea_49 (f : Key → Fact) :
    evaluate check_25ba3f7da0ea_49 f = .opposed ↔ Opposed check_25ba3f7da0ea_49 f :=
  opposed_iff _ _
example : probes check_25ba3f7da0ea_49 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《河南省实施《中华人民共和国文物保护法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128508f17104c
原文节选
第五十条（节选）　文物保护单位有门票收入的，应当将门票收入的百分之二十以上专门用于文物的修缮和保养。
条件义务
-/
def check_25ba3f7da0ea_50 : Clause := .duty "文物保护单位有门票收入的" "" "将门票收入的百分之二十以上专门用于文物的修缮和保养"
theorem rule_25ba3f7da0ea_50 (f : Key → Fact) :
    evaluate check_25ba3f7da0ea_50 f = .opposed ↔ Opposed check_25ba3f7da0ea_50 f :=
  opposed_iff _ _
example : probes check_25ba3f7da0ea_50 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《河南省实施《中华人民共和国村民委员会组织法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a040f988c7031e
原文节选
第十三条（节选）　村民选举委员会成员或者其近亲属被提名为村民委员会成员候选人的，应当退出村民选举委员会。
条件义务
-/
def check_d0c5150030bb_13 : Clause := .duty "村民选举委员会成员或者其近亲属被提名为村民委员会成员候选人的" "" "退出村民选举委员会"
theorem rule_d0c5150030bb_13 (f : Key → Fact) :
    evaluate check_d0c5150030bb_13 f = .opposed ↔ Opposed check_d0c5150030bb_13 f :=
  opposed_iff _ _
example : probes check_d0c5150030bb_13 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《河南省实施《中华人民共和国森林法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a040dd640a52ae
原文节选
第六条（节选）　已经确权发证的，不得重复核发林权证书。
条件禁止
-/
def check_e22dfacb51db_6 : Clause := .ban "已经确权发证的" "" "重复核发林权证书"
theorem rule_e22dfacb51db_6 (f : Key → Fact) :
    evaluate check_e22dfacb51db_6 f = .opposed ↔ Opposed check_e22dfacb51db_6 f :=
  opposed_iff _ _
example : probes check_e22dfacb51db_6 =
    (.opposed, .aligned, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《河南省实施《中华人民共和国森林法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a040dd640a52ae
原文节选
第十五条（节选）　利用森林资源开展旅游等经营活动的，应当经设区的市人民政府林业主管部门批准。
条件义务
-/
def check_e22dfacb51db_15 : Clause := .duty "利用森林资源开展旅游等经营活动的" "" "经设区的市人民政府林业主管部门批准"
theorem rule_e22dfacb51db_15 (f : Key → Fact) :
    evaluate check_e22dfacb51db_15 f = .opposed ↔ Opposed check_e22dfacb51db_15 f :=
  opposed_iff _ _
example : probes check_e22dfacb51db_15 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《河南省实施《中华人民共和国森林法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a040dd640a52ae
原文节选
第二十二条（节选）　凡调运森林植物的种子、苗木、繁殖材料以及国家和省规定的其他应施检疫的森林植物、植物产品的，应当按照国务院《植物检疫条例》等有关法律、法规的规定检疫。
条件义务
-/
def check_e22dfacb51db_22 : Clause := .duty "凡调运森林植物的种子、苗木、繁殖材料以及国家和省规定的其他应施检疫的森林植物、植物产品的" "" "按照国务院《植物检疫条例》等有关法律、法规的规定检疫"
theorem rule_e22dfacb51db_22 (f : Key → Fact) :
    evaluate check_e22dfacb51db_22 f = .opposed ↔ Opposed check_e22dfacb51db_22 f :=
  opposed_iff _ _
example : probes check_e22dfacb51db_22 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《河南省实施《中华人民共和国森林法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a040dd640a52ae
原文节选
第三十二条（节选）　县级以上人民政府林业主管部门应当加强监督，并具体负责检查验收。
并列义务
-/
def check_e22dfacb51db_32 : Clause := .both "县级以上人民政府林业主管部门" "加强监督" "具体负责检查验收"
theorem rule_e22dfacb51db_32 (f : Key → Fact) :
    evaluate check_e22dfacb51db_32 f = .opposed ↔ Opposed check_e22dfacb51db_32 f :=
  opposed_iff _ _
example : probes check_e22dfacb51db_32 =
    (.aligned, .opposed, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《河南省实施《中华人民共和国残疾人保障法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161283cfc5d7c72
原文节选
第三十七条（节选）　对已建成未达到无障碍建设要求的，应当逐步进行无障碍改造。
条件义务
-/
def check_69a281abd2c7_37 : Clause := .duty "对已建成未达到无障碍建设要求的" "" "逐步进行无障碍改造"
theorem rule_69a281abd2c7_37 (f : Key → Fact) :
    evaluate check_69a281abd2c7_37 f = .opposed ↔ Opposed check_69a281abd2c7_37 f :=
  opposed_iff _ _
example : probes check_69a281abd2c7_37 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《河南省实施《中华人民共和国水土保持法》办法》
https://flk.npc.gov.cn/detail?id=ff8081817a332fe2017a37ebeb9806c5
原文节选
第二十九条（节选）　开办生产建设项目或者从事其他生产建设活动造成水土流失的，应当进行治理。
条件义务
-/
def check_2b68b592b27e_29 : Clause := .duty "开办生产建设项目或者从事其他生产建设活动造成水土流失的" "" "进行治理"
theorem rule_2b68b592b27e_29 (f : Key → Fact) :
    evaluate check_2b68b592b27e_29 f = .opposed ↔ Opposed check_2b68b592b27e_29 f :=
  opposed_iff _ _
example : probes check_2b68b592b27e_29 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《河南省实施《中华人民共和国水法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a040df6e1c46af
原文节选
第二十七条（节选）　在河道管理范围内进行采砂活动的，必须按照国家有关规定向有管辖权的水行政主管部门申请办理采砂许可证。
条件义务
-/
def check_3241d34b8d9a_27 : Clause := .duty "在河道管理范围内进行采砂活动的" "" "按照国家有关规定向有管辖权的水行政主管部门申请办理采砂许可证"
theorem rule_3241d34b8d9a_27 (f : Key → Fact) :
    evaluate check_3241d34b8d9a_27 f = .opposed ↔ Opposed check_3241d34b8d9a_27 f :=
  opposed_iff _ _
example : probes check_3241d34b8d9a_27 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《河南省实施《中华人民共和国水法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a040df6e1c46af
原文节选
第三十二条（节选）　建设单位未向审批部门提交取水许可申请的书面审查意见及经审定的建设项目水资源论证报告书的，审批部门不得批准该建设项目。
条件禁止
-/
def check_3241d34b8d9a_32 : Clause := .ban "建设单位未向审批部门提交取水许可申请的书面审查意见及经审定的建设项目水资源论证报告书的" "审批部门" "批准该建设项目"
theorem rule_3241d34b8d9a_32 (f : Key → Fact) :
    evaluate check_3241d34b8d9a_32 f = .opposed ↔ Opposed check_3241d34b8d9a_32 f :=
  opposed_iff _ _
example : probes check_3241d34b8d9a_32 =
    (.opposed, .aligned, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《河南省实施《中华人民共和国矿山安全法》办法》
https://flk.npc.gov.cn/detail?id=ff8081818e750bc6018f03c580384ef0
原文节选
第十二条（节选）　未经验收或验收不合格的，矿山企业不得投入生产。
条件禁止
-/
def check_6ecc53321c72_12 : Clause := .ban "未经验收或验收不合格的" "矿山企业" "投入生产"
theorem rule_6ecc53321c72_12 (f : Key → Fact) :
    evaluate check_6ecc53321c72_12 f = .opposed ↔ Opposed check_6ecc53321c72_12 f :=
  opposed_iff _ _
example : probes check_6ecc53321c72_12 =
    (.opposed, .aligned, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《河南省实施《中华人民共和国种子法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161284e0f340cc3
原文节选
第十五条（节选）　种子经营者调运或者批量邮寄种子出县境的，应当附有种子质量检验证明和植物检疫证。
条件义务
-/
def check_58f859f8a158_15 : Clause := .duty "种子经营者调运或者批量邮寄种子出县境的" "" "附有种子质量检验证明和植物检疫证"
theorem rule_58f859f8a158_15 (f : Key → Fact) :
    evaluate check_58f859f8a158_15 f = .opposed ↔ Opposed check_58f859f8a158_15 f :=
  opposed_iff _ _
example : probes check_58f859f8a158_15 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《河南省实施《中华人民共和国种子法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161284e0f340cc3
原文节选
第二十一条（节选）　种子使用者因种子质量问题遭受损失的，出售种子的经营者应当予以赔偿。
条件义务
-/
def check_58f859f8a158_21 : Clause := .duty "种子使用者因种子质量问题遭受损失的" "出售种子的经营者" "予以赔偿"
theorem rule_58f859f8a158_21 (f : Key → Fact) :
    evaluate check_58f859f8a158_21 f = .opposed ↔ Opposed check_58f859f8a158_21 f :=
  opposed_iff _ _
example : probes check_58f859f8a158_21 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《河南省实施《中华人民共和国野生动物保护法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a040debfcc7efe
原文节选
第十五条（节选）　凡因自卫而击伤、击毙野生动物的，应当报当地野生动物主管部门调查处理。
条件义务
-/
def check_e509b97f3bfb_15 : Clause := .duty "凡因自卫而击伤、击毙野生动物的" "" "报当地野生动物主管部门调查处理"
theorem rule_e509b97f3bfb_15 (f : Key → Fact) :
    evaluate check_e509b97f3bfb_15 f = .opposed ↔ Opposed check_e509b97f3bfb_15 f :=
  opposed_iff _ _
example : probes check_e509b97f3bfb_15 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《河南省实施《中华人民共和国野生动物保护法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a040debfcc7efe
原文节选
第二十条（节选）　人工繁育省重点保护野生动物和有重要生态、科学、社会价值的陆生野生动物的，应当持有县（市、区）野生动物主管部门核发的人工繁育许可证。
条件义务
-/
def check_e509b97f3bfb_20 : Clause := .duty "人工繁育省重点保护野生动物和有重要生态、科学、社会价值的陆生野生动物的" "" "持有县（市、区）野生动物主管部门核发的人工繁育许可证"
theorem rule_e509b97f3bfb_20 (f : Key → Fact) :
    evaluate check_e509b97f3bfb_20 f = .opposed ↔ Opposed check_e509b97f3bfb_20 f :=
  opposed_iff _ _
example : probes check_e509b97f3bfb_20 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《河南省实施《中华人民共和国野生动物保护法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a040debfcc7efe
原文节选
第二十二条（节选）　出售、利用有重要生态、科学、社会价值的陆生野生动物和省重点保护野生动物及其制品的，应当提供狩猎、人工繁育、进出口等合法来源证明。
条件义务
-/
def check_e509b97f3bfb_22 : Clause := .duty "出售、利用有重要生态、科学、社会价值的陆生野生动物和省重点保护野生动物及其制品的" "" "提供狩猎、人工繁育、进出口等合法来源证明"
theorem rule_e509b97f3bfb_22 (f : Key → Fact) :
    evaluate check_e509b97f3bfb_22 f = .opposed ↔ Opposed check_e509b97f3bfb_22 f :=
  opposed_iff _ _
example : probes check_e509b97f3bfb_22 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《河南省实施《中华人民共和国野生动物保护法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a040debfcc7efe
原文节选
第二十三条（节选）　运输、携带、寄递有重要生态、科学、社会价值的陆生野生动物和省重点保护野生动物及其制品出县境的，应当持有狩猎、人工繁育、进出口等合法来源证明或者专用标识。
条件义务
-/
def check_e509b97f3bfb_23 : Clause := .duty "运输、携带、寄递有重要生态、科学、社会价值的陆生野生动物和省重点保护野生动物及其制品出县境的" "" "持有狩猎、人工繁育、进出口等合法来源证明或者专用标识"
theorem rule_e509b97f3bfb_23 (f : Key → Fact) :
    evaluate check_e509b97f3bfb_23 f = .opposed ↔ Opposed check_e509b97f3bfb_23 f :=
  opposed_iff _ _
example : probes check_e509b97f3bfb_23 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《河南省实施《中华人民共和国黄河保护法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a040dfd8d852e6
原文节选
第三十七条（节选）　未经审查同意的，建设单位不得开工建设。
条件禁止
-/
def check_4cc19201a494_37 : Clause := .ban "未经审查同意的" "建设单位" "开工建设"
theorem rule_4cc19201a494_37 (f : Key → Fact) :
    evaluate check_4cc19201a494_37 f = .opposed ↔ Opposed check_4cc19201a494_37 f :=
  opposed_iff _ _
example : probes check_4cc19201a494_37 =
    (.opposed, .aligned, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《河南省实施《矿产资源法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161283e24b97da1
原文节选
第五条（节选）　从事矿产资源勘查和开采的，必须符合规定的资质条件。
条件义务
-/
def check_82a48a07c49f_5 : Clause := .duty "从事矿产资源勘查和开采的" "" "符合规定的资质条件"
theorem rule_82a48a07c49f_5 (f : Key → Fact) :
    evaluate check_82a48a07c49f_5 f = .opposed ↔ Opposed check_82a48a07c49f_5 f :=
  opposed_iff _ _
example : probes check_82a48a07c49f_5 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《河南省少数民族权益保障条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612839545578ce
原文节选
第二十四条（节选）　税务机关对第二十三条所列企业纳税确有困难的，应当按照税收法律、法规的有关规定给予减税、免税。
条件义务
-/
def check_07f843d22685_24 : Clause := .duty "税务机关对第二十三条所列企业纳税确有困难的" "" "按照税收法律、法规的有关规定给予减税、免税"
theorem rule_07f843d22685_24 (f : Key → Fact) :
    evaluate check_07f843d22685_24 f = .opposed ↔ Opposed check_07f843d22685_24 f :=
  opposed_iff _ _
example : probes check_07f843d22685_24 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《河南省少数民族权益保障条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612839545578ce
原文节选
第四十五条（节选）　对少数民族中有伊斯兰教丧葬习俗的，应当予以尊重。
条件义务
-/
def check_07f843d22685_45 : Clause := .duty "对少数民族中有伊斯兰教丧葬习俗的" "" "予以尊重"
theorem rule_07f843d22685_45 (f : Key → Fact) :
    evaluate check_07f843d22685_45 f = .opposed ↔ Opposed check_07f843d22685_45 f :=
  opposed_iff _ _
example : probes check_07f843d22685_45 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《河南省就业促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd63e019b4e0e73e90eb0
原文节选
第三十二条（节选）　登记失业人员应当及时向公共就业服务机构说明就业、失业状况，并积极参加公共就业服务机构组织的职业介绍、就业培训等活动。
并列义务
-/
def check_c4e74e50d9c5_32 : Clause := .both "登记失业人员" "及时向公共就业服务机构说明就业、失业状况" "积极参加公共就业服务机构组织的职业介绍、就业培训等活动"
theorem rule_c4e74e50d9c5_32 (f : Key → Fact) :
    evaluate check_c4e74e50d9c5_32 f = .opposed ↔ Opposed check_c4e74e50d9c5_32 f :=
  opposed_iff _ _
example : probes check_c4e74e50d9c5_32 =
    (.aligned, .opposed, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《河南省工会条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760192ace302a7004c
原文节选
第三十四条（节选）　企业、事业单位、社会组织逾期未拨缴或者未足额拨缴工会经费的，应当及时、足额补缴。
条件义务
-/
def check_7ed7c9915be5_34 : Clause := .duty "企业、事业单位、社会组织逾期未拨缴或者未足额拨缴工会经费的" "" "及时、足额补缴"
theorem rule_7ed7c9915be5_34 (f : Key → Fact) :
    evaluate check_7ed7c9915be5_34 f = .opposed ↔ Opposed check_7ed7c9915be5_34 f :=
  opposed_iff _ _
example : probes check_7ed7c9915be5_34 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《河南省工伤保险条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a040fd57680354
原文节选
第二十七条（节选）　职工在两个以上用人单位同时就业的，各用人单位应当分别为职工缴纳工伤保险费。
条件义务
-/
def check_8c347c7af640_27 : Clause := .duty "职工在两个以上用人单位同时就业的" "各用人单位" "分别为职工缴纳工伤保险费"
theorem rule_8c347c7af640_27 (f : Key → Fact) :
    evaluate check_8c347c7af640_27 f = .opposed ↔ Opposed check_8c347c7af640_27 f :=
  opposed_iff _ _
example : probes check_8c347c7af640_27 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《河南省工伤保险条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a040fd57680354
原文节选
第四十八条（节选）　社会保险经办机构应当与工伤保险医疗机构、康复机构和辅助器具配置机构签订服务协议，并及时向社会公布服务协议机构名单。
并列义务
-/
def check_8c347c7af640_48 : Clause := .both "社会保险经办机构" "与工伤保险医疗机构、康复机构和辅助器具配置机构签订服务协议" "及时向社会公布服务协议机构名单"
theorem rule_8c347c7af640_48 (f : Key → Fact) :
    evaluate check_8c347c7af640_48 f = .opposed ↔ Opposed check_8c347c7af640_48 f :=
  opposed_iff _ _
example : probes check_8c347c7af640_48 =
    (.aligned, .opposed, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《河南省广播电视管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612834f46674ff
原文节选
第二十一条（节选）　确需变更的，应当报原审批机关批准。
条件义务
-/
def check_ea0cb3dc4372_21 : Clause := .duty "确需变更的" "" "报原审批机关批准"
theorem rule_ea0cb3dc4372_21 (f : Key → Fact) :
    evaluate check_ea0cb3dc4372_21 f = .opposed ↔ Opposed check_ea0cb3dc4372_21 f :=
  opposed_iff _ _
example : probes check_ea0cb3dc4372_21 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《河南省广播电视管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612834f46674ff
原文节选
第三十一条（节选）　确需更换或延迟原定节目的，应当预告。
条件义务
-/
def check_ea0cb3dc4372_31 : Clause := .duty "确需更换或延迟原定节目的" "" "预告"
theorem rule_ea0cb3dc4372_31 (f : Key → Fact) :
    evaluate check_ea0cb3dc4372_31 f = .opposed ↔ Opposed check_ea0cb3dc4372_31 f :=
  opposed_iff _ _
example : probes check_ea0cb3dc4372_31 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《河南省建筑市场管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819b5e2525019b67e5c3b0247c
原文节选
第二十五条（节选）　施工单位应当接受监理单位的监理，并按照要求提供相关资料。
并列义务
-/
def check_7e283fb819b8_25 : Clause := .both "施工单位" "接受监理单位的监理" "按照要求提供相关资料"
theorem rule_7e283fb819b8_25 (f : Key → Fact) :
    evaluate check_7e283fb819b8_25 f = .opposed ↔ Opposed check_7e283fb819b8_25 f :=
  opposed_iff _ _
example : probes check_7e283fb819b8_25 =
    (.aligned, .opposed, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《河南省建筑市场管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819b5e2525019b67e5c3b0247c
原文节选
第二十六条（节选）　进入施工现场的建筑材料、建筑构配件、设备和工程实体依法需要检测的，应当委托具有相应资质的检测机构进行质量检测。
条件义务
-/
def check_7e283fb819b8_26 : Clause := .duty "进入施工现场的建筑材料、建筑构配件、设备和工程实体依法需要检测的" "" "委托具有相应资质的检测机构进行质量检测"
theorem rule_7e283fb819b8_26 (f : Key → Fact) :
    evaluate check_7e283fb819b8_26 f = .opposed ↔ Opposed check_7e283fb819b8_26 f :=
  opposed_iff _ _
example : probes check_7e283fb819b8_26 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

end LocalLaw.Supplement

import LocalLaw.Branches

/- 只核对以句号或分号结束的所引分句，规范空格及换行。未逐条人工复核。
Branch 各字段依次为模式、条件、主体、第一行为、第二行为。d 表示应当，b 表示不得。
条件为空时不额外设条件。主体为空时按原文上下文核实主体。对同一事件逐项提供是否发生的证据。
前四例依次为两行为皆有、仅第一项、仅第二项、两项皆无。单项模型忽略第二行为。
后四例为行为均未知、主体不适用、主体待核和条件不满足。未单列条件时最后一例复用仅第二项的情形。
主体资格、未写入该分句的上下文、例外、行为内部细节与法律后果均由外部核实。
-/

namespace LocalLaw.Supplement
open LocalLaw.Branches

/- 《海口市人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=ff8081818e750aac018eeee414760f85
原文节选
第五十一条（节选）　在有关的专门委员会会议上口头答复的，有关的专门委员会应当将答复质询案情况向主席团报告。
分句条件义务
-/
def check_7088bbed4a44_51 : Branch := ⟨.d, "在有关的专门委员会会议上口头答复的", "有关的专门委员会", "将答复质询案情况向主席团报告", ""⟩
theorem rule_7088bbed4a44_51 (e) :
    evaluate check_7088bbed4a44_51 e = .opposed ↔ Violated check_7088bbed4a44_51 e :=
  conflict_iff _ _
example : tests check_7088bbed4a44_51 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《海口市养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd40176888b79460748
原文节选
第二十七条（节选）　从事犬只养殖、销售、诊疗、美容、培训、寄养等经营活动以及开办犬类收容救助场所的，应当符合有关法律、法规的规定，并报公安机关备案。
条件下的两项义务
-/
def check_46551f9efa12_27 : Branch := ⟨.dd, "从事犬只养殖、销售、诊疗、美容、培训、寄养等经营活动以及开办犬类收容救助场所的", "", "符合有关法律、法规的规定", "报公安机关备案"⟩
theorem rule_46551f9efa12_27 (e) :
    evaluate check_46551f9efa12_27 e = .opposed ↔ Violated check_46551f9efa12_27 e :=
  conflict_iff _ _
example : tests check_46551f9efa12_27 =
    (.aligned, .opposed, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《海口市出租汽车客运管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161286f96962dba
原文节选
第二十条（节选）　经营者与驾驶员约定采取运营任务承包方式的，应当签订运营任务承包合同，并根据市交通部门制定的运营承包收费指导标准确定承包费额。
条件下的两项义务
-/
def check_eb2336caf7cb_20 : Branch := ⟨.dd, "经营者与驾驶员约定采取运营任务承包方式的", "", "签订运营任务承包合同", "根据市交通部门制定的运营承包收费指导标准确定承包费额"⟩
theorem rule_eb2336caf7cb_20 (e) :
    evaluate check_eb2336caf7cb_20 e = .opposed ↔ Violated check_eb2336caf7cb_20 e :=
  conflict_iff _ _
example : tests check_eb2336caf7cb_20 =
    (.aligned, .opposed, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《海口市出租汽车客运管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161286f96962dba
原文节选
第二十八条（节选）　法定计量检定机构以外的任何单位或个人不得擅自拆动计价器铅封，不得在计价器本体上私自加装附属装置、开关或者连接线。
两项禁止
-/
def check_eb2336caf7cb_28 : Branch := ⟨.bb, "", "法定计量检定机构以外的任何单位或个人", "擅自拆动计价器铅封", "在计价器本体上私自加装附属装置、开关或者连接线"⟩
theorem rule_eb2336caf7cb_28 (e) :
    evaluate check_eb2336caf7cb_28 e = .opposed ↔ Violated check_eb2336caf7cb_28 e :=
  conflict_iff _ _
example : tests check_eb2336caf7cb_28 =
    (.opposed, .opposed, .opposed, .aligned, .actionPending, .outside, .scopePending, .opposed) := by rfl

/- 《海口市历史文化名城保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819150458d0191b300e82363e3
原文节选
第三十一条（节选）　对历史建筑进行外部修缮装饰、添加设施以及改变历史建筑的结构或者使用性质的，应当经市住房和城乡建设行政主管部门会同市旅游和文化行政主管部门批准，并依照规定办理相关手续。
条件下的两项义务
-/
def check_606fdc3be4c2_31 : Branch := ⟨.dd, "对历史建筑进行外部修缮装饰、添加设施以及改变历史建筑的结构或者使用性质的", "", "经市住房和城乡建设行政主管部门会同市旅游和文化行政主管部门批准", "依照规定办理相关手续"⟩
theorem rule_606fdc3be4c2_31 (e) :
    evaluate check_606fdc3be4c2_31 e = .opposed ↔ Violated check_606fdc3be4c2_31 e :=
  conflict_iff _ _
example : tests check_606fdc3be4c2_31 =
    (.aligned, .opposed, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《海口市古树名木保护管理规定》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280f85814ff1
原文节选
第十七条（节选）　市古树名木行政主管部门对移植申请进行审查时，必须就移植方案的可行性组织召开专家论证会或听证会，并在法定期限内作出批准决定或报请本级、上级人民政府批准；
条件下的两项义务
-/
def check_d1ddec3364b8_17 : Branch := ⟨.dd, "市古树名木行政主管部门对移植申请进行审查时", "", "就移植方案的可行性组织召开专家论证会或听证会", "在法定期限内作出批准决定或报请本级、上级人民政府批准"⟩
theorem rule_d1ddec3364b8_17 (e) :
    evaluate check_d1ddec3364b8_17 e = .opposed ↔ Violated check_d1ddec3364b8_17 e :=
  conflict_iff _ _
example : tests check_d1ddec3364b8_17 =
    (.aligned, .opposed, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《海口市噪声污染防治办法》
https://flk.npc.gov.cn/detail?id=ff808181927f12760193ddd9d9650db7
原文节选
第二十条（节选）　劝阻、调解无效的，应当及时向负有社会生活噪声污染防治监督管理职责的部门报告并协助处理。
分句条件义务
-/
def check_c6b1965e2153_20 : Branch := ⟨.d, "劝阻、调解无效的", "", "及时向负有社会生活噪声污染防治监督管理职责的部门报告并协助处理", ""⟩
theorem rule_c6b1965e2153_20 (e) :
    evaluate check_c6b1965e2153_20 e = .opposed ↔ Violated check_c6b1965e2153_20 e :=
  conflict_iff _ _
example : tests check_c6b1965e2153_20 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《海口市城乡规划条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280def044e5f
原文节选
第四十条（节选）　转让国有土地使用权涉及转让方应承担的市政基础设施和公共服务设施等实施义务的，应当在转让合同中明确上述义务的承担者，并不得改变规划确定的市政基础设施和公共服务设施等的使用性质和方式。
条件下的义务与禁止
-/
def check_bfbbf9ab7d58_40 : Branch := ⟨.db, "转让国有土地使用权涉及转让方应承担的市政基础设施和公共服务设施等实施义务的", "", "在转让合同中明确上述义务的承担者", "改变规划确定的市政基础设施和公共服务设施等的使用性质和方式"⟩
theorem rule_bfbbf9ab7d58_40 (e) :
    evaluate check_bfbbf9ab7d58_40 e = .opposed ↔ Violated check_bfbbf9ab7d58_40 e :=
  conflict_iff _ _
example : tests check_bfbbf9ab7d58_40 =
    (.opposed, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《海口市城乡规划条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280def044e5f
原文节选
第四十二条（节选）　需要重新出让的，城乡规划主管部门应当重新提供规划条件；
分句条件义务
-/
def check_bfbbf9ab7d58_42 : Branch := ⟨.d, "需要重新出让的", "城乡规划主管部门", "重新提供规划条件", ""⟩
theorem rule_bfbbf9ab7d58_42 (e) :
    evaluate check_bfbbf9ab7d58_42 e = .opposed ↔ Violated check_bfbbf9ab7d58_42 e :=
  conflict_iff _ _
example : tests check_bfbbf9ab7d58_42 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《海口市城乡规划条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280def044e5f
原文节选
第五十四条（节选）　建设工程未经规划核实或者未通过规划核实的，建设单位或者个人不得组织竣工验收，不得交付使用。
条件下的两项禁止
-/
def check_bfbbf9ab7d58_54 : Branch := ⟨.bb, "建设工程未经规划核实或者未通过规划核实的", "建设单位或者个人", "组织竣工验收", "交付使用"⟩
theorem rule_bfbbf9ab7d58_54 (e) :
    evaluate check_bfbbf9ab7d58_54 e = .opposed ↔ Violated check_bfbbf9ab7d58_54 e :=
  conflict_iff _ _
example : tests check_bfbbf9ab7d58_54 =
    (.opposed, .opposed, .opposed, .aligned, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《海口市城乡规划条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280def044e5f
原文节选
第五十六条（节选）　确需变更的，建设单位或者个人应当向建设工程规划许可证或者乡村建设规划许可证的发证机关提出书面申请；
分句条件义务
-/
def check_bfbbf9ab7d58_56 : Branch := ⟨.d, "确需变更的", "建设单位或者个人", "向建设工程规划许可证或者乡村建设规划许可证的发证机关提出书面申请", ""⟩
theorem rule_bfbbf9ab7d58_56 (e) :
    evaluate check_bfbbf9ab7d58_56 e = .opposed ↔ Violated check_bfbbf9ab7d58_56 e :=
  conflict_iff _ _
example : tests check_bfbbf9ab7d58_56 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《海口市城乡规划条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280def044e5f
原文节选
第六十条（节选）　确需修改城市、主城区以外的镇、特定地区总体规划的，组织编制机关应当对原规划的实施情况进行总结，并向原审批机关报告；
条件下的两项义务
-/
def check_bfbbf9ab7d58_60 : Branch := ⟨.dd, "确需修改城市、主城区以外的镇、特定地区总体规划的", "组织编制机关", "对原规划的实施情况进行总结", "向原审批机关报告"⟩
theorem rule_bfbbf9ab7d58_60 (e) :
    evaluate check_bfbbf9ab7d58_60 e = .opposed ↔ Violated check_bfbbf9ab7d58_60 e :=
  conflict_iff _ _
example : tests check_bfbbf9ab7d58_60 =
    (.aligned, .opposed, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《海口市城市公共交通客运管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161286cff4f2b5e
原文节选
第三十四条（节选）　无法安排的，应当按照原价退还车票款。
分句条件义务
-/
def check_11d0d8697cc2_34 : Branch := ⟨.d, "无法安排的", "", "按照原价退还车票款", ""⟩
theorem rule_11d0d8697cc2_34 (e) :
    evaluate check_11d0d8697cc2_34 e = .opposed ↔ Violated check_11d0d8697cc2_34 e :=
  conflict_iff _ _
example : tests check_11d0d8697cc2_34 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《海口市城市容貌管理若干规定》
https://flk.npc.gov.cn/detail?id=ff808181844232f7018489f794e0198c
原文节选
第十条（节选）　已有架空管线不符合城市容貌标准的，管线所有人或者管理人应当按照城市容貌管理要求进行整治，逐步改造入地或者采取隐蔽措施。
分句条件义务
-/
def check_383742da7f32_10 : Branch := ⟨.d, "已有架空管线不符合城市容貌标准的", "管线所有人或者管理人", "按照城市容貌管理要求进行整治，逐步改造入地或者采取隐蔽措施", ""⟩
theorem rule_383742da7f32_10 (e) :
    evaluate check_383742da7f32_10 e = .opposed ↔ Violated check_383742da7f32_10 e :=
  conflict_iff _ _
example : tests check_383742da7f32_10 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《海口市城市管理综合行政执法条例》
https://flk.npc.gov.cn/detail?id=ff8081817e8f99c0017e96678ebd42a3
原文节选
第十五条（节选）　未取得行政执法证的，不得从事综合执法活动。
分句条件禁止
-/
def check_d98fb19957b8_15 : Branch := ⟨.b, "未取得行政执法证的", "", "从事综合执法活动", ""⟩
theorem rule_d98fb19957b8_15 (e) :
    evaluate check_d98fb19957b8_15 e = .opposed ↔ Violated check_d98fb19957b8_15 e :=
  conflict_iff _ _
example : tests check_d98fb19957b8_15 =
    (.opposed, .opposed, .aligned, .aligned, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《海口市城市管理综合行政执法条例》
https://flk.npc.gov.cn/detail?id=ff8081817e8f99c0017e96678ebd42a3
原文节选
第十九条（节选）　综合执法部门在作出行政处罚决定之前，应当告知当事人拟作出的行政处罚内容及事实、理由、依据，并告知当事人依法享有的陈述、申辩、要求听证等权利。
条件下的两项义务
-/
def check_d98fb19957b8_19 : Branch := ⟨.dd, "综合执法部门在作出行政处罚决定之前", "", "告知当事人拟作出的行政处罚内容及事实、理由、依据", "告知当事人依法享有的陈述、申辩、要求听证等权利"⟩
theorem rule_d98fb19957b8_19 (e) :
    evaluate check_d98fb19957b8_19 e = .opposed ↔ Violated check_d98fb19957b8_19 e :=
  conflict_iff _ _
example : tests check_d98fb19957b8_19 =
    (.aligned, .opposed, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《海口市城市管理综合行政执法条例》
https://flk.npc.gov.cn/detail?id=ff8081817e8f99c0017e96678ebd42a3
原文节选
第二十条（节选）　当事人拒绝签名、盖章或者不在现场的，应当由无利害关系的见证人签名或者盖章；
分句条件义务
-/
def check_d98fb19957b8_20 : Branch := ⟨.d, "当事人拒绝签名、盖章或者不在现场的", "", "由无利害关系的见证人签名或者盖章", ""⟩
theorem rule_d98fb19957b8_20 (e) :
    evaluate check_d98fb19957b8_20 e = .opposed ↔ Violated check_d98fb19957b8_20 e :=
  conflict_iff _ _
example : tests check_d98fb19957b8_20 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《海口市城市管理综合行政执法条例》
https://flk.npc.gov.cn/detail?id=ff8081817e8f99c0017e96678ebd42a3
原文节选
第二十七条（节选）　当事人拒绝接收或者无法直接送交当事人的，应当依照《中华人民共和国民事诉讼法》的有关规定送达。
分句条件义务
-/
def check_d98fb19957b8_27 : Branch := ⟨.d, "当事人拒绝接收或者无法直接送交当事人的", "", "依照《中华人民共和国民事诉讼法》的有关规定送达", ""⟩
theorem rule_d98fb19957b8_27 (e) :
    evaluate check_d98fb19957b8_27 e = .opposed ↔ Violated check_d98fb19957b8_27 e :=
  conflict_iff _ _
example : tests check_d98fb19957b8_27 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《海口市城镇园林绿化条例》
https://flk.npc.gov.cn/detail?id=ff8081817d99878a017dbd74d8076093
原文节选
第二十一条（节选）　任何单位和个人不得擅自改变城镇绿地和绿化规划用地的使用性质，不得改变绿化规划用地的地形、地貌、水体和植被。
两项禁止
-/
def check_3b0caa63b752_21 : Branch := ⟨.bb, "", "任何单位和个人", "擅自改变城镇绿地和绿化规划用地的使用性质", "改变绿化规划用地的地形、地貌、水体和植被"⟩
theorem rule_3b0caa63b752_21 (e) :
    evaluate check_3b0caa63b752_21 e = .opposed ↔ Violated check_3b0caa63b752_21 e :=
  conflict_iff _ _
example : tests check_3b0caa63b752_21 =
    (.opposed, .opposed, .opposed, .aligned, .actionPending, .outside, .scopePending, .opposed) := by rfl

/- 《海口市城镇园林绿化条例》
https://flk.npc.gov.cn/detail?id=ff8081817d99878a017dbd74d8076093
原文节选
第二十九条（节选）　建设单位和施工单位应当对施工现场内的树木、绿地以及绿化设施等进行严格保护，不得损坏。
义务与禁止
-/
def check_3b0caa63b752_29 : Branch := ⟨.db, "", "建设单位和施工单位", "对施工现场内的树木、绿地以及绿化设施等进行严格保护", "损坏"⟩
theorem rule_3b0caa63b752_29 (e) :
    evaluate check_3b0caa63b752_29 e = .opposed ↔ Violated check_3b0caa63b752_29 e :=
  conflict_iff _ _
example : tests check_3b0caa63b752_29 =
    (.opposed, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .opposed) := by rfl

/- 《海口市市政设施管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd494019b5180b0fd53c1
原文节选
第十五条（节选）　新建、扩建、改建城市道路时，道路建设单位应当按照规划、技术规范要求为地下管线建设管廊、管沟或者预埋管道，避免重复开挖路面。
分句条件义务
-/
def check_49e1a0e23cd7_15 : Branch := ⟨.d, "新建、扩建、改建城市道路时", "道路建设单位", "按照规划、技术规范要求为地下管线建设管廊、管沟或者预埋管道，避免重复开挖路面", ""⟩
theorem rule_49e1a0e23cd7_15 (e) :
    evaluate check_49e1a0e23cd7_15 e = .opposed ↔ Violated check_49e1a0e23cd7_15 e :=
  conflict_iff _ _
example : tests check_49e1a0e23cd7_15 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《海口市市政设施管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd494019b5180b0fd53c1
原文节选
第二十四条（节选）　公民、法人和其他组织查阅、利用市政设施信息、资料时，应当遵守国家有关保密规定，并办理相关手续。
条件下的两项义务
-/
def check_49e1a0e23cd7_24 : Branch := ⟨.dd, "公民、法人和其他组织查阅、利用市政设施信息、资料时", "", "遵守国家有关保密规定", "办理相关手续"⟩
theorem rule_49e1a0e23cd7_24 (e) :
    evaluate check_49e1a0e23cd7_24 e = .opposed ↔ Violated check_49e1a0e23cd7_24 e :=
  conflict_iff _ _
example : tests check_49e1a0e23cd7_24 =
    (.aligned, .opposed, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《海口市市政设施管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd494019b5180b0fd53c1
原文节选
第三十四条（节选）　挖掘施工可能影响地下管线或者其他设施安全的，应当立即停止施工，并报有关部门协商一致后再行施工；
条件下的两项义务
-/
def check_49e1a0e23cd7_34 : Branch := ⟨.dd, "挖掘施工可能影响地下管线或者其他设施安全的", "", "立即停止施工", "报有关部门协商一致后再行施工"⟩
theorem rule_49e1a0e23cd7_34 (e) :
    evaluate check_49e1a0e23cd7_34 e = .opposed ↔ Violated check_49e1a0e23cd7_34 e :=
  conflict_iff _ _
example : tests check_49e1a0e23cd7_34 =
    (.aligned, .opposed, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《海口市市政设施管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd494019b5180b0fd53c1
原文节选
第四十四条（节选）　车辆、船只通过桥涵时，必须按标志牌的规定行驶，遵守限载、限高、限宽、限速等规定。
分句条件义务
-/
def check_49e1a0e23cd7_44 : Branch := ⟨.d, "车辆、船只通过桥涵时", "", "按标志牌的规定行驶，遵守限载、限高、限宽、限速等规定", ""⟩
theorem rule_49e1a0e23cd7_44 (e) :
    evaluate check_49e1a0e23cd7_44 e = .opposed ↔ Violated check_49e1a0e23cd7_44 e :=
  conflict_iff _ _
example : tests check_49e1a0e23cd7_44 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《海口市市政设施管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd494019b5180b0fd53c1
原文节选
第四十八条（节选）　新建、扩建、改建城市道路时，建设单位应当同时配套建设道路照明设施，并与主体工程同时交付使用。
条件下的两项义务
-/
def check_49e1a0e23cd7_48 : Branch := ⟨.dd, "新建、扩建、改建城市道路时", "建设单位", "同时配套建设道路照明设施", "与主体工程同时交付使用"⟩
theorem rule_49e1a0e23cd7_48 (e) :
    evaluate check_49e1a0e23cd7_48 e = .opposed ↔ Violated check_49e1a0e23cd7_48 e :=
  conflict_iff _ _
example : tests check_49e1a0e23cd7_48 =
    (.aligned, .opposed, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《海口市志愿服务条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96a292396016b9d32f674292e
原文节选
第二十条（节选）　未经志愿者、志愿服务对象本人同意，志愿服务组织不得公开或者泄露其有关信息，不得利用其有关信息进行商业交易或者营利活动。
条件下的两项禁止
-/
def check_fd2b0c6a2d57_20 : Branch := ⟨.bb, "未经志愿者、志愿服务对象本人同意", "志愿服务组织", "公开或者泄露其有关信息", "利用其有关信息进行商业交易或者营利活动"⟩
theorem rule_fd2b0c6a2d57_20 (e) :
    evaluate check_fd2b0c6a2d57_20 e = .opposed ↔ Violated check_fd2b0c6a2d57_20 e :=
  conflict_iff _ _
example : tests check_fd2b0c6a2d57_20 =
    (.opposed, .opposed, .opposed, .aligned, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《海口市房地产中介服务管理办法》
https://flk.npc.gov.cn/detail?id=ff8081818b1e3847018b26a28b4e15b7
原文节选
第八条（节选）　房地产中介服务机构设立房地产中介服务分支机构的，其分支机构应当有固定服务场所，并有符合开展业务需要的专业人员。
条件下的两项义务
-/
def check_30a32e3b248e_8 : Branch := ⟨.dd, "房地产中介服务机构设立房地产中介服务分支机构的", "其分支机构", "有固定服务场所", "有符合开展业务需要的专业人员"⟩
theorem rule_30a32e3b248e_8 (e) :
    evaluate check_30a32e3b248e_8 e = .opposed ↔ Violated check_30a32e3b248e_8 e :=
  conflict_iff _ _
example : tests check_30a32e3b248e_8 =
    (.aligned, .opposed, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《海口市房屋安全管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280da8374e18
原文节选
第八条（节选）　新建房屋在交付使用前，建设单位应当向受让人提交房屋质量保证书、房屋使用说明书以及其他有关文件，明确告知受让人房屋的基本情况、设计使用年限、性能指标、装修限度、使用与维护保养要求、保修范围和期限等事项。
分句条件义务
-/
def check_60382a2061a4_8 : Branch := ⟨.d, "新建房屋在交付使用前", "建设单位", "向受让人提交房屋质量保证书、房屋使用说明书以及其他有关文件，明确告知受让人房屋的基本情况、设计使用年限、性能指标、装修限度、使用与维护保养要求、保修范围和期限等事项", ""⟩
theorem rule_60382a2061a4_8 (e) :
    evaluate check_60382a2061a4_8 e = .opposed ↔ Violated check_60382a2061a4_8 e :=
  conflict_iff _ _
example : tests check_60382a2061a4_8 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《海口市房屋安全管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280da8374e18
原文节选
第二十二条（节选）　进行房屋安全鉴定时，有关单位或者个人应当协助、配合，不得阻挠、干扰鉴定人员的正常鉴定活动。
条件下的义务与禁止
-/
def check_60382a2061a4_22 : Branch := ⟨.db, "进行房屋安全鉴定时", "有关单位或者个人", "协助、配合", "阻挠、干扰鉴定人员的正常鉴定活动"⟩
theorem rule_60382a2061a4_22 (e) :
    evaluate check_60382a2061a4_22 e = .opposed ↔ Violated check_60382a2061a4_22 e :=
  conflict_iff _ _
example : tests check_60382a2061a4_22 =
    (.opposed, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《海口市房屋安全管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280da8374e18
原文节选
第二十四条（节选）　任何单位和个人不得干涉依法鉴定的结果，不得伪造、变造鉴定报告。
两项禁止
-/
def check_60382a2061a4_24 : Branch := ⟨.bb, "", "任何单位和个人", "干涉依法鉴定的结果", "伪造、变造鉴定报告"⟩
theorem rule_60382a2061a4_24 (e) :
    evaluate check_60382a2061a4_24 e = .opposed ↔ Violated check_60382a2061a4_24 e :=
  conflict_iff _ _
example : tests check_60382a2061a4_24 =
    (.opposed, .opposed, .opposed, .aligned, .actionPending, .outside, .scopePending, .opposed) := by rfl

/- 《海口市房屋安全管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280da8374e18
原文节选
第四十条（节选）　建设单位办理房屋预（销）售和权属登记时，应当向市房屋行政管理部门出具该项目已经实施白蚁预防处理的证明文件，包括预防合同和市白蚁防治管理机构出具的监督意见。
分句条件义务
-/
def check_60382a2061a4_40 : Branch := ⟨.d, "建设单位办理房屋预（销）售和权属登记时", "", "向市房屋行政管理部门出具该项目已经实施白蚁预防处理的证明文件，包括预防合同和市白蚁防治管理机构出具的监督意见", ""⟩
theorem rule_60382a2061a4_40 (e) :
    evaluate check_60382a2061a4_40 e = .opposed ↔ Violated check_60382a2061a4_40 e :=
  conflict_iff _ _
example : tests check_60382a2061a4_40 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《海口市房屋安全管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280da8374e18
原文节选
第四十七条（节选）　发现重大安全隐患的，应当及时向区人民政府和市房屋行政管理部门报告。
分句条件义务
-/
def check_60382a2061a4_47 : Branch := ⟨.d, "发现重大安全隐患的", "", "及时向区人民政府和市房屋行政管理部门报告", ""⟩
theorem rule_60382a2061a4_47 (e) :
    evaluate check_60382a2061a4_47 e = .opposed ↔ Violated check_60382a2061a4_47 e :=
  conflict_iff _ _
example : tests check_60382a2061a4_47 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《海口市扬尘污染防治办法》
https://flk.npc.gov.cn/detail?id=ff8081817fd9834101803a66ab424a23
原文节选
第二十一条（节选）　超过三个月的，应当进行绿化、铺装或者遮盖。
分句条件义务
-/
def check_11e05a88ce23_21 : Branch := ⟨.d, "超过三个月的", "", "进行绿化、铺装或者遮盖", ""⟩
theorem rule_11e05a88ce23_21 (e) :
    evaluate check_11e05a88ce23_21 e = .opposed ↔ Violated check_11e05a88ce23_21 e :=
  conflict_iff _ _
example : tests check_11e05a88ce23_21 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《海口市民办教育促进和管理办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281f706860e5
原文节选
第十五条（节选）　民办学校学生入学后提出退学的，学校应当按照有关行政主管部门的规定，办理退学、退费手续。
分句条件义务
-/
def check_039f9bb9df6c_15 : Branch := ⟨.d, "民办学校学生入学后提出退学的", "学校", "按照有关行政主管部门的规定，办理退学、退费手续", ""⟩
theorem rule_039f9bb9df6c_15 (e) :
    evaluate check_039f9bb9df6c_15 e = .opposed ↔ Violated check_039f9bb9df6c_15 e :=
  conflict_iff _ _
example : tests check_039f9bb9df6c_15 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《海口市民办教育促进和管理办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281f706860e5
原文节选
第十八条（节选）　市、区教育行政部门与民办学校签订承担义务教育任务委托协议的，应当根据接受义务教育学生的数量和当地实施义务教育的公办学校生均教育经费标准，拨付相应的教育经费。
分句条件义务
-/
def check_039f9bb9df6c_18 : Branch := ⟨.d, "市、区教育行政部门与民办学校签订承担义务教育任务委托协议的", "", "根据接受义务教育学生的数量和当地实施义务教育的公办学校生均教育经费标准，拨付相应的教育经费", ""⟩
theorem rule_039f9bb9df6c_18 (e) :
    evaluate check_039f9bb9df6c_18 e = .opposed ↔ Violated check_039f9bb9df6c_18 e :=
  conflict_iff _ _
example : tests check_039f9bb9df6c_18 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《海口市法律援助若干规定》
https://flk.npc.gov.cn/detail?id=ff8081818e750bc6018ee4e22b49310e
原文节选
第九条（节选）　对可能被判处死刑的，应当指派具有五年以上相关执业经历的律师担任辩护人。
分句条件义务
-/
def check_bae2b395882f_9 : Branch := ⟨.d, "对可能被判处死刑的", "", "指派具有五年以上相关执业经历的律师担任辩护人", ""⟩
theorem rule_bae2b395882f_9 (e) :
    evaluate check_bae2b395882f_9 e = .opposed ↔ Violated check_bae2b395882f_9 e :=
  conflict_iff _ _
example : tests check_bae2b395882f_9 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《海口市湾长制规定》
https://flk.npc.gov.cn/detail?id=2c90e5b96c128b4c016dece86b434c0f
原文节选
第十四条（节选）　对不能解决或者制止的，应当按规定履行报告职责，并协助有关行政管理部门依法处理。
条件下的两项义务
-/
def check_cf4085c03796_14 : Branch := ⟨.dd, "对不能解决或者制止的", "", "按规定履行报告职责", "协助有关行政管理部门依法处理"⟩
theorem rule_cf4085c03796_14 (e) :
    evaluate check_cf4085c03796_14 e = .opposed ↔ Violated check_cf4085c03796_14 e :=
  conflict_iff _ _
example : tests check_cf4085c03796_14 =
    (.aligned, .opposed, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《海口市湿地保护若干规定》
https://flk.npc.gov.cn/detail?id=2c90e5b965c6ae130166af766e670880
原文节选
第十条（节选）　市、区人民政府及有关行政管理部门应当严格执行湿地保护规划，不得违反规划批准建设项目或者其他开发建设活动。
义务与禁止
-/
def check_0ce9a4b9a5e4_10 : Branch := ⟨.db, "", "市、区人民政府及有关行政管理部门", "严格执行湿地保护规划", "违反规划批准建设项目或者其他开发建设活动"⟩
theorem rule_0ce9a4b9a5e4_10 (e) :
    evaluate check_0ce9a4b9a5e4_10 e = .opposed ↔ Violated check_0ce9a4b9a5e4_10 e :=
  conflict_iff _ _
example : tests check_0ce9a4b9a5e4_10 =
    (.opposed, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .opposed) := by rfl

/- 《海口市爱国卫生管理办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127fd35d13e3d
原文节选
第三十二条（节选）　对不听劝阻的，应当及时报告城市管理执法部门依法予以处理。
分句条件义务
-/
def check_6b5b02c7cf71_32 : Branch := ⟨.d, "对不听劝阻的", "", "及时报告城市管理执法部门依法予以处理", ""⟩
theorem rule_6b5b02c7cf71_32 (e) :
    evaluate check_6b5b02c7cf71_32 e = .opposed ↔ Violated check_6b5b02c7cf71_32 e :=
  conflict_iff _ _
example : tests check_6b5b02c7cf71_32 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《海口市生活垃圾分类管理办法》
https://flk.npc.gov.cn/detail?id=ff8081817fd9862501803a6cf17258e3
原文节选
第二十三条（节选）　拒不改正的，应当向所在地的街道办事处或者镇人民政府报告；
分句条件义务
-/
def check_3275fa3ccb9d_23 : Branch := ⟨.d, "拒不改正的", "", "向所在地的街道办事处或者镇人民政府报告", ""⟩
theorem rule_3275fa3ccb9d_23 (e) :
    evaluate check_3275fa3ccb9d_23 e = .opposed ↔ Violated check_3275fa3ccb9d_23 e :=
  conflict_iff _ _
example : tests check_3275fa3ccb9d_23 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《海口市电梯安全管理若干规定》
https://flk.npc.gov.cn/detail?id=2c90e5b96214c501016304dbea9d2693
原文节选
第二十条（节选）　发现电梯存在严重事故隐患的，应当及时告知电梯使用管理单位，并立即报告质监部门。
条件下的两项义务
-/
def check_fd313632330b_20 : Branch := ⟨.dd, "发现电梯存在严重事故隐患的", "", "及时告知电梯使用管理单位", "立即报告质监部门"⟩
theorem rule_fd313632330b_20 (e) :
    evaluate check_fd313632330b_20 e = .opposed ↔ Violated check_fd313632330b_20 e :=
  conflict_iff _ _
example : tests check_fd313632330b_20 =
    (.aligned, .opposed, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《海口市社区居民委员会服务场所建设保障办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280c62144ce2
原文节选
第八条（节选）　老城区和已建成居住小区的社区居委会服务场所尚未建设或者建筑面积达不到标准的，市、区人民政府应当将辖区内闲置的行政事业单位国有房产优先安排给社区居委会作为服务场所使用；
分句条件义务
-/
def check_55762765ede7_8 : Branch := ⟨.d, "老城区和已建成居住小区的社区居委会服务场所尚未建设或者建筑面积达不到标准的", "市、区人民政府", "将辖区内闲置的行政事业单位国有房产优先安排给社区居委会作为服务场所使用", ""⟩
theorem rule_55762765ede7_8 (e) :
    evaluate check_55762765ede7_8 e = .opposed ↔ Violated check_55762765ede7_8 e :=
  conflict_iff _ _
example : tests check_55762765ede7_8 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《海口市社区居民委员会服务场所建设保障办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280c62144ce2
原文节选
第十三条（节选）　国有建设用地使用权出让合同约定配建社区居委会服务场所的，建设单位应当按照《城市居住区规划设计规范》的要求和本办法第七条的标准，将社区居委会服务场所的建设纳入建设工程规划设计方案。
分句条件义务
-/
def check_55762765ede7_13 : Branch := ⟨.d, "国有建设用地使用权出让合同约定配建社区居委会服务场所的", "建设单位", "按照《城市居住区规划设计规范》的要求和本办法第七条的标准，将社区居委会服务场所的建设纳入建设工程规划设计方案", ""⟩
theorem rule_55762765ede7_13 (e) :
    evaluate check_55762765ede7_13 e = .opposed ↔ Violated check_55762765ede7_13 e :=
  conflict_iff _ _
example : tests check_55762765ede7_13 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

end LocalLaw.Supplement

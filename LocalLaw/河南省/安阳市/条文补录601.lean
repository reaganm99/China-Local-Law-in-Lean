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

/- 《安阳市城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a08e04ed106d1e
原文节选
第十九条（节选）　任何单位和个人不得在街道两侧的树木、地面、电力设施、照明设施、建筑物、构筑物或者其他设施上涂写、刻画，不得擅自张贴、悬挂宣传品或者标语。
两项禁止
-/
def check_9c84fe52b9f0_19 : Branch := ⟨.bb, "", "任何单位和个人", "在街道两侧的树木、地面、电力设施、照明设施、建筑物、构筑物或者其他设施上涂写、刻画", "擅自张贴、悬挂宣传品或者标语"⟩
theorem rule_9c84fe52b9f0_19 (e) :
    evaluate check_9c84fe52b9f0_19 e = .opposed ↔ Violated check_9c84fe52b9f0_19 e :=
  conflict_iff _ _
example : tests check_9c84fe52b9f0_19 =
    (.opposed, .opposed, .opposed, .aligned, .actionPending, .outside, .scopePending, .opposed) := by rfl

/- 《安阳市城市更新条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72aa4019a6b6259626488
原文节选
第三十七条（节选）　确需改变的，应当按照程序重新报请审查。
分句条件义务
-/
def check_5c2b80da91fe_37 : Branch := ⟨.d, "确需改变的", "", "按照程序重新报请审查", ""⟩
theorem rule_5c2b80da91fe_37 (e) :
    evaluate check_5c2b80da91fe_37 e = .opposed ↔ Violated check_5c2b80da91fe_37 e :=
  conflict_iff _ _
example : tests check_5c2b80da91fe_37 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《安阳市城市管理综合执法条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128270cd669bb
原文节选
第十二条（节选）　城管执法部门与其他行政管理部门因职责权限或者其他事项发生争议的，应当协商解决；
分句条件义务
-/
def check_075d1a84ec31_12 : Branch := ⟨.d, "城管执法部门与其他行政管理部门因职责权限或者其他事项发生争议的", "", "协商解决", ""⟩
theorem rule_075d1a84ec31_12 (e) :
    evaluate check_075d1a84ec31_12 e = .opposed ↔ Violated check_075d1a84ec31_12 e :=
  conflict_iff _ _
example : tests check_075d1a84ec31_12 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《安阳市城市管理综合执法条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128270cd669bb
原文节选
第二十一条（节选）　城管执法人员不得以利诱、欺诈、胁迫、暴力等非法手段收集证据，不得伪造、隐匿证据。
两项禁止
-/
def check_075d1a84ec31_21 : Branch := ⟨.bb, "", "城管执法人员", "以利诱、欺诈、胁迫、暴力等非法手段收集证据", "伪造、隐匿证据"⟩
theorem rule_075d1a84ec31_21 (e) :
    evaluate check_075d1a84ec31_21 e = .opposed ↔ Violated check_075d1a84ec31_21 e :=
  conflict_iff _ _
example : tests check_075d1a84ec31_21 =
    (.opposed, .opposed, .opposed, .aligned, .actionPending, .outside, .scopePending, .opposed) := by rfl

/- 《安阳市城市管理综合执法条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128270cd669bb
原文节选
第二十四条（节选）　违法施工行为纠正后，应当在二十四小时内书面通知供电、供水企业恢复供电、供水。
分句条件义务
-/
def check_075d1a84ec31_24 : Branch := ⟨.d, "违法施工行为纠正后", "", "在二十四小时内书面通知供电、供水企业恢复供电、供水", ""⟩
theorem rule_075d1a84ec31_24 (e) :
    evaluate check_075d1a84ec31_24 e = .opposed ↔ Violated check_075d1a84ec31_24 e :=
  conflict_iff _ _
example : tests check_075d1a84ec31_24 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《安阳市城市管理综合执法条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128270cd669bb
原文节选
第二十六条（节选）　解除查封、扣押的，应当及时作出解除决定，并立即退还财物；
条件下的两项义务
-/
def check_075d1a84ec31_26 : Branch := ⟨.dd, "解除查封、扣押的", "", "及时作出解除决定", "立即退还财物"⟩
theorem rule_075d1a84ec31_26 (e) :
    evaluate check_075d1a84ec31_26 e = .opposed ↔ Violated check_075d1a84ec31_26 e :=
  conflict_iff _ _
example : tests check_075d1a84ec31_26 =
    (.aligned, .opposed, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《安阳市城市管理综合执法条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128270cd669bb
原文节选
第二十七条（节选）　当事人要求退还财物的，城管执法部门应当立即退还。
分句条件义务
-/
def check_075d1a84ec31_27 : Branch := ⟨.d, "当事人要求退还财物的", "城管执法部门", "立即退还", ""⟩
theorem rule_075d1a84ec31_27 (e) :
    evaluate check_075d1a84ec31_27 e = .opposed ↔ Violated check_075d1a84ec31_27 e :=
  conflict_iff _ _
example : tests check_075d1a84ec31_27 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《安阳市城市管理综合执法条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128270cd669bb
原文节选
第三十二条（节选）　城管执法部门不得下达或者变相下达行政处罚指标，不得损毁、使用、截留、私分罚没财物。
两项禁止
-/
def check_075d1a84ec31_32 : Branch := ⟨.bb, "", "城管执法部门", "下达或者变相下达行政处罚指标", "损毁、使用、截留、私分罚没财物"⟩
theorem rule_075d1a84ec31_32 (e) :
    evaluate check_075d1a84ec31_32 e = .opposed ↔ Violated check_075d1a84ec31_32 e :=
  conflict_iff _ _
example : tests check_075d1a84ec31_32 =
    (.opposed, .opposed, .opposed, .aligned, .actionPending, .outside, .scopePending, .opposed) := by rfl

/- 《安阳市小型生产经营场所消防安全管理条例》
https://flk.npc.gov.cn/detail?id=ff80818190734f1d0190b3e647342087
原文节选
第十三条（节选）　多家小型生产经营场所合用同一建筑物或者相对集中的，应当确定专门人员对共用的疏散通道、安全出口、建筑消防设施和消防车通道等进行统一管理；
分句条件义务
-/
def check_ed58b16a7439_13 : Branch := ⟨.d, "多家小型生产经营场所合用同一建筑物或者相对集中的", "", "确定专门人员对共用的疏散通道、安全出口、建筑消防设施和消防车通道等进行统一管理", ""⟩
theorem rule_ed58b16a7439_13 (e) :
    evaluate check_ed58b16a7439_13 e = .opposed ↔ Violated check_ed58b16a7439_13 e :=
  conflict_iff _ _
example : tests check_ed58b16a7439_13 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《安阳市小型生产经营场所消防安全管理条例》
https://flk.npc.gov.cn/detail?id=ff80818190734f1d0190b3e647342087
原文节选
第十五条（节选）　设置防护装置的，应当留有消防应急逃生窗口。
分句条件义务
-/
def check_ed58b16a7439_15 : Branch := ⟨.d, "设置防护装置的", "", "留有消防应急逃生窗口", ""⟩
theorem rule_ed58b16a7439_15 (e) :
    evaluate check_ed58b16a7439_15 e = .opposed ↔ Violated check_ed58b16a7439_15 e :=
  conflict_iff _ _
example : tests check_ed58b16a7439_15 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《安阳市小型生产经营场所消防安全管理条例》
https://flk.npc.gov.cn/detail?id=ff80818190734f1d0190b3e647342087
原文节选
第二十五条（节选）　公安派出所在监督检查中发现小型生产经营场所存在消防违法行为的，应当依法责令改正，逾期不改正的依法移交相关部门处理；
分句条件义务
-/
def check_ed58b16a7439_25 : Branch := ⟨.d, "公安派出所在监督检查中发现小型生产经营场所存在消防违法行为的", "", "依法责令改正，逾期不改正的依法移交相关部门处理", ""⟩
theorem rule_ed58b16a7439_25 (e) :
    evaluate check_ed58b16a7439_25 e = .opposed ↔ Violated check_ed58b16a7439_25 e :=
  conflict_iff _ _
example : tests check_ed58b16a7439_25 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《安阳市小型生产经营场所消防安全管理条例》
https://flk.npc.gov.cn/detail?id=ff80818190734f1d0190b3e647342087
原文节选
第二十六条（节选）　发现存在重大火灾隐患的，应当报告上级人民政府依法处理。
分句条件义务
-/
def check_ed58b16a7439_26 : Branch := ⟨.d, "发现存在重大火灾隐患的", "", "报告上级人民政府依法处理", ""⟩
theorem rule_ed58b16a7439_26 (e) :
    evaluate check_ed58b16a7439_26 e = .opposed ↔ Violated check_ed58b16a7439_26 e :=
  conflict_iff _ _
example : tests check_ed58b16a7439_26 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《安阳市政务服务条例》
https://flk.npc.gov.cn/detail?id=ff8081817d4c44ae017d508f53830c27
原文节选
第二十一条（节选）　提供节假日、周末加班服务的，应当按照规定给予相应补助或者补休。
分句条件义务
-/
def check_d835a1b409e5_21 : Branch := ⟨.d, "提供节假日、周末加班服务的", "", "按照规定给予相应补助或者补休", ""⟩
theorem rule_d835a1b409e5_21 (e) :
    evaluate check_d835a1b409e5_21 e = .opposed ↔ Violated check_d835a1b409e5_21 e :=
  conflict_iff _ _
example : tests check_d835a1b409e5_21 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《安阳市政务服务条例》
https://flk.npc.gov.cn/detail?id=ff8081817d4c44ae017d508f53830c27
原文节选
第二十三条（节选）　政务服务有关部门、综合政务服务机构不得要求申请人提交办事服务指南之外的其他材料，不得要求申请人重复提供同一份材料。
两项禁止
-/
def check_d835a1b409e5_23 : Branch := ⟨.bb, "", "政务服务有关部门、综合政务服务机构", "要求申请人提交办事服务指南之外的其他材料", "要求申请人重复提供同一份材料"⟩
theorem rule_d835a1b409e5_23 (e) :
    evaluate check_d835a1b409e5_23 e = .opposed ↔ Violated check_d835a1b409e5_23 e :=
  conflict_iff _ _
example : tests check_d835a1b409e5_23 =
    (.opposed, .opposed, .opposed, .aligned, .actionPending, .outside, .scopePending, .opposed) := by rfl

/- 《安阳市政务服务条例》
https://flk.npc.gov.cn/detail?id=ff8081817d4c44ae017d508f53830c27
原文节选
第三十条（节选）　没有依据的，政务服务有关部门不得以任何形式要求申请人委托中介服务机构开展技术审查、论证、评估、评价、检验、检测、鉴证、鉴定、证明、咨询、试验等中介服务；
分句条件禁止
-/
def check_d835a1b409e5_30 : Branch := ⟨.b, "没有依据的", "政务服务有关部门", "以任何形式要求申请人委托中介服务机构开展技术审查、论证、评估、评价、检验、检测、鉴证、鉴定、证明、咨询、试验等中介服务", ""⟩
theorem rule_d835a1b409e5_30 (e) :
    evaluate check_d835a1b409e5_30 e = .opposed ↔ Violated check_d835a1b409e5_30 e :=
  conflict_iff _ _
example : tests check_d835a1b409e5_30 =
    (.opposed, .opposed, .aligned, .aligned, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《安阳市政务服务条例》
https://flk.npc.gov.cn/detail?id=ff8081817d4c44ae017d508f53830c27
原文节选
第三十八条（节选）　依法对申请材料进行实质性审核的，应当在承诺期限内完成审核并作出书面决定。
分句条件义务
-/
def check_d835a1b409e5_38 : Branch := ⟨.d, "依法对申请材料进行实质性审核的", "", "在承诺期限内完成审核并作出书面决定", ""⟩
theorem rule_d835a1b409e5_38 (e) :
    evaluate check_d835a1b409e5_38 e = .opposed ↔ Violated check_d835a1b409e5_38 e :=
  conflict_iff _ _
example : tests check_d835a1b409e5_38 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《安阳市林州红旗渠保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a08e062cc36d39
原文节选
第二十条（节选）　发生或者可能发生危及红旗渠安全的突发事件时，红旗渠保护管理机构应当立即采取必要的控制措施，并同时向县级以上地方人民政府和省级文物主管部门报告。
条件下的两项义务
-/
def check_b7491f1d1ecf_20 : Branch := ⟨.dd, "发生或者可能发生危及红旗渠安全的突发事件时", "红旗渠保护管理机构", "立即采取必要的控制措施", "同时向县级以上地方人民政府和省级文物主管部门报告"⟩
theorem rule_b7491f1d1ecf_20 (e) :
    evaluate check_b7491f1d1ecf_20 e = .opposed ↔ Violated check_b7491f1d1ecf_20 e :=
  conflict_iff _ _
example : tests check_b7491f1d1ecf_20 =
    (.aligned, .opposed, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《安阳市海绵城市建设管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819150415e01919803bfc95465
原文节选
第十一条（节选）　涉及水资源开发、利用、保护的，应当按照要求开展水资源论证工作。
分句条件义务
-/
def check_91f45789c93e_11 : Branch := ⟨.d, "涉及水资源开发、利用、保护的", "", "按照要求开展水资源论证工作", ""⟩
theorem rule_91f45789c93e_11 (e) :
    evaluate check_91f45789c93e_11 e = .opposed ↔ Violated check_91f45789c93e_11 e :=
  conflict_iff _ _
example : tests check_91f45789c93e_11 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《安阳市海绵城市建设管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819150415e01919803bfc95465
原文节选
第十四条（节选）　开展河床、护坡整治作业时，应当采用促进水生态修复的技术措施改善水环境质量；
分句条件义务
-/
def check_91f45789c93e_14 : Branch := ⟨.d, "开展河床、护坡整治作业时", "", "采用促进水生态修复的技术措施改善水环境质量", ""⟩
theorem rule_91f45789c93e_14 (e) :
    evaluate check_91f45789c93e_14 e = .opposed ↔ Violated check_91f45789c93e_14 e :=
  conflict_iff _ _
example : tests check_91f45789c93e_14 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《安阳市社会治理促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818364d9f601838308c8214d8a
原文节选
第二十五条（节选）　发现违禁物品的，应当按照有关规定采取安全措施，及时报告相关主管部门和公安机关。
分句条件义务
-/
def check_04113739a785_25 : Branch := ⟨.d, "发现违禁物品的", "", "按照有关规定采取安全措施，及时报告相关主管部门和公安机关", ""⟩
theorem rule_04113739a785_25 (e) :
    evaluate check_04113739a785_25 e = .opposed ↔ Violated check_04113739a785_25 e :=
  conflict_iff _ _
example : tests check_04113739a785_25 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《安阳市社会治理促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818364d9f601838308c8214d8a
原文节选
第二十八条（节选）　处置非法集资的牵头部门、行业主管部门和监管部门发现本行业、本领域可能存在非法集资风险的，应当依法对相关单位和个人进行警示约谈，责令整改。
分句条件义务
-/
def check_04113739a785_28 : Branch := ⟨.d, "处置非法集资的牵头部门、行业主管部门和监管部门发现本行业、本领域可能存在非法集资风险的", "", "依法对相关单位和个人进行警示约谈，责令整改", ""⟩
theorem rule_04113739a785_28 (e) :
    evaluate check_04113739a785_28 e = .opposed ↔ Violated check_04113739a785_28 e :=
  conflict_iff _ _
example : tests check_04113739a785_28 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《安阳市餐厨垃圾管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819f12c6b4019f44682aff5c07
原文节选
第十九条（节选）　有关公民、法人或者其他组织应当支持配合监督检查，不得拒绝、阻挠监督检查人员依法执行公务。
义务与禁止
-/
def check_e2ec6d5a174b_19 : Branch := ⟨.db, "", "有关公民、法人或者其他组织", "支持配合监督检查", "拒绝、阻挠监督检查人员依法执行公务"⟩
theorem rule_e2ec6d5a174b_19 (e) :
    evaluate check_e2ec6d5a174b_19 e = .opposed ↔ Violated check_e2ec6d5a174b_19 e :=
  conflict_iff _ _
example : tests check_e2ec6d5a174b_19 =
    (.opposed, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .opposed) := by rfl

end LocalLaw.Supplement

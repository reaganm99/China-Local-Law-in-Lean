import LocalLaw.ScopedActs

/- 按整句核对适用语境、主体、例外、行为和明示方式。共同前提和省略的主体必须结合上下文另核。
上下文和主体按最后一处逗号分段定位，须合读。若一侧省略，使用前置语整体定位并另行核对。只有在同一事件中同时核实行为及方式，才确认行为命中。
否定、并列、择一、数量、时点和程序等内部条件由外部依原文核实。未命中不能直接推出合法或违法。
本组区分义务、禁止、权利和可选行为。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.ScopedActs

/- 《内蒙古自治区人民代表大会代表建议、批评和意见处理办法》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a10f0fa0bc753f
原文节选
第四条（节选）　代表应当坚持以人民为中心的发展思想，忠实代表人民利益和意志，通过参加视察、专题调研、代表小组活动和座谈、走访等多种形式，密切联系人民群众，听取原选举单位和人民群众的意见和要求，认真研究提出建议、批评和意见，充分发挥代表作为党和国家联系人民群众的桥梁作用。
适用语境与履行义务
-/
def check_9fc243516b90_4 : Rule :=
  ⟨"代表", "代表", "", "坚持以人民为中心的发展思想，忠实代表人民利益和意志，通过参加视察、专题调研、代表小组活动和座谈、走访等多种形式，密切联系人民群众，听取原选举单位和人民群众的意见和要求，认真研究提出建议、批评和意见，充分发挥代表作为党和国家联系人民群众的桥梁作用", .duty⟩
theorem rule_9fc243516b90_4 (e : Evidence) :
    review check_9fc243516b90_4 e = outcome check_9fc243516b90_4.mode true ↔ e.sameEvent = true ∧
    e.applies check_9fc243516b90_4.context = .yes ∧ e.party check_9fc243516b90_4.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_9fc243516b90_4.action = .yes ∧ qualification check_9fc243516b90_4 e = .yes :=
  review_iff check_9fc243516b90_4 e
example : tests check_9fc243516b90_4 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《内蒙古自治区企业集体合同条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72d6e019a4c23dfa87e9c
原文节选
第二十三条（节选）　集体合同期满前二个月，双方应当进行协商，续签或者重签集体合同。
适用语境与履行义务
-/
def check_71cb23cbecdd_23 : Rule :=
  ⟨"集体合同期满前二个月", "双方", "", "进行协商，续签或者重签集体合同", .duty⟩
theorem rule_71cb23cbecdd_23 (e : Evidence) :
    review check_71cb23cbecdd_23 e = outcome check_71cb23cbecdd_23.mode true ↔ e.sameEvent = true ∧
    e.applies check_71cb23cbecdd_23.context = .yes ∧ e.party check_71cb23cbecdd_23.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_71cb23cbecdd_23.action = .yes ∧ qualification check_71cb23cbecdd_23 e = .yes :=
  review_iff check_71cb23cbecdd_23 e
example : tests check_71cb23cbecdd_23 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《内蒙古自治区企业集体合同条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72d6e019a4c23dfa87e9c
原文节选
第二十七条（节选）　企业与本单位职工签订的集体合同，其劳动报酬和劳动条件等标准不得低于区域性、行业性集体合同的规定。
适用语境与禁止行为
-/
def check_71cb23cbecdd_27 : Rule :=
  ⟨"企业与本单位职工签订的集体合同", "其劳动报酬和劳动条件等标准", "", "低于区域性、行业性集体合同的规定", .ban⟩
theorem rule_71cb23cbecdd_27 (e : Evidence) :
    review check_71cb23cbecdd_27 e = outcome check_71cb23cbecdd_27.mode true ↔ e.sameEvent = true ∧
    e.applies check_71cb23cbecdd_27.context = .yes ∧ e.party check_71cb23cbecdd_27.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_71cb23cbecdd_27.action = .yes ∧ qualification check_71cb23cbecdd_27 e = .yes :=
  review_iff check_71cb23cbecdd_27 e
example : tests check_71cb23cbecdd_27 =
    [.forbiddenAct, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .noSuchAct, .pending, .forbiddenAct, .forbiddenAct] := by rfl

/- 《内蒙古自治区各级人民代表大会选举实施细则》
https://flk.npc.gov.cn/detail?id=ff80818199e72d6e019a299addfc73ef
原文节选
第五十一条（节选）　选民或者选举单位都有权罢免自己选出的代表。
适用语境与行使权利
-/
def check_7af522fa468a_51 : Rule :=
  ⟨"选民或者选举单位都", "选民或者选举单位都", "", "罢免自己选出的代表", .right⟩
theorem rule_7af522fa468a_51 (e : Evidence) :
    review check_7af522fa468a_51 e = outcome check_7af522fa468a_51.mode true ↔ e.sameEvent = true ∧
    e.applies check_7af522fa468a_51.context = .yes ∧ e.party check_7af522fa468a_51.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_7af522fa468a_51.action = .yes ∧ qualification check_7af522fa468a_51 e = .yes :=
  review_iff check_7af522fa468a_51 e
example : tests check_7af522fa468a_51 =
    [.exercised, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .unusedRight, .pending, .exercised, .exercised] := by rfl

/- 《内蒙古自治区大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a056af25df73ae
原文节选
第三十二条（节选）　自治区推广新能源机动车，加快充电站（桩）、加气站等基础设施建设，旗县级以上人民政府可以从财政、税收、政府采购等方面给予支持。
适用语境与选择办理
-/
def check_d4b55fb3a4a9_32 : Rule :=
  ⟨"自治区推广新能源机动车，加快充电站（桩）、加气站等基础设施建设", "旗县级以上人民政府", "", "从财政、税收、政府采购等方面给予支持", .choice⟩
theorem rule_d4b55fb3a4a9_32 (e : Evidence) :
    review check_d4b55fb3a4a9_32 e = outcome check_d4b55fb3a4a9_32.mode true ↔ e.sameEvent = true ∧
    e.applies check_d4b55fb3a4a9_32.context = .yes ∧ e.party check_d4b55fb3a4a9_32.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_d4b55fb3a4a9_32.action = .yes ∧ qualification check_d4b55fb3a4a9_32 e = .yes :=
  review_iff check_d4b55fb3a4a9_32 e
example : tests check_d4b55fb3a4a9_32 =
    [.chosen, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .notChosen, .pending, .chosen, .chosen] := by rfl

/- 《内蒙古自治区安全生产条例》
https://flk.npc.gov.cn/detail?id=ff808181844232f7018541f6ac170ee1
原文节选
第三条（节选）　安全生产工作应当以人为本，坚持人民至上、生命至上，把保护人民生命安全摆在首位，树牢安全发展理念，坚持安全第一、预防为主、综合治理的方针，从源头上防范化解重大安全风险。
适用语境与履行义务
-/
def check_fafc701849f9_3 : Rule :=
  ⟨"安全生产工作", "安全生产工作", "", "以人为本，坚持人民至上、生命至上，把保护人民生命安全摆在首位，树牢安全发展理念，坚持安全第一、预防为主、综合治理的方针，从源头上防范化解重大安全风险", .duty⟩
theorem rule_fafc701849f9_3 (e : Evidence) :
    review check_fafc701849f9_3 e = outcome check_fafc701849f9_3.mode true ↔ e.sameEvent = true ∧
    e.applies check_fafc701849f9_3.context = .yes ∧ e.party check_fafc701849f9_3.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_fafc701849f9_3.action = .yes ∧ qualification check_fafc701849f9_3 e = .yes :=
  review_iff check_fafc701849f9_3 e
example : tests check_fafc701849f9_3 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《内蒙古自治区安全生产条例》
https://flk.npc.gov.cn/detail?id=ff808181844232f7018541f6ac170ee1
原文节选
第十八条（节选）　从业人员一百人以上的属于国家规定的高危行业、领域生产经营单位和从业人员三百人以上的其他生产经营单位，应当依法设置专职安全生产分管负责人或者安全总监，专项分管本单位安全生产管理工作。
适用语境与履行义务
-/
def check_fafc701849f9_18 : Rule :=
  ⟨"从业人员一百人以上的属于国家规定的高危行业、领域生产经营单位和从业人员三百人以上的其他生产经营单位", "从业人员一百人以上的属于国家规定的高危行业、领域生产经营单位和从业人员三百人以上的其他生产经营单位", "", "依法设置专职安全生产分管负责人或者安全总监，专项分管本单位安全生产管理工作", .duty⟩
theorem rule_fafc701849f9_18 (e : Evidence) :
    review check_fafc701849f9_18 e = outcome check_fafc701849f9_18.mode true ↔ e.sameEvent = true ∧
    e.applies check_fafc701849f9_18.context = .yes ∧ e.party check_fafc701849f9_18.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_fafc701849f9_18.action = .yes ∧ qualification check_fafc701849f9_18 e = .yes :=
  review_iff check_fafc701849f9_18 e
example : tests check_fafc701849f9_18 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《内蒙古自治区实施《中华人民共和国反恐怖主义法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a056a40e407275
原文节选
第二十五条（节选）　民用无人驾驶航空器所有者应当依法进行实名登记。
限定方式与履行义务
-/
def check_54f2369f4c56_25 : Rule :=
  ⟨"民用无人驾驶航空器所有者", "民用无人驾驶航空器所有者", "依法", "进行实名登记", .duty⟩
theorem rule_54f2369f4c56_25 (e : Evidence) :
    review check_54f2369f4c56_25 e = outcome check_54f2369f4c56_25.mode true ↔ e.sameEvent = true ∧
    e.applies check_54f2369f4c56_25.context = .yes ∧ e.party check_54f2369f4c56_25.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_54f2369f4c56_25.action = .yes ∧ qualification check_54f2369f4c56_25 e = .yes :=
  review_iff check_54f2369f4c56_25 e
example : tests check_54f2369f4c56_25 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .missing, .pending] := by rfl

/- 《内蒙古自治区实施《中华人民共和国工会法》办法》
https://flk.npc.gov.cn/detail?id=ff808181907351a5019136090fa97733
原文节选
第二十五条（节选）　对工会提出的意见，有关部门应当及时研究，给予书面答复。
适用语境与履行义务
-/
def check_f543a1a9dfc6_25 : Rule :=
  ⟨"对工会提出的意见", "有关部门", "", "及时研究，给予书面答复", .duty⟩
theorem rule_f543a1a9dfc6_25 (e : Evidence) :
    review check_f543a1a9dfc6_25 e = outcome check_f543a1a9dfc6_25.mode true ↔ e.sameEvent = true ∧
    e.applies check_f543a1a9dfc6_25.context = .yes ∧ e.party check_f543a1a9dfc6_25.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_f543a1a9dfc6_25.action = .yes ∧ qualification check_f543a1a9dfc6_25 e = .yes :=
  review_iff check_f543a1a9dfc6_25 e
example : tests check_f543a1a9dfc6_25 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《内蒙古自治区实施《中华人民共和国村民委员会组织法》办法》
https://flk.npc.gov.cn/detail?id=ff8081817b5e8945017b62ba69060ac7
原文节选
第七条（节选）　嘎查村民委员会根据需要可以设立下属委员会。
适用语境与选择办理
-/
def check_701d4899eb57_7 : Rule :=
  ⟨"嘎查村民委员会根据需要", "嘎查村民委员会根据需要", "", "设立下属委员会", .choice⟩
theorem rule_701d4899eb57_7 (e : Evidence) :
    review check_701d4899eb57_7 e = outcome check_701d4899eb57_7.mode true ↔ e.sameEvent = true ∧
    e.applies check_701d4899eb57_7.context = .yes ∧ e.party check_701d4899eb57_7.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_701d4899eb57_7.action = .yes ∧ qualification check_701d4899eb57_7 e = .yes :=
  review_iff check_701d4899eb57_7 e
example : tests check_701d4899eb57_7 =
    [.chosen, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .notChosen, .pending, .chosen, .chosen] := by rfl

/- 《内蒙古自治区实施《中华人民共和国消费者权益保护法》办法》
https://flk.npc.gov.cn/detail?id=ff80818181668bed01816b85ef202050
原文节选
第七条（节选）　经营者应当为消费者提供安全的消费环境和场所。
适用语境与履行义务
-/
def check_ea70e8b522a3_7 : Rule :=
  ⟨"经营者", "经营者", "", "为消费者提供安全的消费环境和场所", .duty⟩
theorem rule_ea70e8b522a3_7 (e : Evidence) :
    review check_ea70e8b522a3_7 e = outcome check_ea70e8b522a3_7.mode true ↔ e.sameEvent = true ∧
    e.applies check_ea70e8b522a3_7.context = .yes ∧ e.party check_ea70e8b522a3_7.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_ea70e8b522a3_7.action = .yes ∧ qualification check_ea70e8b522a3_7 e = .yes :=
  review_iff check_ea70e8b522a3_7 e
example : tests check_ea70e8b522a3_7 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《内蒙古自治区实施《中华人民共和国消费者权益保护法》办法》
https://flk.npc.gov.cn/detail?id=ff80818181668bed01816b85ef202050
原文节选
第九条（节选）　经营者不得以虚假的“清仓价”、“甩卖价”、“优惠价”、“折扣价”或者其他欺骗性价格提供商品或者服务。
适用语境与禁止行为
-/
def check_ea70e8b522a3_9 : Rule :=
  ⟨"经营者", "经营者", "", "以虚假的“清仓价”、“甩卖价”、“优惠价”、“折扣价”或者其他欺骗性价格提供商品或者服务", .ban⟩
theorem rule_ea70e8b522a3_9 (e : Evidence) :
    review check_ea70e8b522a3_9 e = outcome check_ea70e8b522a3_9.mode true ↔ e.sameEvent = true ∧
    e.applies check_ea70e8b522a3_9.context = .yes ∧ e.party check_ea70e8b522a3_9.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_ea70e8b522a3_9.action = .yes ∧ qualification check_ea70e8b522a3_9 e = .yes :=
  review_iff check_ea70e8b522a3_9 e
example : tests check_ea70e8b522a3_9 =
    [.forbiddenAct, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .noSuchAct, .pending, .forbiddenAct, .forbiddenAct] := by rfl

/- 《内蒙古自治区实施《中华人民共和国药品管理法》办法》
https://flk.npc.gov.cn/detail?id=ff8081817b63b679017b7b5cb3e937c0
原文节选
第十二条（节选）　授权委托书应当有委托范围和时限。
适用语境与履行义务
-/
def check_a3bd5ca8520a_12 : Rule :=
  ⟨"授权委托书", "授权委托书", "", "有委托范围和时限", .duty⟩
theorem rule_a3bd5ca8520a_12 (e : Evidence) :
    review check_a3bd5ca8520a_12 e = outcome check_a3bd5ca8520a_12.mode true ↔ e.sameEvent = true ∧
    e.applies check_a3bd5ca8520a_12.context = .yes ∧ e.party check_a3bd5ca8520a_12.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_a3bd5ca8520a_12.action = .yes ∧ qualification check_a3bd5ca8520a_12 e = .yes :=
  review_iff check_a3bd5ca8520a_12 e
example : tests check_a3bd5ca8520a_12 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《内蒙古自治区实施《中华人民共和国药品管理法》办法》
https://flk.npc.gov.cn/detail?id=ff8081817b63b679017b7b5cb3e937c0
原文节选
第二十八条（节选）　举办者应当审核参加者所提交的证明材料，并妥善保存。
适用语境与履行义务
-/
def check_a3bd5ca8520a_28 : Rule :=
  ⟨"举办者", "举办者", "", "审核参加者所提交的证明材料，并妥善保存", .duty⟩
theorem rule_a3bd5ca8520a_28 (e : Evidence) :
    review check_a3bd5ca8520a_28 e = outcome check_a3bd5ca8520a_28.mode true ↔ e.sameEvent = true ∧
    e.applies check_a3bd5ca8520a_28.context = .yes ∧ e.party check_a3bd5ca8520a_28.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_a3bd5ca8520a_28.action = .yes ∧ qualification check_a3bd5ca8520a_28 e = .yes :=
  review_iff check_a3bd5ca8520a_28 e
example : tests check_a3bd5ca8520a_28 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《内蒙古自治区实施《中华人民共和国道路交通安全法》办法》
https://flk.npc.gov.cn/detail?id=ff8080816ecb2302016ed558eed7561e
原文节选
第三十一条（节选）　机关、团体、企业事业单位应当按照规划和标准建设停车场。
适用语境与履行义务
-/
def check_01492ff1935c_31 : Rule :=
  ⟨"机关、团体、企业事业单位", "机关、团体、企业事业单位", "", "按照规划和标准建设停车场", .duty⟩
theorem rule_01492ff1935c_31 (e : Evidence) :
    review check_01492ff1935c_31 e = outcome check_01492ff1935c_31.mode true ↔ e.sameEvent = true ∧
    e.applies check_01492ff1935c_31.context = .yes ∧ e.party check_01492ff1935c_31.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_01492ff1935c_31.action = .yes ∧ qualification check_01492ff1935c_31 e = .yes :=
  review_iff check_01492ff1935c_31 e
example : tests check_01492ff1935c_31 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《内蒙古自治区实施《中华人民共和国道路交通安全法》办法》
https://flk.npc.gov.cn/detail?id=ff8080816ecb2302016ed558eed7561e
原文节选
第四十四条（节选）　没有划分非机动车道和人行道的，非机动车靠右侧通行，行人应当靠路边通行。
适用语境与履行义务
-/
def check_01492ff1935c_44 : Rule :=
  ⟨"没有划分非机动车道和人行道的，非机动车靠右侧通行", "行人", "", "靠路边通行", .duty⟩
theorem rule_01492ff1935c_44 (e : Evidence) :
    review check_01492ff1935c_44 e = outcome check_01492ff1935c_44.mode true ↔ e.sameEvent = true ∧
    e.applies check_01492ff1935c_44.context = .yes ∧ e.party check_01492ff1935c_44.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_01492ff1935c_44.action = .yes ∧ qualification check_01492ff1935c_44 e = .yes :=
  review_iff check_01492ff1935c_44 e
example : tests check_01492ff1935c_44 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《内蒙古自治区实施《中华人民共和国道路交通安全法》办法》
https://flk.npc.gov.cn/detail?id=ff8080816ecb2302016ed558eed7561e
原文节选
第七十一条（节选）　当事人提供相应的合法证明或者补办相应手续的，应当及时退还机动车。
限定方式与履行义务
-/
def check_01492ff1935c_71 : Rule :=
  ⟨"当事人提供相应的合法证明或者补办相应手续的", "当事人提供相应的合法证明或者补办相应手续的", "及时", "退还机动车", .duty⟩
theorem rule_01492ff1935c_71 (e : Evidence) :
    review check_01492ff1935c_71 e = outcome check_01492ff1935c_71.mode true ↔ e.sameEvent = true ∧
    e.applies check_01492ff1935c_71.context = .yes ∧ e.party check_01492ff1935c_71.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_01492ff1935c_71.action = .yes ∧ qualification check_01492ff1935c_71 e = .yes :=
  review_iff check_01492ff1935c_71 e
example : tests check_01492ff1935c_71 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .missing, .pending] := by rfl

/- 《内蒙古自治区建设国家向北开放重要桥头堡促进条例》
https://flk.npc.gov.cn/detail?id=ff80818189b5c3300189fce984a92860
原文节选
第四条（节选）　建设国家向北开放重要桥头堡，应当以铸牢中华民族共同体意识为主线，统筹发展和安全，积极参与共建“一带一路”和中蒙俄经济走廊建设，加强与京津冀、长三角、粤港澳大湾区和东三省的联通，拓展欧洲、东北亚、中西亚等国外市场，更好融入国内国际双循环，构建更大范围、更宽领域、更深层次的全方位开放新格局，服务和促进国家向北开放。
适用语境与履行义务
-/
def check_2f8fc2b24433_4 : Rule :=
  ⟨"建设国家向北开放重要桥头堡", "建设国家向北开放重要桥头堡", "", "以铸牢中华民族共同体意识为主线，统筹发展和安全，积极参与共建“一带一路”和中蒙俄经济走廊建设，加强与京津冀、长三角、粤港澳大湾区和东三省的联通，拓展欧洲、东北亚、中西亚等国外市场，更好融入国内国际双循环，构建更大范围、更宽领域、更深层次的全方位开放新格局，服务和促进国家向北开放", .duty⟩
theorem rule_2f8fc2b24433_4 (e : Evidence) :
    review check_2f8fc2b24433_4 e = outcome check_2f8fc2b24433_4.mode true ↔ e.sameEvent = true ∧
    e.applies check_2f8fc2b24433_4.context = .yes ∧ e.party check_2f8fc2b24433_4.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_2f8fc2b24433_4.action = .yes ∧ qualification check_2f8fc2b24433_4 e = .yes :=
  review_iff check_2f8fc2b24433_4 e
example : tests check_2f8fc2b24433_4 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《内蒙古自治区建设国家向北开放重要桥头堡促进条例》
https://flk.npc.gov.cn/detail?id=ff80818189b5c3300189fce984a92860
原文节选
第三十四条（节选）　自治区人民政府应当加大对共建园区基础设施建设的支持力度。
适用语境与履行义务
-/
def check_2f8fc2b24433_34 : Rule :=
  ⟨"自治区人民政府", "自治区人民政府", "", "加大对共建园区基础设施建设的支持力度", .duty⟩
theorem rule_2f8fc2b24433_34 (e : Evidence) :
    review check_2f8fc2b24433_34 e = outcome check_2f8fc2b24433_34.mode true ↔ e.sameEvent = true ∧
    e.applies check_2f8fc2b24433_34.context = .yes ∧ e.party check_2f8fc2b24433_34.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_2f8fc2b24433_34.action = .yes ∧ qualification check_2f8fc2b24433_34 e = .yes :=
  review_iff check_2f8fc2b24433_34 e
example : tests check_2f8fc2b24433_34 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《内蒙古自治区建设国家重要农畜产品生产基地促进条例》
https://flk.npc.gov.cn/detail?id=ff80818189b5beeb0189fcdedb634478
原文节选
第三条（节选）　建设国家重要农畜产品生产基地，应当以习近平新时代中国特色社会主义思想为指导，坚持中国共产党的领导，牢牢把握党中央对内蒙古的战略定位，完整、准确、全面贯彻新发展理念，以铸牢中华民族共同体意识为主线，以生态优先、绿色发展为导向，坚持农牧业农村牧区优先发展，加快建设农牧业强区，助力农业强国建设。
适用语境与履行义务
-/
def check_27724aaca072_3 : Rule :=
  ⟨"建设国家重要农畜产品生产基地", "建设国家重要农畜产品生产基地", "", "以习近平新时代中国特色社会主义思想为指导，坚持中国共产党的领导，牢牢把握党中央对内蒙古的战略定位，完整、准确、全面贯彻新发展理念，以铸牢中华民族共同体意识为主线，以生态优先、绿色发展为导向，坚持农牧业农村牧区优先发展，加快建设农牧业强区，助力农业强国建设", .duty⟩
theorem rule_27724aaca072_3 (e : Evidence) :
    review check_27724aaca072_3 e = outcome check_27724aaca072_3.mode true ↔ e.sameEvent = true ∧
    e.applies check_27724aaca072_3.context = .yes ∧ e.party check_27724aaca072_3.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_27724aaca072_3.action = .yes ∧ qualification check_27724aaca072_3 e = .yes :=
  review_iff check_27724aaca072_3 e
example : tests check_27724aaca072_3 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《内蒙古自治区建设国家重要农畜产品生产基地促进条例》
https://flk.npc.gov.cn/detail?id=ff80818189b5beeb0189fcdedb634478
原文节选
第十一条（节选）　建设国家重要农畜产品生产基地，应当落实土地用途管制制度和占用耕地补偿制度，严守耕地保护红线，严格控制农用地转为建设用地，严格控制耕地转为林地、草地、园地等其他农用地。
适用语境与履行义务
-/
def check_27724aaca072_11 : Rule :=
  ⟨"建设国家重要农畜产品生产基地", "建设国家重要农畜产品生产基地", "", "落实土地用途管制制度和占用耕地补偿制度，严守耕地保护红线，严格控制农用地转为建设用地，严格控制耕地转为林地、草地、园地等其他农用地", .duty⟩
theorem rule_27724aaca072_11 (e : Evidence) :
    review check_27724aaca072_11 e = outcome check_27724aaca072_11.mode true ↔ e.sameEvent = true ∧
    e.applies check_27724aaca072_11.context = .yes ∧ e.party check_27724aaca072_11.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_27724aaca072_11.action = .yes ∧ qualification check_27724aaca072_11 e = .yes :=
  review_iff check_27724aaca072_11 e
example : tests check_27724aaca072_11 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《内蒙古自治区建设国家重要农畜产品生产基地促进条例》
https://flk.npc.gov.cn/detail?id=ff80818189b5beeb0189fcdedb634478
原文节选
第四十二条（节选）　建设国家重要农畜产品生产基地，应当深入推进农牧业科技创新和种业振兴，提高农机装备推广应用水平，高质量构建农牧业科技和装备支撑体系。
适用语境与履行义务
-/
def check_27724aaca072_42 : Rule :=
  ⟨"建设国家重要农畜产品生产基地", "建设国家重要农畜产品生产基地", "", "深入推进农牧业科技创新和种业振兴，提高农机装备推广应用水平，高质量构建农牧业科技和装备支撑体系", .duty⟩
theorem rule_27724aaca072_42 (e : Evidence) :
    review check_27724aaca072_42 e = outcome check_27724aaca072_42.mode true ↔ e.sameEvent = true ∧
    e.applies check_27724aaca072_42.context = .yes ∧ e.party check_27724aaca072_42.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_27724aaca072_42.action = .yes ∧ qualification check_27724aaca072_42 e = .yes :=
  review_iff check_27724aaca072_42 e
example : tests check_27724aaca072_42 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《内蒙古自治区建设国家重要能源和战略资源基地促进条例》
https://flk.npc.gov.cn/detail?id=ff80818189b5c3300189fcdb7c792825
原文节选
第三条（节选）　建设国家重要能源和战略资源基地，应当以习近平新时代中国特色社会主义思想为指导，坚持中国共产党的领导，牢牢把握党中央对内蒙古的战略定位，完整、准确、全面贯彻新发展理念，以铸牢中华民族共同体意识为主线，以生态优先、绿色发展为导向，推动传统能源产业转型升级，大力发展绿色能源，加强稀土等战略资源的保护性开发、高质化利用、规范化管理，加强能源资源的就地深加工，做大做强国家重要能源基地，发展好战略资源产业。
适用语境与履行义务
-/
def check_ef5c8663406c_3 : Rule :=
  ⟨"建设国家重要能源和战略资源基地", "建设国家重要能源和战略资源基地", "", "以习近平新时代中国特色社会主义思想为指导，坚持中国共产党的领导，牢牢把握党中央对内蒙古的战略定位，完整、准确、全面贯彻新发展理念，以铸牢中华民族共同体意识为主线，以生态优先、绿色发展为导向，推动传统能源产业转型升级，大力发展绿色能源，加强稀土等战略资源的保护性开发、高质化利用、规范化管理，加强能源资源的就地深加工，做大做强国家重要能源基地，发展好战略资源产业", .duty⟩
theorem rule_ef5c8663406c_3 (e : Evidence) :
    review check_ef5c8663406c_3 e = outcome check_ef5c8663406c_3.mode true ↔ e.sameEvent = true ∧
    e.applies check_ef5c8663406c_3.context = .yes ∧ e.party check_ef5c8663406c_3.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_ef5c8663406c_3.action = .yes ∧ qualification check_ef5c8663406c_3 e = .yes :=
  review_iff check_ef5c8663406c_3 e
example : tests check_ef5c8663406c_3 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《内蒙古自治区建设我国北方重要生态安全屏障促进条例》
https://flk.npc.gov.cn/detail?id=ff80818189b5c3300189fc68a706269a
原文节选
第五条（节选）　建设我国北方重要生态安全屏障，应当围绕推进美丽中国建设，统筹产业优化升级、污染治理、生态保护、应对气候变化，协同推进降碳、减污、扩绿、增长，坚持打好“三北”工程攻坚战，全面实行排污许可制，促进生态优先、节约集约、绿色低碳发展。
适用语境与履行义务
-/
def check_32c322bcd58d_5 : Rule :=
  ⟨"建设我国北方重要生态安全屏障", "建设我国北方重要生态安全屏障", "", "围绕推进美丽中国建设，统筹产业优化升级、污染治理、生态保护、应对气候变化，协同推进降碳、减污、扩绿、增长，坚持打好“三北”工程攻坚战，全面实行排污许可制，促进生态优先、节约集约、绿色低碳发展", .duty⟩
theorem rule_32c322bcd58d_5 (e : Evidence) :
    review check_32c322bcd58d_5 e = outcome check_32c322bcd58d_5.mode true ↔ e.sameEvent = true ∧
    e.applies check_32c322bcd58d_5.context = .yes ∧ e.party check_32c322bcd58d_5.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_32c322bcd58d_5.action = .yes ∧ qualification check_32c322bcd58d_5 e = .yes :=
  review_iff check_32c322bcd58d_5 e
example : tests check_32c322bcd58d_5 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《内蒙古自治区建设我国北方重要生态安全屏障促进条例》
https://flk.npc.gov.cn/detail?id=ff80818189b5c3300189fc68a706269a
原文节选
第三十三条（节选）　从事农业生产经营的组织和个人应当使用符合国家标准的农用薄膜。
适用语境与履行义务
-/
def check_32c322bcd58d_33 : Rule :=
  ⟨"从事农业生产经营的组织和个人", "从事农业生产经营的组织和个人", "", "使用符合国家标准的农用薄膜", .duty⟩
theorem rule_32c322bcd58d_33 (e : Evidence) :
    review check_32c322bcd58d_33 e = outcome check_32c322bcd58d_33.mode true ↔ e.sameEvent = true ∧
    e.applies check_32c322bcd58d_33.context = .yes ∧ e.party check_32c322bcd58d_33.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_32c322bcd58d_33.action = .yes ∧ qualification check_32c322bcd58d_33 e = .yes :=
  review_iff check_32c322bcd58d_33 e
example : tests check_32c322bcd58d_33 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《内蒙古自治区建设我国北方重要生态安全屏障促进条例》
https://flk.npc.gov.cn/detail?id=ff80818189b5c3300189fc68a706269a
原文节选
第三十四条（节选）　旗县级以上人民政府应当设置相应的废弃物回收点，定期集中处理。
适用语境与履行义务
-/
def check_32c322bcd58d_34 : Rule :=
  ⟨"旗县级以上人民政府", "旗县级以上人民政府", "", "设置相应的废弃物回收点，定期集中处理", .duty⟩
theorem rule_32c322bcd58d_34 (e : Evidence) :
    review check_32c322bcd58d_34 e = outcome check_32c322bcd58d_34.mode true ↔ e.sameEvent = true ∧
    e.applies check_32c322bcd58d_34.context = .yes ∧ e.party check_32c322bcd58d_34.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_32c322bcd58d_34.action = .yes ∧ qualification check_32c322bcd58d_34 e = .yes :=
  review_iff check_32c322bcd58d_34 e
example : tests check_32c322bcd58d_34 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《内蒙古自治区建设我国北方重要生态安全屏障促进条例》
https://flk.npc.gov.cn/detail?id=ff80818189b5c3300189fc68a706269a
原文节选
第三十六条（节选）　土地沙化荒漠化防治应当开展重点地区规模化防沙治沙，坚决打好黄河“几字弯”攻坚战、科尔沁和浑善达克两大沙地歼灭战，配合打好河西走廊—塔克拉玛干沙漠边缘阻击战，全面提升荒漠生态系统质量和稳定性。
适用语境与履行义务
-/
def check_32c322bcd58d_36 : Rule :=
  ⟨"土地沙化荒漠化防治", "土地沙化荒漠化防治", "", "开展重点地区规模化防沙治沙，坚决打好黄河“几字弯”攻坚战、科尔沁和浑善达克两大沙地歼灭战，配合打好河西走廊—塔克拉玛干沙漠边缘阻击战，全面提升荒漠生态系统质量和稳定性", .duty⟩
theorem rule_32c322bcd58d_36 (e : Evidence) :
    review check_32c322bcd58d_36 e = outcome check_32c322bcd58d_36.mode true ↔ e.sameEvent = true ∧
    e.applies check_32c322bcd58d_36.context = .yes ∧ e.party check_32c322bcd58d_36.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_32c322bcd58d_36.action = .yes ∧ qualification check_32c322bcd58d_36 e = .yes :=
  review_iff check_32c322bcd58d_36 e
example : tests check_32c322bcd58d_36 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《内蒙古自治区征兵工作条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b493019ed8bfd7e921a1
原文节选
第七条（节选）　机关、团体、企业事业组织和苏木乡镇人民政府以及街道办事处应当依法办理本单位和本辖区的征兵工作。
适用语境与履行义务
-/
def check_d6f02c8458f9_7 : Rule :=
  ⟨"机关、团体、企业事业组织和苏木乡镇人民政府以及街道办事处", "机关、团体、企业事业组织和苏木乡镇人民政府以及街道办事处", "", "依法办理本单位和本辖区的征兵工作", .duty⟩
theorem rule_d6f02c8458f9_7 (e : Evidence) :
    review check_d6f02c8458f9_7 e = outcome check_d6f02c8458f9_7.mode true ↔ e.sameEvent = true ∧
    e.applies check_d6f02c8458f9_7.context = .yes ∧ e.party check_d6f02c8458f9_7.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_d6f02c8458f9_7.action = .yes ∧ qualification check_d6f02c8458f9_7 e = .yes :=
  review_iff check_d6f02c8458f9_7 e
example : tests check_d6f02c8458f9_7 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《内蒙古自治区征兵工作条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b493019ed8bfd7e921a1
原文节选
第二十五条（节选）　对新兵作退回处理的，出现的缺额不得予以递补、调换。
适用语境与禁止行为
-/
def check_d6f02c8458f9_25 : Rule :=
  ⟨"对新兵作退回处理的", "出现的缺额", "", "予以递补、调换", .ban⟩
theorem rule_d6f02c8458f9_25 (e : Evidence) :
    review check_d6f02c8458f9_25 e = outcome check_d6f02c8458f9_25.mode true ↔ e.sameEvent = true ∧
    e.applies check_d6f02c8458f9_25.context = .yes ∧ e.party check_d6f02c8458f9_25.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_d6f02c8458f9_25.action = .yes ∧ qualification check_d6f02c8458f9_25 e = .yes :=
  review_iff check_d6f02c8458f9_25 e
example : tests check_d6f02c8458f9_25 =
    [.forbiddenAct, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .noSuchAct, .pending, .forbiddenAct, .forbiddenAct] := by rfl

/- 《内蒙古自治区教育条例》
https://flk.npc.gov.cn/detail?id=ff8081817c92df1f017c977b5d5473c9
原文节选
第二十二条（节选）　幼儿园及其举办者应当按照国家和自治区相关标准配足配齐教师和其他工作人员。
适用语境与履行义务
-/
def check_b3f9693070ff_22 : Rule :=
  ⟨"幼儿园及其举办者", "幼儿园及其举办者", "", "按照国家和自治区相关标准配足配齐教师和其他工作人员", .duty⟩
theorem rule_b3f9693070ff_22 (e : Evidence) :
    review check_b3f9693070ff_22 e = outcome check_b3f9693070ff_22.mode true ↔ e.sameEvent = true ∧
    e.applies check_b3f9693070ff_22.context = .yes ∧ e.party check_b3f9693070ff_22.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_b3f9693070ff_22.action = .yes ∧ qualification check_b3f9693070ff_22 e = .yes :=
  review_iff check_b3f9693070ff_22 e
example : tests check_b3f9693070ff_22 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《内蒙古自治区数字经济促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819073506301909118e9de724d
原文节选
第六十四条（节选）　网络运营者应当依法进行安全评估，采取安全技术措施，保障数据、网络、设施等方面的安全。
适用语境与履行义务
-/
def check_dcd531c30732_64 : Rule :=
  ⟨"网络运营者", "网络运营者", "", "依法进行安全评估，采取安全技术措施，保障数据、网络、设施等方面的安全", .duty⟩
theorem rule_dcd531c30732_64 (e : Evidence) :
    review check_dcd531c30732_64 e = outcome check_dcd531c30732_64.mode true ↔ e.sameEvent = true ∧
    e.applies check_dcd531c30732_64.context = .yes ∧ e.party check_dcd531c30732_64.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_dcd531c30732_64.action = .yes ∧ qualification check_dcd531c30732_64 e = .yes :=
  review_iff check_dcd531c30732_64 e
example : tests check_dcd531c30732_64 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《内蒙古自治区旗县级人民代表大会常务委员会议事规则》
https://flk.npc.gov.cn/detail?id=ff8081818c24df58018cae534d8d7849
原文节选
第二十五条（节选）　常务委员会认为必要时，可以对专项工作报告作出相应的决议、决定，交有关机关执行。
适用语境与选择办理
-/
def check_875b7914b391_25 : Rule :=
  ⟨"常务委员会认为必要时", "常务委员会认为必要时", "", "对专项工作报告作出相应的决议、决定，交有关机关执行", .choice⟩
theorem rule_875b7914b391_25 (e : Evidence) :
    review check_875b7914b391_25 e = outcome check_875b7914b391_25.mode true ↔ e.sameEvent = true ∧
    e.applies check_875b7914b391_25.context = .yes ∧ e.party check_875b7914b391_25.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_875b7914b391_25.action = .yes ∧ qualification check_875b7914b391_25 e = .yes :=
  review_iff check_875b7914b391_25 e
example : tests check_875b7914b391_25 =
    [.chosen, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .notChosen, .pending, .chosen, .chosen] := by rfl

/- 《内蒙古自治区无障碍环境建设条例》
https://flk.npc.gov.cn/detail?id=ff808181927f1276019660b1bce33b1f
原文节选
第三条（节选）　无障碍环境建设应当坚持中国共产党的领导，以铸牢中华民族共同体意识为工作主线，以人民为中心，发挥政府主导作用，调动市场主体积极性，引导社会组织和公众广泛参与，推动全社会共建共治共享。
适用语境与履行义务
-/
def check_98fb0441b9e6_3 : Rule :=
  ⟨"无障碍环境建设", "无障碍环境建设", "", "坚持中国共产党的领导，以铸牢中华民族共同体意识为工作主线，以人民为中心，发挥政府主导作用，调动市场主体积极性，引导社会组织和公众广泛参与，推动全社会共建共治共享", .duty⟩
theorem rule_98fb0441b9e6_3 (e : Evidence) :
    review check_98fb0441b9e6_3 e = outcome check_98fb0441b9e6_3.mode true ↔ e.sameEvent = true ∧
    e.applies check_98fb0441b9e6_3.context = .yes ∧ e.party check_98fb0441b9e6_3.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_98fb0441b9e6_3.action = .yes ∧ qualification check_98fb0441b9e6_3 e = .yes :=
  review_iff check_98fb0441b9e6_3 e
example : tests check_98fb0441b9e6_3 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《内蒙古自治区未成年人保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd494019b35ad3873105c
原文节选
第二十三条（节选）　学校、幼儿园应当教育未成年学生传承中华优秀传统文化、崇德向善、孝敬父母、尊重师长，指导未成年学生养成良好的学习、劳动和生活习惯，帮助其提高珍爱生命、团结友爱、平等互助、绿色环保、勤俭节约的意识。
适用语境与履行义务
-/
def check_061993441a02_23 : Rule :=
  ⟨"学校、幼儿园", "学校、幼儿园", "", "教育未成年学生传承中华优秀传统文化、崇德向善、孝敬父母、尊重师长，指导未成年学生养成良好的学习、劳动和生活习惯，帮助其提高珍爱生命、团结友爱、平等互助、绿色环保、勤俭节约的意识", .duty⟩
theorem rule_061993441a02_23 (e : Evidence) :
    review check_061993441a02_23 e = outcome check_061993441a02_23.mode true ↔ e.sameEvent = true ∧
    e.applies check_061993441a02_23.context = .yes ∧ e.party check_061993441a02_23.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_061993441a02_23.action = .yes ∧ qualification check_061993441a02_23 e = .yes :=
  review_iff check_061993441a02_23 e
example : tests check_061993441a02_23 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《内蒙古自治区未成年人保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd494019b35ad3873105c
原文节选
第二十五条（节选）　学校、幼儿园应当密切关注未成年学生的到校、离校情况，保障其人身安全。
适用语境与履行义务
-/
def check_061993441a02_25 : Rule :=
  ⟨"学校、幼儿园", "学校、幼儿园", "", "密切关注未成年学生的到校、离校情况，保障其人身安全", .duty⟩
theorem rule_061993441a02_25 (e : Evidence) :
    review check_061993441a02_25 e = outcome check_061993441a02_25.mode true ↔ e.sameEvent = true ∧
    e.applies check_061993441a02_25.context = .yes ∧ e.party check_061993441a02_25.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_061993441a02_25.action = .yes ∧ qualification check_061993441a02_25 e = .yes :=
  review_iff check_061993441a02_25 e
example : tests check_061993441a02_25 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《内蒙古自治区未成年人保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd494019b35ad3873105c
原文节选
第六十二条（节选）　人民法院应当加强涉未成年人权益案件审判工作，通过制发人身安全保护令、人格权侵害禁令、家庭教育指导令、关爱未成年人提示、司法建议，为有需要法律援助或者司法救助的未成年人提供法律援助或者司法救助等方式，依法维护未成年人合法权益。
适用语境与履行义务
-/
def check_061993441a02_62 : Rule :=
  ⟨"人民法院", "人民法院", "", "加强涉未成年人权益案件审判工作，通过制发人身安全保护令、人格权侵害禁令、家庭教育指导令、关爱未成年人提示、司法建议，为有需要法律援助或者司法救助的未成年人提供法律援助或者司法救助等方式，依法维护未成年人合法权益", .duty⟩
theorem rule_061993441a02_62 (e : Evidence) :
    review check_061993441a02_62 e = outcome check_061993441a02_62.mode true ↔ e.sameEvent = true ∧
    e.applies check_061993441a02_62.context = .yes ∧ e.party check_061993441a02_62.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_061993441a02_62.action = .yes ∧ qualification check_061993441a02_62 e = .yes :=
  review_iff check_061993441a02_62 e
example : tests check_061993441a02_62 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《内蒙古自治区林木种子条例》
https://flk.npc.gov.cn/detail?id=ff8081817d7e729d017d943d0cc63258
原文节选
第十二条（节选）　主要林木品种未经审定通过，因生产确需使用的，应当经自治区人民政府林业和草原主管部门审核，并经自治区林木品种审定委员会认定。
适用语境与履行义务
-/
def check_740fc5c5dd7d_12 : Rule :=
  ⟨"主要林木品种未经审定通过，因生产确需使用的", "主要林木品种未经审定通过，因生产确需使用的", "", "经自治区人民政府林业和草原主管部门审核，并经自治区林木品种审定委员会认定", .duty⟩
theorem rule_740fc5c5dd7d_12 (e : Evidence) :
    review check_740fc5c5dd7d_12 e = outcome check_740fc5c5dd7d_12.mode true ↔ e.sameEvent = true ∧
    e.applies check_740fc5c5dd7d_12.context = .yes ∧ e.party check_740fc5c5dd7d_12.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_740fc5c5dd7d_12.action = .yes ∧ qualification check_740fc5c5dd7d_12 e = .yes :=
  review_iff check_740fc5c5dd7d_12 e
example : tests check_740fc5c5dd7d_12 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《内蒙古自治区档案条例》
https://flk.npc.gov.cn/detail?id=ff808181844230ec018541f2142c31de
原文节选
第四十六条（节选）　档案馆可以建设灾备系统，对重要电子档案进行异地、异质备份保管。
适用语境与选择办理
-/
def check_83290b3f8b79_46 : Rule :=
  ⟨"档案馆", "档案馆", "", "建设灾备系统，对重要电子档案进行异地、异质备份保管", .choice⟩
theorem rule_83290b3f8b79_46 (e : Evidence) :
    review check_83290b3f8b79_46 e = outcome check_83290b3f8b79_46.mode true ↔ e.sameEvent = true ∧
    e.applies check_83290b3f8b79_46.context = .yes ∧ e.party check_83290b3f8b79_46.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_83290b3f8b79_46.action = .yes ∧ qualification check_83290b3f8b79_46 e = .yes :=
  review_iff check_83290b3f8b79_46 e
example : tests check_83290b3f8b79_46 =
    [.chosen, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .notChosen, .pending, .chosen, .chosen] := by rfl

/- 《内蒙古自治区民用建筑节能和绿色建筑发展条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016cbd47529d442c
原文节选
第二十条（节选）　国家机关办公建筑和大型公共建筑的施工图设计文件应当包含用电、用热、用冷、用水、用气等分项计量及数据采集传输监测内容，并符合国家或者自治区建设工程标准，满足节能运行管理的要求。
适用语境与履行义务
-/
def check_10b765ff0dd5_20 : Rule :=
  ⟨"国家机关办公建筑和大型公共建筑的施工图设计文件", "国家机关办公建筑和大型公共建筑的施工图设计文件", "", "包含用电、用热、用冷、用水、用气等分项计量及数据采集传输监测内容，并符合国家或者自治区建设工程标准，满足节能运行管理的要求", .duty⟩
theorem rule_10b765ff0dd5_20 (e : Evidence) :
    review check_10b765ff0dd5_20 e = outcome check_10b765ff0dd5_20.mode true ↔ e.sameEvent = true ∧
    e.applies check_10b765ff0dd5_20.context = .yes ∧ e.party check_10b765ff0dd5_20.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_10b765ff0dd5_20.action = .yes ∧ qualification check_10b765ff0dd5_20 e = .yes :=
  review_iff check_10b765ff0dd5_20 e
example : tests check_10b765ff0dd5_20 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《内蒙古自治区民营经济发展促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd494019b359211460e0b
原文节选
第五条（节选）　自治区人民政府统计机构应当会同发展改革部门，建立健全民营经济发展统计监测和分析制度，定期发布监测、分析结果等有关信息，准确反映民营经济组织发展运行情况。
适用语境与履行义务
-/
def check_0905180b55ea_5 : Rule :=
  ⟨"自治区人民政府统计机构", "自治区人民政府统计机构", "", "会同发展改革部门，建立健全民营经济发展统计监测和分析制度，定期发布监测、分析结果等有关信息，准确反映民营经济组织发展运行情况", .duty⟩
theorem rule_0905180b55ea_5 (e : Evidence) :
    review check_0905180b55ea_5 e = outcome check_0905180b55ea_5.mode true ↔ e.sameEvent = true ∧
    e.applies check_0905180b55ea_5.context = .yes ∧ e.party check_0905180b55ea_5.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_0905180b55ea_5.action = .yes ∧ qualification check_0905180b55ea_5 e = .yes :=
  review_iff check_0905180b55ea_5 e
example : tests check_0905180b55ea_5 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《内蒙古自治区民营经济发展促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd494019b359211460e0b
原文节选
第四十条（节选）　民营经济组织及其经营者的人身权利、财产权利以及经营自主权等合法权益受法律保护，任何单位和个人不得侵犯。
适用语境与禁止行为
-/
def check_0905180b55ea_40 : Rule :=
  ⟨"民营经济组织及其经营者的人身权利、财产权利以及经营自主权等合法权益受法律保护", "任何单位和个人", "", "侵犯", .ban⟩
theorem rule_0905180b55ea_40 (e : Evidence) :
    review check_0905180b55ea_40 e = outcome check_0905180b55ea_40.mode true ↔ e.sameEvent = true ∧
    e.applies check_0905180b55ea_40.context = .yes ∧ e.party check_0905180b55ea_40.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_0905180b55ea_40.action = .yes ∧ qualification check_0905180b55ea_40 e = .yes :=
  review_iff check_0905180b55ea_40 e
example : tests check_0905180b55ea_40 =
    [.forbiddenAct, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .noSuchAct, .pending, .forbiddenAct, .forbiddenAct] := by rfl

/- 《内蒙古自治区气象灾害防御条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d3bc018f22beee531285
原文节选
第六条（节选）　其他有关部门应当按照法律、法规的规定和各自职责做好气象灾害防御工作。
适用语境与履行义务
-/
def check_4fe28eddcb00_6 : Rule :=
  ⟨"其他有关部门", "其他有关部门", "", "按照法律、法规的规定和各自职责做好气象灾害防御工作", .duty⟩
theorem rule_4fe28eddcb00_6 (e : Evidence) :
    review check_4fe28eddcb00_6 e = outcome check_4fe28eddcb00_6.mode true ↔ e.sameEvent = true ∧
    e.applies check_4fe28eddcb00_6.context = .yes ∧ e.party check_4fe28eddcb00_6.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_4fe28eddcb00_6.action = .yes ∧ qualification check_4fe28eddcb00_6 e = .yes :=
  review_iff check_4fe28eddcb00_6 e
example : tests check_4fe28eddcb00_6 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《内蒙古自治区气象灾害防御条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d3bc018f22beee531285
原文节选
第十条（节选）　编制土地利用规划，城乡建设规划和区域、流域建设开发利用规划，以及工业、农牧业、林业、水利、交通、航空、旅游、通信、能源、环保和自然资源开发等专项规划，应当与气象灾害防御规划相衔接。
适用语境与履行义务
-/
def check_4fe28eddcb00_10 : Rule :=
  ⟨"编制土地利用规划，城乡建设规划和区域、流域建设开发利用规划，以及工业、农牧业、林业、水利、交通、航空、旅游、通信、能源、环保和自然资源开发等专项规划", "编制土地利用规划，城乡建设规划和区域、流域建设开发利用规划，以及工业、农牧业、林业、水利、交通、航空、旅游、通信、能源、环保和自然资源开发等专项规划", "", "与气象灾害防御规划相衔接", .duty⟩
theorem rule_4fe28eddcb00_10 (e : Evidence) :
    review check_4fe28eddcb00_10 e = outcome check_4fe28eddcb00_10.mode true ↔ e.sameEvent = true ∧
    e.applies check_4fe28eddcb00_10.context = .yes ∧ e.party check_4fe28eddcb00_10.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_4fe28eddcb00_10.action = .yes ∧ qualification check_4fe28eddcb00_10 e = .yes :=
  review_iff check_4fe28eddcb00_10 e
example : tests check_4fe28eddcb00_10 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《内蒙古自治区气象灾害防御条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d3bc018f22beee531285
原文节选
第三十条（节选）　城乡建设规划，大中型工程建设项目，重大区域性经济开发项目和大型风能、太阳能等气候资源开发利用项目可行性研究报告中，应当有气象灾害风险评估报告。
适用语境与履行义务
-/
def check_4fe28eddcb00_30 : Rule :=
  ⟨"城乡建设规划，大中型工程建设项目，重大区域性经济开发项目和大型风能、太阳能等气候资源开发利用项目可行性研究报告中", "城乡建设规划，大中型工程建设项目，重大区域性经济开发项目和大型风能、太阳能等气候资源开发利用项目可行性研究报告中", "", "有气象灾害风险评估报告", .duty⟩
theorem rule_4fe28eddcb00_30 (e : Evidence) :
    review check_4fe28eddcb00_30 e = outcome check_4fe28eddcb00_30.mode true ↔ e.sameEvent = true ∧
    e.applies check_4fe28eddcb00_30.context = .yes ∧ e.party check_4fe28eddcb00_30.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_4fe28eddcb00_30.action = .yes ∧ qualification check_4fe28eddcb00_30 e = .yes :=
  review_iff check_4fe28eddcb00_30 e
example : tests check_4fe28eddcb00_30 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《内蒙古自治区水土保持条例》
https://flk.npc.gov.cn/detail?id=ff80818190734f1d0191360334282dd5
原文节选
第三十四条（节选）　对特定对象或者区域的水土保持监测情况，应当适时发布。
限定方式与履行义务
-/
def check_5119914f213f_34 : Rule :=
  ⟨"对特定对象或者区域的水土保持监测情况", "对特定对象或者区域的水土保持监测情况", "适时", "发布", .duty⟩
theorem rule_5119914f213f_34 (e : Evidence) :
    review check_5119914f213f_34 e = outcome check_5119914f213f_34.mode true ↔ e.sameEvent = true ∧
    e.applies check_5119914f213f_34.context = .yes ∧ e.party check_5119914f213f_34.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_5119914f213f_34.action = .yes ∧ qualification check_5119914f213f_34 e = .yes :=
  review_iff check_5119914f213f_34 e
example : tests check_5119914f213f_34 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .missing, .pending] := by rfl

/- 《内蒙古自治区测绘管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817b5e8b6b017b62c7c4660b65
原文节选
第九条（节选）　城市相对独立的平面坐标系统是本地区测绘活动的公共资源，由当地人民政府统一管理，任何单位不得垄断。
适用语境与禁止行为
-/
def check_4b2772e0d3f8_9 : Rule :=
  ⟨"城市相对独立的平面坐标系统是本地区测绘活动的公共资源，由当地人民政府统一管理", "任何单位", "", "垄断", .ban⟩
theorem rule_4b2772e0d3f8_9 (e : Evidence) :
    review check_4b2772e0d3f8_9 e = outcome check_4b2772e0d3f8_9.mode true ↔ e.sameEvent = true ∧
    e.applies check_4b2772e0d3f8_9.context = .yes ∧ e.party check_4b2772e0d3f8_9.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_4b2772e0d3f8_9.action = .yes ∧ qualification check_4b2772e0d3f8_9 e = .yes :=
  review_iff check_4b2772e0d3f8_9 e
example : tests check_4b2772e0d3f8_9 =
    [.forbiddenAct, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .noSuchAct, .pending, .forbiddenAct, .forbiddenAct] := by rfl

/- 《内蒙古自治区煤炭管理条例》
https://flk.npc.gov.cn/detail?id=ff808181844232f701853f4b380f0c71
原文节选
第三条（节选）　煤炭开发利用和资源保护应当完整、准确、全面贯彻新发展理念，坚定不移走以生态优先、绿色发展为导向的高质量发展新路子，提升和强化国家重要能源和战略资源基地的地位，服务和保障国家能源安全，加快传统煤炭产业转型升级，延伸煤炭产业链条，提高煤炭清洁高效利用水平，推动自治区能源经济高质量发展。
适用语境与履行义务
-/
def check_907ec407a9dd_3 : Rule :=
  ⟨"煤炭开发利用和资源保护", "煤炭开发利用和资源保护", "", "完整、准确、全面贯彻新发展理念，坚定不移走以生态优先、绿色发展为导向的高质量发展新路子，提升和强化国家重要能源和战略资源基地的地位，服务和保障国家能源安全，加快传统煤炭产业转型升级，延伸煤炭产业链条，提高煤炭清洁高效利用水平，推动自治区能源经济高质量发展", .duty⟩
theorem rule_907ec407a9dd_3 (e : Evidence) :
    review check_907ec407a9dd_3 e = outcome check_907ec407a9dd_3.mode true ↔ e.sameEvent = true ∧
    e.applies check_907ec407a9dd_3.context = .yes ∧ e.party check_907ec407a9dd_3.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_907ec407a9dd_3.action = .yes ∧ qualification check_907ec407a9dd_3 e = .yes :=
  review_iff check_907ec407a9dd_3 e
example : tests check_907ec407a9dd_3 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《内蒙古自治区特种设备安全监察条例》
https://flk.npc.gov.cn/detail?id=ff80818181669aeb01816b7e242c1db7
原文节选
第四十三条（节选）　特种设备使用单位不得擅自动用、调换、隐匿、转移、变卖、损毁被查封、扣押的特种设备及其主要部件。
适用语境与禁止行为
-/
def check_9e1afc177b30_43 : Rule :=
  ⟨"特种设备使用单位", "特种设备使用单位", "", "擅自动用、调换、隐匿、转移、变卖、损毁被查封、扣押的特种设备及其主要部件", .ban⟩
theorem rule_9e1afc177b30_43 (e : Evidence) :
    review check_9e1afc177b30_43 e = outcome check_9e1afc177b30_43.mode true ↔ e.sameEvent = true ∧
    e.applies check_9e1afc177b30_43.context = .yes ∧ e.party check_9e1afc177b30_43.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_9e1afc177b30_43.action = .yes ∧ qualification check_9e1afc177b30_43 e = .yes :=
  review_iff check_9e1afc177b30_43 e
example : tests check_9e1afc177b30_43 =
    [.forbiddenAct, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .noSuchAct, .pending, .forbiddenAct, .forbiddenAct] := by rfl

/- 《内蒙古自治区电信设施建设和保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282c42ef6f5c
原文节选
第三十六条（节选）　收购、运输废旧电信设施应当按照国家和自治区有关规定执行。
适用语境与履行义务
-/
def check_4ec95f7c3ceb_36 : Rule :=
  ⟨"收购、运输废旧电信设施", "收购、运输废旧电信设施", "", "按照国家和自治区有关规定执行", .duty⟩
theorem rule_4ec95f7c3ceb_36 (e : Evidence) :
    review check_4ec95f7c3ceb_36 e = outcome check_4ec95f7c3ceb_36.mode true ↔ e.sameEvent = true ∧
    e.applies check_4ec95f7c3ceb_36.context = .yes ∧ e.party check_4ec95f7c3ceb_36.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_4ec95f7c3ceb_36.action = .yes ∧ qualification check_4ec95f7c3ceb_36 e = .yes :=
  review_iff check_4ec95f7c3ceb_36 e
example : tests check_4ec95f7c3ceb_36 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《内蒙古自治区科学技术协会条例》
https://flk.npc.gov.cn/detail?id=ff808181842c261c01854205e9a14d0e
原文节选
第十条（节选）　苏木乡镇(街道)、嘎查村(社区)各类专业技术研究会(协会)是基层群众自愿组成的开展科学技术活动的群众组织,旗县(市、区)科协应当对其进行业务指导。
适用语境与履行义务
-/
def check_f5fc88e3f300_10 : Rule :=
  ⟨"苏木乡镇(街道)、嘎查村(社区)各类专业技术研究会(协会)是基层群众自愿组成的开展科学技术活动的群众组织,旗县(市、区)科协", "苏木乡镇(街道)、嘎查村(社区)各类专业技术研究会(协会)是基层群众自愿组成的开展科学技术活动的群众组织,旗县(市、区)科协", "", "对其进行业务指导", .duty⟩
theorem rule_f5fc88e3f300_10 (e : Evidence) :
    review check_f5fc88e3f300_10 e = outcome check_f5fc88e3f300_10.mode true ↔ e.sameEvent = true ∧
    e.applies check_f5fc88e3f300_10.context = .yes ∧ e.party check_f5fc88e3f300_10.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_f5fc88e3f300_10.action = .yes ∧ qualification check_f5fc88e3f300_10 e = .yes :=
  review_iff check_f5fc88e3f300_10 e
example : tests check_f5fc88e3f300_10 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《内蒙古自治区科学技术进步条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a10f05daaf751e
原文节选
第二十四条（节选）　旗县级以上人民政府应当完善农牧业技术推广体系，创新发展科技特派员制度，引导农牧业技术推广机构和农牧业技术研究开发机构、农村牧区群众性科学技术组织为农牧业科技创新创业、技术推广提供指导和服务，为从业人员提供科学技术培训和指导。
适用语境与履行义务
-/
def check_455e1f8db19a_24 : Rule :=
  ⟨"旗县级以上人民政府", "旗县级以上人民政府", "", "完善农牧业技术推广体系，创新发展科技特派员制度，引导农牧业技术推广机构和农牧业技术研究开发机构、农村牧区群众性科学技术组织为农牧业科技创新创业、技术推广提供指导和服务，为从业人员提供科学技术培训和指导", .duty⟩
theorem rule_455e1f8db19a_24 (e : Evidence) :
    review check_455e1f8db19a_24 e = outcome check_455e1f8db19a_24.mode true ↔ e.sameEvent = true ∧
    e.applies check_455e1f8db19a_24.context = .yes ∧ e.party check_455e1f8db19a_24.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_455e1f8db19a_24.action = .yes ∧ qualification check_455e1f8db19a_24 e = .yes :=
  review_iff check_455e1f8db19a_24 e
example : tests check_455e1f8db19a_24 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《内蒙古自治区筑牢祖国北疆安全稳定屏障促进条例》
https://flk.npc.gov.cn/detail?id=ff80818189b5beeb0189fc7f7155428f
原文节选
第四十七条（节选）　巩固发展民族团结应当以坚持和完善民族区域自治制度为根本，做到统一和自治相结合、民族因素和区域因素相结合，把维护国家统一和民族团结作为各民族最高利益，坚持各民族享有平等权利、履行平等义务，共同团结奋斗，共同繁荣发展。
适用语境与履行义务
-/
def check_18b607b76238_47 : Rule :=
  ⟨"巩固发展民族团结", "巩固发展民族团结", "", "以坚持和完善民族区域自治制度为根本，做到统一和自治相结合、民族因素和区域因素相结合，把维护国家统一和民族团结作为各民族最高利益，坚持各民族享有平等权利、履行平等义务，共同团结奋斗，共同繁荣发展", .duty⟩
theorem rule_18b607b76238_47 (e : Evidence) :
    review check_18b607b76238_47 e = outcome check_18b607b76238_47.mode true ↔ e.sameEvent = true ∧
    e.applies check_18b607b76238_47.context = .yes ∧ e.party check_18b607b76238_47.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_18b607b76238_47.action = .yes ∧ qualification check_18b607b76238_47 e = .yes :=
  review_iff check_18b607b76238_47 e
example : tests check_18b607b76238_47 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《内蒙古自治区红十字会条例》
https://flk.npc.gov.cn/detail?id=ff80808172b5f24f01732c5e34ea376c
原文节选
第十三条（节选）　红十字会基层组织所在单位应当为其开展工作提供必要的保障。
适用语境与履行义务
-/
def check_6d56e5c5938b_13 : Rule :=
  ⟨"红十字会基层组织所在单位", "红十字会基层组织所在单位", "", "为其开展工作提供必要的保障", .duty⟩
theorem rule_6d56e5c5938b_13 (e : Evidence) :
    review check_6d56e5c5938b_13 e = outcome check_6d56e5c5938b_13.mode true ↔ e.sameEvent = true ∧
    e.applies check_6d56e5c5938b_13.context = .yes ∧ e.party check_6d56e5c5938b_13.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_6d56e5c5938b_13.action = .yes ∧ qualification check_6d56e5c5938b_13 e = .yes :=
  review_iff check_6d56e5c5938b_13 e
example : tests check_6d56e5c5938b_13 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《内蒙古自治区统计管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161285479ae13f6
原文节选
第五条（节选）　一切单位和公民对违反统计法律、法规的行为进行检举、揭发和控告，受法律保护，任何人不得打击报复。
适用语境与禁止行为
-/
def check_1ff5b670963e_5 : Rule :=
  ⟨"一切单位和公民对违反统计法律、法规的行为进行检举、揭发和控告，受法律保护", "任何人", "", "打击报复", .ban⟩
theorem rule_1ff5b670963e_5 (e : Evidence) :
    review check_1ff5b670963e_5 e = outcome check_1ff5b670963e_5.mode true ↔ e.sameEvent = true ∧
    e.applies check_1ff5b670963e_5.context = .yes ∧ e.party check_1ff5b670963e_5.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_1ff5b670963e_5.action = .yes ∧ qualification check_1ff5b670963e_5 e = .yes :=
  review_iff check_1ff5b670963e_5 e
example : tests check_1ff5b670963e_5 =
    [.forbiddenAct, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .noSuchAct, .pending, .forbiddenAct, .forbiddenAct] := by rfl

/- 《内蒙古自治区统计管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161285479ae13f6
原文节选
第十四条（节选）　自治区、设区的市人民政府、盟行政公署统计机关，有权向下一级统计机关委派具备相应职务或者专业职称的统计检查特派员，代表委派机关查处所在地区内有重大影响和难于处理的违反统计法律、法规的案件。
适用语境与行使权利
-/
def check_1ff5b670963e_14 : Rule :=
  ⟨"自治区、设区的市人民政府、盟行政公署统计机关", "自治区、设区的市人民政府、盟行政公署统计机关", "", "向下一级统计机关委派具备相应职务或者专业职称的统计检查特派员，代表委派机关查处所在地区内有重大影响和难于处理的违反统计法律、法规的案件", .right⟩
theorem rule_1ff5b670963e_14 (e : Evidence) :
    review check_1ff5b670963e_14 e = outcome check_1ff5b670963e_14.mode true ↔ e.sameEvent = true ∧
    e.applies check_1ff5b670963e_14.context = .yes ∧ e.party check_1ff5b670963e_14.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_1ff5b670963e_14.action = .yes ∧ qualification check_1ff5b670963e_14 e = .yes :=
  review_iff check_1ff5b670963e_14 e
example : tests check_1ff5b670963e_14 =
    [.exercised, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .unusedRight, .pending, .exercised, .exercised] := by rfl

/- 《内蒙古自治区老年人权益保障条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb65c68cfd0167e98e8b9746ef
原文节选
第十三条（节选）　有独立生活能力的成年子女或者其他亲属要求老年人给予经济资助或者物质帮助，或者要求老年人承担其因婚姻、购置资产等原因形成的债务，老年人有权拒绝。
适用语境与行使权利
-/
def check_bbafc62abd6b_13 : Rule :=
  ⟨"有独立生活能力的成年子女或者其他亲属要求老年人给予经济资助或者物质帮助，或者要求老年人承担其因婚姻、购置资产等原因形成的债务", "老年人", "", "拒绝", .right⟩
theorem rule_bbafc62abd6b_13 (e : Evidence) :
    review check_bbafc62abd6b_13 e = outcome check_bbafc62abd6b_13.mode true ↔ e.sameEvent = true ∧
    e.applies check_bbafc62abd6b_13.context = .yes ∧ e.party check_bbafc62abd6b_13.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_bbafc62abd6b_13.action = .yes ∧ qualification check_bbafc62abd6b_13 e = .yes :=
  review_iff check_bbafc62abd6b_13 e
example : tests check_bbafc62abd6b_13 =
    [.exercised, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .unusedRight, .pending, .exercised, .exercised] := by rfl

/- 《内蒙古自治区肉业高质量发展促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24e05b018cae4362ff245c
原文节选
第三条（节选）　肉业高质量发展促进工作应当以生态优先、绿色发展为导向，与乡村振兴相结合，坚持市场主导、政府支持、社会参与、产业融合和科技支撑的原则。
适用语境与履行义务
-/
def check_8c196b277867_3 : Rule :=
  ⟨"肉业高质量发展促进工作", "肉业高质量发展促进工作", "", "以生态优先、绿色发展为导向，与乡村振兴相结合，坚持市场主导、政府支持、社会参与、产业融合和科技支撑的原则", .duty⟩
theorem rule_8c196b277867_3 (e : Evidence) :
    review check_8c196b277867_3 e = outcome check_8c196b277867_3.mode true ↔ e.sameEvent = true ∧
    e.applies check_8c196b277867_3.context = .yes ∧ e.party check_8c196b277867_3.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_8c196b277867_3.action = .yes ∧ qualification check_8c196b277867_3 e = .yes :=
  review_iff check_8c196b277867_3 e
example : tests check_8c196b277867_3 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《内蒙古自治区草畜平衡和禁牧休牧条例》
https://flk.npc.gov.cn/detail?id=ff808181971b897301978cc2bbc63df4
原文节选
第三条（节选）　草畜平衡和禁牧休牧工作应当坚持中国共产党的领导，以铸牢中华民族共同体意识为工作主线，坚持以生态优先、绿色发展为导向，坚持以草原生态保护为目标，自然恢复为主的方针，坚持因地制宜、分类指导，以草定畜、动态平衡，责权明确、奖惩并举的原则。
适用语境与履行义务
-/
def check_f8399a4da9b8_3 : Rule :=
  ⟨"草畜平衡和禁牧休牧工作", "草畜平衡和禁牧休牧工作", "", "坚持中国共产党的领导，以铸牢中华民族共同体意识为工作主线，坚持以生态优先、绿色发展为导向，坚持以草原生态保护为目标，自然恢复为主的方针，坚持因地制宜、分类指导，以草定畜、动态平衡，责权明确、奖惩并举的原则", .duty⟩
theorem rule_f8399a4da9b8_3 (e : Evidence) :
    review check_f8399a4da9b8_3 e = outcome check_f8399a4da9b8_3.mode true ↔ e.sameEvent = true ∧
    e.applies check_f8399a4da9b8_3.context = .yes ∧ e.party check_f8399a4da9b8_3.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_f8399a4da9b8_3.action = .yes ∧ qualification check_f8399a4da9b8_3 e = .yes :=
  review_iff check_f8399a4da9b8_3 e
example : tests check_f8399a4da9b8_3 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《内蒙古自治区防沙治沙条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd759019b359e648a3579
原文节选
第三十一条（节选）　沙化土地治理应当突出重点，推进“三北”等重点生态工程建设，全力打好黄河“几字弯”攻坚战、科尔沁和浑善达克沙地歼灭战、河西走廊－塔克拉玛干沙漠边缘阻击战。
适用语境与履行义务
-/
def check_25760ed43daa_31 : Rule :=
  ⟨"沙化土地治理", "沙化土地治理", "", "突出重点，推进“三北”等重点生态工程建设，全力打好黄河“几字弯”攻坚战、科尔沁和浑善达克沙地歼灭战、河西走廊－塔克拉玛干沙漠边缘阻击战", .duty⟩
theorem rule_25760ed43daa_31 (e : Evidence) :
    review check_25760ed43daa_31 e = outcome check_25760ed43daa_31.mode true ↔ e.sameEvent = true ∧
    e.applies check_25760ed43daa_31.context = .yes ∧ e.party check_25760ed43daa_31.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_25760ed43daa_31.action = .yes ∧ qualification check_25760ed43daa_31 e = .yes :=
  review_iff check_25760ed43daa_31 e
example : tests check_25760ed43daa_31 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《内蒙古自治区防震减灾条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612892362148d6
原文节选
第五十四条（节选）　任何单位和个人对防震减灾活动中的违法行为，有权进行举报。
适用语境与行使权利
-/
def check_92768b507d8b_54 : Rule :=
  ⟨"任何单位和个人对防震减灾活动中的违法行为", "任何单位和个人对防震减灾活动中的违法行为", "", "进行举报", .right⟩
theorem rule_92768b507d8b_54 (e : Evidence) :
    review check_92768b507d8b_54 e = outcome check_92768b507d8b_54.mode true ↔ e.sameEvent = true ∧
    e.applies check_92768b507d8b_54.context = .yes ∧ e.party check_92768b507d8b_54.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_92768b507d8b_54.action = .yes ∧ qualification check_92768b507d8b_54 e = .yes :=
  review_iff check_92768b507d8b_54 e
example : tests check_92768b507d8b_54 =
    [.exercised, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .unusedRight, .pending, .exercised, .exercised] := by rfl

/- 《内蒙古自治区预算绩效管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601928f14aee22764
原文节选
第三条（节选）　预算绩效管理工作应当坚持中国共产党的领导，以铸牢中华民族共同体意识为工作主线，遵循全面推进、突出重点，科学规范、公开透明，权责对等、约束有力的原则，完整、准确、全面贯彻新发展理念，加快构建新发展格局，着力推动高质量发展。
适用语境与履行义务
-/
def check_dab818efd14d_3 : Rule :=
  ⟨"预算绩效管理工作", "预算绩效管理工作", "", "坚持中国共产党的领导，以铸牢中华民族共同体意识为工作主线，遵循全面推进、突出重点，科学规范、公开透明，权责对等、约束有力的原则，完整、准确、全面贯彻新发展理念，加快构建新发展格局，着力推动高质量发展", .duty⟩
theorem rule_dab818efd14d_3 (e : Evidence) :
    review check_dab818efd14d_3 e = outcome check_dab818efd14d_3.mode true ↔ e.sameEvent = true ∧
    e.applies check_dab818efd14d_3.context = .yes ∧ e.party check_dab818efd14d_3.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_dab818efd14d_3.action = .yes ∧ qualification check_dab818efd14d_3 e = .yes :=
  review_iff check_dab818efd14d_3 e
example : tests check_dab818efd14d_3 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《内蒙古自治区高速公路条例》
https://flk.npc.gov.cn/detail?id=ff808181989c88400198a1c934db3275
原文节选
第四条（节选）　自治区人民政府发展改革、住房和城乡建设、自然资源、审计、市场监督管理等部门和高速公路沿线所在地人民政府，应当在各自职责范围内，做好高速公路相关的监督、管理和服务工作。
适用语境与履行义务
-/
def check_3e52f676acb8_4 : Rule :=
  ⟨"自治区人民政府发展改革、住房和城乡建设、自然资源、审计、市场监督管理等部门和高速公路沿线所在地人民政府", "自治区人民政府发展改革、住房和城乡建设、自然资源、审计、市场监督管理等部门和高速公路沿线所在地人民政府", "", "在各自职责范围内，做好高速公路相关的监督、管理和服务工作", .duty⟩
theorem rule_3e52f676acb8_4 (e : Evidence) :
    review check_3e52f676acb8_4 e = outcome check_3e52f676acb8_4.mode true ↔ e.sameEvent = true ∧
    e.applies check_3e52f676acb8_4.context = .yes ∧ e.party check_3e52f676acb8_4.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_3e52f676acb8_4.action = .yes ∧ qualification check_3e52f676acb8_4 e = .yes :=
  review_iff check_3e52f676acb8_4 e
example : tests check_3e52f676acb8_4 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

end LocalLaw.Supplement

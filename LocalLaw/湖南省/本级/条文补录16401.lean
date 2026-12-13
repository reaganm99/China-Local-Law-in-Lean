import LocalLaw.ScopedActs

/- 按整句核对适用语境、主体、例外、行为和明示方式。共同前提和省略的主体必须结合上下文另核。
上下文和主体按最后一处逗号分段定位，须合读。若一侧省略，使用前置语整体定位并另行核对。只有在同一事件中同时核实行为及方式，才确认行为命中。
否定、并列、择一、数量、时点和程序等内部条件由外部依原文核实。未命中不能直接推出合法或违法。
本组区分义务、禁止、权利和可选行为。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.ScopedActs

/- 《中国（湖南）自由贸易试验区条例》
https://flk.npc.gov.cn/detail?id=ff8081817e5815dc017e767ffe7c311c
原文节选
第四十六条（节选）　不得妨碍各类市场主体依法平等进入和退出市场、限制商品和要素在地区之间自由流动，
单独分句中的禁止行为
-/
-- 只核对所引行为，前置限定与主体合读。省略条件和主体、后续分支及例外须按原条核实。
def check_d2f6b02d9abf_46 : Rule :=
  ⟨"本条适用范围与共同条件", "本分句依上下文确定的适用主体", "", "妨碍各类市场主体依法平等进入和退出市场、限制商品和要素在地区之间自由流动", .ban⟩
theorem rule_d2f6b02d9abf_46 (e : Evidence) :
    review check_d2f6b02d9abf_46 e = outcome check_d2f6b02d9abf_46.mode true ↔ e.sameEvent = true ∧
    e.applies check_d2f6b02d9abf_46.context = .yes ∧ e.party check_d2f6b02d9abf_46.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_d2f6b02d9abf_46.action = .yes ∧ qualification check_d2f6b02d9abf_46 e = .yes :=
  review_iff check_d2f6b02d9abf_46 e
example : tests check_d2f6b02d9abf_46 =
    [.forbiddenAct, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .noSuchAct, .pending, .forbiddenAct, .forbiddenAct] := by rfl

/- 《湖南省人民代表大会代表建议、批评和意见工作条例》
https://flk.npc.gov.cn/detail?id=ff80818188d322d50189068fe8a7447b
原文节选
第十三条（节选）　代表建议、批评和意见认为需要制定新的地方性法规、政策，或者需要对现行地方性法规、政策进行修改或者废止的，办理单位应当进行论证，提出是否需要制定、修改或者废止地方性法规、政策的意见；
单独分句中的履行义务
-/
-- 只核对所引行为，前置限定与主体合读。省略条件和主体、后续分支及例外须按原条核实。
def check_78973d791531_13 : Rule :=
  ⟨"代表建议、批评和意见认为需要制定新的地方性法规、政策，或者需要对现行地方性法规、政策进行修改或者废止的", "办理单位", "", "进行论证，提出是否需要制定、修改或者废止地方性法规、政策的意见", .duty⟩
theorem rule_78973d791531_13 (e : Evidence) :
    review check_78973d791531_13 e = outcome check_78973d791531_13.mode true ↔ e.sameEvent = true ∧
    e.applies check_78973d791531_13.context = .yes ∧ e.party check_78973d791531_13.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_78973d791531_13.action = .yes ∧ qualification check_78973d791531_13 e = .yes :=
  review_iff check_78973d791531_13 e
example : tests check_78973d791531_13 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《湖南省人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=ff808181927f12760193f26411414c8a
原文节选
第二十六条（节选）　对列入会议议程的议案，如有重大问题需要进一步调查研究的，经主席团提出，大会全体会议决定，可以授权省人民代表大会常务委员会审议决定，并报省人民代表大会下次会议备案；
单独分句中的选择办理
-/
-- 只核对所引行为，前置限定与主体合读。省略条件和主体、后续分支及例外须按原条核实。
def check_af71b7de1f3a_26 : Rule :=
  ⟨"对列入会议议程的议案，如有重大问题需要进一步调查研究的，经主席团提出，大会全体会议决定，", "本分句依上下文确定的适用主体", "", "授权省人民代表大会常务委员会审议决定，并报省人民代表大会下次会议备案", .choice⟩
theorem rule_af71b7de1f3a_26 (e : Evidence) :
    review check_af71b7de1f3a_26 e = outcome check_af71b7de1f3a_26.mode true ↔ e.sameEvent = true ∧
    e.applies check_af71b7de1f3a_26.context = .yes ∧ e.party check_af71b7de1f3a_26.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_af71b7de1f3a_26.action = .yes ∧ qualification check_af71b7de1f3a_26 e = .yes :=
  review_iff check_af71b7de1f3a_26 e
example : tests check_af71b7de1f3a_26 =
    [.chosen, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .notChosen, .pending, .chosen, .chosen] := by rfl

/- 《湖南省优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0931019401d102b70af3
原文节选
第三十五条（节选）　确需企业提出申请的，应当简化申报手续，推行全程网上办理，实现快速兑现。
单独分句中的履行义务
-/
-- 只核对所引行为，前置限定与主体合读。省略条件和主体、后续分支及例外须按原条核实。
def check_383ee5cc2574_35 : Rule :=
  ⟨"确需企业提出申请的，", "本分句依上下文确定的适用主体", "", "简化申报手续，推行全程网上办理，实现快速兑现", .duty⟩
theorem rule_383ee5cc2574_35 (e : Evidence) :
    review check_383ee5cc2574_35 e = outcome check_383ee5cc2574_35.mode true ↔ e.sameEvent = true ∧
    e.applies check_383ee5cc2574_35.context = .yes ∧ e.party check_383ee5cc2574_35.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_383ee5cc2574_35.action = .yes ∧ qualification check_383ee5cc2574_35 e = .yes :=
  review_iff check_383ee5cc2574_35 e
example : tests check_383ee5cc2574_35 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《湖南省促进学生心理健康条例》
https://flk.npc.gov.cn/detail?id=ff808181971b897301976232010f0610
原文节选
第八条（节选）　学校应当重点关注留守、流动、残疾、遭遇欺凌、家庭变故等在校学生以及因违法犯罪被依法处罚的未成年学生，及时掌握其心理健康状况，提供关爱服务；
单独分句中的履行义务
-/
-- 只核对所引行为，前置限定与主体合读。省略条件和主体、后续分支及例外须按原条核实。
def check_f33475c3527e_8 : Rule :=
  ⟨"本条适用范围与共同条件", "学校", "", "重点关注留守、流动、残疾、遭遇欺凌、家庭变故等在校学生以及因违法犯罪被依法处罚的未成年学生，及时掌握其心理健康状况，提供关爱服务", .duty⟩
theorem rule_f33475c3527e_8 (e : Evidence) :
    review check_f33475c3527e_8 e = outcome check_f33475c3527e_8.mode true ↔ e.sameEvent = true ∧
    e.applies check_f33475c3527e_8.context = .yes ∧ e.party check_f33475c3527e_8.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_f33475c3527e_8.action = .yes ∧ qualification check_f33475c3527e_8 e = .yes :=
  review_iff check_f33475c3527e_8 e
example : tests check_f33475c3527e_8 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《湖南省县级以下人民代表大会代表直接选举细则》
https://flk.npc.gov.cn/detail?id=ff8081817bc2fb63017bc30fc8fa00a2
原文节选
第三十六条（节选）　选举时应当设有秘密写票处。
单独分句中的履行义务
-/
-- 只核对所引行为，前置限定与主体合读。省略条件和主体、后续分支及例外须按原条核实。
def check_27397d0c188a_36 : Rule :=
  ⟨"选举时", "本分句依上下文确定的适用主体", "", "设有秘密写票处", .duty⟩
theorem rule_27397d0c188a_36 (e : Evidence) :
    review check_27397d0c188a_36 e = outcome check_27397d0c188a_36.mode true ↔ e.sameEvent = true ∧
    e.applies check_27397d0c188a_36.context = .yes ∧ e.party check_27397d0c188a_36.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_27397d0c188a_36.action = .yes ∧ qualification check_27397d0c188a_36 e = .yes :=
  review_iff check_27397d0c188a_36 e
example : tests check_27397d0c188a_36 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《湖南省商品修理、更换、退货责任规定》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161286977502812
原文节选
第十八条（节选）　因商品修理、更换、退货发生纠纷，消费者与经营者可以协商或者请求保护消费者权益的组织调解解决，
单独分句中的选择办理
-/
-- 只核对所引行为，前置限定与主体合读。省略条件和主体、后续分支及例外须按原条核实。
def check_4ca434741c2d_18 : Rule :=
  ⟨"因商品修理、更换、退货发生纠纷", "消费者与经营者", "", "协商或者请求保护消费者权益的组织调解解决", .choice⟩
theorem rule_4ca434741c2d_18 (e : Evidence) :
    review check_4ca434741c2d_18 e = outcome check_4ca434741c2d_18.mode true ↔ e.sameEvent = true ∧
    e.applies check_4ca434741c2d_18.context = .yes ∧ e.party check_4ca434741c2d_18.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_4ca434741c2d_18.action = .yes ∧ qualification check_4ca434741c2d_18 e = .yes :=
  review_iff check_4ca434741c2d_18 e
example : tests check_4ca434741c2d_18 =
    [.chosen, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .notChosen, .pending, .chosen, .chosen] := by rfl

/- 《湖南省土地监察条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612880f67a3a61
原文节选
第二十三条（节选）　土地管理部门在作出行政处罚决定前，应当依法向当事人告知给予行政处罚的事实、理由和依据，听取当事人的陈述和申辩；
单独分句中的履行义务
-/
-- 只核对所引行为，前置限定与主体合读。省略条件和主体、后续分支及例外须按原条核实。
def check_5139f0d95453_23 : Rule :=
  ⟨"土地管理部门在作出行政处罚决定前，", "本分句依上下文确定的适用主体", "", "依法向当事人告知给予行政处罚的事实、理由和依据，听取当事人的陈述和申辩", .duty⟩
theorem rule_5139f0d95453_23 (e : Evidence) :
    review check_5139f0d95453_23 e = outcome check_5139f0d95453_23.mode true ↔ e.sameEvent = true ∧
    e.applies check_5139f0d95453_23.context = .yes ∧ e.party check_5139f0d95453_23.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_5139f0d95453_23.action = .yes ∧ qualification check_5139f0d95453_23 e = .yes :=
  review_iff check_5139f0d95453_23 e
example : tests check_5139f0d95453_23 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《湖南省土地监察条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612880f67a3a61
原文节选
第三十条（节选）　土地监察人员依法执行职务受法律保护，任何单位和个人不得非法干扰和阻挠，
单独分句中的禁止行为
-/
-- 只核对所引行为，前置限定与主体合读。省略条件和主体、后续分支及例外须按原条核实。
def check_5139f0d95453_30 : Rule :=
  ⟨"土地监察人员依法执行职务受法律保护", "任何单位和个人", "", "非法干扰和阻挠", .ban⟩
theorem rule_5139f0d95453_30 (e : Evidence) :
    review check_5139f0d95453_30 e = outcome check_5139f0d95453_30.mode true ↔ e.sameEvent = true ∧
    e.applies check_5139f0d95453_30.context = .yes ∧ e.party check_5139f0d95453_30.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_5139f0d95453_30.action = .yes ∧ qualification check_5139f0d95453_30 e = .yes :=
  review_iff check_5139f0d95453_30 e
example : tests check_5139f0d95453_30 =
    [.forbiddenAct, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .noSuchAct, .pending, .forbiddenAct, .forbiddenAct] := by rfl

/- 《湖南省城镇居民住宅区消防安全管理若干规定》
https://flk.npc.gov.cn/detail?id=ff8081818e750883018ea2cb3c8a7a40
原文节选
第四条（节选）　未成立业主委员会的居民住宅区，居（村）民委员会应当在镇人民政府、街道办事处的指导下具体组织业主、物业使用人做好住宅区的消防安全管理。
单独分句中的履行义务
-/
-- 只核对所引行为，前置限定与主体合读。省略条件和主体、后续分支及例外须按原条核实。
def check_7d0b331d56b6_4 : Rule :=
  ⟨"未成立业主委员会的居民住宅区", "居（村）民委员会", "", "在镇人民政府、街道办事处的指导下具体组织业主、物业使用人做好住宅区的消防安全管理", .duty⟩
theorem rule_7d0b331d56b6_4 (e : Evidence) :
    review check_7d0b331d56b6_4 e = outcome check_7d0b331d56b6_4.mode true ↔ e.sameEvent = true ∧
    e.applies check_7d0b331d56b6_4.context = .yes ∧ e.party check_7d0b331d56b6_4.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_7d0b331d56b6_4.action = .yes ∧ qualification check_7d0b331d56b6_4 e = .yes :=
  review_iff check_7d0b331d56b6_4 e
example : tests check_7d0b331d56b6_4 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《湖南省实施《中华人民共和国动物防疫法》办法》
https://flk.npc.gov.cn/detail?id=ff8081818a1cb709018acf8d8f584584
原文节选
第十五条（节选）　禁止将无害化处理产物作为食品销售或者用于食品生产。
单独分句中的禁止行为
-/
-- 只核对所引行为，前置限定与主体合读。省略条件和主体、后续分支及例外须按原条核实。
def check_44f9854dd5e5_15 : Rule :=
  ⟨"本条适用范围与共同条件", "本分句依上下文确定的适用主体", "", "将无害化处理产物作为食品销售或者用于食品生产", .ban⟩
theorem rule_44f9854dd5e5_15 (e : Evidence) :
    review check_44f9854dd5e5_15 e = outcome check_44f9854dd5e5_15.mode true ↔ e.sameEvent = true ∧
    e.applies check_44f9854dd5e5_15.context = .yes ∧ e.party check_44f9854dd5e5_15.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_44f9854dd5e5_15.action = .yes ∧ qualification check_44f9854dd5e5_15 e = .yes :=
  review_iff check_44f9854dd5e5_15 e
example : tests check_44f9854dd5e5_15 =
    [.forbiddenAct, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .noSuchAct, .pending, .forbiddenAct, .forbiddenAct] := by rfl

/- 《湖南省实施《中华人民共和国台湾同胞投资保护法》办法》
https://flk.npc.gov.cn/detail?id=ff808081752b7d430176936c33702390
原文节选
第二十四条（节选）　台湾同胞投资者个人及其随行家属和台湾同胞投资企业中的台湾同胞职工及其随行家属可以按照有关规定，持台湾地区或者其他国家、地区的有效机动车驾驶证，到公安交通管理部门申请换领机动车驾驶证或者临时机动车驾驶证。
单独分句中的选择办理
-/
-- 只核对所引行为，前置限定与主体合读。省略条件和主体、后续分支及例外须按原条核实。
def check_48b801e6f720_24 : Rule :=
  ⟨"台湾同胞投资者个人及其随行家属和台湾同胞投资企业中的台湾同胞职工及其随行家属", "本分句依上下文确定的适用主体", "", "按照有关规定，持台湾地区或者其他国家、地区的有效机动车驾驶证，到公安交通管理部门申请换领机动车驾驶证或者临时机动车驾驶证", .choice⟩
theorem rule_48b801e6f720_24 (e : Evidence) :
    review check_48b801e6f720_24 e = outcome check_48b801e6f720_24.mode true ↔ e.sameEvent = true ∧
    e.applies check_48b801e6f720_24.context = .yes ∧ e.party check_48b801e6f720_24.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_48b801e6f720_24.action = .yes ∧ qualification check_48b801e6f720_24 e = .yes :=
  review_iff check_48b801e6f720_24 e
example : tests check_48b801e6f720_24 =
    [.chosen, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .notChosen, .pending, .chosen, .chosen] := by rfl

/- 《湖南省实施《中华人民共和国村民委员会组织法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612875ee6c33d0
原文节选
第十条（节选）　村民小组会议的决定不得与宪法、法律、法规和国家的政策相抵触，
单独分句中的禁止行为
-/
-- 只核对所引行为，前置限定与主体合读。省略条件和主体、后续分支及例外须按原条核实。
def check_6e5d76538edc_10 : Rule :=
  ⟨"本条适用范围与共同条件", "村民小组会议的决定", "", "与宪法、法律、法规和国家的政策相抵触", .ban⟩
theorem rule_6e5d76538edc_10 (e : Evidence) :
    review check_6e5d76538edc_10 e = outcome check_6e5d76538edc_10.mode true ↔ e.sameEvent = true ∧
    e.applies check_6e5d76538edc_10.context = .yes ∧ e.party check_6e5d76538edc_10.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_6e5d76538edc_10.action = .yes ∧ qualification check_6e5d76538edc_10 e = .yes :=
  review_iff check_6e5d76538edc_10 e
example : tests check_6e5d76538edc_10 =
    [.forbiddenAct, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .noSuchAct, .pending, .forbiddenAct, .forbiddenAct] := by rfl

/- 《湖南省实施《中华人民共和国母婴保健法》办法》
https://flk.npc.gov.cn/detail?id=ff808181927f127601961dbba8df62ba
原文节选
第八条（节选）　医疗保健机构开展婚前医学检查应当保证质量，方便群众，并根据实际需要开展巡回婚前医学检查服务。
单独分句中的履行义务
-/
-- 只核对所引行为，前置限定与主体合读。省略条件和主体、后续分支及例外须按原条核实。
def check_d836c11ece02_8 : Rule :=
  ⟨"医疗保健机构开展婚前医学检查", "本分句依上下文确定的适用主体", "", "保证质量，方便群众，并根据实际需要开展巡回婚前医学检查服务", .duty⟩
theorem rule_d836c11ece02_8 (e : Evidence) :
    review check_d836c11ece02_8 e = outcome check_d836c11ece02_8.mode true ↔ e.sameEvent = true ∧
    e.applies check_d836c11ece02_8.context = .yes ∧ e.party check_d836c11ece02_8.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_d836c11ece02_8.action = .yes ∧ qualification check_d836c11ece02_8 e = .yes :=
  review_iff check_d836c11ece02_8 e
example : tests check_d836c11ece02_8 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《湖南省实施《中华人民共和国母婴保健法》办法》
https://flk.npc.gov.cn/detail?id=ff808181927f127601961dbba8df62ba
原文节选
第十条（节选）　医疗保健机构在婚前医学检查中发现不能确诊的疾病，应当转到有确诊条件的医疗保健机构或者卫生健康行政部门指定的其他医疗机构进行检查。
单独分句中的履行义务
-/
-- 只核对所引行为，前置限定与主体合读。省略条件和主体、后续分支及例外须按原条核实。
def check_d836c11ece02_10 : Rule :=
  ⟨"医疗保健机构在婚前医学检查中发现不能确诊的疾病，", "本分句依上下文确定的适用主体", "", "转到有确诊条件的医疗保健机构或者卫生健康行政部门指定的其他医疗机构进行检查", .duty⟩
theorem rule_d836c11ece02_10 (e : Evidence) :
    review check_d836c11ece02_10 e = outcome check_d836c11ece02_10.mode true ↔ e.sameEvent = true ∧
    e.applies check_d836c11ece02_10.context = .yes ∧ e.party check_d836c11ece02_10.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_d836c11ece02_10.action = .yes ∧ qualification check_d836c11ece02_10 e = .yes :=
  review_iff check_d836c11ece02_10 e
example : tests check_d836c11ece02_10 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《湖南省实施《中华人民共和国民族区域自治法》若干规定》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a05bf7f78a6816
原文节选
第二十九条（节选）　安排的少数民族医疗减免经费应当用于经济特别困难群众医疗费的减免，并随着经济发展和财政收入的增长逐步增加。
单独分句中的履行义务
-/
-- 只核对所引行为，前置限定与主体合读。省略条件和主体、后续分支及例外须按原条核实。
def check_643b93908dd5_29 : Rule :=
  ⟨"安排的少数民族医疗减免经费", "本分句依上下文确定的适用主体", "", "用于经济特别困难群众医疗费的减免，并随着经济发展和财政收入的增长逐步增加", .duty⟩
theorem rule_643b93908dd5_29 (e : Evidence) :
    review check_643b93908dd5_29 e = outcome check_643b93908dd5_29.mode true ↔ e.sameEvent = true ∧
    e.applies check_643b93908dd5_29.context = .yes ∧ e.party check_643b93908dd5_29.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_643b93908dd5_29.action = .yes ∧ qualification check_643b93908dd5_29 e = .yes :=
  review_iff check_643b93908dd5_29 e
example : tests check_643b93908dd5_29 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《湖南省实施《中华人民共和国气象法》办法》
https://flk.npc.gov.cn/detail?id=ff8081817b63b895017b778b4d147f43
原文节选
第七条（节选）　不得影响气象探测。
单独分句中的禁止行为
-/
-- 只核对所引行为，前置限定与主体合读。省略条件和主体、后续分支及例外须按原条核实。
def check_33a8cb61dc35_7 : Rule :=
  ⟨"本条适用范围与共同条件", "本分句依上下文确定的适用主体", "", "影响气象探测", .ban⟩
theorem rule_33a8cb61dc35_7 (e : Evidence) :
    review check_33a8cb61dc35_7 e = outcome check_33a8cb61dc35_7.mode true ↔ e.sameEvent = true ∧
    e.applies check_33a8cb61dc35_7.context = .yes ∧ e.party check_33a8cb61dc35_7.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_33a8cb61dc35_7.action = .yes ∧ qualification check_33a8cb61dc35_7 e = .yes :=
  review_iff check_33a8cb61dc35_7 e
example : tests check_33a8cb61dc35_7 =
    [.forbiddenAct, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .noSuchAct, .pending, .forbiddenAct, .forbiddenAct] := by rfl

/- 《湖南省实施《中华人民共和国消防法》办法》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0193f2640fad4a86
原文节选
第三十条（节选）　设置在高层建筑且楼层在四层以上的公众聚集场所还应当配备缓降器、逃生绳等逃生器材，并保持完好有效。
单独分句中的履行义务
-/
-- 只核对所引行为，前置限定与主体合读。省略条件和主体、后续分支及例外须按原条核实。
def check_043552042f00_30 : Rule :=
  ⟨"设置在高层建筑且楼层在四层以上的公众聚集场所还", "本分句依上下文确定的适用主体", "", "配备缓降器、逃生绳等逃生器材，并保持完好有效", .duty⟩
theorem rule_043552042f00_30 (e : Evidence) :
    review check_043552042f00_30 e = outcome check_043552042f00_30.mode true ↔ e.sameEvent = true ∧
    e.applies check_043552042f00_30.context = .yes ∧ e.party check_043552042f00_30.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_043552042f00_30.action = .yes ∧ qualification check_043552042f00_30 e = .yes :=
  review_iff check_043552042f00_30 e
example : tests check_043552042f00_30 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《湖南省实施《中华人民共和国清洁生产促进法》办法》
https://flk.npc.gov.cn/detail?id=ff808081752b7d430176b1a842ea3f28
原文节选
第八条（节选）　省人民政府工业和信息化行政主管部门应当会同有关行政主管部门组织编制地方清洁生产指南和技术手册;
单独分句中的履行义务
-/
-- 只核对所引行为，前置限定与主体合读。省略条件和主体、后续分支及例外须按原条核实。
def check_60933b87521f_8 : Rule :=
  ⟨"本条适用范围与共同条件", "省人民政府工业和信息化行政主管部门", "", "会同有关行政主管部门组织编制地方清洁生产指南和技术手册", .duty⟩
theorem rule_60933b87521f_8 (e : Evidence) :
    review check_60933b87521f_8 e = outcome check_60933b87521f_8.mode true ↔ e.sameEvent = true ∧
    e.applies check_60933b87521f_8.context = .yes ∧ e.party check_60933b87521f_8.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_60933b87521f_8.action = .yes ∧ qualification check_60933b87521f_8 e = .yes :=
  review_iff check_60933b87521f_8 e
example : tests check_60933b87521f_8 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《湖南省实施《中华人民共和国清洁生产促进法》办法》
https://flk.npc.gov.cn/detail?id=ff808081752b7d430176b1a842ea3f28
原文节选
第二十条（节选）　农业生产应当科学使用化肥，推广使用有机肥料;
单独分句中的履行义务
-/
-- 只核对所引行为，前置限定与主体合读。省略条件和主体、后续分支及例外须按原条核实。
def check_60933b87521f_20 : Rule :=
  ⟨"农业生产", "本分句依上下文确定的适用主体", "", "科学使用化肥，推广使用有机肥料", .duty⟩
theorem rule_60933b87521f_20 (e : Evidence) :
    review check_60933b87521f_20 e = outcome check_60933b87521f_20.mode true ↔ e.sameEvent = true ∧
    e.applies check_60933b87521f_20.context = .yes ∧ e.party check_60933b87521f_20.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_60933b87521f_20.action = .yes ∧ qualification check_60933b87521f_20 e = .yes :=
  review_iff check_60933b87521f_20 e
example : tests check_60933b87521f_20 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《湖南省实施《中华人民共和国道路交通安全法》办法》
https://flk.npc.gov.cn/detail?id=ff80808175265dd40176b17278082f91
原文节选
第二十六条（节选）　公安机关交通管理部门根据道路和交通流量的具体情况，可以限制摩托车上城市快速路行驶，
单独分句中的选择办理
-/
-- 只核对所引行为，前置限定与主体合读。省略条件和主体、后续分支及例外须按原条核实。
def check_bd2f37a387fe_26 : Rule :=
  ⟨"公安机关交通管理部门根据道路和交通流量的具体情况，", "本分句依上下文确定的适用主体", "", "限制摩托车上城市快速路行驶", .choice⟩
theorem rule_bd2f37a387fe_26 (e : Evidence) :
    review check_bd2f37a387fe_26 e = outcome check_bd2f37a387fe_26.mode true ↔ e.sameEvent = true ∧
    e.applies check_bd2f37a387fe_26.context = .yes ∧ e.party check_bd2f37a387fe_26.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_bd2f37a387fe_26.action = .yes ∧ qualification check_bd2f37a387fe_26 e = .yes :=
  review_iff check_bd2f37a387fe_26 e
example : tests check_bd2f37a387fe_26 =
    [.chosen, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .notChosen, .pending, .chosen, .chosen] := by rfl

/- 《湖南省实施《中华人民共和国道路交通安全法》办法》
https://flk.npc.gov.cn/detail?id=ff80808175265dd40176b17278082f91
原文节选
第六十四条（节选）　被处罚人逾期不交纳罚款的，由公安机关交通管理部门按照《道路交通安全法》的规定每日按罚款数额百分之三加处罚款，但是加处罚款的总额不得超过原罚款本数。
单独分句中的禁止行为
-/
-- 只核对所引行为，前置限定与主体合读。省略条件和主体、后续分支及例外须按原条核实。
def check_bd2f37a387fe_64 : Rule :=
  ⟨"被处罚人逾期不交纳罚款的，由公安机关交通管理部门按照《道路交通安全法》的规定每日按罚款数额百分之三加处罚款，但是加处罚款的总额", "本分句依上下文确定的适用主体", "", "超过原罚款本数", .ban⟩
theorem rule_bd2f37a387fe_64 (e : Evidence) :
    review check_bd2f37a387fe_64 e = outcome check_bd2f37a387fe_64.mode true ↔ e.sameEvent = true ∧
    e.applies check_bd2f37a387fe_64.context = .yes ∧ e.party check_bd2f37a387fe_64.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_bd2f37a387fe_64.action = .yes ∧ qualification check_bd2f37a387fe_64 e = .yes :=
  review_iff check_bd2f37a387fe_64 e
example : tests check_bd2f37a387fe_64 =
    [.forbiddenAct, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .noSuchAct, .pending, .forbiddenAct, .forbiddenAct] := by rfl

/- 《湖南省实施《中华人民共和国预防未成年人犯罪法》办法》
https://flk.npc.gov.cn/detail?id=ff8081817bc2fb63017bc301f412003e
原文节选
第六条（节选）　未成年人的父母或者其他监护人对未成年人的教育负有直接责任，应当经常对未成年人进行遵纪守法、文明礼貌、诚实守信、自理自护等方面的教育，培养未成年人良好的道德品质和文明行为。
单独分句中的履行义务
-/
-- 只核对所引行为，前置限定与主体合读。省略条件和主体、后续分支及例外须按原条核实。
def check_edab4d55ca21_6 : Rule :=
  ⟨"未成年人的父母或者其他监护人对未成年人的教育负有直接责任，", "本分句依上下文确定的适用主体", "", "经常对未成年人进行遵纪守法、文明礼貌、诚实守信、自理自护等方面的教育，培养未成年人良好的道德品质和文明行为", .duty⟩
theorem rule_edab4d55ca21_6 (e : Evidence) :
    review check_edab4d55ca21_6 e = outcome check_edab4d55ca21_6.mode true ↔ e.sameEvent = true ∧
    e.applies check_edab4d55ca21_6.context = .yes ∧ e.party check_edab4d55ca21_6.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_edab4d55ca21_6.action = .yes ∧ qualification check_edab4d55ca21_6 e = .yes :=
  review_iff check_edab4d55ca21_6 e
example : tests check_edab4d55ca21_6 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《湖南省实施《中华人民共和国预防未成年人犯罪法》办法》
https://flk.npc.gov.cn/detail?id=ff8081817bc2fb63017bc301f412003e
原文节选
第七条（节选）　未成年人的父母或者其他监护人和学校，对进入青春期的未成年人，应当根据其不同年龄段的生理、心理特点，适时进行青春期教育，给予生理、心理上的关心和指导。
单独分句中的履行义务
-/
-- 只核对所引行为，前置限定与主体合读。省略条件和主体、后续分支及例外须按原条核实。
def check_edab4d55ca21_7 : Rule :=
  ⟨"未成年人的父母或者其他监护人和学校，对进入青春期的未成年人，", "本分句依上下文确定的适用主体", "", "根据其不同年龄段的生理、心理特点，适时进行青春期教育，给予生理、心理上的关心和指导", .duty⟩
theorem rule_edab4d55ca21_7 (e : Evidence) :
    review check_edab4d55ca21_7 e = outcome check_edab4d55ca21_7.mode true ↔ e.sameEvent = true ∧
    e.applies check_edab4d55ca21_7.context = .yes ∧ e.party check_edab4d55ca21_7.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_edab4d55ca21_7.action = .yes ∧ qualification check_edab4d55ca21_7 e = .yes :=
  review_iff check_edab4d55ca21_7 e
example : tests check_edab4d55ca21_7 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《湖南省居民自建房安全管理若干规定》
https://flk.npc.gov.cn/detail?id=ff808181844230ec01854d9cf0c54147
原文节选
第四条（节选）　县级人民政府有关主管部门根据实际情况，可以将居民自建房安全管理有关行政处罚、行政许可委托街道办事处行使。
单独分句中的选择办理
-/
-- 只核对所引行为，前置限定与主体合读。省略条件和主体、后续分支及例外须按原条核实。
def check_908427f30307_4 : Rule :=
  ⟨"县级人民政府有关主管部门根据实际情况，", "本分句依上下文确定的适用主体", "", "将居民自建房安全管理有关行政处罚、行政许可委托街道办事处行使", .choice⟩
theorem rule_908427f30307_4 (e : Evidence) :
    review check_908427f30307_4 e = outcome check_908427f30307_4.mode true ↔ e.sameEvent = true ∧
    e.applies check_908427f30307_4.context = .yes ∧ e.party check_908427f30307_4.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_908427f30307_4.action = .yes ∧ qualification check_908427f30307_4 e = .yes :=
  review_iff check_908427f30307_4 e
example : tests check_908427f30307_4 =
    [.chosen, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .notChosen, .pending, .chosen, .chosen] := by rfl

/- 《湖南省工会劳动法律监督条例》
https://flk.npc.gov.cn/detail?id=ff8081818364d90301838826085062b5
原文节选
第十八条（节选）　用人单位应当保障工会劳动法律监督员履行职责需要的条件和时间，
单独分句中的履行义务
-/
-- 只核对所引行为，前置限定与主体合读。省略条件和主体、后续分支及例外须按原条核实。
def check_e849a244c811_18 : Rule :=
  ⟨"本条适用范围与共同条件", "用人单位", "", "保障工会劳动法律监督员履行职责需要的条件和时间", .duty⟩
theorem rule_e849a244c811_18 (e : Evidence) :
    review check_e849a244c811_18 e = outcome check_e849a244c811_18.mode true ↔ e.sameEvent = true ∧
    e.applies check_e849a244c811_18.context = .yes ∧ e.party check_e849a244c811_18.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_e849a244c811_18.action = .yes ∧ qualification check_e849a244c811_18 e = .yes :=
  review_iff check_e849a244c811_18 e
example : tests check_e849a244c811_18 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《湖南省散居少数民族工作条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a05bfaba8e59fb
原文节选
第五条（节选）　民族乡人民代表大会主席或者副主席或者乡人民政府副乡长中，应当有建立民族乡的少数民族公民；
单独分句中的履行义务
-/
-- 只核对所引行为，前置限定与主体合读。省略条件和主体、后续分支及例外须按原条核实。
def check_1f3a8252a692_5 : Rule :=
  ⟨"民族乡人民代表大会主席或者副主席或者乡人民政府副乡长中，", "本分句依上下文确定的适用主体", "", "有建立民族乡的少数民族公民", .duty⟩
theorem rule_1f3a8252a692_5 (e : Evidence) :
    review check_1f3a8252a692_5 e = outcome check_1f3a8252a692_5.mode true ↔ e.sameEvent = true ∧
    e.applies check_1f3a8252a692_5.context = .yes ∧ e.party check_1f3a8252a692_5.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_1f3a8252a692_5.action = .yes ∧ qualification check_1f3a8252a692_5 e = .yes :=
  review_iff check_1f3a8252a692_5 e
example : tests check_1f3a8252a692_5 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《湖南省新型墙体材料推广应用条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd40176b1b41adc31ca
原文节选
第八条（节选）　县级以上人民政府及其有关部门应当发挥投资、税收、价格等政策的引导和调控作用，促进合理利用固体废弃物研究开发新型墙体材料;
单独分句中的履行义务
-/
-- 只核对所引行为，前置限定与主体合读。省略条件和主体、后续分支及例外须按原条核实。
def check_3c67da2c6372_8 : Rule :=
  ⟨"本条适用范围与共同条件", "县级以上人民政府及其有关部门", "", "发挥投资、税收、价格等政策的引导和调控作用，促进合理利用固体废弃物研究开发新型墙体材料", .duty⟩
theorem rule_3c67da2c6372_8 (e : Evidence) :
    review check_3c67da2c6372_8 e = outcome check_3c67da2c6372_8.mode true ↔ e.sameEvent = true ∧
    e.applies check_3c67da2c6372_8.context = .yes ∧ e.party check_3c67da2c6372_8.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_3c67da2c6372_8.action = .yes ∧ qualification check_3c67da2c6372_8 e = .yes :=
  review_iff check_3c67da2c6372_8 e
example : tests check_3c67da2c6372_8 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《湖南省森林防火若干规定》
https://flk.npc.gov.cn/detail?id=2c90e5bb681ce128016855db33810e02
原文节选
第十四条（节选）　对可能引发森林火灾的居民生活用火应当严格管理。
单独分句中的履行义务
-/
-- 只核对所引行为，前置限定与主体合读。省略条件和主体、后续分支及例外须按原条核实。
def check_fed5621a1f4d_14 : Rule :=
  ⟨"对可能引发森林火灾的居民生活用火", "本分句依上下文确定的适用主体", "", "严格管理", .duty⟩
theorem rule_fed5621a1f4d_14 (e : Evidence) :
    review check_fed5621a1f4d_14 e = outcome check_fed5621a1f4d_14.mode true ↔ e.sameEvent = true ∧
    e.applies check_fed5621a1f4d_14.context = .yes ∧ e.party check_fed5621a1f4d_14.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_fed5621a1f4d_14.action = .yes ∧ qualification check_fed5621a1f4d_14 e = .yes :=
  review_iff check_fed5621a1f4d_14 e
example : tests check_fed5621a1f4d_14 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《湖南省武陵源世界自然遗产保护条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d430176939a094e2582
原文节选
第十三条（节选）　在武陵源世界自然遗产保护范围内，禁止烧山、烧田坎。
单独分句中的禁止行为
-/
-- 只核对所引行为，前置限定与主体合读。省略条件和主体、后续分支及例外须按原条核实。
def check_74947b0dd3d5_13 : Rule :=
  ⟨"在武陵源世界自然遗产保护范围内，", "本分句依上下文确定的适用主体", "", "烧山、烧田坎", .ban⟩
theorem rule_74947b0dd3d5_13 (e : Evidence) :
    review check_74947b0dd3d5_13 e = outcome check_74947b0dd3d5_13.mode true ↔ e.sameEvent = true ∧
    e.applies check_74947b0dd3d5_13.context = .yes ∧ e.party check_74947b0dd3d5_13.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_74947b0dd3d5_13.action = .yes ∧ qualification check_74947b0dd3d5_13 e = .yes :=
  review_iff check_74947b0dd3d5_13 e
example : tests check_74947b0dd3d5_13 =
    [.forbiddenAct, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .noSuchAct, .pending, .forbiddenAct, .forbiddenAct] := by rfl

/- 《湖南省武陵源世界自然遗产保护条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d430176939a094e2582
原文节选
第十五条（节选）　禁止在武陵源世界自然遗产保护范围内捕猎野生动物，破坏其栖息环境，非法经营或者运输受国家和省保护的野生动物。
单独分句中的禁止行为
-/
-- 只核对所引行为，前置限定与主体合读。省略条件和主体、后续分支及例外须按原条核实。
def check_74947b0dd3d5_15 : Rule :=
  ⟨"本条适用范围与共同条件", "本分句依上下文确定的适用主体", "", "在武陵源世界自然遗产保护范围内捕猎野生动物，破坏其栖息环境，非法经营或者运输受国家和省保护的野生动物", .ban⟩
theorem rule_74947b0dd3d5_15 (e : Evidence) :
    review check_74947b0dd3d5_15 e = outcome check_74947b0dd3d5_15.mode true ↔ e.sameEvent = true ∧
    e.applies check_74947b0dd3d5_15.context = .yes ∧ e.party check_74947b0dd3d5_15.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_74947b0dd3d5_15.action = .yes ∧ qualification check_74947b0dd3d5_15 e = .yes :=
  review_iff check_74947b0dd3d5_15 e
example : tests check_74947b0dd3d5_15 =
    [.forbiddenAct, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .noSuchAct, .pending, .forbiddenAct, .forbiddenAct] := by rfl

/- 《湖南省武陵源世界自然遗产保护条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d430176939a094e2582
原文节选
第十八条（节选）　禁止在保护区内建造坟墓。
单独分句中的禁止行为
-/
-- 只核对所引行为，前置限定与主体合读。省略条件和主体、后续分支及例外须按原条核实。
def check_74947b0dd3d5_18 : Rule :=
  ⟨"本条适用范围与共同条件", "本分句依上下文确定的适用主体", "", "在保护区内建造坟墓", .ban⟩
theorem rule_74947b0dd3d5_18 (e : Evidence) :
    review check_74947b0dd3d5_18 e = outcome check_74947b0dd3d5_18.mode true ↔ e.sameEvent = true ∧
    e.applies check_74947b0dd3d5_18.context = .yes ∧ e.party check_74947b0dd3d5_18.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_74947b0dd3d5_18.action = .yes ∧ qualification check_74947b0dd3d5_18 e = .yes :=
  review_iff check_74947b0dd3d5_18 e
example : tests check_74947b0dd3d5_18 =
    [.forbiddenAct, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .noSuchAct, .pending, .forbiddenAct, .forbiddenAct] := by rfl

/- 《湖南省武陵源世界自然遗产保护条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d430176939a094e2582
原文节选
第二十八条（节选）　进入保护区内的游人和其他人员，应当爱护武陵源世界自然遗产资源，
单独分句中的履行义务
-/
-- 只核对所引行为，前置限定与主体合读。省略条件和主体、后续分支及例外须按原条核实。
def check_74947b0dd3d5_28 : Rule :=
  ⟨"进入保护区内的游人和其他人员，", "本分句依上下文确定的适用主体", "", "爱护武陵源世界自然遗产资源", .duty⟩
theorem rule_74947b0dd3d5_28 (e : Evidence) :
    review check_74947b0dd3d5_28 e = outcome check_74947b0dd3d5_28.mode true ↔ e.sameEvent = true ∧
    e.applies check_74947b0dd3d5_28.context = .yes ∧ e.party check_74947b0dd3d5_28.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_74947b0dd3d5_28.action = .yes ∧ qualification check_74947b0dd3d5_28 e = .yes :=
  review_iff check_74947b0dd3d5_28 e
example : tests check_74947b0dd3d5_28 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《湖南省消费者权益保护条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd40176b1b17d0631ac
原文节选
第三十七条（节选）　应当按照规定收费，列出医疗收费明细项目，向患者或者其家属定期提供收费清单；
单独分句中的履行义务
-/
-- 只核对所引行为，前置限定与主体合读。省略条件和主体、后续分支及例外须按原条核实。
def check_9719d3949c56_37 : Rule :=
  ⟨"本条适用范围与共同条件", "本分句依上下文确定的适用主体", "", "按照规定收费，列出医疗收费明细项目，向患者或者其家属定期提供收费清单", .duty⟩
theorem rule_9719d3949c56_37 (e : Evidence) :
    review check_9719d3949c56_37 e = outcome check_9719d3949c56_37.mode true ↔ e.sameEvent = true ∧
    e.applies check_9719d3949c56_37.context = .yes ∧ e.party check_9719d3949c56_37.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_9719d3949c56_37.action = .yes ∧ qualification check_9719d3949c56_37 e = .yes :=
  review_iff check_9719d3949c56_37 e
example : tests check_9719d3949c56_37 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《湖南省涉案物价格鉴证管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281dc9ff5f15
原文节选
第十一条（节选）　任何组织和个人不得干涉价格鉴证机构和人员的正常鉴证活动，
单独分句中的禁止行为
-/
-- 只核对所引行为，前置限定与主体合读。省略条件和主体、后续分支及例外须按原条核实。
def check_1e5077812212_11 : Rule :=
  ⟨"本条适用范围与共同条件", "任何组织和个人", "", "干涉价格鉴证机构和人员的正常鉴证活动", .ban⟩
theorem rule_1e5077812212_11 (e : Evidence) :
    review check_1e5077812212_11 e = outcome check_1e5077812212_11.mode true ↔ e.sameEvent = true ∧
    e.applies check_1e5077812212_11.context = .yes ∧ e.party check_1e5077812212_11.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_1e5077812212_11.action = .yes ∧ qualification check_1e5077812212_11 e = .yes :=
  review_iff check_1e5077812212_11 e
example : tests check_1e5077812212_11 =
    [.forbiddenAct, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .noSuchAct, .pending, .forbiddenAct, .forbiddenAct] := by rfl

/- 《湖南省湘江保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612812f8dc537f
原文节选
第二十五条（节选）　已经设置排污口（渠）、建成排放污染物的建设项目，县级以上人民政府应当在省人民政府规定期限内组织拆除或者关闭。
单独分句中的履行义务
-/
-- 只核对所引行为，前置限定与主体合读。省略条件和主体、后续分支及例外须按原条核实。
def check_e44140fc931c_25 : Rule :=
  ⟨"已经设置排污口（渠）、建成排放污染物的建设项目", "县级以上人民政府", "", "在省人民政府规定期限内组织拆除或者关闭", .duty⟩
theorem rule_e44140fc931c_25 (e : Evidence) :
    review check_e44140fc931c_25 e = outcome check_e44140fc931c_25.mode true ↔ e.sameEvent = true ∧
    e.applies check_e44140fc931c_25.context = .yes ∧ e.party check_e44140fc931c_25.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_e44140fc931c_25.action = .yes ∧ qualification check_e44140fc931c_25 e = .yes :=
  review_iff check_e44140fc931c_25 e
example : tests check_e44140fc931c_25 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《湖南省湿地保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ad93f33019adcc92921161f
原文节选
第十九条（节选）　县级以上人民政府林业、自然资源、水行政、住房和城乡建设、城市管理、生态环境、农业农村等主管部门，可以依法委托湿地保护管理机构对破坏湿地的行为实施行政处罚。
单独分句中的选择办理
-/
-- 只核对所引行为，前置限定与主体合读。省略条件和主体、后续分支及例外须按原条核实。
def check_9e7caa90ef8e_19 : Rule :=
  ⟨"县级以上人民政府林业、自然资源、水行政、住房和城乡建设、城市管理、生态环境、农业农村等主管部门，", "本分句依上下文确定的适用主体", "", "依法委托湿地保护管理机构对破坏湿地的行为实施行政处罚", .choice⟩
theorem rule_9e7caa90ef8e_19 (e : Evidence) :
    review check_9e7caa90ef8e_19 e = outcome check_9e7caa90ef8e_19.mode true ↔ e.sameEvent = true ∧
    e.applies check_9e7caa90ef8e_19.context = .yes ∧ e.party check_9e7caa90ef8e_19.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_9e7caa90ef8e_19.action = .yes ∧ qualification check_9e7caa90ef8e_19 e = .yes :=
  review_iff check_9e7caa90ef8e_19 e
example : tests check_9e7caa90ef8e_19 =
    [.chosen, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .notChosen, .pending, .chosen, .chosen] := by rfl

/- 《湖南省燃气管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817bbfc9f2017bc01de01c00b5
原文节选
第十一条（节选）　禁止毁坏或者擅自拆除、迁移燃气设施。
单独分句中的禁止行为
-/
-- 只核对所引行为，前置限定与主体合读。省略条件和主体、后续分支及例外须按原条核实。
def check_f34796336f02_11 : Rule :=
  ⟨"本条适用范围与共同条件", "本分句依上下文确定的适用主体", "", "毁坏或者擅自拆除、迁移燃气设施", .ban⟩
theorem rule_f34796336f02_11 (e : Evidence) :
    review check_f34796336f02_11 e = outcome check_f34796336f02_11.mode true ↔ e.sameEvent = true ∧
    e.applies check_f34796336f02_11.context = .yes ∧ e.party check_f34796336f02_11.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_f34796336f02_11.action = .yes ∧ qualification check_f34796336f02_11 e = .yes :=
  review_iff check_f34796336f02_11 e
example : tests check_f34796336f02_11 =
    [.forbiddenAct, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .noSuchAct, .pending, .forbiddenAct, .forbiddenAct] := by rfl

/- 《湖南省社会治安综合治理条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd4017689132ef80918
原文节选
第十五条（节选）　有关的生产、储存、运输、销售、使用单位必须严格管理制度。
单独分句中的履行义务
-/
-- 只核对所引行为，前置限定与主体合读。省略条件和主体、后续分支及例外须按原条核实。
def check_786122e6c2d3_15 : Rule :=
  ⟨"本条适用范围与共同条件", "有关的生产、储存、运输、销售、使用单位", "", "严格管理制度", .duty⟩
theorem rule_786122e6c2d3_15 (e : Evidence) :
    review check_786122e6c2d3_15 e = outcome check_786122e6c2d3_15.mode true ↔ e.sameEvent = true ∧
    e.applies check_786122e6c2d3_15.context = .yes ∧ e.party check_786122e6c2d3_15.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_786122e6c2d3_15.action = .yes ∧ qualification check_786122e6c2d3_15 e = .yes :=
  review_iff check_786122e6c2d3_15 e
example : tests check_786122e6c2d3_15 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《湖南省红色资源保护和利用条例》
https://flk.npc.gov.cn/detail?id=ff8081817b52b1b0017b58619e010f73
原文节选
第十八条（节选）　禁止擅自拆除、改（扩）建、迁移不可移动红色资源。
单独分句中的禁止行为
-/
-- 只核对所引行为，前置限定与主体合读。省略条件和主体、后续分支及例外须按原条核实。
def check_01b09441d620_18 : Rule :=
  ⟨"本条适用范围与共同条件", "本分句依上下文确定的适用主体", "", "擅自拆除、改（扩）建、迁移不可移动红色资源", .ban⟩
theorem rule_01b09441d620_18 (e : Evidence) :
    review check_01b09441d620_18 e = outcome check_01b09441d620_18.mode true ↔ e.sameEvent = true ∧
    e.applies check_01b09441d620_18.context = .yes ∧ e.party check_01b09441d620_18.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_01b09441d620_18.action = .yes ∧ qualification check_01b09441d620_18 e = .yes :=
  review_iff check_01b09441d620_18 e
example : tests check_01b09441d620_18 =
    [.forbiddenAct, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .noSuchAct, .pending, .forbiddenAct, .forbiddenAct] := by rfl

/- 《湖南省行政事业性收费管理条例》
https://flk.npc.gov.cn/detail?id=ff80818181d821ec0181f6c2f71e606f
原文节选
第十六条（节选）　禁止任何单位和个人超越权限审批、设立行政事业性收费项目和超越权限核定、提高行政事业性收费标准。
单独分句中的禁止行为
-/
-- 只核对所引行为，前置限定与主体合读。省略条件和主体、后续分支及例外须按原条核实。
def check_0e36a742b807_16 : Rule :=
  ⟨"本条适用范围与共同条件", "本分句依上下文确定的适用主体", "", "任何单位和个人超越权限审批、设立行政事业性收费项目和超越权限核定、提高行政事业性收费标准", .ban⟩
theorem rule_0e36a742b807_16 (e : Evidence) :
    review check_0e36a742b807_16 e = outcome check_0e36a742b807_16.mode true ↔ e.sameEvent = true ∧
    e.applies check_0e36a742b807_16.context = .yes ∧ e.party check_0e36a742b807_16.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_0e36a742b807_16.action = .yes ∧ qualification check_0e36a742b807_16 e = .yes :=
  review_iff check_0e36a742b807_16 e
example : tests check_0e36a742b807_16 =
    [.forbiddenAct, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .noSuchAct, .pending, .forbiddenAct, .forbiddenAct] := by rfl

/- 《湖南省通信条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d430176b1aad5d43f3a
原文节选
第三十三条（节选）　任何个人和组织不得窃取或者以其他非法方式获取用户个人信息，
单独分句中的禁止行为
-/
-- 只核对所引行为，前置限定与主体合读。省略条件和主体、后续分支及例外须按原条核实。
def check_7fc5fe70fe96_33 : Rule :=
  ⟨"本条适用范围与共同条件", "任何个人和组织", "", "窃取或者以其他非法方式获取用户个人信息", .ban⟩
theorem rule_7fc5fe70fe96_33 (e : Evidence) :
    review check_7fc5fe70fe96_33 e = outcome check_7fc5fe70fe96_33.mode true ↔ e.sameEvent = true ∧
    e.applies check_7fc5fe70fe96_33.context = .yes ∧ e.party check_7fc5fe70fe96_33.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_7fc5fe70fe96_33.action = .yes ∧ qualification check_7fc5fe70fe96_33 e = .yes :=
  review_iff check_7fc5fe70fe96_33 e
example : tests check_7fc5fe70fe96_33 =
    [.forbiddenAct, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .noSuchAct, .pending, .forbiddenAct, .forbiddenAct] := by rfl

/- 《湖南省野生动植物资源保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a0570a73737b33
原文节选
第十八条（节选）　禁止食用国家重点保护野生动物和国家保护的有重要生态、科学、社会价值的陆生野生动物以及其他陆生野生动物。
单独分句中的禁止行为
-/
-- 只核对所引行为，前置限定与主体合读。省略条件和主体、后续分支及例外须按原条核实。
def check_34c58cabc6c3_18 : Rule :=
  ⟨"本条适用范围与共同条件", "本分句依上下文确定的适用主体", "", "食用国家重点保护野生动物和国家保护的有重要生态、科学、社会价值的陆生野生动物以及其他陆生野生动物", .ban⟩
theorem rule_34c58cabc6c3_18 (e : Evidence) :
    review check_34c58cabc6c3_18 e = outcome check_34c58cabc6c3_18.mode true ↔ e.sameEvent = true ∧
    e.applies check_34c58cabc6c3_18.context = .yes ∧ e.party check_34c58cabc6c3_18.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_34c58cabc6c3_18.action = .yes ∧ qualification check_34c58cabc6c3_18 e = .yes :=
  review_iff check_34c58cabc6c3_18 e
example : tests check_34c58cabc6c3_18 =
    [.forbiddenAct, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .noSuchAct, .pending, .forbiddenAct, .forbiddenAct] := by rfl

/- 《湖南省长株潭城市群区域规划条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d430176b1b8daf53fb2
原文节选
第四条（节选）　长株潭城市群区域专项规划和长株潭城市群区域内各市的国民经济和社会发展规划、城乡规划、土地利用总体规划等市域规划的制定，应当以长株潭城市群区域规划为依据。
单独分句中的履行义务
-/
-- 只核对所引行为，前置限定与主体合读。省略条件和主体、后续分支及例外须按原条核实。
def check_e14b7212c4f1_4 : Rule :=
  ⟨"长株潭城市群区域专项规划和长株潭城市群区域内各市的国民经济和社会发展规划、城乡规划、土地利用总体规划等市域规划的制定，", "本分句依上下文确定的适用主体", "", "以长株潭城市群区域规划为依据", .duty⟩
theorem rule_e14b7212c4f1_4 (e : Evidence) :
    review check_e14b7212c4f1_4 e = outcome check_e14b7212c4f1_4.mode true ↔ e.sameEvent = true ∧
    e.applies check_e14b7212c4f1_4.context = .yes ∧ e.party check_e14b7212c4f1_4.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_e14b7212c4f1_4.action = .yes ∧ qualification check_e14b7212c4f1_4 e = .yes :=
  review_iff check_e14b7212c4f1_4 e
example : tests check_e14b7212c4f1_4 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《湖南省食品生产加工小作坊小餐饮和食品摊贩管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01928f66d571265d
原文节选
第四十条（节选）　被吊销许可证的小作坊、小餐饮食品生产经营者、直接负责的主管人员和其他直接责任人员自处罚决定作出之日起三年内不得申请食品生产加工小作坊许可证、食品小经营许可证，或者从事食品生产经营管理工作、担任食品生产经营企业食品安全管理人员。
单独分句中的禁止行为
-/
-- 只核对所引行为，前置限定与主体合读。省略条件和主体、后续分支及例外须按原条核实。
def check_8f5076f2d086_40 : Rule :=
  ⟨"被吊销许可证的小作坊、小餐饮食品生产经营者、直接负责的主管人员和其他直接责任人员自处罚决定作出之日起三年内", "本分句依上下文确定的适用主体", "", "申请食品生产加工小作坊许可证、食品小经营许可证，或者从事食品生产经营管理工作、担任食品生产经营企业食品安全管理人员", .ban⟩
theorem rule_8f5076f2d086_40 (e : Evidence) :
    review check_8f5076f2d086_40 e = outcome check_8f5076f2d086_40.mode true ↔ e.sameEvent = true ∧
    e.applies check_8f5076f2d086_40.context = .yes ∧ e.party check_8f5076f2d086_40.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_8f5076f2d086_40.action = .yes ∧ qualification check_8f5076f2d086_40 e = .yes :=
  review_iff check_8f5076f2d086_40 e
example : tests check_8f5076f2d086_40 =
    [.forbiddenAct, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .noSuchAct, .pending, .forbiddenAct, .forbiddenAct] := by rfl

/- 《湖南省高速公路条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b44c019f03550d967930
原文节选
第四十七条（节选）　确需通过的，负责审批的机关应当提前通知有关单位，并进行现场监管。
单独分句中的履行义务
-/
-- 只核对所引行为，前置限定与主体合读。省略条件和主体、后续分支及例外须按原条核实。
def check_d85874de50f2_47 : Rule :=
  ⟨"确需通过的", "负责审批的机关", "", "提前通知有关单位，并进行现场监管", .duty⟩
theorem rule_d85874de50f2_47 (e : Evidence) :
    review check_d85874de50f2_47 e = outcome check_d85874de50f2_47.mode true ↔ e.sameEvent = true ∧
    e.applies check_d85874de50f2_47.context = .yes ∧ e.party check_d85874de50f2_47.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_d85874de50f2_47.action = .yes ∧ qualification check_d85874de50f2_47 e = .yes :=
  review_iff check_d85874de50f2_47 e
example : tests check_d85874de50f2_47 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

end LocalLaw.Supplement

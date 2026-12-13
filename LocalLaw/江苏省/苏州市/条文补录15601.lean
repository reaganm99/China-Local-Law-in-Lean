import LocalLaw.PolicyMeasures

/- 只核对明列的工作措施。主体省略时，结合完整条文核实主体、权限、条件和例外。
按同一对象分别举证。开展措施和实际结果分开记录，缺乏目标实现的证据不等于没有采取措施。
鼓励、提倡和支持不能据此推导接受方负有强制义务。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.PolicyMeasures
open LocalLaw.Conditional (Fact)

/- 《苏州市中小学生心理健康促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819c46fdc3019c9418fd1b3853
原文节选
第三十七条（节选）　鼓励有条件的高等学校、科研机构、医疗机构等加强心理健康专业人才培养，推进心理健康相关专业建设，就心理健康重大课题开展协同攻关，提升对学生心理健康的专业支持能力。
地方行动与政策成效分开记录
-/
def check_fc0418839e1d_37 : Rule :=
  ⟨"本分句适用的主体和语境，由原条文核定", ["鼓励"], "有条件的高等学校、科研机构、医疗机构等加强心理健康专业人才培养，推进心理健康相关专业建设，就心理健康重大课题开展协同攻关，提升对学生心理健康的专业支持能力"⟩
theorem rule_fc0418839e1d_37 (e : Evidence) (f : String → Fact) :
    ((review check_fc0418839e1d_37 e).1 = .recorded ↔
      check_fc0418839e1d_37.verbs ≠ [] ∧ e.scope check_fc0418839e1d_37.context = .yes ∧
      e.sameSubject check_fc0418839e1d_37.subject = .yes ∧
      ∀ v ∈ check_fc0418839e1d_37.verbs, e.measure v check_fc0418839e1d_37.subject = .yes) ∧
    review check_fc0418839e1d_37 {e with outcome := f} = ((review check_fc0418839e1d_37 e).1, f check_fc0418839e1d_37.subject) :=
  ⟨recorded_iff check_fc0418839e1d_37 e, outcome_independent check_fc0418839e1d_37 e f⟩
example : tests check_fc0418839e1d_37 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《苏州市人工智能产业发展和应用促进条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440bbc01a19a1577a47c40
原文节选
第二十条（节选）　支持企业与高等学校、科研机构等组建人工智能创新联合体，开展关键核心技术攻关。
地方行动与政策成效分开记录
-/
def check_0bcad175eeac_20 : Rule :=
  ⟨"本分句适用的主体和语境，由原条文核定", ["支持"], "企业与高等学校、科研机构等组建人工智能创新联合体，开展关键核心技术攻关"⟩
theorem rule_0bcad175eeac_20 (e : Evidence) (f : String → Fact) :
    ((review check_0bcad175eeac_20 e).1 = .recorded ↔
      check_0bcad175eeac_20.verbs ≠ [] ∧ e.scope check_0bcad175eeac_20.context = .yes ∧
      e.sameSubject check_0bcad175eeac_20.subject = .yes ∧
      ∀ v ∈ check_0bcad175eeac_20.verbs, e.measure v check_0bcad175eeac_20.subject = .yes) ∧
    review check_0bcad175eeac_20 {e with outcome := f} = ((review check_0bcad175eeac_20 e).1, f check_0bcad175eeac_20.subject) :=
  ⟨recorded_iff check_0bcad175eeac_20 e, outcome_independent check_0bcad175eeac_20 e f⟩
example : tests check_0bcad175eeac_20 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《苏州市人工智能产业发展和应用促进条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440bbc01a19a1577a47c40
原文节选
第二十六条（节选）　支持人工智能技术与终端产品深度融合，鼓励研发智能消费终端、智能高端装备、智能医疗设备、智能计算终端等产品，培育打造智能终端品牌。
地方行动与政策成效分开记录
-/
def check_0bcad175eeac_26 : Rule :=
  ⟨"本分句适用的主体和语境，由原条文核定", ["支持"], "人工智能技术与终端产品深度融合，鼓励研发智能消费终端、智能高端装备、智能医疗设备、智能计算终端等产品，培育打造智能终端品牌"⟩
theorem rule_0bcad175eeac_26 (e : Evidence) (f : String → Fact) :
    ((review check_0bcad175eeac_26 e).1 = .recorded ↔
      check_0bcad175eeac_26.verbs ≠ [] ∧ e.scope check_0bcad175eeac_26.context = .yes ∧
      e.sameSubject check_0bcad175eeac_26.subject = .yes ∧
      ∀ v ∈ check_0bcad175eeac_26.verbs, e.measure v check_0bcad175eeac_26.subject = .yes) ∧
    review check_0bcad175eeac_26 {e with outcome := f} = ((review check_0bcad175eeac_26 e).1, f check_0bcad175eeac_26.subject) :=
  ⟨recorded_iff check_0bcad175eeac_26 e, outcome_independent check_0bcad175eeac_26 e f⟩
example : tests check_0bcad175eeac_26 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《苏州市人工智能产业发展和应用促进条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440bbc01a19a1577a47c40
原文节选
第三十四条（节选）　推动人工智能在智能设计、智能建造、质量安全监管和运行维护等建筑全生命周期的应用，探索人工智能在房屋体检、隐患预警以及智慧物业等场景的应用，促进传统建造方式变革和保障房屋建筑安全。
地方行动与政策成效分开记录
-/
def check_0bcad175eeac_34 : Rule :=
  ⟨"本分句适用的主体和语境，由原条文核定", ["推动"], "人工智能在智能设计、智能建造、质量安全监管和运行维护等建筑全生命周期的应用，探索人工智能在房屋体检、隐患预警以及智慧物业等场景的应用，促进传统建造方式变革和保障房屋建筑安全"⟩
theorem rule_0bcad175eeac_34 (e : Evidence) (f : String → Fact) :
    ((review check_0bcad175eeac_34 e).1 = .recorded ↔
      check_0bcad175eeac_34.verbs ≠ [] ∧ e.scope check_0bcad175eeac_34.context = .yes ∧
      e.sameSubject check_0bcad175eeac_34.subject = .yes ∧
      ∀ v ∈ check_0bcad175eeac_34.verbs, e.measure v check_0bcad175eeac_34.subject = .yes) ∧
    review check_0bcad175eeac_34 {e with outcome := f} = ((review check_0bcad175eeac_34 e).1, f check_0bcad175eeac_34.subject) :=
  ⟨recorded_iff check_0bcad175eeac_34 e, outcome_independent check_0bcad175eeac_34 e f⟩
example : tests check_0bcad175eeac_34 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《苏州市人工智能产业发展和应用促进条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440bbc01a19a1577a47c40
原文节选
第三十九条（节选）　推动人工智能覆盖基础教育、职业教育、高等教育、终身教育等各类教育场景，融入教学、管理、资源建设等全流程。
地方行动与政策成效分开记录
-/
def check_0bcad175eeac_39 : Rule :=
  ⟨"本分句适用的主体和语境，由原条文核定", ["推动"], "人工智能覆盖基础教育、职业教育、高等教育、终身教育等各类教育场景，融入教学、管理、资源建设等全流程"⟩
theorem rule_0bcad175eeac_39 (e : Evidence) (f : String → Fact) :
    ((review check_0bcad175eeac_39 e).1 = .recorded ↔
      check_0bcad175eeac_39.verbs ≠ [] ∧ e.scope check_0bcad175eeac_39.context = .yes ∧
      e.sameSubject check_0bcad175eeac_39.subject = .yes ∧
      ∀ v ∈ check_0bcad175eeac_39.verbs, e.measure v check_0bcad175eeac_39.subject = .yes) ∧
    review check_0bcad175eeac_39 {e with outcome := f} = ((review check_0bcad175eeac_39 e).1, f check_0bcad175eeac_39.subject) :=
  ⟨recorded_iff check_0bcad175eeac_39 e, outcome_independent check_0bcad175eeac_39 e f⟩
example : tests check_0bcad175eeac_39 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《苏州市人工智能产业发展和应用促进条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440bbc01a19a1577a47c40
原文节选
第四十一条（节选）　推动人工智能在养老、助残、托育等方面的应用，鼓励开发适老化、无障碍、适幼化的人工智能产品和服务，拓展情感互动、家务辅助、居家养老监测、失能失智照护、智能康复辅助、智能助行导盲等生活服务应用场景。
地方行动与政策成效分开记录
-/
def check_0bcad175eeac_41 : Rule :=
  ⟨"本分句适用的主体和语境，由原条文核定", ["推动"], "人工智能在养老、助残、托育等方面的应用，鼓励开发适老化、无障碍、适幼化的人工智能产品和服务，拓展情感互动、家务辅助、居家养老监测、失能失智照护、智能康复辅助、智能助行导盲等生活服务应用场景"⟩
theorem rule_0bcad175eeac_41 (e : Evidence) (f : String → Fact) :
    ((review check_0bcad175eeac_41 e).1 = .recorded ↔
      check_0bcad175eeac_41.verbs ≠ [] ∧ e.scope check_0bcad175eeac_41.context = .yes ∧
      e.sameSubject check_0bcad175eeac_41.subject = .yes ∧
      ∀ v ∈ check_0bcad175eeac_41.verbs, e.measure v check_0bcad175eeac_41.subject = .yes) ∧
    review check_0bcad175eeac_41 {e with outcome := f} = ((review check_0bcad175eeac_41 e).1, f check_0bcad175eeac_41.subject) :=
  ⟨recorded_iff check_0bcad175eeac_41 e, outcome_independent check_0bcad175eeac_41 e f⟩
example : tests check_0bcad175eeac_41 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《苏州市优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01967bd42f9e4c03
原文节选
第二十一条（节选）　完善知识产权保护体系建设，开展知识产权保护监测，建立海外知识产权维权援助机制，发布海外维权指引。
地方行动与政策成效分开记录
-/
def check_2395f509a9ed_21 : Rule :=
  ⟨"本分句适用的主体和语境，由原条文核定", ["完善"], "知识产权保护体系建设，开展知识产权保护监测，建立海外知识产权维权援助机制，发布海外维权指引"⟩
theorem rule_2395f509a9ed_21 (e : Evidence) (f : String → Fact) :
    ((review check_2395f509a9ed_21 e).1 = .recorded ↔
      check_2395f509a9ed_21.verbs ≠ [] ∧ e.scope check_2395f509a9ed_21.context = .yes ∧
      e.sameSubject check_2395f509a9ed_21.subject = .yes ∧
      ∀ v ∈ check_2395f509a9ed_21.verbs, e.measure v check_2395f509a9ed_21.subject = .yes) ∧
    review check_2395f509a9ed_21 {e with outcome := f} = ((review check_2395f509a9ed_21 e).1, f check_2395f509a9ed_21.subject) :=
  ⟨recorded_iff check_2395f509a9ed_21 e, outcome_independent check_2395f509a9ed_21 e f⟩
example : tests check_2395f509a9ed_21 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《苏州市优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01967bd42f9e4c03
原文节选
第二十二条（节选）　建立健全知识产权公共服务体系，支持重点知识产权公共服务机构、网点和平台建设，提供知识产权受理、审查、确权、维权、预警分析的综合服务。
地方行动与政策成效分开记录
-/
def check_2395f509a9ed_22 : Rule :=
  ⟨"本分句适用的主体和语境，由原条文核定", ["建立健全"], "知识产权公共服务体系，支持重点知识产权公共服务机构、网点和平台建设，提供知识产权受理、审查、确权、维权、预警分析的综合服务"⟩
theorem rule_2395f509a9ed_22 (e : Evidence) (f : String → Fact) :
    ((review check_2395f509a9ed_22 e).1 = .recorded ↔
      check_2395f509a9ed_22.verbs ≠ [] ∧ e.scope check_2395f509a9ed_22.context = .yes ∧
      e.sameSubject check_2395f509a9ed_22.subject = .yes ∧
      ∀ v ∈ check_2395f509a9ed_22.verbs, e.measure v check_2395f509a9ed_22.subject = .yes) ∧
    review check_2395f509a9ed_22 {e with outcome := f} = ((review check_2395f509a9ed_22 e).1, f check_2395f509a9ed_22.subject) :=
  ⟨recorded_iff check_2395f509a9ed_22 e, outcome_independent check_2395f509a9ed_22 e f⟩
example : tests check_2395f509a9ed_22 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《苏州市优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01967bd42f9e4c03
原文节选
第二十四条（节选）　支持科技研发资源开放共享，完善研发资源共享服务平台，建设生物医药等专业化子平台，集聚服务机构与仪器设施，共享大装置大平台资源，降低企业研发成本。
地方行动与政策成效分开记录
-/
def check_2395f509a9ed_24 : Rule :=
  ⟨"本分句适用的主体和语境，由原条文核定", ["支持"], "科技研发资源开放共享，完善研发资源共享服务平台，建设生物医药等专业化子平台，集聚服务机构与仪器设施，共享大装置大平台资源，降低企业研发成本"⟩
theorem rule_2395f509a9ed_24 (e : Evidence) (f : String → Fact) :
    ((review check_2395f509a9ed_24 e).1 = .recorded ↔
      check_2395f509a9ed_24.verbs ≠ [] ∧ e.scope check_2395f509a9ed_24.context = .yes ∧
      e.sameSubject check_2395f509a9ed_24.subject = .yes ∧
      ∀ v ∈ check_2395f509a9ed_24.verbs, e.measure v check_2395f509a9ed_24.subject = .yes) ∧
    review check_2395f509a9ed_24 {e with outcome := f} = ((review check_2395f509a9ed_24 e).1, f check_2395f509a9ed_24.subject) :=
  ⟨recorded_iff check_2395f509a9ed_24 e, outcome_independent check_2395f509a9ed_24 e f⟩
example : tests check_2395f509a9ed_24 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《苏州市优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01967bd42f9e4c03
原文节选
第二十六条（节选）　加大对中小投资者权益的保护力度，完善中小投资者权益保护机制，提升中小投资者维护合法权益的便利度，依法保障中小投资者的知情权、参与权、表决权、收益权和监督权等合法权利。
地方行动与政策成效分开记录
-/
def check_2395f509a9ed_26 : Rule :=
  ⟨"本分句适用的主体和语境，由原条文核定", ["加大"], "对中小投资者权益的保护力度，完善中小投资者权益保护机制，提升中小投资者维护合法权益的便利度，依法保障中小投资者的知情权、参与权、表决权、收益权和监督权等合法权利"⟩
theorem rule_2395f509a9ed_26 (e : Evidence) (f : String → Fact) :
    ((review check_2395f509a9ed_26 e).1 = .recorded ↔
      check_2395f509a9ed_26.verbs ≠ [] ∧ e.scope check_2395f509a9ed_26.context = .yes ∧
      e.sameSubject check_2395f509a9ed_26.subject = .yes ∧
      ∀ v ∈ check_2395f509a9ed_26.verbs, e.measure v check_2395f509a9ed_26.subject = .yes) ∧
    review check_2395f509a9ed_26 {e with outcome := f} = ((review check_2395f509a9ed_26 e).1, f check_2395f509a9ed_26.subject) :=
  ⟨recorded_iff check_2395f509a9ed_26 e, outcome_independent check_2395f509a9ed_26 e f⟩
example : tests check_2395f509a9ed_26 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《苏州市基层法治建设条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01967bc331e64b75
原文节选
第十九条（节选）　推进涉外法治建设，支持涉外法律服务行业发展，引进和培育涉外法律服务人才，集聚高水平涉外法律服务机构，支持涉外法律服务集聚区建设，引导企业防范和应对涉外投资经营风险。
地方行动与政策成效分开记录
-/
def check_e1b40d7d1d8a_19 : Rule :=
  ⟨"本分句适用的主体和语境，由原条文核定", ["推进"], "涉外法治建设，支持涉外法律服务行业发展，引进和培育涉外法律服务人才，集聚高水平涉外法律服务机构，支持涉外法律服务集聚区建设，引导企业防范和应对涉外投资经营风险"⟩
theorem rule_e1b40d7d1d8a_19 (e : Evidence) (f : String → Fact) :
    ((review check_e1b40d7d1d8a_19 e).1 = .recorded ↔
      check_e1b40d7d1d8a_19.verbs ≠ [] ∧ e.scope check_e1b40d7d1d8a_19.context = .yes ∧
      e.sameSubject check_e1b40d7d1d8a_19.subject = .yes ∧
      ∀ v ∈ check_e1b40d7d1d8a_19.verbs, e.measure v check_e1b40d7d1d8a_19.subject = .yes) ∧
    review check_e1b40d7d1d8a_19 {e with outcome := f} = ((review check_e1b40d7d1d8a_19 e).1, f check_e1b40d7d1d8a_19.subject) :=
  ⟨recorded_iff check_e1b40d7d1d8a_19 e, outcome_independent check_e1b40d7d1d8a_19 e f⟩
example : tests check_e1b40d7d1d8a_19 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《苏州市基层法治建设条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01967bc331e64b75
原文节选
第二十九条（节选）　健全全民普法工作体系，提高普法的针对性、实效性。
地方行动与政策成效分开记录
-/
def check_e1b40d7d1d8a_29 : Rule :=
  ⟨"本分句适用的主体和语境，由原条文核定", ["健全"], "全民普法工作体系，提高普法的针对性、实效性"⟩
theorem rule_e1b40d7d1d8a_29 (e : Evidence) (f : String → Fact) :
    ((review check_e1b40d7d1d8a_29 e).1 = .recorded ↔
      check_e1b40d7d1d8a_29.verbs ≠ [] ∧ e.scope check_e1b40d7d1d8a_29.context = .yes ∧
      e.sameSubject check_e1b40d7d1d8a_29.subject = .yes ∧
      ∀ v ∈ check_e1b40d7d1d8a_29.verbs, e.measure v check_e1b40d7d1d8a_29.subject = .yes) ∧
    review check_e1b40d7d1d8a_29 {e with outcome := f} = ((review check_e1b40d7d1d8a_29 e).1, f check_e1b40d7d1d8a_29.subject) :=
  ⟨recorded_iff check_e1b40d7d1d8a_29 e, outcome_independent check_e1b40d7d1d8a_29 e f⟩
example : tests check_e1b40d7d1d8a_29 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《苏州市基层法治建设条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01967bc331e64b75
原文节选
第三十八条（节选）　引导“法律明白人”等社会法治力量开展法治宣传教育，参与收集社情民意、调解矛盾纠纷和引导法律服务、辅助社会治理等基层依法治理活动。
地方行动与政策成效分开记录
-/
def check_e1b40d7d1d8a_38 : Rule :=
  ⟨"本分句适用的主体和语境，由原条文核定", ["引导"], "“法律明白人”等社会法治力量开展法治宣传教育，参与收集社情民意、调解矛盾纠纷和引导法律服务、辅助社会治理等基层依法治理活动"⟩
theorem rule_e1b40d7d1d8a_38 (e : Evidence) (f : String → Fact) :
    ((review check_e1b40d7d1d8a_38 e).1 = .recorded ↔
      check_e1b40d7d1d8a_38.verbs ≠ [] ∧ e.scope check_e1b40d7d1d8a_38.context = .yes ∧
      e.sameSubject check_e1b40d7d1d8a_38.subject = .yes ∧
      ∀ v ∈ check_e1b40d7d1d8a_38.verbs, e.measure v check_e1b40d7d1d8a_38.subject = .yes) ∧
    review check_e1b40d7d1d8a_38 {e with outcome := f} = ((review check_e1b40d7d1d8a_38 e).1, f check_e1b40d7d1d8a_38.subject) :=
  ⟨recorded_iff check_e1b40d7d1d8a_38 e, outcome_independent check_e1b40d7d1d8a_38 e f⟩
example : tests check_e1b40d7d1d8a_38 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《苏州市太湖生态岛条例》
https://flk.npc.gov.cn/detail?id=ff8081817a332fe2017a37c1e73c05e6
原文节选
第十二条（节选）　加强太湖生态岛内土壤污染防治，采取有效措施减少农业面源污染。
地方行动与政策成效分开记录
-/
def check_a43f45a88a07_12 : Rule :=
  ⟨"本分句适用的主体和语境，由原条文核定", ["加强"], "太湖生态岛内土壤污染防治，采取有效措施减少农业面源污染"⟩
theorem rule_a43f45a88a07_12 (e : Evidence) (f : String → Fact) :
    ((review check_a43f45a88a07_12 e).1 = .recorded ↔
      check_a43f45a88a07_12.verbs ≠ [] ∧ e.scope check_a43f45a88a07_12.context = .yes ∧
      e.sameSubject check_a43f45a88a07_12.subject = .yes ∧
      ∀ v ∈ check_a43f45a88a07_12.verbs, e.measure v check_a43f45a88a07_12.subject = .yes) ∧
    review check_a43f45a88a07_12 {e with outcome := f} = ((review check_a43f45a88a07_12 e).1, f check_a43f45a88a07_12.subject) :=
  ⟨recorded_iff check_a43f45a88a07_12 e, outcome_independent check_a43f45a88a07_12 e f⟩
example : tests check_a43f45a88a07_12 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《苏州市太湖生态岛条例》
https://flk.npc.gov.cn/detail?id=ff8081817a332fe2017a37c1e73c05e6
原文节选
第十四条（节选）　开展森林、湿地、山体、宕口、风景名胜区、地质公园等受损生态系统及受损自然景观修复，实行自然恢复为主、自然恢复与人工修复相结合的系统治理，统筹推进山水林田湖草一体化保护和修复。
地方行动与政策成效分开记录
-/
def check_a43f45a88a07_14 : Rule :=
  ⟨"本分句适用的主体和语境，由原条文核定", ["开展"], "森林、湿地、山体、宕口、风景名胜区、地质公园等受损生态系统及受损自然景观修复，实行自然恢复为主、自然恢复与人工修复相结合的系统治理，统筹推进山水林田湖草一体化保护和修复"⟩
theorem rule_a43f45a88a07_14 (e : Evidence) (f : String → Fact) :
    ((review check_a43f45a88a07_14 e).1 = .recorded ↔
      check_a43f45a88a07_14.verbs ≠ [] ∧ e.scope check_a43f45a88a07_14.context = .yes ∧
      e.sameSubject check_a43f45a88a07_14.subject = .yes ∧
      ∀ v ∈ check_a43f45a88a07_14.verbs, e.measure v check_a43f45a88a07_14.subject = .yes) ∧
    review check_a43f45a88a07_14 {e with outcome := f} = ((review check_a43f45a88a07_14 e).1, f check_a43f45a88a07_14.subject) :=
  ⟨recorded_iff check_a43f45a88a07_14 e, outcome_independent check_a43f45a88a07_14 e f⟩
example : tests check_a43f45a88a07_14 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《苏州市太湖生态岛条例》
https://flk.npc.gov.cn/detail?id=ff8081817a332fe2017a37c1e73c05e6
原文节选
第十七条（节选）　加强古村落、传统村落的保护。
地方行动与政策成效分开记录
-/
def check_a43f45a88a07_17 : Rule :=
  ⟨"本分句适用的主体和语境，由原条文核定", ["加强"], "古村落、传统村落的保护"⟩
theorem rule_a43f45a88a07_17 (e : Evidence) (f : String → Fact) :
    ((review check_a43f45a88a07_17 e).1 = .recorded ↔
      check_a43f45a88a07_17.verbs ≠ [] ∧ e.scope check_a43f45a88a07_17.context = .yes ∧
      e.sameSubject check_a43f45a88a07_17.subject = .yes ∧
      ∀ v ∈ check_a43f45a88a07_17.verbs, e.measure v check_a43f45a88a07_17.subject = .yes) ∧
    review check_a43f45a88a07_17 {e with outcome := f} = ((review check_a43f45a88a07_17 e).1, f check_a43f45a88a07_17.subject) :=
  ⟨recorded_iff check_a43f45a88a07_17 e, outcome_independent check_a43f45a88a07_17 e f⟩
example : tests check_a43f45a88a07_17 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《苏州市慈善促进条例》
https://flk.npc.gov.cn/detail?id=ff808181905e6917019072afef173c3f
原文节选
第五条（节选）　鼓励和支持自然人、法人和非法人组织践行社会主义核心价值观，弘扬中华民族传统美德，依法开展慈善活动，共同营造“文明苏州，向上向善”的社会氛围。
同一事项的两项地方行动记录
-/
def check_e5161a844eab_5 : Rule :=
  ⟨"本分句适用的主体和语境，由原条文核定", ["鼓励", "支持"], "自然人、法人和非法人组织践行社会主义核心价值观，弘扬中华民族传统美德，依法开展慈善活动，共同营造“文明苏州，向上向善”的社会氛围"⟩
theorem rule_e5161a844eab_5 (e : Evidence) (f : String → Fact) :
    ((review check_e5161a844eab_5 e).1 = .recorded ↔
      check_e5161a844eab_5.verbs ≠ [] ∧ e.scope check_e5161a844eab_5.context = .yes ∧
      e.sameSubject check_e5161a844eab_5.subject = .yes ∧
      ∀ v ∈ check_e5161a844eab_5.verbs, e.measure v check_e5161a844eab_5.subject = .yes) ∧
    review check_e5161a844eab_5 {e with outcome := f} = ((review check_e5161a844eab_5 e).1, f check_e5161a844eab_5.subject) :=
  ⟨recorded_iff check_e5161a844eab_5 e, outcome_independent check_e5161a844eab_5 e f⟩
example : tests check_e5161a844eab_5 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .gap, .gap, .pending, .pending] := by rfl

/- 《苏州市慈善促进条例》
https://flk.npc.gov.cn/detail?id=ff808181905e6917019072afef173c3f
原文节选
第十九条（节选）　建立健全政府救助与慈善帮扶衔接工作机制，推动政府救助和慈善帮扶协调配合、资源统筹、优势互补、融合高效。
地方行动与政策成效分开记录
-/
def check_e5161a844eab_19 : Rule :=
  ⟨"本分句适用的主体和语境，由原条文核定", ["建立健全"], "政府救助与慈善帮扶衔接工作机制，推动政府救助和慈善帮扶协调配合、资源统筹、优势互补、融合高效"⟩
theorem rule_e5161a844eab_19 (e : Evidence) (f : String → Fact) :
    ((review check_e5161a844eab_19 e).1 = .recorded ↔
      check_e5161a844eab_19.verbs ≠ [] ∧ e.scope check_e5161a844eab_19.context = .yes ∧
      e.sameSubject check_e5161a844eab_19.subject = .yes ∧
      ∀ v ∈ check_e5161a844eab_19.verbs, e.measure v check_e5161a844eab_19.subject = .yes) ∧
    review check_e5161a844eab_19 {e with outcome := f} = ((review check_e5161a844eab_19 e).1, f check_e5161a844eab_19.subject) :=
  ⟨recorded_iff check_e5161a844eab_19 e, outcome_independent check_e5161a844eab_19 e f⟩
example : tests check_e5161a844eab_19 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《苏州市数据条例》
https://flk.npc.gov.cn/detail?id=ff808181857bbb76018584f63d76114b
原文节选
第四十七条（节选）　市人民政府设立由高等学校、科研机构、企业、相关部门的专家组成的数据专家委员会。
地方行动与政策成效分开记录
-/
def check_d4fabcc0b2f3_47 : Rule :=
  ⟨"市人民政府", ["设立"], "由高等学校、科研机构、企业、相关部门的专家组成的数据专家委员会"⟩
theorem rule_d4fabcc0b2f3_47 (e : Evidence) (f : String → Fact) :
    ((review check_d4fabcc0b2f3_47 e).1 = .recorded ↔
      check_d4fabcc0b2f3_47.verbs ≠ [] ∧ e.scope check_d4fabcc0b2f3_47.context = .yes ∧
      e.sameSubject check_d4fabcc0b2f3_47.subject = .yes ∧
      ∀ v ∈ check_d4fabcc0b2f3_47.verbs, e.measure v check_d4fabcc0b2f3_47.subject = .yes) ∧
    review check_d4fabcc0b2f3_47 {e with outcome := f} = ((review check_d4fabcc0b2f3_47 e).1, f check_d4fabcc0b2f3_47.subject) :=
  ⟨recorded_iff check_d4fabcc0b2f3_47 e, outcome_independent check_d4fabcc0b2f3_47 e f⟩
example : tests check_d4fabcc0b2f3_47 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《苏州市数据条例》
https://flk.npc.gov.cn/detail?id=ff808181857bbb76018584f63d76114b
原文节选
第五十二条（节选）　加强数据领域相关知识和技术的宣传、教育、培训，提升公众数字素养和数字技能，将数字素养教育纳入公共管理和服务机构教育培训体系。
地方行动与政策成效分开记录
-/
def check_d4fabcc0b2f3_52 : Rule :=
  ⟨"本分句适用的主体和语境，由原条文核定", ["加强"], "数据领域相关知识和技术的宣传、教育、培训，提升公众数字素养和数字技能，将数字素养教育纳入公共管理和服务机构教育培训体系"⟩
theorem rule_d4fabcc0b2f3_52 (e : Evidence) (f : String → Fact) :
    ((review check_d4fabcc0b2f3_52 e).1 = .recorded ↔
      check_d4fabcc0b2f3_52.verbs ≠ [] ∧ e.scope check_d4fabcc0b2f3_52.context = .yes ∧
      e.sameSubject check_d4fabcc0b2f3_52.subject = .yes ∧
      ∀ v ∈ check_d4fabcc0b2f3_52.verbs, e.measure v check_d4fabcc0b2f3_52.subject = .yes) ∧
    review check_d4fabcc0b2f3_52 {e with outcome := f} = ((review check_d4fabcc0b2f3_52 e).1, f check_d4fabcc0b2f3_52.subject) :=
  ⟨recorded_iff check_d4fabcc0b2f3_52 e, outcome_independent check_d4fabcc0b2f3_52 e f⟩
example : tests check_d4fabcc0b2f3_52 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《苏州市智能车联网发展促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818b6b80c1018b6efdf11a0aef
原文节选
第三十七条（节选）　加强对智能车联网发展的宣传引导，推进智能网联汽车科普工作，促进自动驾驶安全文化建设，丰富体验场景，为智能车联网发展营造良好环境。
地方行动与政策成效分开记录
-/
def check_e722230d3549_37 : Rule :=
  ⟨"本分句适用的主体和语境，由原条文核定", ["加强"], "对智能车联网发展的宣传引导，推进智能网联汽车科普工作，促进自动驾驶安全文化建设，丰富体验场景，为智能车联网发展营造良好环境"⟩
theorem rule_e722230d3549_37 (e : Evidence) (f : String → Fact) :
    ((review check_e722230d3549_37 e).1 = .recorded ↔
      check_e722230d3549_37.verbs ≠ [] ∧ e.scope check_e722230d3549_37.context = .yes ∧
      e.sameSubject check_e722230d3549_37.subject = .yes ∧
      ∀ v ∈ check_e722230d3549_37.verbs, e.measure v check_e722230d3549_37.subject = .yes) ∧
    review check_e722230d3549_37 {e with outcome := f} = ((review check_e722230d3549_37 e).1, f check_e722230d3549_37.subject) :=
  ⟨recorded_iff check_e722230d3549_37 e, outcome_independent check_e722230d3549_37 e f⟩
example : tests check_e722230d3549_37 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《苏州市科技创新促进条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601967bd5cdcd1ca7
原文节选
第十二条（节选）　本市支持绿色低碳领域新材料、新技术、新装备攻关，聚焦分布式光伏、新能源汽车、城乡建设与交通低碳零碳技术部署创新链，加强氢能、生物质、储能、智能电网与综合能源系统领域关键技术攻关，推进低碳零碳技术成果转化、示范应用。
地方行动与政策成效分开记录
-/
def check_89dce6e46fe9_12 : Rule :=
  ⟨"本市", ["支持"], "绿色低碳领域新材料、新技术、新装备攻关，聚焦分布式光伏、新能源汽车、城乡建设与交通低碳零碳技术部署创新链，加强氢能、生物质、储能、智能电网与综合能源系统领域关键技术攻关，推进低碳零碳技术成果转化、示范应用"⟩
theorem rule_89dce6e46fe9_12 (e : Evidence) (f : String → Fact) :
    ((review check_89dce6e46fe9_12 e).1 = .recorded ↔
      check_89dce6e46fe9_12.verbs ≠ [] ∧ e.scope check_89dce6e46fe9_12.context = .yes ∧
      e.sameSubject check_89dce6e46fe9_12.subject = .yes ∧
      ∀ v ∈ check_89dce6e46fe9_12.verbs, e.measure v check_89dce6e46fe9_12.subject = .yes) ∧
    review check_89dce6e46fe9_12 {e with outcome := f} = ((review check_89dce6e46fe9_12 e).1, f check_89dce6e46fe9_12.subject) :=
  ⟨recorded_iff check_89dce6e46fe9_12 e, outcome_independent check_89dce6e46fe9_12 e f⟩
example : tests check_89dce6e46fe9_12 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《苏州市科技创新促进条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601967bd5cdcd1ca7
原文节选
第十三条（节选）　支持全国著名高校和科研机构在本市布局发展，聚焦科学前沿，推动科教融合，加强基础学科、新兴学科、交叉学科、应用学科建设和基础研究人才、应用型人才培养，积极参与国家基础科学中心和前沿科学中心建设，承担一批前瞻性重大科技项目，提升基础研究发展水平。
地方行动与政策成效分开记录
-/
def check_89dce6e46fe9_13 : Rule :=
  ⟨"本分句适用的主体和语境，由原条文核定", ["支持"], "全国著名高校和科研机构在本市布局发展，聚焦科学前沿，推动科教融合，加强基础学科、新兴学科、交叉学科、应用学科建设和基础研究人才、应用型人才培养，积极参与国家基础科学中心和前沿科学中心建设，承担一批前瞻性重大科技项目，提升基础研究发展水平"⟩
theorem rule_89dce6e46fe9_13 (e : Evidence) (f : String → Fact) :
    ((review check_89dce6e46fe9_13 e).1 = .recorded ↔
      check_89dce6e46fe9_13.verbs ≠ [] ∧ e.scope check_89dce6e46fe9_13.context = .yes ∧
      e.sameSubject check_89dce6e46fe9_13.subject = .yes ∧
      ∀ v ∈ check_89dce6e46fe9_13.verbs, e.measure v check_89dce6e46fe9_13.subject = .yes) ∧
    review check_89dce6e46fe9_13 {e with outcome := f} = ((review check_89dce6e46fe9_13 e).1, f check_89dce6e46fe9_13.subject) :=
  ⟨recorded_iff check_89dce6e46fe9_13 e, outcome_independent check_89dce6e46fe9_13 e f⟩
example : tests check_89dce6e46fe9_13 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《苏州市科技创新促进条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601967bd5cdcd1ca7
原文节选
第五十四条（节选）　本市完善知识产权公共服务体系，推进知识产权运营服务平台建设，围绕地方产业发展和布局，引进高端知识产权服务机构，支持知识产权服务机构能力提升，打造知识产权服务业集聚区，助力产业集群高质量发展。
地方行动与政策成效分开记录
-/
def check_89dce6e46fe9_54 : Rule :=
  ⟨"本市", ["完善"], "知识产权公共服务体系，推进知识产权运营服务平台建设，围绕地方产业发展和布局，引进高端知识产权服务机构，支持知识产权服务机构能力提升，打造知识产权服务业集聚区，助力产业集群高质量发展"⟩
theorem rule_89dce6e46fe9_54 (e : Evidence) (f : String → Fact) :
    ((review check_89dce6e46fe9_54 e).1 = .recorded ↔
      check_89dce6e46fe9_54.verbs ≠ [] ∧ e.scope check_89dce6e46fe9_54.context = .yes ∧
      e.sameSubject check_89dce6e46fe9_54.subject = .yes ∧
      ∀ v ∈ check_89dce6e46fe9_54.verbs, e.measure v check_89dce6e46fe9_54.subject = .yes) ∧
    review check_89dce6e46fe9_54 {e with outcome := f} = ((review check_89dce6e46fe9_54 e).1, f check_89dce6e46fe9_54.subject) :=
  ⟨recorded_iff check_89dce6e46fe9_54 e, outcome_independent check_89dce6e46fe9_54 e f⟩
example : tests check_89dce6e46fe9_54 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《苏州市科技创新促进条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601967bd5cdcd1ca7
原文节选
第五十七条（节选）　本市支持开展国际科技创新交流合作，鼓励高等学校、科研机构、企业等融入全球科技创新网络，支持实施国际大科学计划和大科学工程。
地方行动与政策成效分开记录
-/
def check_89dce6e46fe9_57 : Rule :=
  ⟨"本市", ["支持"], "开展国际科技创新交流合作，鼓励高等学校、科研机构、企业等融入全球科技创新网络，支持实施国际大科学计划和大科学工程"⟩
theorem rule_89dce6e46fe9_57 (e : Evidence) (f : String → Fact) :
    ((review check_89dce6e46fe9_57 e).1 = .recorded ↔
      check_89dce6e46fe9_57.verbs ≠ [] ∧ e.scope check_89dce6e46fe9_57.context = .yes ∧
      e.sameSubject check_89dce6e46fe9_57.subject = .yes ∧
      ∀ v ∈ check_89dce6e46fe9_57.verbs, e.measure v check_89dce6e46fe9_57.subject = .yes) ∧
    review check_89dce6e46fe9_57 {e with outcome := f} = ((review check_89dce6e46fe9_57 e).1, f check_89dce6e46fe9_57.subject) :=
  ⟨recorded_iff check_89dce6e46fe9_57 e, outcome_independent check_89dce6e46fe9_57 e f⟩
example : tests check_89dce6e46fe9_57 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

end LocalLaw.Supplement

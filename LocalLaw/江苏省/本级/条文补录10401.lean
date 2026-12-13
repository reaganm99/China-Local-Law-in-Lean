import LocalLaw.PolicyMeasures

/- 只核对明列的工作措施。主体省略时，结合完整条文核实主体、权限、条件和例外。
按同一对象分别举证。开展措施和实际结果分开记录，缺乏目标实现的证据不等于没有采取措施。
鼓励、提倡和支持不能据此推导接受方负有强制义务。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.PolicyMeasures
open LocalLaw.Conditional (Fact)

/- 《中国（江苏）自由贸易试验区条例》
https://flk.npc.gov.cn/detail?id=ff808081777d07c501777f51a9fd0230
原文节选
第五条（节选）　鼓励和支持自贸试验区先行先试，进行制度创新，形成可复制、可推广的改革创新经验和成果。
两项措施逐项核对
-/
def check_3add263d9e0c_5 : Rule :=
  ⟨"", ["鼓励", "支持"], "自贸试验区先行先试，进行制度创新，形成可复制、可推广的改革创新经验和成果"⟩
theorem rule_3add263d9e0c_5 (e : Evidence) (f : String → Fact) :
    ((review check_3add263d9e0c_5 e).1 = .recorded ↔
      check_3add263d9e0c_5.verbs ≠ [] ∧ e.scope check_3add263d9e0c_5.context = .yes ∧
      e.sameSubject check_3add263d9e0c_5.subject = .yes ∧
      ∀ v ∈ check_3add263d9e0c_5.verbs, e.measure v check_3add263d9e0c_5.subject = .yes) ∧
    review check_3add263d9e0c_5 {e with outcome := f} = ((review check_3add263d9e0c_5 e).1, f check_3add263d9e0c_5.subject) :=
  ⟨recorded_iff check_3add263d9e0c_5 e, outcome_independent check_3add263d9e0c_5 e f⟩
example : tests check_3add263d9e0c_5 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .gap, .gap, .pending, .pending] := by rfl

/- 《中国（江苏）自由贸易试验区条例》
https://flk.npc.gov.cn/detail?id=ff808081777d07c501777f51a9fd0230
原文节选
第十五条（节选）　自贸试验区建立决策咨询机制，加强与智库、高校、科研机构的沟通合作，组织开展前瞻性研究和重大创新举措论证，为自贸试验区建设提供智力支持和决策参考。
工作措施与目标分列核对
-/
def check_3add263d9e0c_15 : Rule :=
  ⟨"自贸试验区", ["建立"], "决策咨询机制，加强与智库、高校、科研机构的沟通合作，组织开展前瞻性研究和重大创新举措论证，为自贸试验区建设提供智力支持和决策参考"⟩
theorem rule_3add263d9e0c_15 (e : Evidence) (f : String → Fact) :
    ((review check_3add263d9e0c_15 e).1 = .recorded ↔
      check_3add263d9e0c_15.verbs ≠ [] ∧ e.scope check_3add263d9e0c_15.context = .yes ∧
      e.sameSubject check_3add263d9e0c_15.subject = .yes ∧
      ∀ v ∈ check_3add263d9e0c_15.verbs, e.measure v check_3add263d9e0c_15.subject = .yes) ∧
    review check_3add263d9e0c_15 {e with outcome := f} = ((review check_3add263d9e0c_15 e).1, f check_3add263d9e0c_15.subject) :=
  ⟨recorded_iff check_3add263d9e0c_15 e, outcome_independent check_3add263d9e0c_15 e f⟩
example : tests check_3add263d9e0c_15 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《中国（江苏）自由贸易试验区条例》
https://flk.npc.gov.cn/detail?id=ff808081777d07c501777f51a9fd0230
原文节选
第十九条（节选）　自贸试验区在先进制造业领域引进先进技术、高端人才和高技术、高成长、高附加值企业，加快优势产业集聚。
工作措施与目标分列核对
-/
def check_3add263d9e0c_19 : Rule :=
  ⟨"自贸试验区在先进制造业领域引进先进技术、高端人才和高技术、高成长、高附加值企业，", ["加快"], "优势产业集聚"⟩
theorem rule_3add263d9e0c_19 (e : Evidence) (f : String → Fact) :
    ((review check_3add263d9e0c_19 e).1 = .recorded ↔
      check_3add263d9e0c_19.verbs ≠ [] ∧ e.scope check_3add263d9e0c_19.context = .yes ∧
      e.sameSubject check_3add263d9e0c_19.subject = .yes ∧
      ∀ v ∈ check_3add263d9e0c_19.verbs, e.measure v check_3add263d9e0c_19.subject = .yes) ∧
    review check_3add263d9e0c_19 {e with outcome := f} = ((review check_3add263d9e0c_19 e).1, f check_3add263d9e0c_19.subject) :=
  ⟨recorded_iff check_3add263d9e0c_19 e, outcome_independent check_3add263d9e0c_19 e f⟩
example : tests check_3add263d9e0c_19 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《中国（江苏）自由贸易试验区条例》
https://flk.npc.gov.cn/detail?id=ff808081777d07c501777f51a9fd0230
原文节选
第二十条（节选）　支持自贸试验区发展总部经济，鼓励企业在自贸试验区设立全球总部、地区总部以及研发、销售、物流、结算中心等功能性机构。
工作措施与目标分列核对
-/
def check_3add263d9e0c_20 : Rule :=
  ⟨"", ["支持"], "自贸试验区发展总部经济，鼓励企业在自贸试验区设立全球总部、地区总部以及研发、销售、物流、结算中心等功能性机构"⟩
theorem rule_3add263d9e0c_20 (e : Evidence) (f : String → Fact) :
    ((review check_3add263d9e0c_20 e).1 = .recorded ↔
      check_3add263d9e0c_20.verbs ≠ [] ∧ e.scope check_3add263d9e0c_20.context = .yes ∧
      e.sameSubject check_3add263d9e0c_20.subject = .yes ∧
      ∀ v ∈ check_3add263d9e0c_20.verbs, e.measure v check_3add263d9e0c_20.subject = .yes) ∧
    review check_3add263d9e0c_20 {e with outcome := f} = ((review check_3add263d9e0c_20 e).1, f check_3add263d9e0c_20.subject) :=
  ⟨recorded_iff check_3add263d9e0c_20 e, outcome_independent check_3add263d9e0c_20 e f⟩
example : tests check_3add263d9e0c_20 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《中国（江苏）自由贸易试验区条例》
https://flk.npc.gov.cn/detail?id=ff808081777d07c501777f51a9fd0230
原文节选
第二十二条（节选）　自贸试验区依法制定外商投资促进政策，健全外商投资服务体系，推动建立市场化、专业化招商机制，探索设立境外招商机构，加大精准招商力度。
工作措施与目标分列核对
-/
def check_3add263d9e0c_22 : Rule :=
  ⟨"自贸试验区依法", ["制定"], "外商投资促进政策，健全外商投资服务体系，推动建立市场化、专业化招商机制，探索设立境外招商机构，加大精准招商力度"⟩
theorem rule_3add263d9e0c_22 (e : Evidence) (f : String → Fact) :
    ((review check_3add263d9e0c_22 e).1 = .recorded ↔
      check_3add263d9e0c_22.verbs ≠ [] ∧ e.scope check_3add263d9e0c_22.context = .yes ∧
      e.sameSubject check_3add263d9e0c_22.subject = .yes ∧
      ∀ v ∈ check_3add263d9e0c_22.verbs, e.measure v check_3add263d9e0c_22.subject = .yes) ∧
    review check_3add263d9e0c_22 {e with outcome := f} = ((review check_3add263d9e0c_22 e).1, f check_3add263d9e0c_22.subject) :=
  ⟨recorded_iff check_3add263d9e0c_22 e, outcome_independent check_3add263d9e0c_22 e f⟩
example : tests check_3add263d9e0c_22 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《中国（江苏）自由贸易试验区条例》
https://flk.npc.gov.cn/detail?id=ff808081777d07c501777f51a9fd0230
原文节选
第二十六条（节选）　鼓励自贸试验区内企业统筹开展国际和国内贸易，实行内外贸一体化发展，形成以技术、品牌、质量、服务为核心的竞争优势。
工作措施与目标分列核对
-/
def check_3add263d9e0c_26 : Rule :=
  ⟨"", ["鼓励"], "自贸试验区内企业统筹开展国际和国内贸易，实行内外贸一体化发展，形成以技术、品牌、质量、服务为核心的竞争优势"⟩
theorem rule_3add263d9e0c_26 (e : Evidence) (f : String → Fact) :
    ((review check_3add263d9e0c_26 e).1 = .recorded ↔
      check_3add263d9e0c_26.verbs ≠ [] ∧ e.scope check_3add263d9e0c_26.context = .yes ∧
      e.sameSubject check_3add263d9e0c_26.subject = .yes ∧
      ∀ v ∈ check_3add263d9e0c_26.verbs, e.measure v check_3add263d9e0c_26.subject = .yes) ∧
    review check_3add263d9e0c_26 {e with outcome := f} = ((review check_3add263d9e0c_26 e).1, f check_3add263d9e0c_26.subject) :=
  ⟨recorded_iff check_3add263d9e0c_26 e, outcome_independent check_3add263d9e0c_26 e f⟩
example : tests check_3add263d9e0c_26 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《中国（江苏）自由贸易试验区条例》
https://flk.npc.gov.cn/detail?id=ff808081777d07c501777f51a9fd0230
原文节选
第二十九条（节选）　自贸试验区建立完善服务贸易创新发展跨部门协调机制，完善服务贸易统计制度和创新发展评价机制。
工作措施与目标分列核对
-/
def check_3add263d9e0c_29 : Rule :=
  ⟨"自贸试验区", ["建立"], "完善服务贸易创新发展跨部门协调机制，完善服务贸易统计制度和创新发展评价机制"⟩
theorem rule_3add263d9e0c_29 (e : Evidence) (f : String → Fact) :
    ((review check_3add263d9e0c_29 e).1 = .recorded ↔
      check_3add263d9e0c_29.verbs ≠ [] ∧ e.scope check_3add263d9e0c_29.context = .yes ∧
      e.sameSubject check_3add263d9e0c_29.subject = .yes ∧
      ∀ v ∈ check_3add263d9e0c_29.verbs, e.measure v check_3add263d9e0c_29.subject = .yes) ∧
    review check_3add263d9e0c_29 {e with outcome := f} = ((review check_3add263d9e0c_29 e).1, f check_3add263d9e0c_29.subject) :=
  ⟨recorded_iff check_3add263d9e0c_29 e, outcome_independent check_3add263d9e0c_29 e f⟩
example : tests check_3add263d9e0c_29 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《中国（江苏）自由贸易试验区条例》
https://flk.npc.gov.cn/detail?id=ff808081777d07c501777f51a9fd0230
原文节选
第三十条（节选）　自贸试验区发展贸易新业态、新模式，推动互联网、物联网、大数据、人工智能、区块链与贸易有机融合，培育扩大保税展示交易、期货保税交割、融资租赁、汽车平行进口等新型贸易。
工作措施与目标分列核对
-/
def check_3add263d9e0c_30 : Rule :=
  ⟨"自贸试验区", ["发展"], "贸易新业态、新模式，推动互联网、物联网、大数据、人工智能、区块链与贸易有机融合，培育扩大保税展示交易、期货保税交割、融资租赁、汽车平行进口等新型贸易"⟩
theorem rule_3add263d9e0c_30 (e : Evidence) (f : String → Fact) :
    ((review check_3add263d9e0c_30 e).1 = .recorded ↔
      check_3add263d9e0c_30.verbs ≠ [] ∧ e.scope check_3add263d9e0c_30.context = .yes ∧
      e.sameSubject check_3add263d9e0c_30.subject = .yes ∧
      ∀ v ∈ check_3add263d9e0c_30.verbs, e.measure v check_3add263d9e0c_30.subject = .yes) ∧
    review check_3add263d9e0c_30 {e with outcome := f} = ((review check_3add263d9e0c_30 e).1, f check_3add263d9e0c_30.subject) :=
  ⟨recorded_iff check_3add263d9e0c_30 e, outcome_independent check_3add263d9e0c_30 e f⟩
example : tests check_3add263d9e0c_30 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《中国（江苏）自由贸易试验区条例》
https://flk.npc.gov.cn/detail?id=ff808081777d07c501777f51a9fd0230
原文节选
第三十一条（节选）　自贸试验区支持跨境电商企业、跨境电商公共平台和行业组织发展，拓展跨境电商金融服务，开展跨境电商人民币结算，推动跨境电商线上融资以及担保方式创新。
工作措施与目标分列核对
-/
def check_3add263d9e0c_31 : Rule :=
  ⟨"自贸试验区", ["支持"], "跨境电商企业、跨境电商公共平台和行业组织发展，拓展跨境电商金融服务，开展跨境电商人民币结算，推动跨境电商线上融资以及担保方式创新"⟩
theorem rule_3add263d9e0c_31 (e : Evidence) (f : String → Fact) :
    ((review check_3add263d9e0c_31 e).1 = .recorded ↔
      check_3add263d9e0c_31.verbs ≠ [] ∧ e.scope check_3add263d9e0c_31.context = .yes ∧
      e.sameSubject check_3add263d9e0c_31.subject = .yes ∧
      ∀ v ∈ check_3add263d9e0c_31.verbs, e.measure v check_3add263d9e0c_31.subject = .yes) ∧
    review check_3add263d9e0c_31 {e with outcome := f} = ((review check_3add263d9e0c_31 e).1, f check_3add263d9e0c_31.subject) :=
  ⟨recorded_iff check_3add263d9e0c_31 e, outcome_independent check_3add263d9e0c_31 e f⟩
example : tests check_3add263d9e0c_31 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《中国（江苏）自由贸易试验区条例》
https://flk.npc.gov.cn/detail?id=ff808081777d07c501777f51a9fd0230
原文节选
第四十八条（节选）　自贸试验区实行差别化供地政策，完善产业用地分类，保障重点产业用地需求，加强公共配套服务、基础设施建设等用地保障。
工作措施与目标分列核对
-/
def check_3add263d9e0c_48 : Rule :=
  ⟨"自贸试验区", ["实行"], "差别化供地政策，完善产业用地分类，保障重点产业用地需求，加强公共配套服务、基础设施建设等用地保障"⟩
theorem rule_3add263d9e0c_48 (e : Evidence) (f : String → Fact) :
    ((review check_3add263d9e0c_48 e).1 = .recorded ↔
      check_3add263d9e0c_48.verbs ≠ [] ∧ e.scope check_3add263d9e0c_48.context = .yes ∧
      e.sameSubject check_3add263d9e0c_48.subject = .yes ∧
      ∀ v ∈ check_3add263d9e0c_48.verbs, e.measure v check_3add263d9e0c_48.subject = .yes) ∧
    review check_3add263d9e0c_48 {e with outcome := f} = ((review check_3add263d9e0c_48 e).1, f check_3add263d9e0c_48.subject) :=
  ⟨recorded_iff check_3add263d9e0c_48 e, outcome_independent check_3add263d9e0c_48 e f⟩
example : tests check_3add263d9e0c_48 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《中国（江苏）自由贸易试验区条例》
https://flk.npc.gov.cn/detail?id=ff808081777d07c501777f51a9fd0230
原文节选
第四十九条（节选）　鼓励自贸试验区内企业申请国际通行的环境和能源管理体系标准认证，采用先进生产工艺和技术，节约能源，减少污染物和温室气体排放。
工作措施与目标分列核对
-/
def check_3add263d9e0c_49 : Rule :=
  ⟨"", ["鼓励"], "自贸试验区内企业申请国际通行的环境和能源管理体系标准认证，采用先进生产工艺和技术，节约能源，减少污染物和温室气体排放"⟩
theorem rule_3add263d9e0c_49 (e : Evidence) (f : String → Fact) :
    ((review check_3add263d9e0c_49 e).1 = .recorded ↔
      check_3add263d9e0c_49.verbs ≠ [] ∧ e.scope check_3add263d9e0c_49.context = .yes ∧
      e.sameSubject check_3add263d9e0c_49.subject = .yes ∧
      ∀ v ∈ check_3add263d9e0c_49.verbs, e.measure v check_3add263d9e0c_49.subject = .yes) ∧
    review check_3add263d9e0c_49 {e with outcome := f} = ((review check_3add263d9e0c_49 e).1, f check_3add263d9e0c_49.subject) :=
  ⟨recorded_iff check_3add263d9e0c_49 e, outcome_independent check_3add263d9e0c_49 e f⟩
example : tests check_3add263d9e0c_49 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《中国（江苏）自由贸易试验区条例》
https://flk.npc.gov.cn/detail?id=ff808081777d07c501777f51a9fd0230
原文节选
第五十三条（节选）　自贸试验区支持区内企业在有条件的国家以人民币形式开展海外投资。
工作措施与目标分列核对
-/
def check_3add263d9e0c_53 : Rule :=
  ⟨"自贸试验区", ["支持"], "区内企业在有条件的国家以人民币形式开展海外投资"⟩
theorem rule_3add263d9e0c_53 (e : Evidence) (f : String → Fact) :
    ((review check_3add263d9e0c_53 e).1 = .recorded ↔
      check_3add263d9e0c_53.verbs ≠ [] ∧ e.scope check_3add263d9e0c_53.context = .yes ∧
      e.sameSubject check_3add263d9e0c_53.subject = .yes ∧
      ∀ v ∈ check_3add263d9e0c_53.verbs, e.measure v check_3add263d9e0c_53.subject = .yes) ∧
    review check_3add263d9e0c_53 {e with outcome := f} = ((review check_3add263d9e0c_53 e).1, f check_3add263d9e0c_53.subject) :=
  ⟨recorded_iff check_3add263d9e0c_53 e, outcome_independent check_3add263d9e0c_53 e f⟩
example : tests check_3add263d9e0c_53 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《中国（江苏）自由贸易试验区条例》
https://flk.npc.gov.cn/detail?id=ff808081777d07c501777f51a9fd0230
原文节选
第五十四条（节选）　自贸试验区支持企业跨境财务结算中心集聚发展，支持符合条件的跨国企业集团设立跨境人民币资金池，满足跨国企业集团内部跨境资金调剂和集中管理人民币资金的需求，为总部经济发展提供配套金融服务。
工作措施与目标分列核对
-/
def check_3add263d9e0c_54 : Rule :=
  ⟨"自贸试验区", ["支持"], "企业跨境财务结算中心集聚发展，支持符合条件的跨国企业集团设立跨境人民币资金池，满足跨国企业集团内部跨境资金调剂和集中管理人民币资金的需求，为总部经济发展提供配套金融服务"⟩
theorem rule_3add263d9e0c_54 (e : Evidence) (f : String → Fact) :
    ((review check_3add263d9e0c_54 e).1 = .recorded ↔
      check_3add263d9e0c_54.verbs ≠ [] ∧ e.scope check_3add263d9e0c_54.context = .yes ∧
      e.sameSubject check_3add263d9e0c_54.subject = .yes ∧
      ∀ v ∈ check_3add263d9e0c_54.verbs, e.measure v check_3add263d9e0c_54.subject = .yes) ∧
    review check_3add263d9e0c_54 {e with outcome := f} = ((review check_3add263d9e0c_54 e).1, f check_3add263d9e0c_54.subject) :=
  ⟨recorded_iff check_3add263d9e0c_54 e, outcome_independent check_3add263d9e0c_54 e f⟩
example : tests check_3add263d9e0c_54 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《中国（江苏）自由贸易试验区条例》
https://flk.npc.gov.cn/detail?id=ff808081777d07c501777f51a9fd0230
原文节选
第五十六条（节选）　自贸试验区推动金融支持科技创新，鼓励符合条件的科技创新企业通过首次公开发行股票、股权再融资、发行企业债券、公司债券、利用资本市场开展并购重组等形式融资，促进境内外科技企业孵化和科技成果产业化。
工作措施与目标分列核对
-/
def check_3add263d9e0c_56 : Rule :=
  ⟨"自贸试验区", ["推动"], "金融支持科技创新，鼓励符合条件的科技创新企业通过首次公开发行股票、股权再融资、发行企业债券、公司债券、利用资本市场开展并购重组等形式融资，促进境内外科技企业孵化和科技成果产业化"⟩
theorem rule_3add263d9e0c_56 (e : Evidence) (f : String → Fact) :
    ((review check_3add263d9e0c_56 e).1 = .recorded ↔
      check_3add263d9e0c_56.verbs ≠ [] ∧ e.scope check_3add263d9e0c_56.context = .yes ∧
      e.sameSubject check_3add263d9e0c_56.subject = .yes ∧
      ∀ v ∈ check_3add263d9e0c_56.verbs, e.measure v check_3add263d9e0c_56.subject = .yes) ∧
    review check_3add263d9e0c_56 {e with outcome := f} = ((review check_3add263d9e0c_56 e).1, f check_3add263d9e0c_56.subject) :=
  ⟨recorded_iff check_3add263d9e0c_56 e, outcome_independent check_3add263d9e0c_56 e f⟩
example : tests check_3add263d9e0c_56 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《中国（江苏）自由贸易试验区条例》
https://flk.npc.gov.cn/detail?id=ff808081777d07c501777f51a9fd0230
原文节选
第五十七条（节选）　自贸试验区推动绿色金融产品创新发展，积极推广排污权、项目收益权、股权等新型质押融资产品。
工作措施与目标分列核对
-/
def check_3add263d9e0c_57 : Rule :=
  ⟨"自贸试验区", ["推动"], "绿色金融产品创新发展，积极推广排污权、项目收益权、股权等新型质押融资产品"⟩
theorem rule_3add263d9e0c_57 (e : Evidence) (f : String → Fact) :
    ((review check_3add263d9e0c_57 e).1 = .recorded ↔
      check_3add263d9e0c_57.verbs ≠ [] ∧ e.scope check_3add263d9e0c_57.context = .yes ∧
      e.sameSubject check_3add263d9e0c_57.subject = .yes ∧
      ∀ v ∈ check_3add263d9e0c_57.verbs, e.measure v check_3add263d9e0c_57.subject = .yes) ∧
    review check_3add263d9e0c_57 {e with outcome := f} = ((review check_3add263d9e0c_57 e).1, f check_3add263d9e0c_57.subject) :=
  ⟨recorded_iff check_3add263d9e0c_57 e, outcome_independent check_3add263d9e0c_57 e f⟩
example : tests check_3add263d9e0c_57 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《昆山深化两岸产业合作试验区条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b44c019eee3de5050105
原文节选
第三十二条（节选）　支持试验区内符合条件的银行机构为境外企业和个人开立新台币账户，支持试验区内银行与台湾地区银行之间开立新台币同业往来账户等业务。
工作措施与目标分列核对
-/
def check_7fc69fc23cde_32 : Rule :=
  ⟨"", ["支持"], "试验区内符合条件的银行机构为境外企业和个人开立新台币账户，支持试验区内银行与台湾地区银行之间开立新台币同业往来账户等业务"⟩
theorem rule_7fc69fc23cde_32 (e : Evidence) (f : String → Fact) :
    ((review check_7fc69fc23cde_32 e).1 = .recorded ↔
      check_7fc69fc23cde_32.verbs ≠ [] ∧ e.scope check_7fc69fc23cde_32.context = .yes ∧
      e.sameSubject check_7fc69fc23cde_32.subject = .yes ∧
      ∀ v ∈ check_7fc69fc23cde_32.verbs, e.measure v check_7fc69fc23cde_32.subject = .yes) ∧
    review check_7fc69fc23cde_32 {e with outcome := f} = ((review check_7fc69fc23cde_32 e).1, f check_7fc69fc23cde_32.subject) :=
  ⟨recorded_iff check_7fc69fc23cde_32 e, outcome_independent check_7fc69fc23cde_32 e f⟩
example : tests check_7fc69fc23cde_32 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《昆山深化两岸产业合作试验区条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b44c019eee3de5050105
原文节选
第四十四条（节选）　支持台资企业举办或者参与举办的院校在试验区依法办学，在招生就业、学科建设、专业设置、项目申报、校企合作和实习实训基地建设等方面加大支持力度，提升学校办学水平。
工作措施与目标分列核对
-/
def check_7fc69fc23cde_44 : Rule :=
  ⟨"", ["支持"], "台资企业举办或者参与举办的院校在试验区依法办学，在招生就业、学科建设、专业设置、项目申报、校企合作和实习实训基地建设等方面加大支持力度，提升学校办学水平"⟩
theorem rule_7fc69fc23cde_44 (e : Evidence) (f : String → Fact) :
    ((review check_7fc69fc23cde_44 e).1 = .recorded ↔
      check_7fc69fc23cde_44.verbs ≠ [] ∧ e.scope check_7fc69fc23cde_44.context = .yes ∧
      e.sameSubject check_7fc69fc23cde_44.subject = .yes ∧
      ∀ v ∈ check_7fc69fc23cde_44.verbs, e.measure v check_7fc69fc23cde_44.subject = .yes) ∧
    review check_7fc69fc23cde_44 {e with outcome := f} = ((review check_7fc69fc23cde_44 e).1, f check_7fc69fc23cde_44.subject) :=
  ⟨recorded_iff check_7fc69fc23cde_44 e, outcome_independent check_7fc69fc23cde_44 e f⟩
example : tests check_7fc69fc23cde_44 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《江苏省专业技术人员继续教育条例》
https://flk.npc.gov.cn/detail?id=ff8081817cbae136017ccb241c28512c
原文节选
第二十四条（节选）　鼓励和支持运用金融、信贷手段，支持继续教育事业发展。
两项措施逐项核对
-/
def check_f57fb986f099_24 : Rule :=
  ⟨"", ["鼓励", "支持"], "运用金融、信贷手段，支持继续教育事业发展"⟩
theorem rule_f57fb986f099_24 (e : Evidence) (f : String → Fact) :
    ((review check_f57fb986f099_24 e).1 = .recorded ↔
      check_f57fb986f099_24.verbs ≠ [] ∧ e.scope check_f57fb986f099_24.context = .yes ∧
      e.sameSubject check_f57fb986f099_24.subject = .yes ∧
      ∀ v ∈ check_f57fb986f099_24.verbs, e.measure v check_f57fb986f099_24.subject = .yes) ∧
    review check_f57fb986f099_24 {e with outcome := f} = ((review check_f57fb986f099_24 e).1, f check_f57fb986f099_24.subject) :=
  ⟨recorded_iff check_f57fb986f099_24 e, outcome_independent check_f57fb986f099_24 e f⟩
example : tests check_f57fb986f099_24 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .gap, .gap, .pending, .pending] := by rfl

/- 《江苏省中小企业促进条例》
https://flk.npc.gov.cn/detail?id=ff8081817cbae136017cc5a7d001329d
原文节选
第三十二条（节选）　支持中小企业运用云计算、大数据、人工智能等现代技术手段，实施数字化、网络化、智能化升级，增强研发设计、生产制造、运营管理能力，创新生产方式，提升发展质量和效益。
工作措施与目标分列核对
-/
def check_9d2013bf8d66_32 : Rule :=
  ⟨"", ["支持"], "中小企业运用云计算、大数据、人工智能等现代技术手段，实施数字化、网络化、智能化升级，增强研发设计、生产制造、运营管理能力，创新生产方式，提升发展质量和效益"⟩
theorem rule_9d2013bf8d66_32 (e : Evidence) (f : String → Fact) :
    ((review check_9d2013bf8d66_32 e).1 = .recorded ↔
      check_9d2013bf8d66_32.verbs ≠ [] ∧ e.scope check_9d2013bf8d66_32.context = .yes ∧
      e.sameSubject check_9d2013bf8d66_32.subject = .yes ∧
      ∀ v ∈ check_9d2013bf8d66_32.verbs, e.measure v check_9d2013bf8d66_32.subject = .yes) ∧
    review check_9d2013bf8d66_32 {e with outcome := f} = ((review check_9d2013bf8d66_32 e).1, f check_9d2013bf8d66_32.subject) :=
  ⟨recorded_iff check_9d2013bf8d66_32 e, outcome_independent check_9d2013bf8d66_32 e f⟩
example : tests check_9d2013bf8d66_32 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《江苏省产业技术研究院发展促进条例》
https://flk.npc.gov.cn/detail?id=ff808181927f09310194165b28ac5714
原文节选
第十八条（节选）　支持省产研院与高等学校、科研机构、企业合作，创新本科生实习实践制度，联合培养卓越工程师，共建研究生教育创新实践基地和博士后科研工作站。
工作措施与目标分列核对
-/
def check_ac22b8742974_18 : Rule :=
  ⟨"", ["支持"], "省产研院与高等学校、科研机构、企业合作，创新本科生实习实践制度，联合培养卓越工程师，共建研究生教育创新实践基地和博士后科研工作站"⟩
theorem rule_ac22b8742974_18 (e : Evidence) (f : String → Fact) :
    ((review check_ac22b8742974_18 e).1 = .recorded ↔
      check_ac22b8742974_18.verbs ≠ [] ∧ e.scope check_ac22b8742974_18.context = .yes ∧
      e.sameSubject check_ac22b8742974_18.subject = .yes ∧
      ∀ v ∈ check_ac22b8742974_18.verbs, e.measure v check_ac22b8742974_18.subject = .yes) ∧
    review check_ac22b8742974_18 {e with outcome := f} = ((review check_ac22b8742974_18 e).1, f check_ac22b8742974_18.subject) :=
  ⟨recorded_iff check_ac22b8742974_18 e, outcome_independent check_ac22b8742974_18 e f⟩
example : tests check_ac22b8742974_18 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《江苏省产业技术研究院发展促进条例》
https://flk.npc.gov.cn/detail?id=ff808181927f09310194165b28ac5714
原文节选
第二十条（节选）　支持省产研院公司依法设立长存续期限的科技成果转化基金，引导社会资本聚焦战略性新兴产业、未来产业，投资种子期、初创期科技型企业。
工作措施与目标分列核对
-/
def check_ac22b8742974_20 : Rule :=
  ⟨"", ["支持"], "省产研院公司依法设立长存续期限的科技成果转化基金，引导社会资本聚焦战略性新兴产业、未来产业，投资种子期、初创期科技型企业"⟩
theorem rule_ac22b8742974_20 (e : Evidence) (f : String → Fact) :
    ((review check_ac22b8742974_20 e).1 = .recorded ↔
      check_ac22b8742974_20.verbs ≠ [] ∧ e.scope check_ac22b8742974_20.context = .yes ∧
      e.sameSubject check_ac22b8742974_20.subject = .yes ∧
      ∀ v ∈ check_ac22b8742974_20.verbs, e.measure v check_ac22b8742974_20.subject = .yes) ∧
    review check_ac22b8742974_20 {e with outcome := f} = ((review check_ac22b8742974_20 e).1, f check_ac22b8742974_20.subject) :=
  ⟨recorded_iff check_ac22b8742974_20 e, outcome_independent check_ac22b8742974_20 e f⟩
example : tests check_ac22b8742974_20 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《江苏省产业技术研究院发展促进条例》
https://flk.npc.gov.cn/detail?id=ff808181927f09310194165b28ac5714
原文节选
第二十四条（节选）　支持省产研院建设高水平产业科技创新智库，围绕国家战略和本省需求，开展产业科技创新战略和产业技术发展方向研究，服务本省产业科技创新中心建设。
工作措施与目标分列核对
-/
def check_ac22b8742974_24 : Rule :=
  ⟨"", ["支持"], "省产研院建设高水平产业科技创新智库，围绕国家战略和本省需求，开展产业科技创新战略和产业技术发展方向研究，服务本省产业科技创新中心建设"⟩
theorem rule_ac22b8742974_24 (e : Evidence) (f : String → Fact) :
    ((review check_ac22b8742974_24 e).1 = .recorded ↔
      check_ac22b8742974_24.verbs ≠ [] ∧ e.scope check_ac22b8742974_24.context = .yes ∧
      e.sameSubject check_ac22b8742974_24.subject = .yes ∧
      ∀ v ∈ check_ac22b8742974_24.verbs, e.measure v check_ac22b8742974_24.subject = .yes) ∧
    review check_ac22b8742974_24 {e with outcome := f} = ((review check_ac22b8742974_24 e).1, f check_ac22b8742974_24.subject) :=
  ⟨recorded_iff check_ac22b8742974_24 e, outcome_independent check_ac22b8742974_24 e f⟩
example : tests check_ac22b8742974_24 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《江苏省产业技术研究院发展促进条例》
https://flk.npc.gov.cn/detail?id=ff808181927f09310194165b28ac5714
原文节选
第三十一条（节选）　本省建立省产研院科技创新容错免责机制。
工作措施与目标分列核对
-/
def check_ac22b8742974_31 : Rule :=
  ⟨"本省", ["建立"], "省产研院科技创新容错免责机制"⟩
theorem rule_ac22b8742974_31 (e : Evidence) (f : String → Fact) :
    ((review check_ac22b8742974_31 e).1 = .recorded ↔
      check_ac22b8742974_31.verbs ≠ [] ∧ e.scope check_ac22b8742974_31.context = .yes ∧
      e.sameSubject check_ac22b8742974_31.subject = .yes ∧
      ∀ v ∈ check_ac22b8742974_31.verbs, e.measure v check_ac22b8742974_31.subject = .yes) ∧
    review check_ac22b8742974_31 {e with outcome := f} = ((review check_ac22b8742974_31 e).1, f check_ac22b8742974_31.subject) :=
  ⟨recorded_iff check_ac22b8742974_31 e, outcome_independent check_ac22b8742974_31 e f⟩
example : tests check_ac22b8742974_31 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《江苏省人力资源市场条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01967b6ec6a447d5
原文节选
第八条（节选）　本省推动开展跨地区人力资源服务，加强省际劳务协作，促进劳动力区域间转移就业。
工作措施与目标分列核对
-/
def check_4ca68e2d3199_8 : Rule :=
  ⟨"本省", ["推动"], "开展跨地区人力资源服务，加强省际劳务协作，促进劳动力区域间转移就业"⟩
theorem rule_4ca68e2d3199_8 (e : Evidence) (f : String → Fact) :
    ((review check_4ca68e2d3199_8 e).1 = .recorded ↔
      check_4ca68e2d3199_8.verbs ≠ [] ∧ e.scope check_4ca68e2d3199_8.context = .yes ∧
      e.sameSubject check_4ca68e2d3199_8.subject = .yes ∧
      ∀ v ∈ check_4ca68e2d3199_8.verbs, e.measure v check_4ca68e2d3199_8.subject = .yes) ∧
    review check_4ca68e2d3199_8 {e with outcome := f} = ((review check_4ca68e2d3199_8 e).1, f check_4ca68e2d3199_8.subject) :=
  ⟨recorded_iff check_4ca68e2d3199_8 e, outcome_independent check_4ca68e2d3199_8 e f⟩
example : tests check_4ca68e2d3199_8 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《江苏省人口与计划生育条例》
https://flk.npc.gov.cn/detail?id=ff8081817cbae136017cc5c625bc3449
原文节选
第二十五条（节选）　地方各级人民政府保障妇女就业合法权益，为因生育影响就业的妇女提供就业服务。
工作措施与目标分列核对
-/
def check_eb2e8e50a99c_25 : Rule :=
  ⟨"地方各级人民政府", ["保障"], "妇女就业合法权益，为因生育影响就业的妇女提供就业服务"⟩
theorem rule_eb2e8e50a99c_25 (e : Evidence) (f : String → Fact) :
    ((review check_eb2e8e50a99c_25 e).1 = .recorded ↔
      check_eb2e8e50a99c_25.verbs ≠ [] ∧ e.scope check_eb2e8e50a99c_25.context = .yes ∧
      e.sameSubject check_eb2e8e50a99c_25.subject = .yes ∧
      ∀ v ∈ check_eb2e8e50a99c_25.verbs, e.measure v check_eb2e8e50a99c_25.subject = .yes) ∧
    review check_eb2e8e50a99c_25 {e with outcome := f} = ((review check_eb2e8e50a99c_25 e).1, f check_eb2e8e50a99c_25.subject) :=
  ⟨recorded_iff check_eb2e8e50a99c_25 e, outcome_independent check_eb2e8e50a99c_25 e f⟩
example : tests check_eb2e8e50a99c_25 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《江苏省人口与计划生育条例》
https://flk.npc.gov.cn/detail?id=ff8081817cbae136017cc5c625bc3449
原文节选
第三十六条（节选）　鼓励开展计划生育生殖健康、提高出生人口素质的基础研究和应用研究，提高公民的生殖健康水平。
工作措施与目标分列核对
-/
def check_eb2e8e50a99c_36 : Rule :=
  ⟨"", ["鼓励"], "开展计划生育生殖健康、提高出生人口素质的基础研究和应用研究，提高公民的生殖健康水平"⟩
theorem rule_eb2e8e50a99c_36 (e : Evidence) (f : String → Fact) :
    ((review check_eb2e8e50a99c_36 e).1 = .recorded ↔
      check_eb2e8e50a99c_36.verbs ≠ [] ∧ e.scope check_eb2e8e50a99c_36.context = .yes ∧
      e.sameSubject check_eb2e8e50a99c_36.subject = .yes ∧
      ∀ v ∈ check_eb2e8e50a99c_36.verbs, e.measure v check_eb2e8e50a99c_36.subject = .yes) ∧
    review check_eb2e8e50a99c_36 {e with outcome := f} = ((review check_eb2e8e50a99c_36 e).1, f check_eb2e8e50a99c_36.subject) :=
  ⟨recorded_iff check_eb2e8e50a99c_36 e, outcome_independent check_eb2e8e50a99c_36 e f⟩
example : tests check_eb2e8e50a99c_36 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《江苏省人民代表大会专门委员会工作条例（试行）》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c86a170949
原文节选
第六条（节选）　专门委员会实行民主集中制的原则，集体讨论和决定问题。
工作措施与目标分列核对
-/
def check_e2fabd448f96_6 : Rule :=
  ⟨"专门委员会", ["实行"], "民主集中制的原则，集体讨论和决定问题"⟩
theorem rule_e2fabd448f96_6 (e : Evidence) (f : String → Fact) :
    ((review check_e2fabd448f96_6 e).1 = .recorded ↔
      check_e2fabd448f96_6.verbs ≠ [] ∧ e.scope check_e2fabd448f96_6.context = .yes ∧
      e.sameSubject check_e2fabd448f96_6.subject = .yes ∧
      ∀ v ∈ check_e2fabd448f96_6.verbs, e.measure v check_e2fabd448f96_6.subject = .yes) ∧
    review check_e2fabd448f96_6 {e with outcome := f} = ((review check_e2fabd448f96_6 e).1, f check_e2fabd448f96_6.subject) :=
  ⟨recorded_iff check_e2fabd448f96_6 e, outcome_independent check_e2fabd448f96_6 e f⟩
example : tests check_e2fabd448f96_6 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《江苏省企业技术进步条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c84ec10931
原文节选
第二十四条（节选）　鼓励投资基金和信托、保险等机构创新服务产品和方式，支持企业技术进步。
工作措施与目标分列核对
-/
def check_7dea78ae7455_24 : Rule :=
  ⟨"", ["鼓励"], "投资基金和信托、保险等机构创新服务产品和方式，支持企业技术进步"⟩
theorem rule_7dea78ae7455_24 (e : Evidence) (f : String → Fact) :
    ((review check_7dea78ae7455_24 e).1 = .recorded ↔
      check_7dea78ae7455_24.verbs ≠ [] ∧ e.scope check_7dea78ae7455_24.context = .yes ∧
      e.sameSubject check_7dea78ae7455_24.subject = .yes ∧
      ∀ v ∈ check_7dea78ae7455_24.verbs, e.measure v check_7dea78ae7455_24.subject = .yes) ∧
    review check_7dea78ae7455_24 {e with outcome := f} = ((review check_7dea78ae7455_24 e).1, f check_7dea78ae7455_24.subject) :=
  ⟨recorded_iff check_7dea78ae7455_24 e, outcome_independent check_7dea78ae7455_24 e f⟩
example : tests check_7dea78ae7455_24 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《江苏省优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd40176d06319b1472d
原文节选
第十一条（节选）　鼓励和促进外商投资，建立健全外商投资服务体系，落实准入前国民待遇加负面清单管理制度，提升投资和贸易便利化水平，保护外商投资合法权益。
两项措施逐项核对
-/
def check_db1269d466ad_11 : Rule :=
  ⟨"", ["鼓励", "促进"], "外商投资，建立健全外商投资服务体系，落实准入前国民待遇加负面清单管理制度，提升投资和贸易便利化水平，保护外商投资合法权益"⟩
theorem rule_db1269d466ad_11 (e : Evidence) (f : String → Fact) :
    ((review check_db1269d466ad_11 e).1 = .recorded ↔
      check_db1269d466ad_11.verbs ≠ [] ∧ e.scope check_db1269d466ad_11.context = .yes ∧
      e.sameSubject check_db1269d466ad_11.subject = .yes ∧
      ∀ v ∈ check_db1269d466ad_11.verbs, e.measure v check_db1269d466ad_11.subject = .yes) ∧
    review check_db1269d466ad_11 {e with outcome := f} = ((review check_db1269d466ad_11 e).1, f check_db1269d466ad_11.subject) :=
  ⟨recorded_iff check_db1269d466ad_11 e, outcome_independent check_db1269d466ad_11 e f⟩
example : tests check_db1269d466ad_11 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .gap, .gap, .pending, .pending] := by rfl

/- 《江苏省传统工艺美术保护和发展条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72aa4019a51c0d43e1ccd
原文节选
第十四条（节选）　支持和引导传统工艺美术生产经营者加强对传统技艺的挖掘传承，在保持传统核心技艺的基础上，加快工艺美术设计观念、艺术风格、实用价值的创新转化，开发具备传统特色、适应现代生活的工艺美术品和衍生品。
两项措施逐项核对
-/
def check_3a6dba065945_14 : Rule :=
  ⟨"", ["支持", "引导"], "传统工艺美术生产经营者加强对传统技艺的挖掘传承，在保持传统核心技艺的基础上，加快工艺美术设计观念、艺术风格、实用价值的创新转化，开发具备传统特色、适应现代生活的工艺美术品和衍生品"⟩
theorem rule_3a6dba065945_14 (e : Evidence) (f : String → Fact) :
    ((review check_3a6dba065945_14 e).1 = .recorded ↔
      check_3a6dba065945_14.verbs ≠ [] ∧ e.scope check_3a6dba065945_14.context = .yes ∧
      e.sameSubject check_3a6dba065945_14.subject = .yes ∧
      ∀ v ∈ check_3a6dba065945_14.verbs, e.measure v check_3a6dba065945_14.subject = .yes) ∧
    review check_3a6dba065945_14 {e with outcome := f} = ((review check_3a6dba065945_14 e).1, f check_3a6dba065945_14.subject) :=
  ⟨recorded_iff check_3a6dba065945_14 e, outcome_independent check_3a6dba065945_14 e f⟩
example : tests check_3a6dba065945_14 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .gap, .gap, .pending, .pending] := by rfl

/- 《江苏省促进和保护外商投资条例》
https://flk.npc.gov.cn/detail?id=ff8081818b6b80c1018b6ea8ac090715
原文节选
第十条（节选）　地方各级人民政府以及有关部门依法保障外商投资企业公平参与政府采购。
工作措施与目标分列核对
-/
def check_1c670f310d5c_10 : Rule :=
  ⟨"地方各级人民政府以及有关部门依法", ["保障"], "外商投资企业公平参与政府采购"⟩
theorem rule_1c670f310d5c_10 (e : Evidence) (f : String → Fact) :
    ((review check_1c670f310d5c_10 e).1 = .recorded ↔
      check_1c670f310d5c_10.verbs ≠ [] ∧ e.scope check_1c670f310d5c_10.context = .yes ∧
      e.sameSubject check_1c670f310d5c_10.subject = .yes ∧
      ∀ v ∈ check_1c670f310d5c_10.verbs, e.measure v check_1c670f310d5c_10.subject = .yes) ∧
    review check_1c670f310d5c_10 {e with outcome := f} = ((review check_1c670f310d5c_10 e).1, f check_1c670f310d5c_10.subject) :=
  ⟨recorded_iff check_1c670f310d5c_10 e, outcome_independent check_1c670f310d5c_10 e f⟩
example : tests check_1c670f310d5c_10 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《江苏省促进科技成果转化条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697249019b71fc8bca4533
原文节选
第十一条（节选）　支持其他研究开发机构、高等学校等单位开展职务科技成果赋权改革。
工作措施与目标分列核对
-/
def check_dffa907e08c8_11 : Rule :=
  ⟨"", ["支持"], "其他研究开发机构、高等学校等单位开展职务科技成果赋权改革"⟩
theorem rule_dffa907e08c8_11 (e : Evidence) (f : String → Fact) :
    ((review check_dffa907e08c8_11 e).1 = .recorded ↔
      check_dffa907e08c8_11.verbs ≠ [] ∧ e.scope check_dffa907e08c8_11.context = .yes ∧
      e.sameSubject check_dffa907e08c8_11.subject = .yes ∧
      ∀ v ∈ check_dffa907e08c8_11.verbs, e.measure v check_dffa907e08c8_11.subject = .yes) ∧
    review check_dffa907e08c8_11 {e with outcome := f} = ((review check_dffa907e08c8_11 e).1, f check_dffa907e08c8_11.subject) :=
  ⟨recorded_iff check_dffa907e08c8_11 e, outcome_independent check_dffa907e08c8_11 e f⟩
example : tests check_dffa907e08c8_11 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《江苏省促进科技成果转化条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697249019b71fc8bca4533
原文节选
第四十条（节选）　支持科技型企业孵化器、加速器等专业孵化载体建设，优化布局、提升功能，为科技型初创企业和创业团队提供经营设施、创业辅导、技术支持、市场拓展、投资融资、管理咨询等全周期专业化服务。
工作措施与目标分列核对
-/
def check_dffa907e08c8_40 : Rule :=
  ⟨"", ["支持"], "科技型企业孵化器、加速器等专业孵化载体建设，优化布局、提升功能，为科技型初创企业和创业团队提供经营设施、创业辅导、技术支持、市场拓展、投资融资、管理咨询等全周期专业化服务"⟩
theorem rule_dffa907e08c8_40 (e : Evidence) (f : String → Fact) :
    ((review check_dffa907e08c8_40 e).1 = .recorded ↔
      check_dffa907e08c8_40.verbs ≠ [] ∧ e.scope check_dffa907e08c8_40.context = .yes ∧
      e.sameSubject check_dffa907e08c8_40.subject = .yes ∧
      ∀ v ∈ check_dffa907e08c8_40.verbs, e.measure v check_dffa907e08c8_40.subject = .yes) ∧
    review check_dffa907e08c8_40 {e with outcome := f} = ((review check_dffa907e08c8_40 e).1, f check_dffa907e08c8_40.subject) :=
  ⟨recorded_iff check_dffa907e08c8_40 e, outcome_independent check_dffa907e08c8_40 e f⟩
example : tests check_dffa907e08c8_40 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《江苏省促进长三角生态绿色一体化发展示范区高质量发展条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01967b80588348a8
原文节选
第二十二条（节选）　本省优先保障示范区建设项目用地指标，统筹安排水乡客厅等重点区域内项目和区域规划的轨道交通、高速公路、国道、航道、通用机场以及水利、供排水等重大基础设施项目用地指标。
工作措施与目标分列核对
-/
def check_49cd1e9671ef_22 : Rule :=
  ⟨"本省优先", ["保障"], "示范区建设项目用地指标，统筹安排水乡客厅等重点区域内项目和区域规划的轨道交通、高速公路、国道、航道、通用机场以及水利、供排水等重大基础设施项目用地指标"⟩
theorem rule_49cd1e9671ef_22 (e : Evidence) (f : String → Fact) :
    ((review check_49cd1e9671ef_22 e).1 = .recorded ↔
      check_49cd1e9671ef_22.verbs ≠ [] ∧ e.scope check_49cd1e9671ef_22.context = .yes ∧
      e.sameSubject check_49cd1e9671ef_22.subject = .yes ∧
      ∀ v ∈ check_49cd1e9671ef_22.verbs, e.measure v check_49cd1e9671ef_22.subject = .yes) ∧
    review check_49cd1e9671ef_22 {e with outcome := f} = ((review check_49cd1e9671ef_22 e).1, f check_49cd1e9671ef_22.subject) :=
  ⟨recorded_iff check_49cd1e9671ef_22 e, outcome_independent check_49cd1e9671ef_22 e f⟩
example : tests check_49cd1e9671ef_22 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《江苏省保障和促进宜兴陶瓷高质量发展条例》
https://flk.npc.gov.cn/detail?id=ff8081819c46fdc3019c93f57c77346c
原文节选
第三十四条（节选）　省、无锡市、宜兴市人力资源社会保障等部门健全符合陶瓷产业特点，以创新能力、质量、实效、贡献为导向的陶瓷人才评价体系，推进陶瓷领域技能等级与职称有效衔接，促进宜兴陶瓷人才职业发展。
工作措施与目标分列核对
-/
def check_31fb58e69907_34 : Rule :=
  ⟨"省、无锡市、宜兴市人力资源社会保障等部门", ["健全"], "符合陶瓷产业特点，以创新能力、质量、实效、贡献为导向的陶瓷人才评价体系，推进陶瓷领域技能等级与职称有效衔接，促进宜兴陶瓷人才职业发展"⟩
theorem rule_31fb58e69907_34 (e : Evidence) (f : String → Fact) :
    ((review check_31fb58e69907_34 e).1 = .recorded ↔
      check_31fb58e69907_34.verbs ≠ [] ∧ e.scope check_31fb58e69907_34.context = .yes ∧
      e.sameSubject check_31fb58e69907_34.subject = .yes ∧
      ∀ v ∈ check_31fb58e69907_34.verbs, e.measure v check_31fb58e69907_34.subject = .yes) ∧
    review check_31fb58e69907_34 {e with outcome := f} = ((review check_31fb58e69907_34 e).1, f check_31fb58e69907_34.subject) :=
  ⟨recorded_iff check_31fb58e69907_34 e, outcome_independent check_31fb58e69907_34 e f⟩
example : tests check_31fb58e69907_34 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《江苏省保障和促进宜兴陶瓷高质量发展条例》
https://flk.npc.gov.cn/detail?id=ff8081819c46fdc3019c93f57c77346c
原文节选
第三十五条（节选）　省、无锡市、宜兴市自然资源部门依法保障宜兴陶瓷产业发展合理用地需求，对符合条件的重大建设项目，在规划选址、规划审批、林地耕地指标调剂、新增建设用地计划等方面予以支持。
工作措施与目标分列核对
-/
def check_31fb58e69907_35 : Rule :=
  ⟨"省、无锡市、宜兴市自然资源部门依法", ["保障"], "宜兴陶瓷产业发展合理用地需求，对符合条件的重大建设项目，在规划选址、规划审批、林地耕地指标调剂、新增建设用地计划等方面予以支持"⟩
theorem rule_31fb58e69907_35 (e : Evidence) (f : String → Fact) :
    ((review check_31fb58e69907_35 e).1 = .recorded ↔
      check_31fb58e69907_35.verbs ≠ [] ∧ e.scope check_31fb58e69907_35.context = .yes ∧
      e.sameSubject check_31fb58e69907_35.subject = .yes ∧
      ∀ v ∈ check_31fb58e69907_35.verbs, e.measure v check_31fb58e69907_35.subject = .yes) ∧
    review check_31fb58e69907_35 {e with outcome := f} = ((review check_31fb58e69907_35 e).1, f check_31fb58e69907_35.subject) :=
  ⟨recorded_iff check_31fb58e69907_35 e, outcome_independent check_31fb58e69907_35 e f⟩
example : tests check_31fb58e69907_35 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《江苏省公共图书馆条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72d6e019a5203554d1bb5
原文节选
第六条（节选）　鼓励社会力量通过依法捐赠资金、设备或者捐建馆舍等方式，支持公共图书馆建设。
工作措施与目标分列核对
-/
def check_4e288de2f90d_6 : Rule :=
  ⟨"", ["鼓励"], "社会力量通过依法捐赠资金、设备或者捐建馆舍等方式，支持公共图书馆建设"⟩
theorem rule_4e288de2f90d_6 (e : Evidence) (f : String → Fact) :
    ((review check_4e288de2f90d_6 e).1 = .recorded ↔
      check_4e288de2f90d_6.verbs ≠ [] ∧ e.scope check_4e288de2f90d_6.context = .yes ∧
      e.sameSubject check_4e288de2f90d_6.subject = .yes ∧
      ∀ v ∈ check_4e288de2f90d_6.verbs, e.measure v check_4e288de2f90d_6.subject = .yes) ∧
    review check_4e288de2f90d_6 {e with outcome := f} = ((review check_4e288de2f90d_6 e).1, f check_4e288de2f90d_6.subject) :=
  ⟨recorded_iff check_4e288de2f90d_6 e, outcome_independent check_4e288de2f90d_6 e f⟩
example : tests check_4e288de2f90d_6 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《江苏省养老服务条例》
https://flk.npc.gov.cn/detail?id=ff808181842c261c0184312e43670f0a
原文节选
第四条（节选）　本省推动养老事业和养老产业协同发展，优先满足基本养老服务需求，建立并完善居家社区机构相协调、医养康养相结合的养老服务体系，提供覆盖城乡、惠及全民、均衡合理、优质高效的养老服务。
工作措施与目标分列核对
-/
def check_56e31841522b_4 : Rule :=
  ⟨"本省", ["推动"], "养老事业和养老产业协同发展，优先满足基本养老服务需求，建立并完善居家社区机构相协调、医养康养相结合的养老服务体系，提供覆盖城乡、惠及全民、均衡合理、优质高效的养老服务"⟩
theorem rule_56e31841522b_4 (e : Evidence) (f : String → Fact) :
    ((review check_56e31841522b_4 e).1 = .recorded ↔
      check_56e31841522b_4.verbs ≠ [] ∧ e.scope check_56e31841522b_4.context = .yes ∧
      e.sameSubject check_56e31841522b_4.subject = .yes ∧
      ∀ v ∈ check_56e31841522b_4.verbs, e.measure v check_56e31841522b_4.subject = .yes) ∧
    review check_56e31841522b_4 {e with outcome := f} = ((review check_56e31841522b_4 e).1, f check_56e31841522b_4.subject) :=
  ⟨recorded_iff check_56e31841522b_4 e, outcome_independent check_56e31841522b_4 e f⟩
example : tests check_56e31841522b_4 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《江苏省劳动合同条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161283c39577ba8
原文节选
第八条（节选）　工会依法维护劳动者的合法权益，对用人单位遵守劳动法律、法规，制定劳动规章制度，履行劳动合同和集体合同等情况进行监督。
工作措施与目标分列核对
-/
def check_8878110c6bcf_8 : Rule :=
  ⟨"工会依法", ["维护"], "劳动者的合法权益，对用人单位遵守劳动法律、法规，制定劳动规章制度，履行劳动合同和集体合同等情况进行监督"⟩
theorem rule_8878110c6bcf_8 (e : Evidence) (f : String → Fact) :
    ((review check_8878110c6bcf_8 e).1 = .recorded ↔
      check_8878110c6bcf_8.verbs ≠ [] ∧ e.scope check_8878110c6bcf_8.context = .yes ∧
      e.sameSubject check_8878110c6bcf_8.subject = .yes ∧
      ∀ v ∈ check_8878110c6bcf_8.verbs, e.measure v check_8878110c6bcf_8.subject = .yes) ∧
    review check_8878110c6bcf_8 {e with outcome := f} = ((review check_8878110c6bcf_8 e).1, f check_8878110c6bcf_8.subject) :=
  ⟨recorded_iff check_8878110c6bcf_8 e, outcome_independent check_8878110c6bcf_8 e f⟩
example : tests check_8878110c6bcf_8 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《江苏省各级人民代表大会常务委员会规范性文件备案审查条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760194168c3da86639
原文节选
第二条（节选）　本省各级人民代表大会常务委员会开展规范性文件备案审查工作，适用本条例。
工作措施与目标分列核对
-/
def check_9e5d8d8cfb92_2 : Rule :=
  ⟨"本省各级人民代表大会常务委员会", ["开展"], "规范性文件备案审查工作，适用本条例"⟩
theorem rule_9e5d8d8cfb92_2 (e : Evidence) (f : String → Fact) :
    ((review check_9e5d8d8cfb92_2 e).1 = .recorded ↔
      check_9e5d8d8cfb92_2.verbs ≠ [] ∧ e.scope check_9e5d8d8cfb92_2.context = .yes ∧
      e.sameSubject check_9e5d8d8cfb92_2.subject = .yes ∧
      ∀ v ∈ check_9e5d8d8cfb92_2.verbs, e.measure v check_9e5d8d8cfb92_2.subject = .yes) ∧
    review check_9e5d8d8cfb92_2 {e with outcome := f} = ((review check_9e5d8d8cfb92_2 e).1, f check_9e5d8d8cfb92_2.subject) :=
  ⟨recorded_iff check_9e5d8d8cfb92_2 e, outcome_independent check_9e5d8d8cfb92_2 e f⟩
example : tests check_9e5d8d8cfb92_2 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《江苏省地下水管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f09310194168303c658e2
原文节选
第十条（节选）　水行政、自然资源、生态环境等主管部门统筹考虑经济社会发展需要、地下水资源状况、污染防治等因素，依法编制地下水保护利用、地下水污染防治等规划并向社会公布。
工作措施与目标分列核对
-/
def check_3aa230e66e8c_10 : Rule :=
  ⟨"水行政、自然资源、生态环境等主管部门", ["统筹"], "考虑经济社会发展需要、地下水资源状况、污染防治等因素，依法编制地下水保护利用、地下水污染防治等规划并向社会公布"⟩
theorem rule_3aa230e66e8c_10 (e : Evidence) (f : String → Fact) :
    ((review check_3aa230e66e8c_10 e).1 = .recorded ↔
      check_3aa230e66e8c_10.verbs ≠ [] ∧ e.scope check_3aa230e66e8c_10.context = .yes ∧
      e.sameSubject check_3aa230e66e8c_10.subject = .yes ∧
      ∀ v ∈ check_3aa230e66e8c_10.verbs, e.measure v check_3aa230e66e8c_10.subject = .yes) ∧
    review check_3aa230e66e8c_10 {e with outcome := f} = ((review check_3aa230e66e8c_10 e).1, f check_3aa230e66e8c_10.subject) :=
  ⟨recorded_iff check_3aa230e66e8c_10 e, outcome_independent check_3aa230e66e8c_10 e f⟩
example : tests check_3aa230e66e8c_10 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《江苏省地方金融条例》
https://flk.npc.gov.cn/detail?id=ff8081817ca25a70017ca5f7c1a90acd
原文节选
第十条（节选）　本省推进长三角区域以及与其他省（自治区、直辖市）金融合作机制建设，强化地方金融监督管理、金融创新、金融风险防范和处置等方面的信息共享和协同联动。
工作措施与目标分列核对
-/
def check_76758f2bcbd7_10 : Rule :=
  ⟨"本省", ["推进"], "长三角区域以及与其他省（自治区、直辖市）金融合作机制建设，强化地方金融监督管理、金融创新、金融风险防范和处置等方面的信息共享和协同联动"⟩
theorem rule_76758f2bcbd7_10 (e : Evidence) (f : String → Fact) :
    ((review check_76758f2bcbd7_10 e).1 = .recorded ↔
      check_76758f2bcbd7_10.verbs ≠ [] ∧ e.scope check_76758f2bcbd7_10.context = .yes ∧
      e.sameSubject check_76758f2bcbd7_10.subject = .yes ∧
      ∀ v ∈ check_76758f2bcbd7_10.verbs, e.measure v check_76758f2bcbd7_10.subject = .yes) ∧
    review check_76758f2bcbd7_10 {e with outcome := f} = ((review check_76758f2bcbd7_10 e).1, f check_76758f2bcbd7_10.subject) :=
  ⟨recorded_iff check_76758f2bcbd7_10 e, outcome_independent check_76758f2bcbd7_10 e f⟩
example : tests check_76758f2bcbd7_10 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《江苏省大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a06bb2cad515db
原文节选
第三十条（节选）　设区的市、县（市）人民政府应当制定本行政区域锅炉整治年度计划，分阶段、分区域对各类锅炉按照国家和省排放标准完成整治。
工作措施与目标分列核对
-/
def check_30fd59594ff7_30 : Rule :=
  ⟨"设区的市、县（市）人民政府应当", ["制定"], "本行政区域锅炉整治年度计划，分阶段、分区域对各类锅炉按照国家和省排放标准完成整治"⟩
theorem rule_30fd59594ff7_30 (e : Evidence) (f : String → Fact) :
    ((review check_30fd59594ff7_30 e).1 = .recorded ↔
      check_30fd59594ff7_30.verbs ≠ [] ∧ e.scope check_30fd59594ff7_30.context = .yes ∧
      e.sameSubject check_30fd59594ff7_30.subject = .yes ∧
      ∀ v ∈ check_30fd59594ff7_30.verbs, e.measure v check_30fd59594ff7_30.subject = .yes) ∧
    review check_30fd59594ff7_30 {e with outcome := f} = ((review check_30fd59594ff7_30 e).1, f check_30fd59594ff7_30.subject) :=
  ⟨recorded_iff check_30fd59594ff7_30 e, outcome_independent check_30fd59594ff7_30 e f⟩
example : tests check_30fd59594ff7_30 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《江苏省实施《中华人民共和国全国人民代表大会和地方各级人民代表大会代表法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819c46fcc5019c93fb9d090f19
原文节选
第十九条（节选）　县级以上的地方各级人民代表大会常务委员会组织本级人民代表大会代表开展闭会期间的活动。
工作措施与目标分列核对
-/
def check_082aca1a2496_19 : Rule :=
  ⟨"县级以上的地方各级人民代表大会常务委员会", ["组织"], "本级人民代表大会代表开展闭会期间的活动"⟩
theorem rule_082aca1a2496_19 (e : Evidence) (f : String → Fact) :
    ((review check_082aca1a2496_19 e).1 = .recorded ↔
      check_082aca1a2496_19.verbs ≠ [] ∧ e.scope check_082aca1a2496_19.context = .yes ∧
      e.sameSubject check_082aca1a2496_19.subject = .yes ∧
      ∀ v ∈ check_082aca1a2496_19.verbs, e.measure v check_082aca1a2496_19.subject = .yes) ∧
    review check_082aca1a2496_19 {e with outcome := f} = ((review check_082aca1a2496_19 e).1, f check_082aca1a2496_19.subject) :=
  ⟨recorded_iff check_082aca1a2496_19 e, outcome_independent check_082aca1a2496_19 e f⟩
example : tests check_082aca1a2496_19 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《江苏省实施《中华人民共和国全国人民代表大会和地方各级人民代表大会代表法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819c46fcc5019c93fb9d090f19
原文节选
第三十五条（节选）　县级以上的地方各级人民代表大会常务委员会和乡级人民代表大会主席团建立健全代表反映群众意见的处理机制，推动有关机关、组织及时研究处理代表反映的人民群众意见，并向代表反馈处理结果。
工作措施与目标分列核对
-/
def check_082aca1a2496_35 : Rule :=
  ⟨"县级以上的地方各级人民代表大会常务委员会和乡级人民代表大会主席团", ["建立"], "健全代表反映群众意见的处理机制，推动有关机关、组织及时研究处理代表反映的人民群众意见，并向代表反馈处理结果"⟩
theorem rule_082aca1a2496_35 (e : Evidence) (f : String → Fact) :
    ((review check_082aca1a2496_35 e).1 = .recorded ↔
      check_082aca1a2496_35.verbs ≠ [] ∧ e.scope check_082aca1a2496_35.context = .yes ∧
      e.sameSubject check_082aca1a2496_35.subject = .yes ∧
      ∀ v ∈ check_082aca1a2496_35.verbs, e.measure v check_082aca1a2496_35.subject = .yes) ∧
    review check_082aca1a2496_35 {e with outcome := f} = ((review check_082aca1a2496_35 e).1, f check_082aca1a2496_35.subject) :=
  ⟨recorded_iff check_082aca1a2496_35 e, outcome_independent check_082aca1a2496_35 e f⟩
example : tests check_082aca1a2496_35 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《江苏省工资支付条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b44c019eee46da3b019a
原文节选
第五条（节选）　工会、妇联等组织依法维护劳动者获得劳动报酬的权利。
工作措施与目标分列核对
-/
def check_3a48a7636af6_5 : Rule :=
  ⟨"工会、妇联等组织依法", ["维护"], "劳动者获得劳动报酬的权利"⟩
theorem rule_3a48a7636af6_5 (e : Evidence) (f : String → Fact) :
    ((review check_3a48a7636af6_5 e).1 = .recorded ↔
      check_3a48a7636af6_5.verbs ≠ [] ∧ e.scope check_3a48a7636af6_5.context = .yes ∧
      e.sameSubject check_3a48a7636af6_5.subject = .yes ∧
      ∀ v ∈ check_3a48a7636af6_5.verbs, e.measure v check_3a48a7636af6_5.subject = .yes) ∧
    review check_3a48a7636af6_5 {e with outcome := f} = ((review check_3a48a7636af6_5 e).1, f check_3a48a7636af6_5.subject) :=
  ⟨recorded_iff check_3a48a7636af6_5 e, outcome_independent check_3a48a7636af6_5 e f⟩
example : tests check_3a48a7636af6_5 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《江苏省志愿服务条例》
https://flk.npc.gov.cn/detail?id=ff808081777d07c501777f5a90f7026c
原文节选
第二十二条（节选）　鼓励和支持志愿者、志愿服务组织依托新时代文明实践中心（所、站），开展普及科学理论、宣讲党的方针政策、培育主流价值、丰富精神文化生活、倡导文明生活方式等文明实践活动。
两项措施逐项核对
-/
def check_1baaeea07f40_22 : Rule :=
  ⟨"", ["鼓励", "支持"], "志愿者、志愿服务组织依托新时代文明实践中心（所、站），开展普及科学理论、宣讲党的方针政策、培育主流价值、丰富精神文化生活、倡导文明生活方式等文明实践活动"⟩
theorem rule_1baaeea07f40_22 (e : Evidence) (f : String → Fact) :
    ((review check_1baaeea07f40_22 e).1 = .recorded ↔
      check_1baaeea07f40_22.verbs ≠ [] ∧ e.scope check_1baaeea07f40_22.context = .yes ∧
      e.sameSubject check_1baaeea07f40_22.subject = .yes ∧
      ∀ v ∈ check_1baaeea07f40_22.verbs, e.measure v check_1baaeea07f40_22.subject = .yes) ∧
    review check_1baaeea07f40_22 {e with outcome := f} = ((review check_1baaeea07f40_22 e).1, f check_1baaeea07f40_22.subject) :=
  ⟨recorded_iff check_1baaeea07f40_22 e, outcome_independent check_1baaeea07f40_22 e f⟩
example : tests check_1baaeea07f40_22 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .gap, .gap, .pending, .pending] := by rfl

/- 《江苏省推进长三角区域社会保障卡居民服务一卡通规定》
https://flk.npc.gov.cn/detail?id=ff808181842c27da01843128b1600d76
原文节选
第三条（节选）　本省推动在交通出行、旅游观光、文化体验等方面率先实现同城待遇。
工作措施与目标分列核对
-/
def check_a0f37e75dc86_3 : Rule :=
  ⟨"本省", ["推动"], "在交通出行、旅游观光、文化体验等方面率先实现同城待遇"⟩
theorem rule_a0f37e75dc86_3 (e : Evidence) (f : String → Fact) :
    ((review check_a0f37e75dc86_3 e).1 = .recorded ↔
      check_a0f37e75dc86_3.verbs ≠ [] ∧ e.scope check_a0f37e75dc86_3.context = .yes ∧
      e.sameSubject check_a0f37e75dc86_3.subject = .yes ∧
      ∀ v ∈ check_a0f37e75dc86_3.verbs, e.measure v check_a0f37e75dc86_3.subject = .yes) ∧
    review check_a0f37e75dc86_3 {e with outcome := f} = ((review check_a0f37e75dc86_3 e).1, f check_a0f37e75dc86_3.subject) :=
  ⟨recorded_iff check_a0f37e75dc86_3 e, outcome_independent check_a0f37e75dc86_3 e f⟩
example : tests check_a0f37e75dc86_3 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《江苏省数据条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0195415f3e4813cb
原文节选
第十一条（节选）　本省实行公共数据资源授权运营，鼓励探索企业等经营主体数据授权使用新模式，推动数据处理者按照个人授权范围依法依规采集、持有、托管和使用个人信息相关数据，推进数据分类分级确权授权使用和市场化流通交易。
工作措施与目标分列核对
-/
def check_6b8312be9606_11 : Rule :=
  ⟨"本省", ["实行"], "公共数据资源授权运营，鼓励探索企业等经营主体数据授权使用新模式，推动数据处理者按照个人授权范围依法依规采集、持有、托管和使用个人信息相关数据，推进数据分类分级确权授权使用和市场化流通交易"⟩
theorem rule_6b8312be9606_11 (e : Evidence) (f : String → Fact) :
    ((review check_6b8312be9606_11 e).1 = .recorded ↔
      check_6b8312be9606_11.verbs ≠ [] ∧ e.scope check_6b8312be9606_11.context = .yes ∧
      e.sameSubject check_6b8312be9606_11.subject = .yes ∧
      ∀ v ∈ check_6b8312be9606_11.verbs, e.measure v check_6b8312be9606_11.subject = .yes) ∧
    review check_6b8312be9606_11 {e with outcome := f} = ((review check_6b8312be9606_11 e).1, f check_6b8312be9606_11.subject) :=
  ⟨recorded_iff check_6b8312be9606_11 e, outcome_independent check_6b8312be9606_11 e f⟩
example : tests check_6b8312be9606_11 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《江苏省数据条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0195415f3e4813cb
原文节选
第四十七条（节选）　本省培育数据相关专业服务机构，提供数据集成、数据经纪、合规认证、安全审计、数据公证、数据保险、数据托管、质量评估、资产评估、风险评估、人才培训、争议仲裁等服务。
工作措施与目标分列核对
-/
def check_6b8312be9606_47 : Rule :=
  ⟨"本省", ["培育"], "数据相关专业服务机构，提供数据集成、数据经纪、合规认证、安全审计、数据公证、数据保险、数据托管、质量评估、资产评估、风险评估、人才培训、争议仲裁等服务"⟩
theorem rule_6b8312be9606_47 (e : Evidence) (f : String → Fact) :
    ((review check_6b8312be9606_47 e).1 = .recorded ↔
      check_6b8312be9606_47.verbs ≠ [] ∧ e.scope check_6b8312be9606_47.context = .yes ∧
      e.sameSubject check_6b8312be9606_47.subject = .yes ∧
      ∀ v ∈ check_6b8312be9606_47.verbs, e.measure v check_6b8312be9606_47.subject = .yes) ∧
    review check_6b8312be9606_47 {e with outcome := f} = ((review check_6b8312be9606_47 e).1, f check_6b8312be9606_47.subject) :=
  ⟨recorded_iff check_6b8312be9606_47 e, outcome_independent check_6b8312be9606_47 e f⟩
example : tests check_6b8312be9606_47 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《江苏省数据条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0195415f3e4813cb
原文节选
第五十条（节选）　县级以上地方人民政府、有关部门统筹协调数据应用场景建设，加快应用场景布局，发布应用场景需求清单和指引、征集应用场景解决方案，建设典型数据应用场景，推进数据应用创新。
工作措施与目标分列核对
-/
def check_6b8312be9606_50 : Rule :=
  ⟨"县级以上地方人民政府、有关部门", ["统筹"], "协调数据应用场景建设，加快应用场景布局，发布应用场景需求清单和指引、征集应用场景解决方案，建设典型数据应用场景，推进数据应用创新"⟩
theorem rule_6b8312be9606_50 (e : Evidence) (f : String → Fact) :
    ((review check_6b8312be9606_50 e).1 = .recorded ↔
      check_6b8312be9606_50.verbs ≠ [] ∧ e.scope check_6b8312be9606_50.context = .yes ∧
      e.sameSubject check_6b8312be9606_50.subject = .yes ∧
      ∀ v ∈ check_6b8312be9606_50.verbs, e.measure v check_6b8312be9606_50.subject = .yes) ∧
    review check_6b8312be9606_50 {e with outcome := f} = ((review check_6b8312be9606_50 e).1, f check_6b8312be9606_50.subject) :=
  ⟨recorded_iff check_6b8312be9606_50 e, outcome_independent check_6b8312be9606_50 e f⟩
example : tests check_6b8312be9606_50 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《江苏省无线电管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b493019eee3570bd5a4c
原文节选
第三十三条（节选）　本省推动建立健全无线电设备检测服务体系，支持检测公共服务平台、专业检测机构的建设和发展，为单位和个人提供无线电设备检测、电磁环境测试、电磁兼容分析和论证等服务。
工作措施与目标分列核对
-/
def check_e2af60b177f9_33 : Rule :=
  ⟨"本省", ["推动"], "建立健全无线电设备检测服务体系，支持检测公共服务平台、专业检测机构的建设和发展，为单位和个人提供无线电设备检测、电磁环境测试、电磁兼容分析和论证等服务"⟩
theorem rule_e2af60b177f9_33 (e : Evidence) (f : String → Fact) :
    ((review check_e2af60b177f9_33 e).1 = .recorded ↔
      check_e2af60b177f9_33.verbs ≠ [] ∧ e.scope check_e2af60b177f9_33.context = .yes ∧
      e.sameSubject check_e2af60b177f9_33.subject = .yes ∧
      ∀ v ∈ check_e2af60b177f9_33.verbs, e.measure v check_e2af60b177f9_33.subject = .yes) ∧
    review check_e2af60b177f9_33 {e with outcome := f} = ((review check_e2af60b177f9_33 e).1, f check_e2af60b177f9_33.subject) :=
  ⟨recorded_iff check_e2af60b177f9_33 e, outcome_independent check_e2af60b177f9_33 e f⟩
example : tests check_e2af60b177f9_33 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《江苏省机动车和非道路移动机械排气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a06bb39ceb47df
原文节选
第三十二条（节选）　鼓励重点管理非道路移动机械所有人、使用人委托排放检测机构进行排放检测。
工作措施与目标分列核对
-/
def check_8efdf5b0b9d4_32 : Rule :=
  ⟨"", ["鼓励"], "重点管理非道路移动机械所有人、使用人委托排放检测机构进行排放检测"⟩
theorem rule_8efdf5b0b9d4_32 (e : Evidence) (f : String → Fact) :
    ((review check_8efdf5b0b9d4_32 e).1 = .recorded ↔
      check_8efdf5b0b9d4_32.verbs ≠ [] ∧ e.scope check_8efdf5b0b9d4_32.context = .yes ∧
      e.sameSubject check_8efdf5b0b9d4_32.subject = .yes ∧
      ∀ v ∈ check_8efdf5b0b9d4_32.verbs, e.measure v check_8efdf5b0b9d4_32.subject = .yes) ∧
    review check_8efdf5b0b9d4_32 {e with outcome := f} = ((review check_8efdf5b0b9d4_32 e).1, f check_8efdf5b0b9d4_32.subject) :=
  ⟨recorded_iff check_8efdf5b0b9d4_32 e, outcome_independent check_8efdf5b0b9d4_32 e f⟩
example : tests check_8efdf5b0b9d4_32 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《江苏省民营经济促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819c46f9bb019c97c7c12638b6
原文节选
第十三条（节选）　鼓励和支持民营资本依法参与国有企业混合所有制改革。
两项措施逐项核对
-/
def check_4db926376db4_13 : Rule :=
  ⟨"", ["鼓励", "支持"], "民营资本依法参与国有企业混合所有制改革"⟩
theorem rule_4db926376db4_13 (e : Evidence) (f : String → Fact) :
    ((review check_4db926376db4_13 e).1 = .recorded ↔
      check_4db926376db4_13.verbs ≠ [] ∧ e.scope check_4db926376db4_13.context = .yes ∧
      e.sameSubject check_4db926376db4_13.subject = .yes ∧
      ∀ v ∈ check_4db926376db4_13.verbs, e.measure v check_4db926376db4_13.subject = .yes) ∧
    review check_4db926376db4_13 {e with outcome := f} = ((review check_4db926376db4_13 e).1, f check_4db926376db4_13.subject) :=
  ⟨recorded_iff check_4db926376db4_13 e, outcome_independent check_4db926376db4_13 e f⟩
example : tests check_4db926376db4_13 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .gap, .gap, .pending, .pending] := by rfl

/- 《江苏省民营经济促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819c46f9bb019c97c7c12638b6
原文节选
第十六条（节选）　县级以上地方人民政府以及有关部门保障民营经济组织依法平等享受金融、财税、科技等各方面的普惠性政策，依法平等使用各类生产要素和公共服务资源。
工作措施与目标分列核对
-/
def check_4db926376db4_16 : Rule :=
  ⟨"县级以上地方人民政府以及有关部门", ["保障"], "民营经济组织依法平等享受金融、财税、科技等各方面的普惠性政策，依法平等使用各类生产要素和公共服务资源"⟩
theorem rule_4db926376db4_16 (e : Evidence) (f : String → Fact) :
    ((review check_4db926376db4_16 e).1 = .recorded ↔
      check_4db926376db4_16.verbs ≠ [] ∧ e.scope check_4db926376db4_16.context = .yes ∧
      e.sameSubject check_4db926376db4_16.subject = .yes ∧
      ∀ v ∈ check_4db926376db4_16.verbs, e.measure v check_4db926376db4_16.subject = .yes) ∧
    review check_4db926376db4_16 {e with outcome := f} = ((review check_4db926376db4_16 e).1, f check_4db926376db4_16.subject) :=
  ⟨recorded_iff check_4db926376db4_16 e, outcome_independent check_4db926376db4_16 e f⟩
example : tests check_4db926376db4_16 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《江苏省民营经济促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819c46f9bb019c97c7c12638b6
原文节选
第五十三条（节选）　本省推动建立涉诉信息澄清机制和司法信用数据共享共治机制，避免因信息不全面导致民营经济组织在获取融资、参与市场竞争等方面受到不平等对待。
工作措施与目标分列核对
-/
def check_4db926376db4_53 : Rule :=
  ⟨"本省", ["推动"], "建立涉诉信息澄清机制和司法信用数据共享共治机制，避免因信息不全面导致民营经济组织在获取融资、参与市场竞争等方面受到不平等对待"⟩
theorem rule_4db926376db4_53 (e : Evidence) (f : String → Fact) :
    ((review check_4db926376db4_53 e).1 = .recorded ↔
      check_4db926376db4_53.verbs ≠ [] ∧ e.scope check_4db926376db4_53.context = .yes ∧
      e.sameSubject check_4db926376db4_53.subject = .yes ∧
      ∀ v ∈ check_4db926376db4_53.verbs, e.measure v check_4db926376db4_53.subject = .yes) ∧
    review check_4db926376db4_53 {e with outcome := f} = ((review check_4db926376db4_53 e).1, f check_4db926376db4_53.subject) :=
  ⟨recorded_iff check_4db926376db4_53 e, outcome_independent check_4db926376db4_53 e f⟩
example : tests check_4db926376db4_53 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《江苏省气候资源保护和开发利用条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128807b623a18
原文节选
第六条（节选）　鼓励与支持公民、法人和其他组织保护和合理开发利用气候资源。
两项措施逐项核对
-/
def check_e79c9ce463b2_6 : Rule :=
  ⟨"", ["鼓励", "支持"], "公民、法人和其他组织保护和合理开发利用气候资源"⟩
theorem rule_e79c9ce463b2_6 (e : Evidence) (f : String → Fact) :
    ((review check_e79c9ce463b2_6 e).1 = .recorded ↔
      check_e79c9ce463b2_6.verbs ≠ [] ∧ e.scope check_e79c9ce463b2_6.context = .yes ∧
      e.sameSubject check_e79c9ce463b2_6.subject = .yes ∧
      ∀ v ∈ check_e79c9ce463b2_6.verbs, e.measure v check_e79c9ce463b2_6.subject = .yes) ∧
    review check_e79c9ce463b2_6 {e with outcome := f} = ((review check_e79c9ce463b2_6 e).1, f check_e79c9ce463b2_6.subject) :=
  ⟨recorded_iff check_e79c9ce463b2_6 e, outcome_independent check_e79c9ce463b2_6 e f⟩
example : tests check_e79c9ce463b2_6 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .gap, .gap, .pending, .pending] := by rfl

/- 《江苏省海洋经济促进条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016a6731f94606e9
原文节选
第四十条（节选）　省人民政府采取组建国有海洋投资企业等措施，重点扶持海洋新兴产业、现代海洋服务业发展，以及海洋关键技术研发、海洋科技成果转化和公共服务平台建设。
工作措施与目标分列核对
-/
def check_0a7fe08d0cdf_40 : Rule :=
  ⟨"省人民政府", ["采取"], "组建国有海洋投资企业等措施，重点扶持海洋新兴产业、现代海洋服务业发展，以及海洋关键技术研发、海洋科技成果转化和公共服务平台建设"⟩
theorem rule_0a7fe08d0cdf_40 (e : Evidence) (f : String → Fact) :
    ((review check_0a7fe08d0cdf_40 e).1 = .recorded ↔
      check_0a7fe08d0cdf_40.verbs ≠ [] ∧ e.scope check_0a7fe08d0cdf_40.context = .yes ∧
      e.sameSubject check_0a7fe08d0cdf_40.subject = .yes ∧
      ∀ v ∈ check_0a7fe08d0cdf_40.verbs, e.measure v check_0a7fe08d0cdf_40.subject = .yes) ∧
    review check_0a7fe08d0cdf_40 {e with outcome := f} = ((review check_0a7fe08d0cdf_40 e).1, f check_0a7fe08d0cdf_40.subject) :=
  ⟨recorded_iff check_0a7fe08d0cdf_40 e, outcome_independent check_0a7fe08d0cdf_40 e f⟩
example : tests check_0a7fe08d0cdf_40 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《江苏省湿地保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a06bc67bb04853
原文节选
第六条（节选）　省林业主管部门成立湿地保护专家委员会，建立湿地保护专家库，实行专家资源共享。
工作措施与目标分列核对
-/
def check_76bd6ac33b75_6 : Rule :=
  ⟨"省林业主管部门成立湿地保护专家委员会，", ["建立"], "湿地保护专家库，实行专家资源共享"⟩
theorem rule_76bd6ac33b75_6 (e : Evidence) (f : String → Fact) :
    ((review check_76bd6ac33b75_6 e).1 = .recorded ↔
      check_76bd6ac33b75_6.verbs ≠ [] ∧ e.scope check_76bd6ac33b75_6.context = .yes ∧
      e.sameSubject check_76bd6ac33b75_6.subject = .yes ∧
      ∀ v ∈ check_76bd6ac33b75_6.verbs, e.measure v check_76bd6ac33b75_6.subject = .yes) ∧
    review check_76bd6ac33b75_6 {e with outcome := f} = ((review check_76bd6ac33b75_6 e).1, f check_76bd6ac33b75_6.subject) :=
  ⟨recorded_iff check_76bd6ac33b75_6 e, outcome_independent check_76bd6ac33b75_6 e f⟩
example : tests check_76bd6ac33b75_6 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《江苏省爱国卫生条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c6ee1707c3
原文节选
第三十五条（节选）　鼓励志愿者组织、其他社会组织和个人通过各种形式，参与控制吸烟工作或者为控制吸烟工作提供支持。
工作措施与目标分列核对
-/
def check_2229c3ad0e74_35 : Rule :=
  ⟨"", ["鼓励"], "志愿者组织、其他社会组织和个人通过各种形式，参与控制吸烟工作或者为控制吸烟工作提供支持"⟩
theorem rule_2229c3ad0e74_35 (e : Evidence) (f : String → Fact) :
    ((review check_2229c3ad0e74_35 e).1 = .recorded ↔
      check_2229c3ad0e74_35.verbs ≠ [] ∧ e.scope check_2229c3ad0e74_35.context = .yes ∧
      e.sameSubject check_2229c3ad0e74_35.subject = .yes ∧
      ∀ v ∈ check_2229c3ad0e74_35.verbs, e.measure v check_2229c3ad0e74_35.subject = .yes) ∧
    review check_2229c3ad0e74_35 {e with outcome := f} = ((review check_2229c3ad0e74_35 e).1, f check_2229c3ad0e74_35.subject) :=
  ⟨recorded_iff check_2229c3ad0e74_35 e, outcome_independent check_2229c3ad0e74_35 e f⟩
example : tests check_2229c3ad0e74_35 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《江苏省生态环境保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a06ba78e1b1563
原文节选
第二十三条（节选）　省生态环境主管部门依法制定并实施信用评价办法，组织对排污单位以及第三方机构开展环境信用评价，公开信用评价结果，推动评价结果应用，依法实施守信激励和失信惩戒。
两项措施逐项核对
-/
def check_494db03361b4_23 : Rule :=
  ⟨"省生态环境主管部门依法", ["制定", "实施"], "信用评价办法，组织对排污单位以及第三方机构开展环境信用评价，公开信用评价结果，推动评价结果应用，依法实施守信激励和失信惩戒"⟩
theorem rule_494db03361b4_23 (e : Evidence) (f : String → Fact) :
    ((review check_494db03361b4_23 e).1 = .recorded ↔
      check_494db03361b4_23.verbs ≠ [] ∧ e.scope check_494db03361b4_23.context = .yes ∧
      e.sameSubject check_494db03361b4_23.subject = .yes ∧
      ∀ v ∈ check_494db03361b4_23.verbs, e.measure v check_494db03361b4_23.subject = .yes) ∧
    review check_494db03361b4_23 {e with outcome := f} = ((review check_494db03361b4_23 e).1, f check_494db03361b4_23.subject) :=
  ⟨recorded_iff check_494db03361b4_23 e, outcome_independent check_494db03361b4_23 e f⟩
example : tests check_494db03361b4_23 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .gap, .gap, .pending, .pending] := by rfl

/- 《江苏省生物多样性保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a06baf2d1815a3
原文节选
第九条（节选）　本省实行山水林田湖草沙一体化保护和系统治理，实施重要生态系统保护和修复重大工程，培育健康稳定、功能完备的生态系统，提升生态系统的多样性、稳定性、持续性。
工作措施与目标分列核对
-/
def check_022ee3b00685_9 : Rule :=
  ⟨"本省", ["实行"], "山水林田湖草沙一体化保护和系统治理，实施重要生态系统保护和修复重大工程，培育健康稳定、功能完备的生态系统，提升生态系统的多样性、稳定性、持续性"⟩
theorem rule_022ee3b00685_9 (e : Evidence) (f : String → Fact) :
    ((review check_022ee3b00685_9 e).1 = .recorded ↔
      check_022ee3b00685_9.verbs ≠ [] ∧ e.scope check_022ee3b00685_9.context = .yes ∧
      e.sameSubject check_022ee3b00685_9.subject = .yes ∧
      ∀ v ∈ check_022ee3b00685_9.verbs, e.measure v check_022ee3b00685_9.subject = .yes) ∧
    review check_022ee3b00685_9 {e with outcome := f} = ((review check_022ee3b00685_9 e).1, f check_022ee3b00685_9.subject) :=
  ⟨recorded_iff check_022ee3b00685_9 e, outcome_independent check_022ee3b00685_9 e f⟩
example : tests check_022ee3b00685_9 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《江苏省知识产权促进和保护条例》
https://flk.npc.gov.cn/detail?id=ff8081817e9b1ec8017efb5e763668f8
原文节选
第十条（节选）　鼓励作品创作和传播，引导著作权人依法进行著作权登记，支持版权交易平台建设，推动著作权交易和产业转化。
工作措施与目标分列核对
-/
def check_62f02681b3e1_10 : Rule :=
  ⟨"", ["鼓励"], "作品创作和传播，引导著作权人依法进行著作权登记，支持版权交易平台建设，推动著作权交易和产业转化"⟩
theorem rule_62f02681b3e1_10 (e : Evidence) (f : String → Fact) :
    ((review check_62f02681b3e1_10 e).1 = .recorded ↔
      check_62f02681b3e1_10.verbs ≠ [] ∧ e.scope check_62f02681b3e1_10.context = .yes ∧
      e.sameSubject check_62f02681b3e1_10.subject = .yes ∧
      ∀ v ∈ check_62f02681b3e1_10.verbs, e.measure v check_62f02681b3e1_10.subject = .yes) ∧
    review check_62f02681b3e1_10 {e with outcome := f} = ((review check_62f02681b3e1_10 e).1, f check_62f02681b3e1_10.subject) :=
  ⟨recorded_iff check_62f02681b3e1_10 e, outcome_independent check_62f02681b3e1_10 e f⟩
example : tests check_62f02681b3e1_10 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《江苏省社会信用条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601953c237e762036
原文节选
第十七条（节选）　支持创建社会信用体系建设示范区、示范行业，鼓励建设诚信乡镇（街道）、诚信村居（社区）。
工作措施与目标分列核对
-/
def check_1e7b9c7ee0a1_17 : Rule :=
  ⟨"", ["支持"], "创建社会信用体系建设示范区、示范行业，鼓励建设诚信乡镇（街道）、诚信村居（社区）"⟩
theorem rule_1e7b9c7ee0a1_17 (e : Evidence) (f : String → Fact) :
    ((review check_1e7b9c7ee0a1_17 e).1 = .recorded ↔
      check_1e7b9c7ee0a1_17.verbs ≠ [] ∧ e.scope check_1e7b9c7ee0a1_17.context = .yes ∧
      e.sameSubject check_1e7b9c7ee0a1_17.subject = .yes ∧
      ∀ v ∈ check_1e7b9c7ee0a1_17.verbs, e.measure v check_1e7b9c7ee0a1_17.subject = .yes) ∧
    review check_1e7b9c7ee0a1_17 {e with outcome := f} = ((review check_1e7b9c7ee0a1_17 e).1, f check_1e7b9c7ee0a1_17.subject) :=
  ⟨recorded_iff check_1e7b9c7ee0a1_17 e, outcome_independent check_1e7b9c7ee0a1_17 e f⟩
example : tests check_1e7b9c7ee0a1_17 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《江苏省社区矫正工作条例》
https://flk.npc.gov.cn/detail?id=ff8081818b6b8423018b6e9b0880069d
原文节选
第四十三条（节选）　工会、共产主义青年团、妇女联合会等群团组织依法维护社区矫正对象合法权益，配合有关部门帮助社区矫正对象解决就业、生活、婚姻家庭等方面的实际困难。
工作措施与目标分列核对
-/
def check_a6691669b07e_43 : Rule :=
  ⟨"工会、共产主义青年团、妇女联合会等群团组织依法", ["维护"], "社区矫正对象合法权益，配合有关部门帮助社区矫正对象解决就业、生活、婚姻家庭等方面的实际困难"⟩
theorem rule_a6691669b07e_43 (e : Evidence) (f : String → Fact) :
    ((review check_a6691669b07e_43 e).1 = .recorded ↔
      check_a6691669b07e_43.verbs ≠ [] ∧ e.scope check_a6691669b07e_43.context = .yes ∧
      e.sameSubject check_a6691669b07e_43.subject = .yes ∧
      ∀ v ∈ check_a6691669b07e_43.verbs, e.measure v check_a6691669b07e_43.subject = .yes) ∧
    review check_a6691669b07e_43 {e with outcome := f} = ((review check_a6691669b07e_43 e).1, f check_a6691669b07e_43.subject) :=
  ⟨recorded_iff check_a6691669b07e_43 e, outcome_independent check_a6691669b07e_43 e f⟩
example : tests check_a6691669b07e_43 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《江苏省科学技术普及条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161283a797a79f1
原文节选
第三十三条（节选）　鼓励和支持境内外组织和个人捐助支持科普事业，兴建、联建科普设施。
两项措施逐项核对
-/
def check_612dcd9a0340_33 : Rule :=
  ⟨"", ["鼓励", "支持"], "境内外组织和个人捐助支持科普事业，兴建、联建科普设施"⟩
theorem rule_612dcd9a0340_33 (e : Evidence) (f : String → Fact) :
    ((review check_612dcd9a0340_33 e).1 = .recorded ↔
      check_612dcd9a0340_33.verbs ≠ [] ∧ e.scope check_612dcd9a0340_33.context = .yes ∧
      e.sameSubject check_612dcd9a0340_33.subject = .yes ∧
      ∀ v ∈ check_612dcd9a0340_33.verbs, e.measure v check_612dcd9a0340_33.subject = .yes) ∧
    review check_612dcd9a0340_33 {e with outcome := f} = ((review check_612dcd9a0340_33 e).1, f check_612dcd9a0340_33.subject) :=
  ⟨recorded_iff check_612dcd9a0340_33 e, outcome_independent check_612dcd9a0340_33 e f⟩
example : tests check_612dcd9a0340_33 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .gap, .gap, .pending, .pending] := by rfl

/- 《江苏省科学技术进步条例》
https://flk.npc.gov.cn/detail?id=ff808181864a5d91018653febf5f4fd2
原文节选
第十条（节选）　鼓励国内外的组织或者个人依法在本省设立科学技术奖项，对科学技术进步活动中做出贡献的组织和个人给予奖励。
工作措施与目标分列核对
-/
def check_1ee820d50066_10 : Rule :=
  ⟨"", ["鼓励"], "国内外的组织或者个人依法在本省设立科学技术奖项，对科学技术进步活动中做出贡献的组织和个人给予奖励"⟩
theorem rule_1ee820d50066_10 (e : Evidence) (f : String → Fact) :
    ((review check_1ee820d50066_10 e).1 = .recorded ↔
      check_1ee820d50066_10.verbs ≠ [] ∧ e.scope check_1ee820d50066_10.context = .yes ∧
      e.sameSubject check_1ee820d50066_10.subject = .yes ∧
      ∀ v ∈ check_1ee820d50066_10.verbs, e.measure v check_1ee820d50066_10.subject = .yes) ∧
    review check_1ee820d50066_10 {e with outcome := f} = ((review check_1ee820d50066_10 e).1, f check_1ee820d50066_10.subject) :=
  ⟨recorded_iff check_1ee820d50066_10 e, outcome_independent check_1ee820d50066_10 e f⟩
example : tests check_1ee820d50066_10 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《江苏省科学技术进步条例》
https://flk.npc.gov.cn/detail?id=ff808181864a5d91018653febf5f4fd2
原文节选
第三十五条（节选）　省人民政府统筹协调重大科技基础设施建设，支持有条件的地方开展以重大科技基础设施为目标的重大创新平台建设。
工作措施与目标分列核对
-/
def check_1ee820d50066_35 : Rule :=
  ⟨"省人民政府", ["统筹"], "协调重大科技基础设施建设，支持有条件的地方开展以重大科技基础设施为目标的重大创新平台建设"⟩
theorem rule_1ee820d50066_35 (e : Evidence) (f : String → Fact) :
    ((review check_1ee820d50066_35 e).1 = .recorded ↔
      check_1ee820d50066_35.verbs ≠ [] ∧ e.scope check_1ee820d50066_35.context = .yes ∧
      e.sameSubject check_1ee820d50066_35.subject = .yes ∧
      ∀ v ∈ check_1ee820d50066_35.verbs, e.measure v check_1ee820d50066_35.subject = .yes) ∧
    review check_1ee820d50066_35 {e with outcome := f} = ((review check_1ee820d50066_35 e).1, f check_1ee820d50066_35.subject) :=
  ⟨recorded_iff check_1ee820d50066_35 e, outcome_independent check_1ee820d50066_35 e f⟩
example : tests check_1ee820d50066_35 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《江苏省科学技术进步条例》
https://flk.npc.gov.cn/detail?id=ff808181864a5d91018653febf5f4fd2
原文节选
第七十条（节选）　鼓励有条件的设区的市、县（市、区）人民政府和省级以上科技园区每年安排一定数额的科技创新券，支持科技型中小企业购买创新服务、开展技术合作，推进科学技术资源开放共享。
工作措施与目标分列核对
-/
def check_1ee820d50066_70 : Rule :=
  ⟨"", ["鼓励"], "有条件的设区的市、县（市、区）人民政府和省级以上科技园区每年安排一定数额的科技创新券，支持科技型中小企业购买创新服务、开展技术合作，推进科学技术资源开放共享"⟩
theorem rule_1ee820d50066_70 (e : Evidence) (f : String → Fact) :
    ((review check_1ee820d50066_70 e).1 = .recorded ↔
      check_1ee820d50066_70.verbs ≠ [] ∧ e.scope check_1ee820d50066_70.context = .yes ∧
      e.sameSubject check_1ee820d50066_70.subject = .yes ∧
      ∀ v ∈ check_1ee820d50066_70.verbs, e.measure v check_1ee820d50066_70.subject = .yes) ∧
    review check_1ee820d50066_70 {e with outcome := f} = ((review check_1ee820d50066_70 e).1, f check_1ee820d50066_70.subject) :=
  ⟨recorded_iff check_1ee820d50066_70 e, outcome_independent check_1ee820d50066_70 e f⟩
example : tests check_1ee820d50066_70 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《江苏省精神卫生条例》
https://flk.npc.gov.cn/detail?id=ff8081818180a12d01818f69ba6e0058
原文节选
第七条（节选）　鼓励社会力量参与精神卫生相关工作，支持组织、个人提供专业化、多层次的精神卫生志愿服务，捐助精神卫生事业，兴建精神卫生公益设施。
工作措施与目标分列核对
-/
def check_ac36e71ba5c1_7 : Rule :=
  ⟨"", ["鼓励"], "社会力量参与精神卫生相关工作，支持组织、个人提供专业化、多层次的精神卫生志愿服务，捐助精神卫生事业，兴建精神卫生公益设施"⟩
theorem rule_ac36e71ba5c1_7 (e : Evidence) (f : String → Fact) :
    ((review check_ac36e71ba5c1_7 e).1 = .recorded ↔
      check_ac36e71ba5c1_7.verbs ≠ [] ∧ e.scope check_ac36e71ba5c1_7.context = .yes ∧
      e.sameSubject check_ac36e71ba5c1_7.subject = .yes ∧
      ∀ v ∈ check_ac36e71ba5c1_7.verbs, e.measure v check_ac36e71ba5c1_7.subject = .yes) ∧
    review check_ac36e71ba5c1_7 {e with outcome := f} = ((review check_ac36e71ba5c1_7 e).1, f check_ac36e71ba5c1_7.subject) :=
  ⟨recorded_iff check_ac36e71ba5c1_7 e, outcome_independent check_ac36e71ba5c1_7 e f⟩
example : tests check_ac36e71ba5c1_7 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《江苏省红色资源保护利用条例》
https://flk.npc.gov.cn/detail?id=ff8081818d736e08018dc4165a521a35
原文节选
第二十九条（节选）　本省大力弘扬以伟大建党精神为源头的中国共产党人精神谱系，加强红色资源的研究阐释、宣传教育、社会传播，用好用活红色资源，发挥红色资源固本培元、凝心聚力、铸魂育人、推动发展的作用。
工作措施与目标分列核对
-/
def check_0b778cd6cc46_29 : Rule :=
  ⟨"本省大力", ["弘扬"], "以伟大建党精神为源头的中国共产党人精神谱系，加强红色资源的研究阐释、宣传教育、社会传播，用好用活红色资源，发挥红色资源固本培元、凝心聚力、铸魂育人、推动发展的作用"⟩
theorem rule_0b778cd6cc46_29 (e : Evidence) (f : String → Fact) :
    ((review check_0b778cd6cc46_29 e).1 = .recorded ↔
      check_0b778cd6cc46_29.verbs ≠ [] ∧ e.scope check_0b778cd6cc46_29.context = .yes ∧
      e.sameSubject check_0b778cd6cc46_29.subject = .yes ∧
      ∀ v ∈ check_0b778cd6cc46_29.verbs, e.measure v check_0b778cd6cc46_29.subject = .yes) ∧
    review check_0b778cd6cc46_29 {e with outcome := f} = ((review check_0b778cd6cc46_29 e).1, f check_0b778cd6cc46_29.subject) :=
  ⟨recorded_iff check_0b778cd6cc46_29 e, outcome_independent check_0b778cd6cc46_29 e f⟩
example : tests check_0b778cd6cc46_29 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《江苏省红色资源保护利用条例》
https://flk.npc.gov.cn/detail?id=ff8081818d736e08018dc4165a521a35
原文节选
第四十三条（节选）　本省推动建立红色资源保护利用长三角协同合作、全国性相同类型纪念场馆联盟等跨区域合作机制，支持相邻地区或者相同类型的红色资源管理单位组建合作联盟，加强红色资源保护利用交流合作。
工作措施与目标分列核对
-/
def check_0b778cd6cc46_43 : Rule :=
  ⟨"本省", ["推动"], "建立红色资源保护利用长三角协同合作、全国性相同类型纪念场馆联盟等跨区域合作机制，支持相邻地区或者相同类型的红色资源管理单位组建合作联盟，加强红色资源保护利用交流合作"⟩
theorem rule_0b778cd6cc46_43 (e : Evidence) (f : String → Fact) :
    ((review check_0b778cd6cc46_43 e).1 = .recorded ↔
      check_0b778cd6cc46_43.verbs ≠ [] ∧ e.scope check_0b778cd6cc46_43.context = .yes ∧
      e.sameSubject check_0b778cd6cc46_43.subject = .yes ∧
      ∀ v ∈ check_0b778cd6cc46_43.verbs, e.measure v check_0b778cd6cc46_43.subject = .yes) ∧
    review check_0b778cd6cc46_43 {e with outcome := f} = ((review check_0b778cd6cc46_43 e).1, f check_0b778cd6cc46_43.subject) :=
  ⟨recorded_iff check_0b778cd6cc46_43 e, outcome_independent check_0b778cd6cc46_43 e f⟩
example : tests check_0b778cd6cc46_43 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《江苏省软件产业促进条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01953b1bcbdc3413
原文节选
第二十二条（节选）　本省积极推动软件产业链升级，夯实开发环境、工具等产业链上游基础软件实力，提升工业软件、应用软件、平台软件、嵌入式软件等产业链中游的软件水平，增加产业链下游信息技术服务产品供给，提升软件产业链现代化水平。
工作措施与目标分列核对
-/
def check_07f71b14e6f5_22 : Rule :=
  ⟨"本省积极", ["推动"], "软件产业链升级，夯实开发环境、工具等产业链上游基础软件实力，提升工业软件、应用软件、平台软件、嵌入式软件等产业链中游的软件水平，增加产业链下游信息技术服务产品供给，提升软件产业链现代化水平"⟩
theorem rule_07f71b14e6f5_22 (e : Evidence) (f : String → Fact) :
    ((review check_07f71b14e6f5_22 e).1 = .recorded ↔
      check_07f71b14e6f5_22.verbs ≠ [] ∧ e.scope check_07f71b14e6f5_22.context = .yes ∧
      e.sameSubject check_07f71b14e6f5_22.subject = .yes ∧
      ∀ v ∈ check_07f71b14e6f5_22.verbs, e.measure v check_07f71b14e6f5_22.subject = .yes) ∧
    review check_07f71b14e6f5_22 {e with outcome := f} = ((review check_07f71b14e6f5_22 e).1, f check_07f71b14e6f5_22.subject) :=
  ⟨recorded_iff check_07f71b14e6f5_22 e, outcome_independent check_07f71b14e6f5_22 e f⟩
example : tests check_07f71b14e6f5_22 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《江苏省软件产业促进条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01953b1bcbdc3413
原文节选
第二十三条（节选）　地方各级人民政府深化软件与各领域融合应用，推动经济社会数字化、网络化、智能化转型升级。
工作措施与目标分列核对
-/
def check_07f71b14e6f5_23 : Rule :=
  ⟨"地方各级人民政府", ["深化"], "软件与各领域融合应用，推动经济社会数字化、网络化、智能化转型升级"⟩
theorem rule_07f71b14e6f5_23 (e : Evidence) (f : String → Fact) :
    ((review check_07f71b14e6f5_23 e).1 = .recorded ↔
      check_07f71b14e6f5_23.verbs ≠ [] ∧ e.scope check_07f71b14e6f5_23.context = .yes ∧
      e.sameSubject check_07f71b14e6f5_23.subject = .yes ∧
      ∀ v ∈ check_07f71b14e6f5_23.verbs, e.measure v check_07f71b14e6f5_23.subject = .yes) ∧
    review check_07f71b14e6f5_23 {e with outcome := f} = ((review check_07f71b14e6f5_23 e).1, f check_07f71b14e6f5_23.subject) :=
  ⟨recorded_iff check_07f71b14e6f5_23 e, outcome_independent check_07f71b14e6f5_23 e f⟩
example : tests check_07f71b14e6f5_23 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《江苏省道路交通安全条例》
https://flk.npc.gov.cn/detail?id=ff8081818a22132f018a24f073b103fe
原文节选
第八条（节选）　本省加强道路交通安全科学研究和技术创新，推广运用大数据、人工智能等现代信息技术和先进管理方法、设备，提升道路交通安全现代化水平。
工作措施与目标分列核对
-/
def check_ea992f929534_8 : Rule :=
  ⟨"本省", ["加强"], "道路交通安全科学研究和技术创新，推广运用大数据、人工智能等现代信息技术和先进管理方法、设备，提升道路交通安全现代化水平"⟩
theorem rule_ea992f929534_8 (e : Evidence) (f : String → Fact) :
    ((review check_ea992f929534_8 e).1 = .recorded ↔
      check_ea992f929534_8.verbs ≠ [] ∧ e.scope check_ea992f929534_8.context = .yes ∧
      e.sameSubject check_ea992f929534_8.subject = .yes ∧
      ∀ v ∈ check_ea992f929534_8.verbs, e.measure v check_ea992f929534_8.subject = .yes) ∧
    review check_ea992f929534_8 {e with outcome := f} = ((review check_ea992f929534_8 e).1, f check_ea992f929534_8.subject) :=
  ⟨recorded_iff check_ea992f929534_8 e, outcome_independent check_ea992f929534_8 e f⟩
example : tests check_ea992f929534_8 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《江苏省道路交通安全条例》
https://flk.npc.gov.cn/detail?id=ff8081818a22132f018a24f073b103fe
原文节选
第九条（节选）　本省推动建立长江三角洲等区域道路交通安全协调合作机制，构建信息共享、联勤联动的道路交通安全管理体系。
工作措施与目标分列核对
-/
def check_ea992f929534_9 : Rule :=
  ⟨"本省", ["推动"], "建立长江三角洲等区域道路交通安全协调合作机制，构建信息共享、联勤联动的道路交通安全管理体系"⟩
theorem rule_ea992f929534_9 (e : Evidence) (f : String → Fact) :
    ((review check_ea992f929534_9 e).1 = .recorded ↔
      check_ea992f929534_9.verbs ≠ [] ∧ e.scope check_ea992f929534_9.context = .yes ∧
      e.sameSubject check_ea992f929534_9.subject = .yes ∧
      ∀ v ∈ check_ea992f929534_9.verbs, e.measure v check_ea992f929534_9.subject = .yes) ∧
    review check_ea992f929534_9 {e with outcome := f} = ((review check_ea992f929534_9 e).1, f check_ea992f929534_9.subject) :=
  ⟨recorded_iff check_ea992f929534_9 e, outcome_independent check_ea992f929534_9 e f⟩
example : tests check_ea992f929534_9 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《江苏省预防化解矛盾纠纷条例》
https://flk.npc.gov.cn/detail?id=ff808181971b89730197c3baea9809ad
原文节选
第二十三条（节选）　鼓励和引导当事人优先选择非诉讼方式化解矛盾纠纷。
两项措施逐项核对
-/
def check_bfddedf5b047_23 : Rule :=
  ⟨"", ["鼓励", "引导"], "当事人优先选择非诉讼方式化解矛盾纠纷"⟩
theorem rule_bfddedf5b047_23 (e : Evidence) (f : String → Fact) :
    ((review check_bfddedf5b047_23 e).1 = .recorded ↔
      check_bfddedf5b047_23.verbs ≠ [] ∧ e.scope check_bfddedf5b047_23.context = .yes ∧
      e.sameSubject check_bfddedf5b047_23.subject = .yes ∧
      ∀ v ∈ check_bfddedf5b047_23.verbs, e.measure v check_bfddedf5b047_23.subject = .yes) ∧
    review check_bfddedf5b047_23 {e with outcome := f} = ((review check_bfddedf5b047_23 e).1, f check_bfddedf5b047_23.subject) :=
  ⟨recorded_iff check_bfddedf5b047_23 e, outcome_independent check_bfddedf5b047_23 e f⟩
example : tests check_bfddedf5b047_23 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .gap, .gap, .pending, .pending] := by rfl

/- 《苏南国家自主创新示范区条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282f24147294
原文节选
第五十五条（节选）　示范区所在地县级以上地方人民政府及其有关部门根据需要建立技术交易场所、信息平台，为技术信息检索与分析、技术评估、技术交易等活动提供便利和支持。
工作措施与目标分列核对
-/
def check_b469cd6bb122_55 : Rule :=
  ⟨"示范区所在地县级以上地方人民政府及其有关部门根据需要", ["建立"], "技术交易场所、信息平台，为技术信息检索与分析、技术评估、技术交易等活动提供便利和支持"⟩
theorem rule_b469cd6bb122_55 (e : Evidence) (f : String → Fact) :
    ((review check_b469cd6bb122_55 e).1 = .recorded ↔
      check_b469cd6bb122_55.verbs ≠ [] ∧ e.scope check_b469cd6bb122_55.context = .yes ∧
      e.sameSubject check_b469cd6bb122_55.subject = .yes ∧
      ∀ v ∈ check_b469cd6bb122_55.verbs, e.measure v check_b469cd6bb122_55.subject = .yes) ∧
    review check_b469cd6bb122_55 {e with outcome := f} = ((review check_b469cd6bb122_55 e).1, f check_b469cd6bb122_55.subject) :=
  ⟨recorded_iff check_b469cd6bb122_55 e, outcome_independent check_b469cd6bb122_55 e f⟩
example : tests check_b469cd6bb122_55 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

end LocalLaw.Supplement

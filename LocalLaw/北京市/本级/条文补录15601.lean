import LocalLaw.PolicyMeasures

/- 只核对明列的工作措施。主体省略时，结合完整条文核实主体、权限、条件和例外。
按同一对象分别举证。开展措施和实际结果分开记录，缺乏目标实现的证据不等于没有采取措施。
鼓励、提倡和支持不能据此推导接受方负有强制义务。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.PolicyMeasures
open LocalLaw.Conditional (Fact)

/- 《中关村国家自主创新示范区条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280ca8784d22
原文节选
第七条（节选）　示范区重点发展高新技术产业，加快发展战略性新兴产业，培育发展以各园区特色产业基地为基础的产业链和产业集群。
地方行动与政策成效分开记录
-/
def check_735b9808b856_7 : Rule :=
  ⟨"示范区重点", ["发展"], "高新技术产业，加快发展战略性新兴产业，培育发展以各园区特色产业基地为基础的产业链和产业集群"⟩
theorem rule_735b9808b856_7 (e : Evidence) (f : String → Fact) :
    ((review check_735b9808b856_7 e).1 = .recorded ↔
      check_735b9808b856_7.verbs ≠ [] ∧ e.scope check_735b9808b856_7.context = .yes ∧
      e.sameSubject check_735b9808b856_7.subject = .yes ∧
      ∀ v ∈ check_735b9808b856_7.verbs, e.measure v check_735b9808b856_7.subject = .yes) ∧
    review check_735b9808b856_7 {e with outcome := f} = ((review check_735b9808b856_7 e).1, f check_735b9808b856_7.subject) :=
  ⟨recorded_iff check_735b9808b856_7 e, outcome_independent check_735b9808b856_7 e f⟩
example : tests check_735b9808b856_7 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《中关村国家自主创新示范区条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280ca8784d22
原文节选
第九条（节选）　鼓励组织和个人在示范区开展创新创业活动，支持有利于自主创新的制度、体制和机制在示范区先行先试，营造鼓励创新创业、宽容失败的文化氛围。
地方行动与政策成效分开记录
-/
def check_735b9808b856_9 : Rule :=
  ⟨"本分句适用的主体和语境，由原条文核定", ["鼓励"], "组织和个人在示范区开展创新创业活动，支持有利于自主创新的制度、体制和机制在示范区先行先试，营造鼓励创新创业、宽容失败的文化氛围"⟩
theorem rule_735b9808b856_9 (e : Evidence) (f : String → Fact) :
    ((review check_735b9808b856_9 e).1 = .recorded ↔
      check_735b9808b856_9.verbs ≠ [] ∧ e.scope check_735b9808b856_9.context = .yes ∧
      e.sameSubject check_735b9808b856_9.subject = .yes ∧
      ∀ v ∈ check_735b9808b856_9.verbs, e.measure v check_735b9808b856_9.subject = .yes) ∧
    review check_735b9808b856_9 {e with outcome := f} = ((review check_735b9808b856_9 e).1, f check_735b9808b856_9.subject) :=
  ⟨recorded_iff check_735b9808b856_9 e, outcome_independent check_735b9808b856_9 e f⟩
example : tests check_735b9808b856_9 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《中关村国家自主创新示范区条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280ca8784d22
原文节选
第二十四条（节选）　支持战略科学家领衔组建新型科研机构。
地方行动与政策成效分开记录
-/
def check_735b9808b856_24 : Rule :=
  ⟨"本分句适用的主体和语境，由原条文核定", ["支持"], "战略科学家领衔组建新型科研机构"⟩
theorem rule_735b9808b856_24 (e : Evidence) (f : String → Fact) :
    ((review check_735b9808b856_24 e).1 = .recorded ↔
      check_735b9808b856_24.verbs ≠ [] ∧ e.scope check_735b9808b856_24.context = .yes ∧
      e.sameSubject check_735b9808b856_24.subject = .yes ∧
      ∀ v ∈ check_735b9808b856_24.verbs, e.measure v check_735b9808b856_24.subject = .yes) ∧
    review check_735b9808b856_24 {e with outcome := f} = ((review check_735b9808b856_24 e).1, f check_735b9808b856_24.subject) :=
  ⟨recorded_iff check_735b9808b856_24 e, outcome_independent check_735b9808b856_24 e f⟩
example : tests check_735b9808b856_24 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《中关村国家自主创新示范区条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280ca8784d22
原文节选
第三十四条（节选）　支持示范区内的企业、高等院校、科研院所等创新创业主体开展标准创新，参与创制地方标准、行业标准、国家标准和国际标准，成立标准联盟，加强与国内外标准化组织的战略合作，推动技术标准的产业化应用，促进创新产品开发。
地方行动与政策成效分开记录
-/
def check_735b9808b856_34 : Rule :=
  ⟨"本分句适用的主体和语境，由原条文核定", ["支持"], "示范区内的企业、高等院校、科研院所等创新创业主体开展标准创新，参与创制地方标准、行业标准、国家标准和国际标准，成立标准联盟，加强与国内外标准化组织的战略合作，推动技术标准的产业化应用，促进创新产品开发"⟩
theorem rule_735b9808b856_34 (e : Evidence) (f : String → Fact) :
    ((review check_735b9808b856_34 e).1 = .recorded ↔
      check_735b9808b856_34.verbs ≠ [] ∧ e.scope check_735b9808b856_34.context = .yes ∧
      e.sameSubject check_735b9808b856_34.subject = .yes ∧
      ∀ v ∈ check_735b9808b856_34.verbs, e.measure v check_735b9808b856_34.subject = .yes) ∧
    review check_735b9808b856_34 {e with outcome := f} = ((review check_735b9808b856_34 e).1, f check_735b9808b856_34.subject) :=
  ⟨recorded_iff check_735b9808b856_34 e, outcome_independent check_735b9808b856_34 e f⟩
example : tests check_735b9808b856_34 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《北京历史文化名城保护条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f8801786859faa717f1
原文节选
第六十九条（节选）　鼓励通过现代科学技术手段，实现保护对象的展示与管理。
地方行动与政策成效分开记录
-/
def check_dfbd274d6aa0_69 : Rule :=
  ⟨"本分句适用的主体和语境，由原条文核定", ["鼓励"], "通过现代科学技术手段，实现保护对象的展示与管理"⟩
theorem rule_dfbd274d6aa0_69 (e : Evidence) (f : String → Fact) :
    ((review check_dfbd274d6aa0_69 e).1 = .recorded ↔
      check_dfbd274d6aa0_69.verbs ≠ [] ∧ e.scope check_dfbd274d6aa0_69.context = .yes ∧
      e.sameSubject check_dfbd274d6aa0_69.subject = .yes ∧
      ∀ v ∈ check_dfbd274d6aa0_69.verbs, e.measure v check_dfbd274d6aa0_69.subject = .yes) ∧
    review check_dfbd274d6aa0_69 {e with outcome := f} = ((review check_dfbd274d6aa0_69 e).1, f check_dfbd274d6aa0_69.subject) :=
  ⟨recorded_iff check_dfbd274d6aa0_69 e, outcome_independent check_dfbd274d6aa0_69 e f⟩
example : tests check_dfbd274d6aa0_69 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《北京国际科技创新中心建设条例》
https://flk.npc.gov.cn/detail?id=ff8081818d6d7003018d71e96fbb09bb
原文节选
第六条（节选）　本市建立完善国际科技创新中心建设领导体制，统筹制定相关规划和政策；
地方行动与政策成效分开记录
-/
def check_a06ed38236a5_6 : Rule :=
  ⟨"本市", ["建立"], "完善国际科技创新中心建设领导体制，统筹制定相关规划和政策"⟩
theorem rule_a06ed38236a5_6 (e : Evidence) (f : String → Fact) :
    ((review check_a06ed38236a5_6 e).1 = .recorded ↔
      check_a06ed38236a5_6.verbs ≠ [] ∧ e.scope check_a06ed38236a5_6.context = .yes ∧
      e.sameSubject check_a06ed38236a5_6.subject = .yes ∧
      ∀ v ∈ check_a06ed38236a5_6.verbs, e.measure v check_a06ed38236a5_6.subject = .yes) ∧
    review check_a06ed38236a5_6 {e with outcome := f} = ((review check_a06ed38236a5_6 e).1, f check_a06ed38236a5_6.subject) :=
  ⟨recorded_iff check_a06ed38236a5_6 e, outcome_independent check_a06ed38236a5_6 e f⟩
example : tests check_a06ed38236a5_6 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《北京国际科技创新中心建设条例》
https://flk.npc.gov.cn/detail?id=ff8081818d6d7003018d71e96fbb09bb
原文节选
第十条（节选）　本市推动京津冀国家技术创新中心和京津冀协同创新共同体建设，探索区域创新合作模式，构建区域创新合作网络，强化京津冀协同创新和产业协作；
地方行动与政策成效分开记录
-/
def check_a06ed38236a5_10 : Rule :=
  ⟨"本市", ["推动"], "京津冀国家技术创新中心和京津冀协同创新共同体建设，探索区域创新合作模式，构建区域创新合作网络，强化京津冀协同创新和产业协作"⟩
theorem rule_a06ed38236a5_10 (e : Evidence) (f : String → Fact) :
    ((review check_a06ed38236a5_10 e).1 = .recorded ↔
      check_a06ed38236a5_10.verbs ≠ [] ∧ e.scope check_a06ed38236a5_10.context = .yes ∧
      e.sameSubject check_a06ed38236a5_10.subject = .yes ∧
      ∀ v ∈ check_a06ed38236a5_10.verbs, e.measure v check_a06ed38236a5_10.subject = .yes) ∧
    review check_a06ed38236a5_10 {e with outcome := f} = ((review check_a06ed38236a5_10 e).1, f check_a06ed38236a5_10.subject) :=
  ⟨recorded_iff check_a06ed38236a5_10 e, outcome_independent check_a06ed38236a5_10 e f⟩
example : tests check_a06ed38236a5_10 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《北京国际科技创新中心建设条例》
https://flk.npc.gov.cn/detail?id=ff8081818d6d7003018d71e96fbb09bb
原文节选
第四十一条（节选）　本市实行科技人员分类评价制度，健全以创新价值、能力、贡献为导向的人才评价体系；
地方行动与政策成效分开记录
-/
def check_a06ed38236a5_41 : Rule :=
  ⟨"本市", ["实行"], "科技人员分类评价制度，健全以创新价值、能力、贡献为导向的人才评价体系"⟩
theorem rule_a06ed38236a5_41 (e : Evidence) (f : String → Fact) :
    ((review check_a06ed38236a5_41 e).1 = .recorded ↔
      check_a06ed38236a5_41.verbs ≠ [] ∧ e.scope check_a06ed38236a5_41.context = .yes ∧
      e.sameSubject check_a06ed38236a5_41.subject = .yes ∧
      ∀ v ∈ check_a06ed38236a5_41.verbs, e.measure v check_a06ed38236a5_41.subject = .yes) ∧
    review check_a06ed38236a5_41 {e with outcome := f} = ((review check_a06ed38236a5_41 e).1, f check_a06ed38236a5_41.subject) :=
  ⟨recorded_iff check_a06ed38236a5_41 e, outcome_independent check_a06ed38236a5_41 e f⟩
example : tests check_a06ed38236a5_41 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《北京国际科技创新中心建设条例》
https://flk.npc.gov.cn/detail?id=ff8081818d6d7003018d71e96fbb09bb
原文节选
第五十七条（节选）　本市加强公共数据开放共享工作，完善公共数据多元主体开发利用机制；
地方行动与政策成效分开记录
-/
def check_a06ed38236a5_57 : Rule :=
  ⟨"本市", ["加强"], "公共数据开放共享工作，完善公共数据多元主体开发利用机制"⟩
theorem rule_a06ed38236a5_57 (e : Evidence) (f : String → Fact) :
    ((review check_a06ed38236a5_57 e).1 = .recorded ↔
      check_a06ed38236a5_57.verbs ≠ [] ∧ e.scope check_a06ed38236a5_57.context = .yes ∧
      e.sameSubject check_a06ed38236a5_57.subject = .yes ∧
      ∀ v ∈ check_a06ed38236a5_57.verbs, e.measure v check_a06ed38236a5_57.subject = .yes) ∧
    review check_a06ed38236a5_57 {e with outcome := f} = ((review check_a06ed38236a5_57 e).1, f check_a06ed38236a5_57.subject) :=
  ⟨recorded_iff check_a06ed38236a5_57 e, outcome_independent check_a06ed38236a5_57 e f⟩
example : tests check_a06ed38236a5_57 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《北京国际科技创新中心建设条例》
https://flk.npc.gov.cn/detail?id=ff8081818d6d7003018d71e96fbb09bb
原文节选
第七十条（节选）　支持设立外资研发中心，鼓励其承担科技研发、国际科技合作、重点应用场景示范等项目，与新型研发机构、科技领军企业等创新主体合作开展科技创新活动，发起或者参与设立创新基金、成果转化基金。
地方行动与政策成效分开记录
-/
def check_a06ed38236a5_70 : Rule :=
  ⟨"本分句适用的主体和语境，由原条文核定", ["支持"], "设立外资研发中心，鼓励其承担科技研发、国际科技合作、重点应用场景示范等项目，与新型研发机构、科技领军企业等创新主体合作开展科技创新活动，发起或者参与设立创新基金、成果转化基金"⟩
theorem rule_a06ed38236a5_70 (e : Evidence) (f : String → Fact) :
    ((review check_a06ed38236a5_70 e).1 = .recorded ↔
      check_a06ed38236a5_70.verbs ≠ [] ∧ e.scope check_a06ed38236a5_70.context = .yes ∧
      e.sameSubject check_a06ed38236a5_70.subject = .yes ∧
      ∀ v ∈ check_a06ed38236a5_70.verbs, e.measure v check_a06ed38236a5_70.subject = .yes) ∧
    review check_a06ed38236a5_70 {e with outcome := f} = ((review check_a06ed38236a5_70 e).1, f check_a06ed38236a5_70.subject) :=
  ⟨recorded_iff check_a06ed38236a5_70 e, outcome_independent check_a06ed38236a5_70 e f⟩
example : tests check_a06ed38236a5_70 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《北京国际科技创新中心建设条例》
https://flk.npc.gov.cn/detail?id=ff8081818d6d7003018d71e96fbb09bb
原文节选
第七十三条（节选）　市、区人民政府和有关部门建设高品质人才社区，优化重点区域国际学校、国际医院、国际人才公寓规划布局，提升语言、教育、医疗等公共配套服务水平。
地方行动与政策成效分开记录
-/
def check_a06ed38236a5_73 : Rule :=
  ⟨"市、区人民政府和有关部门", ["建设"], "高品质人才社区，优化重点区域国际学校、国际医院、国际人才公寓规划布局，提升语言、教育、医疗等公共配套服务水平"⟩
theorem rule_a06ed38236a5_73 (e : Evidence) (f : String → Fact) :
    ((review check_a06ed38236a5_73 e).1 = .recorded ↔
      check_a06ed38236a5_73.verbs ≠ [] ∧ e.scope check_a06ed38236a5_73.context = .yes ∧
      e.sameSubject check_a06ed38236a5_73.subject = .yes ∧
      ∀ v ∈ check_a06ed38236a5_73.verbs, e.measure v check_a06ed38236a5_73.subject = .yes) ∧
    review check_a06ed38236a5_73 {e with outcome := f} = ((review check_a06ed38236a5_73 e).1, f check_a06ed38236a5_73.subject) :=
  ⟨recorded_iff check_a06ed38236a5_73 e, outcome_independent check_a06ed38236a5_73 e f⟩
example : tests check_a06ed38236a5_73 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《北京城市副中心条例》
https://flk.npc.gov.cn/detail?id=ff8081819c46fdc3019c9d18ff8136de
原文节选
第三十条（节选）　本市支持城市副中心提升科技创新能力，推动国家和本市科技创新政策在城市副中心先行先试，支持具备条件的中关村先行先试改革政策在城市副中心同步试点实施，布局建设重大科技创新平台；
地方行动与政策成效分开记录
-/
def check_a6bfe7439702_30 : Rule :=
  ⟨"本市", ["支持"], "城市副中心提升科技创新能力，推动国家和本市科技创新政策在城市副中心先行先试，支持具备条件的中关村先行先试改革政策在城市副中心同步试点实施，布局建设重大科技创新平台"⟩
theorem rule_a6bfe7439702_30 (e : Evidence) (f : String → Fact) :
    ((review check_a6bfe7439702_30 e).1 = .recorded ↔
      check_a6bfe7439702_30.verbs ≠ [] ∧ e.scope check_a6bfe7439702_30.context = .yes ∧
      e.sameSubject check_a6bfe7439702_30.subject = .yes ∧
      ∀ v ∈ check_a6bfe7439702_30.verbs, e.measure v check_a6bfe7439702_30.subject = .yes) ∧
    review check_a6bfe7439702_30 {e with outcome := f} = ((review check_a6bfe7439702_30 e).1, f check_a6bfe7439702_30.subject) :=
  ⟨recorded_iff check_a6bfe7439702_30 e, outcome_independent check_a6bfe7439702_30 e f⟩
example : tests check_a6bfe7439702_30 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《北京城市副中心条例》
https://flk.npc.gov.cn/detail?id=ff8081819c46fdc3019c9d18ff8136de
原文节选
第五十三条（节选）　本市统筹配置优质医疗卫生资源，推进城市副中心优质医疗资源扩容发展，鼓励外商独资医院落户。
地方行动与政策成效分开记录
-/
def check_a6bfe7439702_53 : Rule :=
  ⟨"本市", ["统筹"], "配置优质医疗卫生资源，推进城市副中心优质医疗资源扩容发展，鼓励外商独资医院落户"⟩
theorem rule_a6bfe7439702_53 (e : Evidence) (f : String → Fact) :
    ((review check_a6bfe7439702_53 e).1 = .recorded ↔
      check_a6bfe7439702_53.verbs ≠ [] ∧ e.scope check_a6bfe7439702_53.context = .yes ∧
      e.sameSubject check_a6bfe7439702_53.subject = .yes ∧
      ∀ v ∈ check_a6bfe7439702_53.verbs, e.measure v check_a6bfe7439702_53.subject = .yes) ∧
    review check_a6bfe7439702_53 {e with outcome := f} = ((review check_a6bfe7439702_53 e).1, f check_a6bfe7439702_53.subject) :=
  ⟨recorded_iff check_a6bfe7439702_53 e, outcome_independent check_a6bfe7439702_53 e f⟩
example : tests check_a6bfe7439702_53 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《北京市中医药条例》
https://flk.npc.gov.cn/detail?id=ff80808176f4df370176fe718eb40c3b
原文节选
第三条（节选）　本市大力发展中医药事业，遵循中医药发展规律，传承精华、守正创新，发挥中医药特色和优势；
地方行动与政策成效分开记录
-/
def check_45fd5cbb52ca_3 : Rule :=
  ⟨"本市大力", ["发展"], "中医药事业，遵循中医药发展规律，传承精华、守正创新，发挥中医药特色和优势"⟩
theorem rule_45fd5cbb52ca_3 (e : Evidence) (f : String → Fact) :
    ((review check_45fd5cbb52ca_3 e).1 = .recorded ↔
      check_45fd5cbb52ca_3.verbs ≠ [] ∧ e.scope check_45fd5cbb52ca_3.context = .yes ∧
      e.sameSubject check_45fd5cbb52ca_3.subject = .yes ∧
      ∀ v ∈ check_45fd5cbb52ca_3.verbs, e.measure v check_45fd5cbb52ca_3.subject = .yes) ∧
    review check_45fd5cbb52ca_3 {e with outcome := f} = ((review check_45fd5cbb52ca_3 e).1, f check_45fd5cbb52ca_3.subject) :=
  ⟨recorded_iff check_45fd5cbb52ca_3 e, outcome_independent check_45fd5cbb52ca_3 e f⟩
example : tests check_45fd5cbb52ca_3 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《北京市中医药条例》
https://flk.npc.gov.cn/detail?id=ff80808176f4df370176fe718eb40c3b
原文节选
第六条（节选）　本市支持中医药行业组织建立健全行业规范，加强行业自律，依法开展服务，参与相关法规、规章、政策、规划以及标准的制定，维护行业信誉和合法权益，促进行业健康发展。
地方行动与政策成效分开记录
-/
def check_45fd5cbb52ca_6 : Rule :=
  ⟨"本市", ["支持"], "中医药行业组织建立健全行业规范，加强行业自律，依法开展服务，参与相关法规、规章、政策、规划以及标准的制定，维护行业信誉和合法权益，促进行业健康发展"⟩
theorem rule_45fd5cbb52ca_6 (e : Evidence) (f : String → Fact) :
    ((review check_45fd5cbb52ca_6 e).1 = .recorded ↔
      check_45fd5cbb52ca_6.verbs ≠ [] ∧ e.scope check_45fd5cbb52ca_6.context = .yes ∧
      e.sameSubject check_45fd5cbb52ca_6.subject = .yes ∧
      ∀ v ∈ check_45fd5cbb52ca_6.verbs, e.measure v check_45fd5cbb52ca_6.subject = .yes) ∧
    review check_45fd5cbb52ca_6 {e with outcome := f} = ((review check_45fd5cbb52ca_6 e).1, f check_45fd5cbb52ca_6.subject) :=
  ⟨recorded_iff check_45fd5cbb52ca_6 e, outcome_independent check_45fd5cbb52ca_6 e f⟩
example : tests check_45fd5cbb52ca_6 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《北京市中医药条例》
https://flk.npc.gov.cn/detail?id=ff80808176f4df370176fe718eb40c3b
原文节选
第七条（节选）　本市弘扬中医药文化，普及中医药知识，营造关心、支持中医药事业发展的社会氛围。
地方行动与政策成效分开记录
-/
def check_45fd5cbb52ca_7 : Rule :=
  ⟨"本市", ["弘扬"], "中医药文化，普及中医药知识，营造关心、支持中医药事业发展的社会氛围"⟩
theorem rule_45fd5cbb52ca_7 (e : Evidence) (f : String → Fact) :
    ((review check_45fd5cbb52ca_7 e).1 = .recorded ↔
      check_45fd5cbb52ca_7.verbs ≠ [] ∧ e.scope check_45fd5cbb52ca_7.context = .yes ∧
      e.sameSubject check_45fd5cbb52ca_7.subject = .yes ∧
      ∀ v ∈ check_45fd5cbb52ca_7.verbs, e.measure v check_45fd5cbb52ca_7.subject = .yes) ∧
    review check_45fd5cbb52ca_7 {e with outcome := f} = ((review check_45fd5cbb52ca_7 e).1, f check_45fd5cbb52ca_7.subject) :=
  ⟨recorded_iff check_45fd5cbb52ca_7 e, outcome_independent check_45fd5cbb52ca_7 e f⟩
example : tests check_45fd5cbb52ca_7 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《北京市中医药条例》
https://flk.npc.gov.cn/detail?id=ff80808176f4df370176fe718eb40c3b
原文节选
第九条（节选）　本市建立健全由市和区中医医疗中心、各级各类中医医疗机构、其他医疗机构中医科室、基层医疗卫生机构组成的中医药服务体系，发挥中医药在预防保健、疾病治疗和康复中的重要作用，提供覆盖全人群和全生命周期的中医药服务。
地方行动与政策成效分开记录
-/
def check_45fd5cbb52ca_9 : Rule :=
  ⟨"本市", ["建立健全"], "由市和区中医医疗中心、各级各类中医医疗机构、其他医疗机构中医科室、基层医疗卫生机构组成的中医药服务体系，发挥中医药在预防保健、疾病治疗和康复中的重要作用，提供覆盖全人群和全生命周期的中医药服务"⟩
theorem rule_45fd5cbb52ca_9 (e : Evidence) (f : String → Fact) :
    ((review check_45fd5cbb52ca_9 e).1 = .recorded ↔
      check_45fd5cbb52ca_9.verbs ≠ [] ∧ e.scope check_45fd5cbb52ca_9.context = .yes ∧
      e.sameSubject check_45fd5cbb52ca_9.subject = .yes ∧
      ∀ v ∈ check_45fd5cbb52ca_9.verbs, e.measure v check_45fd5cbb52ca_9.subject = .yes) ∧
    review check_45fd5cbb52ca_9 {e with outcome := f} = ((review check_45fd5cbb52ca_9 e).1, f check_45fd5cbb52ca_9.subject) :=
  ⟨recorded_iff check_45fd5cbb52ca_9 e, outcome_independent check_45fd5cbb52ca_9 e f⟩
example : tests check_45fd5cbb52ca_9 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《北京市中医药条例》
https://flk.npc.gov.cn/detail?id=ff80808176f4df370176fe718eb40c3b
原文节选
第十四条（节选）　本市支持中医重点专科建设，合理布局中医重点专科资源，对重点专科在科研、人才培养、设施设备投入等方面予以倾斜；
地方行动与政策成效分开记录
-/
def check_45fd5cbb52ca_14 : Rule :=
  ⟨"本市", ["支持"], "中医重点专科建设，合理布局中医重点专科资源，对重点专科在科研、人才培养、设施设备投入等方面予以倾斜"⟩
theorem rule_45fd5cbb52ca_14 (e : Evidence) (f : String → Fact) :
    ((review check_45fd5cbb52ca_14 e).1 = .recorded ↔
      check_45fd5cbb52ca_14.verbs ≠ [] ∧ e.scope check_45fd5cbb52ca_14.context = .yes ∧
      e.sameSubject check_45fd5cbb52ca_14.subject = .yes ∧
      ∀ v ∈ check_45fd5cbb52ca_14.verbs, e.measure v check_45fd5cbb52ca_14.subject = .yes) ∧
    review check_45fd5cbb52ca_14 {e with outcome := f} = ((review check_45fd5cbb52ca_14 e).1, f check_45fd5cbb52ca_14.subject) :=
  ⟨recorded_iff check_45fd5cbb52ca_14 e, outcome_independent check_45fd5cbb52ca_14 e f⟩
example : tests check_45fd5cbb52ca_14 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《北京市中医药条例》
https://flk.npc.gov.cn/detail?id=ff80808176f4df370176fe718eb40c3b
原文节选
第四十一条（节选）　本市支持中药材种植，推进中医药生态资源集约优化发展，推动本市地产药材提升品质。
地方行动与政策成效分开记录
-/
def check_45fd5cbb52ca_41 : Rule :=
  ⟨"本市", ["支持"], "中药材种植，推进中医药生态资源集约优化发展，推动本市地产药材提升品质"⟩
theorem rule_45fd5cbb52ca_41 (e : Evidence) (f : String → Fact) :
    ((review check_45fd5cbb52ca_41 e).1 = .recorded ↔
      check_45fd5cbb52ca_41.verbs ≠ [] ∧ e.scope check_45fd5cbb52ca_41.context = .yes ∧
      e.sameSubject check_45fd5cbb52ca_41.subject = .yes ∧
      ∀ v ∈ check_45fd5cbb52ca_41.verbs, e.measure v check_45fd5cbb52ca_41.subject = .yes) ∧
    review check_45fd5cbb52ca_41 {e with outcome := f} = ((review check_45fd5cbb52ca_41 e).1, f check_45fd5cbb52ca_41.subject) :=
  ⟨recorded_iff check_45fd5cbb52ca_41 e, outcome_independent check_45fd5cbb52ca_41 e f⟩
example : tests check_45fd5cbb52ca_41 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《北京市中医药条例》
https://flk.npc.gov.cn/detail?id=ff80808176f4df370176fe718eb40c3b
原文节选
第五十四条（节选）　本市大力促进京津冀中医药协同发展，在中医药医疗服务、科学研究、人才培养、产业促进、学术交流、文化传播等方面开展合作，推动中医药服务资源共建共享、信息互联互通。
地方行动与政策成效分开记录
-/
def check_45fd5cbb52ca_54 : Rule :=
  ⟨"本市大力", ["促进"], "京津冀中医药协同发展，在中医药医疗服务、科学研究、人才培养、产业促进、学术交流、文化传播等方面开展合作，推动中医药服务资源共建共享、信息互联互通"⟩
theorem rule_45fd5cbb52ca_54 (e : Evidence) (f : String → Fact) :
    ((review check_45fd5cbb52ca_54 e).1 = .recorded ↔
      check_45fd5cbb52ca_54.verbs ≠ [] ∧ e.scope check_45fd5cbb52ca_54.context = .yes ∧
      e.sameSubject check_45fd5cbb52ca_54.subject = .yes ∧
      ∀ v ∈ check_45fd5cbb52ca_54.verbs, e.measure v check_45fd5cbb52ca_54.subject = .yes) ∧
    review check_45fd5cbb52ca_54 {e with outcome := f} = ((review check_45fd5cbb52ca_54 e).1, f check_45fd5cbb52ca_54.subject) :=
  ⟨recorded_iff check_45fd5cbb52ca_54 e, outcome_independent check_45fd5cbb52ca_54 e f⟩
example : tests check_45fd5cbb52ca_54 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《北京市乡、民族乡、镇人民代表大会工作条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a056e039c642af
原文节选
第四条（节选）　乡、民族乡、镇人民代表大会坚持以人民为中心，坚持和发展全过程人民民主，始终同人民保持密切联系，倾听人民的意见和建议。
地方行动与政策成效分开记录
-/
def check_e99c62bae113_4 : Rule :=
  ⟨"乡、民族乡、镇人民代表大会", ["坚持"], "以人民为中心，坚持和发展全过程人民民主，始终同人民保持密切联系，倾听人民的意见和建议"⟩
theorem rule_e99c62bae113_4 (e : Evidence) (f : String → Fact) :
    ((review check_e99c62bae113_4 e).1 = .recorded ↔
      check_e99c62bae113_4.verbs ≠ [] ∧ e.scope check_e99c62bae113_4.context = .yes ∧
      e.sameSubject check_e99c62bae113_4.subject = .yes ∧
      ∀ v ∈ check_e99c62bae113_4.verbs, e.measure v check_e99c62bae113_4.subject = .yes) ∧
    review check_e99c62bae113_4 {e with outcome := f} = ((review check_e99c62bae113_4 e).1, f check_e99c62bae113_4.subject) :=
  ⟨recorded_iff check_e99c62bae113_4 e, outcome_independent check_e99c62bae113_4 e f⟩
example : tests check_e99c62bae113_4 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《北京市乡村振兴促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819014efb4019048e80f985422
原文节选
第十三条（节选）　本市完善城乡统筹的基本养老保险、基本医疗保险和最低生活保障等制度，稳步提升农村社会保障水平。
地方行动与政策成效分开记录
-/
def check_9233738b5baf_13 : Rule :=
  ⟨"本市", ["完善"], "城乡统筹的基本养老保险、基本医疗保险和最低生活保障等制度，稳步提升农村社会保障水平"⟩
theorem rule_9233738b5baf_13 (e : Evidence) (f : String → Fact) :
    ((review check_9233738b5baf_13 e).1 = .recorded ↔
      check_9233738b5baf_13.verbs ≠ [] ∧ e.scope check_9233738b5baf_13.context = .yes ∧
      e.sameSubject check_9233738b5baf_13.subject = .yes ∧
      ∀ v ∈ check_9233738b5baf_13.verbs, e.measure v check_9233738b5baf_13.subject = .yes) ∧
    review check_9233738b5baf_13 {e with outcome := f} = ((review check_9233738b5baf_13 e).1, f check_9233738b5baf_13.subject) :=
  ⟨recorded_iff check_9233738b5baf_13 e, outcome_independent check_9233738b5baf_13 e f⟩
example : tests check_9233738b5baf_13 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《北京市乡村振兴促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819014efb4019048e80f985422
原文节选
第四十五条（节选）　建立健全党委领导、政府负责、民主协商、社会协同、公众参与、法治保障、科技支撑的现代乡村社会治理体制，完善自治、法治、德治相结合的乡村社会治理体系，加强网格化管理、精细化服务，提升乡村管理服务信息化数字化水平，建设充满活力、和谐有序的善治乡村。
地方行动与政策成效分开记录
-/
def check_9233738b5baf_45 : Rule :=
  ⟨"本分句适用的主体和语境，由原条文核定", ["建立健全"], "党委领导、政府负责、民主协商、社会协同、公众参与、法治保障、科技支撑的现代乡村社会治理体制，完善自治、法治、德治相结合的乡村社会治理体系，加强网格化管理、精细化服务，提升乡村管理服务信息化数字化水平，建设充满活力、和谐有序的善治乡村"⟩
theorem rule_9233738b5baf_45 (e : Evidence) (f : String → Fact) :
    ((review check_9233738b5baf_45 e).1 = .recorded ↔
      check_9233738b5baf_45.verbs ≠ [] ∧ e.scope check_9233738b5baf_45.context = .yes ∧
      e.sameSubject check_9233738b5baf_45.subject = .yes ∧
      ∀ v ∈ check_9233738b5baf_45.verbs, e.measure v check_9233738b5baf_45.subject = .yes) ∧
    review check_9233738b5baf_45 {e with outcome := f} = ((review check_9233738b5baf_45 e).1, f check_9233738b5baf_45.subject) :=
  ⟨recorded_iff check_9233738b5baf_45 e, outcome_independent check_9233738b5baf_45 e f⟩
example : tests check_9233738b5baf_45 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《北京市人民代表大会常务委员会议事规则》
https://flk.npc.gov.cn/detail?id=ff80818185e7f939018601ecb0cb47a9
原文节选
第三条（节选）　常务委员会坚持以人民为中心，坚持和发展全过程人民民主，始终同人民保持密切联系，倾听人民的意见和建议，为人民服务，对人民负责，受人民监督。
地方行动与政策成效分开记录
-/
def check_69b9fa6a7fff_3 : Rule :=
  ⟨"常务委员会", ["坚持"], "以人民为中心，坚持和发展全过程人民民主，始终同人民保持密切联系，倾听人民的意见和建议，为人民服务，对人民负责，受人民监督"⟩
theorem rule_69b9fa6a7fff_3 (e : Evidence) (f : String → Fact) :
    ((review check_69b9fa6a7fff_3 e).1 = .recorded ↔
      check_69b9fa6a7fff_3.verbs ≠ [] ∧ e.scope check_69b9fa6a7fff_3.context = .yes ∧
      e.sameSubject check_69b9fa6a7fff_3.subject = .yes ∧
      ∀ v ∈ check_69b9fa6a7fff_3.verbs, e.measure v check_69b9fa6a7fff_3.subject = .yes) ∧
    review check_69b9fa6a7fff_3 {e with outcome := f} = ((review check_69b9fa6a7fff_3 e).1, f check_69b9fa6a7fff_3.subject) :=
  ⟨recorded_iff check_69b9fa6a7fff_3 e, outcome_independent check_69b9fa6a7fff_3 e f⟩
example : tests check_69b9fa6a7fff_3 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《北京市人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=ff8081817e768578017e7687758400de
原文节选
第三条（节选）　市人民代表大会坚持以人民为中心，坚持全过程人民民主，始终同人民保持密切联系，倾听人民的意见和建议，为人民服务，对人民负责，受人民监督。
地方行动与政策成效分开记录
-/
def check_0c0e9e376f6f_3 : Rule :=
  ⟨"市人民代表大会", ["坚持"], "以人民为中心，坚持全过程人民民主，始终同人民保持密切联系，倾听人民的意见和建议，为人民服务，对人民负责，受人民监督"⟩
theorem rule_0c0e9e376f6f_3 (e : Evidence) (f : String → Fact) :
    ((review check_0c0e9e376f6f_3 e).1 = .recorded ↔
      check_0c0e9e376f6f_3.verbs ≠ [] ∧ e.scope check_0c0e9e376f6f_3.context = .yes ∧
      e.sameSubject check_0c0e9e376f6f_3.subject = .yes ∧
      ∀ v ∈ check_0c0e9e376f6f_3.verbs, e.measure v check_0c0e9e376f6f_3.subject = .yes) ∧
    review check_0c0e9e376f6f_3 {e with outcome := f} = ((review check_0c0e9e376f6f_3 e).1, f check_0c0e9e376f6f_3.subject) :=
  ⟨recorded_iff check_0c0e9e376f6f_3 e, outcome_independent check_0c0e9e376f6f_3 e f⟩
example : tests check_0c0e9e376f6f_3 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《北京市优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760193b49e40ac64ed
原文节选
第五条（节选）　本市鼓励政府及有关部门结合实际情况，在法治框架内积极探索原创性、差异化的优化营商环境具体措施；
地方行动与政策成效分开记录
-/
def check_00d0640f5c72_5 : Rule :=
  ⟨"本市", ["鼓励"], "政府及有关部门结合实际情况，在法治框架内积极探索原创性、差异化的优化营商环境具体措施"⟩
theorem rule_00d0640f5c72_5 (e : Evidence) (f : String → Fact) :
    ((review check_00d0640f5c72_5 e).1 = .recorded ↔
      check_00d0640f5c72_5.verbs ≠ [] ∧ e.scope check_00d0640f5c72_5.context = .yes ∧
      e.sameSubject check_00d0640f5c72_5.subject = .yes ∧
      ∀ v ∈ check_00d0640f5c72_5.verbs, e.measure v check_00d0640f5c72_5.subject = .yes) ∧
    review check_00d0640f5c72_5 {e with outcome := f} = ((review check_00d0640f5c72_5 e).1, f check_00d0640f5c72_5.subject) :=
  ⟨recorded_iff check_00d0640f5c72_5 e, outcome_independent check_00d0640f5c72_5 e f⟩
example : tests check_00d0640f5c72_5 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《北京市优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760193b49e40ac64ed
原文节选
第二十一条（节选）　本市推动区域性股权市场规范健康发展，支持北京股权交易中心完善股东名册托管登记机制，扩大中小微企业股权直接融资规模。
地方行动与政策成效分开记录
-/
def check_00d0640f5c72_21 : Rule :=
  ⟨"本市", ["推动"], "区域性股权市场规范健康发展，支持北京股权交易中心完善股东名册托管登记机制，扩大中小微企业股权直接融资规模"⟩
theorem rule_00d0640f5c72_21 (e : Evidence) (f : String → Fact) :
    ((review check_00d0640f5c72_21 e).1 = .recorded ↔
      check_00d0640f5c72_21.verbs ≠ [] ∧ e.scope check_00d0640f5c72_21.context = .yes ∧
      e.sameSubject check_00d0640f5c72_21.subject = .yes ∧
      ∀ v ∈ check_00d0640f5c72_21.verbs, e.measure v check_00d0640f5c72_21.subject = .yes) ∧
    review check_00d0640f5c72_21 {e with outcome := f} = ((review check_00d0640f5c72_21 e).1, f check_00d0640f5c72_21.subject) :=
  ⟨recorded_iff check_00d0640f5c72_21 e, outcome_independent check_00d0640f5c72_21 e f⟩
example : tests check_00d0640f5c72_21 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《北京市住房租赁条例》
https://flk.npc.gov.cn/detail?id=ff80818181800c69018180274e0900aa
原文节选
第三条（节选）　本市坚持房子是用来住的、不是用来炒的定位，完善租购并举的住房政策，支持居民通过租赁方式解决住房问题，改善居住条件。
地方行动与政策成效分开记录
-/
def check_22d355d9b812_3 : Rule :=
  ⟨"本市", ["坚持"], "房子是用来住的、不是用来炒的定位，完善租购并举的住房政策，支持居民通过租赁方式解决住房问题，改善居住条件"⟩
theorem rule_22d355d9b812_3 (e : Evidence) (f : String → Fact) :
    ((review check_22d355d9b812_3 e).1 = .recorded ↔
      check_22d355d9b812_3.verbs ≠ [] ∧ e.scope check_22d355d9b812_3.context = .yes ∧
      e.sameSubject check_22d355d9b812_3.subject = .yes ∧
      ∀ v ∈ check_22d355d9b812_3.verbs, e.measure v check_22d355d9b812_3.subject = .yes) ∧
    review check_22d355d9b812_3 {e with outcome := f} = ((review check_22d355d9b812_3 e).1, f check_22d355d9b812_3.subject) :=
  ⟨recorded_iff check_22d355d9b812_3 e, outcome_independent check_22d355d9b812_3 e f⟩
example : tests check_22d355d9b812_3 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《北京市促进科技成果转化条例》
https://flk.npc.gov.cn/detail?id=ff8080816f135f46016f1854f1b30a4e
原文节选
第三十七条（节选）　市、区人民政府统筹制定应用场景建设有关规划和政策，加快构建科技成果转化所需的应用场景，支持科技成果转化形成的新技术、新产品、新业态、新商业模式在本市测试、试用、应用，并依法提供其所需的数据开放、基础设施、技术验证环境、检测标准、示范应用等服务，为其在本市落地提供便利。
地方行动与政策成效分开记录
-/
def check_832c2986d018_37 : Rule :=
  ⟨"市、区人民政府", ["统筹"], "制定应用场景建设有关规划和政策，加快构建科技成果转化所需的应用场景，支持科技成果转化形成的新技术、新产品、新业态、新商业模式在本市测试、试用、应用，并依法提供其所需的数据开放、基础设施、技术验证环境、检测标准、示范应用等服务，为其在本市落地提供便利"⟩
theorem rule_832c2986d018_37 (e : Evidence) (f : String → Fact) :
    ((review check_832c2986d018_37 e).1 = .recorded ↔
      check_832c2986d018_37.verbs ≠ [] ∧ e.scope check_832c2986d018_37.context = .yes ∧
      e.sameSubject check_832c2986d018_37.subject = .yes ∧
      ∀ v ∈ check_832c2986d018_37.verbs, e.measure v check_832c2986d018_37.subject = .yes) ∧
    review check_832c2986d018_37 {e with outcome := f} = ((review check_832c2986d018_37 e).1, f check_832c2986d018_37.subject) :=
  ⟨recorded_iff check_832c2986d018_37 e, outcome_independent check_832c2986d018_37 e f⟩
example : tests check_832c2986d018_37 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《北京市公共文化服务保障条例》
https://flk.npc.gov.cn/detail?id=ff8081818364d9f60183f41bbb253c81
原文节选
第三十六条（节选）　本市弘扬红色文化，挖掘重大纪念日、革命历史事件蕴含的红色文化价值，加强红色文化主题文艺作品创作，培育红色文化重点品牌；
地方行动与政策成效分开记录
-/
def check_70b7445c1a91_36 : Rule :=
  ⟨"本市", ["弘扬"], "红色文化，挖掘重大纪念日、革命历史事件蕴含的红色文化价值，加强红色文化主题文艺作品创作，培育红色文化重点品牌"⟩
theorem rule_70b7445c1a91_36 (e : Evidence) (f : String → Fact) :
    ((review check_70b7445c1a91_36 e).1 = .recorded ↔
      check_70b7445c1a91_36.verbs ≠ [] ∧ e.scope check_70b7445c1a91_36.context = .yes ∧
      e.sameSubject check_70b7445c1a91_36.subject = .yes ∧
      ∀ v ∈ check_70b7445c1a91_36.verbs, e.measure v check_70b7445c1a91_36.subject = .yes) ∧
    review check_70b7445c1a91_36 {e with outcome := f} = ((review check_70b7445c1a91_36 e).1, f check_70b7445c1a91_36.subject) :=
  ⟨recorded_iff check_70b7445c1a91_36 e, outcome_independent check_70b7445c1a91_36 e f⟩
example : tests check_70b7445c1a91_36 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《北京市公共文化服务保障条例》
https://flk.npc.gov.cn/detail?id=ff8081818364d9f60183f41bbb253c81
原文节选
第三十九条（节选）　本市弘扬北京冬奥精神，发挥“双奥之城”独特优势，将北京奥运文化资源融入公共文化服务，利用奥运体育场馆等设施开展文化体育活动，提升公共文化服务能力和品质。
地方行动与政策成效分开记录
-/
def check_70b7445c1a91_39 : Rule :=
  ⟨"本市", ["弘扬"], "北京冬奥精神，发挥“双奥之城”独特优势，将北京奥运文化资源融入公共文化服务，利用奥运体育场馆等设施开展文化体育活动，提升公共文化服务能力和品质"⟩
theorem rule_70b7445c1a91_39 (e : Evidence) (f : String → Fact) :
    ((review check_70b7445c1a91_39 e).1 = .recorded ↔
      check_70b7445c1a91_39.verbs ≠ [] ∧ e.scope check_70b7445c1a91_39.context = .yes ∧
      e.sameSubject check_70b7445c1a91_39.subject = .yes ∧
      ∀ v ∈ check_70b7445c1a91_39.verbs, e.measure v check_70b7445c1a91_39.subject = .yes) ∧
    review check_70b7445c1a91_39 {e with outcome := f} = ((review check_70b7445c1a91_39 e).1, f check_70b7445c1a91_39.subject) :=
  ⟨recorded_iff check_70b7445c1a91_39 e, outcome_independent check_70b7445c1a91_39 e f⟩
example : tests check_70b7445c1a91_39 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《北京市公共文化服务保障条例》
https://flk.npc.gov.cn/detail?id=ff8081818364d9f60183f41bbb253c81
原文节选
第四十五条（节选）　本市促进公共文化服务与文化产业融合发展，发挥文化产业聚集优势，促进文化创意产品开发，打造文化创意、戏曲、电影、音乐、体育、卫生健康、旅游、设计等领域的活动品牌，培育北京特色文化精品，促进文化消费。
地方行动与政策成效分开记录
-/
def check_70b7445c1a91_45 : Rule :=
  ⟨"本市", ["促进"], "公共文化服务与文化产业融合发展，发挥文化产业聚集优势，促进文化创意产品开发，打造文化创意、戏曲、电影、音乐、体育、卫生健康、旅游、设计等领域的活动品牌，培育北京特色文化精品，促进文化消费"⟩
theorem rule_70b7445c1a91_45 (e : Evidence) (f : String → Fact) :
    ((review check_70b7445c1a91_45 e).1 = .recorded ↔
      check_70b7445c1a91_45.verbs ≠ [] ∧ e.scope check_70b7445c1a91_45.context = .yes ∧
      e.sameSubject check_70b7445c1a91_45.subject = .yes ∧
      ∀ v ∈ check_70b7445c1a91_45.verbs, e.measure v check_70b7445c1a91_45.subject = .yes) ∧
    review check_70b7445c1a91_45 {e with outcome := f} = ((review check_70b7445c1a91_45 e).1, f check_70b7445c1a91_45.subject) :=
  ⟨recorded_iff check_70b7445c1a91_45 e, outcome_independent check_70b7445c1a91_45 e f⟩
example : tests check_70b7445c1a91_45 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《北京市公共文化服务保障条例》
https://flk.npc.gov.cn/detail?id=ff8081818364d9f60183f41bbb253c81
原文节选
第五十三条（节选）　文化和旅游部门完善群众文艺扶持机制，加强群众文艺团队建设，推动以社会主义核心价值观为引领的群众文艺出精品、出品牌、出人才；
地方行动与政策成效分开记录
-/
def check_70b7445c1a91_53 : Rule :=
  ⟨"文化和旅游部门", ["完善"], "群众文艺扶持机制，加强群众文艺团队建设，推动以社会主义核心价值观为引领的群众文艺出精品、出品牌、出人才"⟩
theorem rule_70b7445c1a91_53 (e : Evidence) (f : String → Fact) :
    ((review check_70b7445c1a91_53 e).1 = .recorded ↔
      check_70b7445c1a91_53.verbs ≠ [] ∧ e.scope check_70b7445c1a91_53.context = .yes ∧
      e.sameSubject check_70b7445c1a91_53.subject = .yes ∧
      ∀ v ∈ check_70b7445c1a91_53.verbs, e.measure v check_70b7445c1a91_53.subject = .yes) ∧
    review check_70b7445c1a91_53 {e with outcome := f} = ((review check_70b7445c1a91_53 e).1, f check_70b7445c1a91_53.subject) :=
  ⟨recorded_iff check_70b7445c1a91_53 e, outcome_independent check_70b7445c1a91_53 e f⟩
example : tests check_70b7445c1a91_53 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《北京市公共文化服务保障条例》
https://flk.npc.gov.cn/detail?id=ff8081818364d9f60183f41bbb253c81
原文节选
第六十一条（节选）　本市设立公共文化服务专家咨询委员会，对公共文化服务体系建设提供政策建议、咨询评议、决策参考、理论指导和实践研究。
地方行动与政策成效分开记录
-/
def check_70b7445c1a91_61 : Rule :=
  ⟨"本市", ["设立"], "公共文化服务专家咨询委员会，对公共文化服务体系建设提供政策建议、咨询评议、决策参考、理论指导和实践研究"⟩
theorem rule_70b7445c1a91_61 (e : Evidence) (f : String → Fact) :
    ((review check_70b7445c1a91_61 e).1 = .recorded ↔
      check_70b7445c1a91_61.verbs ≠ [] ∧ e.scope check_70b7445c1a91_61.context = .yes ∧
      e.sameSubject check_70b7445c1a91_61.subject = .yes ∧
      ∀ v ∈ check_70b7445c1a91_61.verbs, e.measure v check_70b7445c1a91_61.subject = .yes) ∧
    review check_70b7445c1a91_61 {e with outcome := f} = ((review check_70b7445c1a91_61 e).1, f check_70b7445c1a91_61.subject) :=
  ⟨recorded_iff check_70b7445c1a91_61 e, outcome_independent check_70b7445c1a91_61 e f⟩
example : tests check_70b7445c1a91_61 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《北京市养老服务条例》
https://flk.npc.gov.cn/detail?id=ff8081819c46fcc5019c9de668027e6e
原文节选
第八条（节选）　本市促进多支柱养老保险体系建设，加强医疗保险和长期护理保险等社会保障制度对养老服务的支撑。
地方行动与政策成效分开记录
-/
def check_a5d1e412c3da_8 : Rule :=
  ⟨"本市", ["促进"], "多支柱养老保险体系建设，加强医疗保险和长期护理保险等社会保障制度对养老服务的支撑"⟩
theorem rule_a5d1e412c3da_8 (e : Evidence) (f : String → Fact) :
    ((review check_a5d1e412c3da_8 e).1 = .recorded ↔
      check_a5d1e412c3da_8.verbs ≠ [] ∧ e.scope check_a5d1e412c3da_8.context = .yes ∧
      e.sameSubject check_a5d1e412c3da_8.subject = .yes ∧
      ∀ v ∈ check_a5d1e412c3da_8.verbs, e.measure v check_a5d1e412c3da_8.subject = .yes) ∧
    review check_a5d1e412c3da_8 {e with outcome := f} = ((review check_a5d1e412c3da_8 e).1, f check_a5d1e412c3da_8.subject) :=
  ⟨recorded_iff check_a5d1e412c3da_8 e, outcome_independent check_a5d1e412c3da_8 e f⟩
example : tests check_a5d1e412c3da_8 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《北京市养老服务条例》
https://flk.npc.gov.cn/detail?id=ff8081819c46fcc5019c9de668027e6e
原文节选
第十条（节选）　本市建立健全区养老服务指导中心、街道（乡镇）养老服务中心（以下简称养老服务中心）、社区（村）养老服务站（以下简称养老服务站）三级养老服务网络；
地方行动与政策成效分开记录
-/
def check_a5d1e412c3da_10 : Rule :=
  ⟨"本市", ["建立健全"], "区养老服务指导中心、街道（乡镇）养老服务中心（以下简称养老服务中心）、社区（村）养老服务站（以下简称养老服务站）三级养老服务网络"⟩
theorem rule_a5d1e412c3da_10 (e : Evidence) (f : String → Fact) :
    ((review check_a5d1e412c3da_10 e).1 = .recorded ↔
      check_a5d1e412c3da_10.verbs ≠ [] ∧ e.scope check_a5d1e412c3da_10.context = .yes ∧
      e.sameSubject check_a5d1e412c3da_10.subject = .yes ∧
      ∀ v ∈ check_a5d1e412c3da_10.verbs, e.measure v check_a5d1e412c3da_10.subject = .yes) ∧
    review check_a5d1e412c3da_10 {e with outcome := f} = ((review check_a5d1e412c3da_10 e).1, f check_a5d1e412c3da_10.subject) :=
  ⟨recorded_iff check_a5d1e412c3da_10 e, outcome_independent check_a5d1e412c3da_10 e f⟩
example : tests check_a5d1e412c3da_10 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《北京市养老服务条例》
https://flk.npc.gov.cn/detail?id=ff8081819c46fcc5019c9de668027e6e
原文节选
第十六条（节选）　本市促进老年人医疗保险和养老补贴异地结算、老年人能力综合评估结果互认等机制建设，加强与天津市、河北省的养老服务协同和资源对接，提升跨区域养老服务的可及性、便利性。
地方行动与政策成效分开记录
-/
def check_a5d1e412c3da_16 : Rule :=
  ⟨"本市", ["促进"], "老年人医疗保险和养老补贴异地结算、老年人能力综合评估结果互认等机制建设，加强与天津市、河北省的养老服务协同和资源对接，提升跨区域养老服务的可及性、便利性"⟩
theorem rule_a5d1e412c3da_16 (e : Evidence) (f : String → Fact) :
    ((review check_a5d1e412c3da_16 e).1 = .recorded ↔
      check_a5d1e412c3da_16.verbs ≠ [] ∧ e.scope check_a5d1e412c3da_16.context = .yes ∧
      e.sameSubject check_a5d1e412c3da_16.subject = .yes ∧
      ∀ v ∈ check_a5d1e412c3da_16.verbs, e.measure v check_a5d1e412c3da_16.subject = .yes) ∧
    review check_a5d1e412c3da_16 {e with outcome := f} = ((review check_a5d1e412c3da_16 e).1, f check_a5d1e412c3da_16.subject) :=
  ⟨recorded_iff check_a5d1e412c3da_16 e, outcome_independent check_a5d1e412c3da_16 e f⟩
example : tests check_a5d1e412c3da_16 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《北京市可再生能源开发利用条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01965610cc093f7d
原文节选
第三十一条（节选）　本市鼓励和支持开展可再生能源领域基础性、关键性和前沿性的技术、装备及相关新材料的研究、开发、示范和推广应用，鼓励、引导社会资金投入可再生能源科技创新。
同一事项的两项地方行动记录
-/
def check_b70f2588d1a3_31 : Rule :=
  ⟨"本市", ["鼓励", "支持"], "开展可再生能源领域基础性、关键性和前沿性的技术、装备及相关新材料的研究、开发、示范和推广应用，鼓励、引导社会资金投入可再生能源科技创新"⟩
theorem rule_b70f2588d1a3_31 (e : Evidence) (f : String → Fact) :
    ((review check_b70f2588d1a3_31 e).1 = .recorded ↔
      check_b70f2588d1a3_31.verbs ≠ [] ∧ e.scope check_b70f2588d1a3_31.context = .yes ∧
      e.sameSubject check_b70f2588d1a3_31.subject = .yes ∧
      ∀ v ∈ check_b70f2588d1a3_31.verbs, e.measure v check_b70f2588d1a3_31.subject = .yes) ∧
    review check_b70f2588d1a3_31 {e with outcome := f} = ((review check_b70f2588d1a3_31 e).1, f check_b70f2588d1a3_31.subject) :=
  ⟨recorded_iff check_b70f2588d1a3_31 e, outcome_independent check_b70f2588d1a3_31 e f⟩
example : tests check_b70f2588d1a3_31 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .gap, .gap, .pending, .pending] := by rfl

/- 《北京市司法鉴定管理条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f88017857988174748d
原文节选
第六条（节选）　司法鉴定行业协会实行自律管理，组织业务培训和交流，制定行业规范，建立健全行业投诉处理和纠纷调解机制，监督、指导会员遵守执业纪律和职业道德，开展鉴定质量评查、信用评估和行业惩戒，维护会员合法权益。
地方行动与政策成效分开记录
-/
def check_366595abd7c7_6 : Rule :=
  ⟨"司法鉴定行业协会", ["实行"], "自律管理，组织业务培训和交流，制定行业规范，建立健全行业投诉处理和纠纷调解机制，监督、指导会员遵守执业纪律和职业道德，开展鉴定质量评查、信用评估和行业惩戒，维护会员合法权益"⟩
theorem rule_366595abd7c7_6 (e : Evidence) (f : String → Fact) :
    ((review check_366595abd7c7_6 e).1 = .recorded ↔
      check_366595abd7c7_6.verbs ≠ [] ∧ e.scope check_366595abd7c7_6.context = .yes ∧
      e.sameSubject check_366595abd7c7_6.subject = .yes ∧
      ∀ v ∈ check_366595abd7c7_6.verbs, e.measure v check_366595abd7c7_6.subject = .yes) ∧
    review check_366595abd7c7_6 {e with outcome := f} = ((review check_366595abd7c7_6 e).1, f check_366595abd7c7_6.subject) :=
  ⟨recorded_iff check_366595abd7c7_6 e, outcome_independent check_366595abd7c7_6 e f⟩
example : tests check_366595abd7c7_6 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《北京市国际交往语言环境建设条例》
https://flk.npc.gov.cn/detail?id=ff8081817d9e2664017db81482cd49eb
原文节选
第十二条（节选）　市卫生健康部门逐步完善预约挂号统一平台的外语服务功能，发布外语导医信息，提供外语预约挂号服务；
地方行动与政策成效分开记录
-/
def check_e7e0c051a5c6_12 : Rule :=
  ⟨"市卫生健康部门逐步", ["完善"], "预约挂号统一平台的外语服务功能，发布外语导医信息，提供外语预约挂号服务"⟩
theorem rule_e7e0c051a5c6_12 (e : Evidence) (f : String → Fact) :
    ((review check_e7e0c051a5c6_12 e).1 = .recorded ↔
      check_e7e0c051a5c6_12.verbs ≠ [] ∧ e.scope check_e7e0c051a5c6_12.context = .yes ∧
      e.sameSubject check_e7e0c051a5c6_12.subject = .yes ∧
      ∀ v ∈ check_e7e0c051a5c6_12.verbs, e.measure v check_e7e0c051a5c6_12.subject = .yes) ∧
    review check_e7e0c051a5c6_12 {e with outcome := f} = ((review check_e7e0c051a5c6_12 e).1, f check_e7e0c051a5c6_12.subject) :=
  ⟨recorded_iff check_e7e0c051a5c6_12 e, outcome_independent check_e7e0c051a5c6_12 e f⟩
example : tests check_e7e0c051a5c6_12 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《北京市地方金融监督管理条例》
https://flk.npc.gov.cn/detail?id=ff808181791b839c017964ab103e50f5
原文节选
第九条（节选）　本市鼓励规范金融创新，推进金融科技创新，协同中央金融管理部门开展金融科技创新监管试点，加强金融科技与专业服务创新示范区建设，推动建设金融科技创新中心，支持现代信息技术在金融发展创新、地方金融监管中的应用，促进地方金融治理体系和治理能力现代化。
地方行动与政策成效分开记录
-/
def check_29dd9e4fd8af_9 : Rule :=
  ⟨"本市", ["鼓励"], "规范金融创新，推进金融科技创新，协同中央金融管理部门开展金融科技创新监管试点，加强金融科技与专业服务创新示范区建设，推动建设金融科技创新中心，支持现代信息技术在金融发展创新、地方金融监管中的应用，促进地方金融治理体系和治理能力现代化"⟩
theorem rule_29dd9e4fd8af_9 (e : Evidence) (f : String → Fact) :
    ((review check_29dd9e4fd8af_9 e).1 = .recorded ↔
      check_29dd9e4fd8af_9.verbs ≠ [] ∧ e.scope check_29dd9e4fd8af_9.context = .yes ∧
      e.sameSubject check_29dd9e4fd8af_9.subject = .yes ∧
      ∀ v ∈ check_29dd9e4fd8af_9.verbs, e.measure v check_29dd9e4fd8af_9.subject = .yes) ∧
    review check_29dd9e4fd8af_9 {e with outcome := f} = ((review check_29dd9e4fd8af_9 e).1, f check_29dd9e4fd8af_9.subject) :=
  ⟨recorded_iff check_29dd9e4fd8af_9 e, outcome_independent check_29dd9e4fd8af_9 e f⟩
example : tests check_29dd9e4fd8af_9 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《北京市外商投资条例》
https://flk.npc.gov.cn/detail?id=ff8081819014efb4019048ed7d6a549d
原文节选
第三条（节选）　本市全面落实对外开放基本国策，对接国际高标准经贸规则，深化商品和要素开放，扩大规则、规制、管理、标准等制度开放，建设市场化、法治化、国际化一流营商环境，实行高水平投资自由化便利化政策，为外商投资营造稳定、透明、可预期和公平竞争的市场环境。
地方行动与政策成效分开记录
-/
def check_2139762f0f55_3 : Rule :=
  ⟨"本市全面", ["落实"], "对外开放基本国策，对接国际高标准经贸规则，深化商品和要素开放，扩大规则、规制、管理、标准等制度开放，建设市场化、法治化、国际化一流营商环境，实行高水平投资自由化便利化政策，为外商投资营造稳定、透明、可预期和公平竞争的市场环境"⟩
theorem rule_2139762f0f55_3 (e : Evidence) (f : String → Fact) :
    ((review check_2139762f0f55_3 e).1 = .recorded ↔
      check_2139762f0f55_3.verbs ≠ [] ∧ e.scope check_2139762f0f55_3.context = .yes ∧
      e.sameSubject check_2139762f0f55_3.subject = .yes ∧
      ∀ v ∈ check_2139762f0f55_3.verbs, e.measure v check_2139762f0f55_3.subject = .yes) ∧
    review check_2139762f0f55_3 {e with outcome := f} = ((review check_2139762f0f55_3 e).1, f check_2139762f0f55_3.subject) :=
  ⟨recorded_iff check_2139762f0f55_3 e, outcome_independent check_2139762f0f55_3 e f⟩
example : tests check_2139762f0f55_3 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《北京市外商投资条例》
https://flk.npc.gov.cn/detail?id=ff8081819014efb4019048ed7d6a549d
原文节选
第六条（节选）　本市落实京津冀协同发展战略，强化协同创新，加强产业协作，共同优化营商环境，推进人才、科技等要素自由流动，鼓励外国投资者、外商投资企业在京津冀区域开展投资活动，推进京津冀区域外商投资创新链、产业链、供应链联动。
地方行动与政策成效分开记录
-/
def check_2139762f0f55_6 : Rule :=
  ⟨"本市", ["落实"], "京津冀协同发展战略，强化协同创新，加强产业协作，共同优化营商环境，推进人才、科技等要素自由流动，鼓励外国投资者、外商投资企业在京津冀区域开展投资活动，推进京津冀区域外商投资创新链、产业链、供应链联动"⟩
theorem rule_2139762f0f55_6 (e : Evidence) (f : String → Fact) :
    ((review check_2139762f0f55_6 e).1 = .recorded ↔
      check_2139762f0f55_6.verbs ≠ [] ∧ e.scope check_2139762f0f55_6.context = .yes ∧
      e.sameSubject check_2139762f0f55_6.subject = .yes ∧
      ∀ v ∈ check_2139762f0f55_6.verbs, e.measure v check_2139762f0f55_6.subject = .yes) ∧
    review check_2139762f0f55_6 {e with outcome := f} = ((review check_2139762f0f55_6 e).1, f check_2139762f0f55_6.subject) :=
  ⟨recorded_iff check_2139762f0f55_6 e, outcome_independent check_2139762f0f55_6 e f⟩
example : tests check_2139762f0f55_6 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《北京市大型群众性活动安全管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161286ccd862b2e
原文节选
第七条（节选）　鼓励与大型活动有关的行业协会加强行业自律和自我服务，制定行业规范和技术标准，开展安全教育和培训活动，指导其会员单位建立安全责任制度，履行安全职责。
地方行动与政策成效分开记录
-/
def check_6975d7e377d9_7 : Rule :=
  ⟨"鼓励与大型活动有关的行业协会", ["加强"], "行业自律和自我服务，制定行业规范和技术标准，开展安全教育和培训活动，指导其会员单位建立安全责任制度，履行安全职责"⟩
theorem rule_6975d7e377d9_7 (e : Evidence) (f : String → Fact) :
    ((review check_6975d7e377d9_7 e).1 = .recorded ↔
      check_6975d7e377d9_7.verbs ≠ [] ∧ e.scope check_6975d7e377d9_7.context = .yes ∧
      e.sameSubject check_6975d7e377d9_7.subject = .yes ∧
      ∀ v ∈ check_6975d7e377d9_7.verbs, e.measure v check_6975d7e377d9_7.subject = .yes) ∧
    review check_6975d7e377d9_7 {e with outcome := f} = ((review check_6975d7e377d9_7 e).1, f check_6975d7e377d9_7.subject) :=
  ⟨recorded_iff check_6975d7e377d9_7 e, outcome_independent check_6975d7e377d9_7 e f⟩
example : tests check_6975d7e377d9_7 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《北京市安全生产条例》
https://flk.npc.gov.cn/detail?id=ff80818190735063019125b7fad62cc2
原文节选
第十条（节选）　各级人民政府及其有关部门鼓励安全生产科学技术研究，支持安全生产先进适用技术、装备、工艺的推广应用和管理数字化、智能化转型，推进安全生产产业发展。
地方行动与政策成效分开记录
-/
def check_714a6aeecc12_10 : Rule :=
  ⟨"各级人民政府及其有关部门", ["鼓励"], "安全生产科学技术研究，支持安全生产先进适用技术、装备、工艺的推广应用和管理数字化、智能化转型，推进安全生产产业发展"⟩
theorem rule_714a6aeecc12_10 (e : Evidence) (f : String → Fact) :
    ((review check_714a6aeecc12_10 e).1 = .recorded ↔
      check_714a6aeecc12_10.verbs ≠ [] ∧ e.scope check_714a6aeecc12_10.context = .yes ∧
      e.sameSubject check_714a6aeecc12_10.subject = .yes ∧
      ∀ v ∈ check_714a6aeecc12_10.verbs, e.measure v check_714a6aeecc12_10.subject = .yes) ∧
    review check_714a6aeecc12_10 {e with outcome := f} = ((review check_714a6aeecc12_10 e).1, f check_714a6aeecc12_10.subject) :=
  ⟨recorded_iff check_714a6aeecc12_10 e, outcome_independent check_714a6aeecc12_10 e f⟩
example : tests check_714a6aeecc12_10 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《北京市安全生产条例》
https://flk.npc.gov.cn/detail?id=ff80818190735063019125b7fad62cc2
原文节选
第十一条（节选）　本市鼓励相关行业协会参与安全生产标准的制定，支持相关行业协会加强行业自律，对生产经营单位的安全生产工作进行指导，提供安全生产管理和技术咨询等服务，推广应用安全生产的先进技术，提升行业安全生产水平。
地方行动与政策成效分开记录
-/
def check_714a6aeecc12_11 : Rule :=
  ⟨"本市", ["鼓励"], "相关行业协会参与安全生产标准的制定，支持相关行业协会加强行业自律，对生产经营单位的安全生产工作进行指导，提供安全生产管理和技术咨询等服务，推广应用安全生产的先进技术，提升行业安全生产水平"⟩
theorem rule_714a6aeecc12_11 (e : Evidence) (f : String → Fact) :
    ((review check_714a6aeecc12_11 e).1 = .recorded ↔
      check_714a6aeecc12_11.verbs ≠ [] ∧ e.scope check_714a6aeecc12_11.context = .yes ∧
      e.sameSubject check_714a6aeecc12_11.subject = .yes ∧
      ∀ v ∈ check_714a6aeecc12_11.verbs, e.measure v check_714a6aeecc12_11.subject = .yes) ∧
    review check_714a6aeecc12_11 {e with outcome := f} = ((review check_714a6aeecc12_11 e).1, f check_714a6aeecc12_11.subject) :=
  ⟨recorded_iff check_714a6aeecc12_11 e, outcome_independent check_714a6aeecc12_11 e f⟩
example : tests check_714a6aeecc12_11 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《北京市实施《中华人民共和国残疾人保障法》办法》
https://flk.npc.gov.cn/detail?id=2c90e5bb6a291f86016b9d05f0ae2935
原文节选
第四十六条（节选）　本市建立对残疾人参加公共活动和接受公共服务的意外伤害保险制度。
地方行动与政策成效分开记录
-/
def check_d4c0b22ca88a_46 : Rule :=
  ⟨"本市", ["建立"], "对残疾人参加公共活动和接受公共服务的意外伤害保险制度"⟩
theorem rule_d4c0b22ca88a_46 (e : Evidence) (f : String → Fact) :
    ((review check_d4c0b22ca88a_46 e).1 = .recorded ↔
      check_d4c0b22ca88a_46.verbs ≠ [] ∧ e.scope check_d4c0b22ca88a_46.context = .yes ∧
      e.sameSubject check_d4c0b22ca88a_46.subject = .yes ∧
      ∀ v ∈ check_d4c0b22ca88a_46.verbs, e.measure v check_d4c0b22ca88a_46.subject = .yes) ∧
    review check_d4c0b22ca88a_46 {e with outcome := f} = ((review check_d4c0b22ca88a_46 e).1, f check_d4c0b22ca88a_46.subject) :=
  ⟨recorded_iff check_d4c0b22ca88a_46 e, outcome_independent check_d4c0b22ca88a_46 e f⟩
example : tests check_d4c0b22ca88a_46 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《北京市实施《中华人民共和国突发事件应对法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612811108e517d
原文节选
第十七条（节选）　本市建立突发事件风险管理体系，健全风险识别、评估、控制等风险管理制度和风险管理信息化系统，对可能发生的突发事件进行综合性评估，预防和减少突发事件的发生，最大限度地减轻突发事件的影响。
地方行动与政策成效分开记录
-/
def check_c747a087ce4a_17 : Rule :=
  ⟨"本市", ["建立"], "突发事件风险管理体系，健全风险识别、评估、控制等风险管理制度和风险管理信息化系统，对可能发生的突发事件进行综合性评估，预防和减少突发事件的发生，最大限度地减轻突发事件的影响"⟩
theorem rule_c747a087ce4a_17 (e : Evidence) (f : String → Fact) :
    ((review check_c747a087ce4a_17 e).1 = .recorded ↔
      check_c747a087ce4a_17.verbs ≠ [] ∧ e.scope check_c747a087ce4a_17.context = .yes ∧
      e.sameSubject check_c747a087ce4a_17.subject = .yes ∧
      ∀ v ∈ check_c747a087ce4a_17.verbs, e.measure v check_c747a087ce4a_17.subject = .yes) ∧
    review check_c747a087ce4a_17 {e with outcome := f} = ((review check_c747a087ce4a_17 e).1, f check_c747a087ce4a_17.subject) :=
  ⟨recorded_iff check_c747a087ce4a_17 e, outcome_independent check_c747a087ce4a_17 e f⟩
example : tests check_c747a087ce4a_17 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《北京市实施《中华人民共和国节约能源法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819f691a4a019f6e1d1ce6182e
原文节选
第三十九条（节选）　本市促进各种交通运输方式协调发展和有效衔接，优化交通运输结构，建设节能型综合交通运输体系；
地方行动与政策成效分开记录
-/
def check_5f0023bddd78_39 : Rule :=
  ⟨"本市", ["促进"], "各种交通运输方式协调发展和有效衔接，优化交通运输结构，建设节能型综合交通运输体系"⟩
theorem rule_5f0023bddd78_39 (e : Evidence) (f : String → Fact) :
    ((review check_5f0023bddd78_39 e).1 = .recorded ↔
      check_5f0023bddd78_39.verbs ≠ [] ∧ e.scope check_5f0023bddd78_39.context = .yes ∧
      e.sameSubject check_5f0023bddd78_39.subject = .yes ∧
      ∀ v ∈ check_5f0023bddd78_39.verbs, e.measure v check_5f0023bddd78_39.subject = .yes) ∧
    review check_5f0023bddd78_39 {e with outcome := f} = ((review check_5f0023bddd78_39 e).1, f check_5f0023bddd78_39.subject) :=
  ⟨recorded_iff check_5f0023bddd78_39 e, outcome_independent check_5f0023bddd78_39 e f⟩
example : tests check_5f0023bddd78_39 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《北京市志愿服务促进条例》
https://flk.npc.gov.cn/detail?id=ff80808176f4de080176fe7dfacb0b88
原文节选
第三条（节选）　本市坚持党对志愿服务工作的领导，发挥共产党员、共青团员在志愿服务活动中的先锋模范作用，健全志愿服务体系，大力推动志愿服务事业制度化、常态化发展，支持志愿者、志愿服务组织、志愿服务工作者广泛开展志愿服务活动，促进首都精神文明建设和社会治理创新，满足人民群众日益增长的社会服务需求。
地方行动与政策成效分开记录
-/
def check_1c2eccfbe339_3 : Rule :=
  ⟨"本市", ["坚持"], "党对志愿服务工作的领导，发挥共产党员、共青团员在志愿服务活动中的先锋模范作用，健全志愿服务体系，大力推动志愿服务事业制度化、常态化发展，支持志愿者、志愿服务组织、志愿服务工作者广泛开展志愿服务活动，促进首都精神文明建设和社会治理创新，满足人民群众日益增长的社会服务需求"⟩
theorem rule_1c2eccfbe339_3 (e : Evidence) (f : String → Fact) :
    ((review check_1c2eccfbe339_3 e).1 = .recorded ↔
      check_1c2eccfbe339_3.verbs ≠ [] ∧ e.scope check_1c2eccfbe339_3.context = .yes ∧
      e.sameSubject check_1c2eccfbe339_3.subject = .yes ∧
      ∀ v ∈ check_1c2eccfbe339_3.verbs, e.measure v check_1c2eccfbe339_3.subject = .yes) ∧
    review check_1c2eccfbe339_3 {e with outcome := f} = ((review check_1c2eccfbe339_3 e).1, f check_1c2eccfbe339_3.subject) :=
  ⟨recorded_iff check_1c2eccfbe339_3 e, outcome_independent check_1c2eccfbe339_3 e f⟩
example : tests check_1c2eccfbe339_3 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《北京市志愿服务促进条例》
https://flk.npc.gov.cn/detail?id=ff80808176f4de080176fe7dfacb0b88
原文节选
第二十二条（节选）　本市推动基层服务群众的志愿服务平台建设，依托新时代文明实践中心、志愿服务站等形式，完善社区志愿服务供需对接、组织、服务、保障等工作机制。
地方行动与政策成效分开记录
-/
def check_1c2eccfbe339_22 : Rule :=
  ⟨"本市", ["推动"], "基层服务群众的志愿服务平台建设，依托新时代文明实践中心、志愿服务站等形式，完善社区志愿服务供需对接、组织、服务、保障等工作机制"⟩
theorem rule_1c2eccfbe339_22 (e : Evidence) (f : String → Fact) :
    ((review check_1c2eccfbe339_22 e).1 = .recorded ↔
      check_1c2eccfbe339_22.verbs ≠ [] ∧ e.scope check_1c2eccfbe339_22.context = .yes ∧
      e.sameSubject check_1c2eccfbe339_22.subject = .yes ∧
      ∀ v ∈ check_1c2eccfbe339_22.verbs, e.measure v check_1c2eccfbe339_22.subject = .yes) ∧
    review check_1c2eccfbe339_22 {e with outcome := f} = ((review check_1c2eccfbe339_22 e).1, f check_1c2eccfbe339_22.subject) :=
  ⟨recorded_iff check_1c2eccfbe339_22 e, outcome_independent check_1c2eccfbe339_22 e f⟩
example : tests check_1c2eccfbe339_22 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《北京市志愿服务促进条例》
https://flk.npc.gov.cn/detail?id=ff80808176f4de080176fe7dfacb0b88
原文节选
第三十二条（节选）　本市设立志愿服务基金会。
地方行动与政策成效分开记录
-/
def check_1c2eccfbe339_32 : Rule :=
  ⟨"本市", ["设立"], "志愿服务基金会"⟩
theorem rule_1c2eccfbe339_32 (e : Evidence) (f : String → Fact) :
    ((review check_1c2eccfbe339_32 e).1 = .recorded ↔
      check_1c2eccfbe339_32.verbs ≠ [] ∧ e.scope check_1c2eccfbe339_32.context = .yes ∧
      e.sameSubject check_1c2eccfbe339_32.subject = .yes ∧
      ∀ v ∈ check_1c2eccfbe339_32.verbs, e.measure v check_1c2eccfbe339_32.subject = .yes) ∧
    review check_1c2eccfbe339_32 {e with outcome := f} = ((review check_1c2eccfbe339_32 e).1, f check_1c2eccfbe339_32.subject) :=
  ⟨recorded_iff check_1c2eccfbe339_32 e, outcome_independent check_1c2eccfbe339_32 e f⟩
example : tests check_1c2eccfbe339_32 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《北京市户外广告设施、牌匾标识和标语宣传品设置管理条例》
https://flk.npc.gov.cn/detail?id=ff80818179f5d2480179f9e115c00295
原文节选
第四十条（节选）　引导和支持户外广告设施、固定式牌匾标识和标语宣传品的所有人与相关的载体所有人或者管理人购买商业保险。
同一事项的两项地方行动记录
-/
def check_a7be32fafc73_40 : Rule :=
  ⟨"本分句适用的主体和语境，由原条文核定", ["引导", "支持"], "户外广告设施、固定式牌匾标识和标语宣传品的所有人与相关的载体所有人或者管理人购买商业保险"⟩
theorem rule_a7be32fafc73_40 (e : Evidence) (f : String → Fact) :
    ((review check_a7be32fafc73_40 e).1 = .recorded ↔
      check_a7be32fafc73_40.verbs ≠ [] ∧ e.scope check_a7be32fafc73_40.context = .yes ∧
      e.sameSubject check_a7be32fafc73_40.subject = .yes ∧
      ∀ v ∈ check_a7be32fafc73_40.verbs, e.measure v check_a7be32fafc73_40.subject = .yes) ∧
    review check_a7be32fafc73_40 {e with outcome := f} = ((review check_a7be32fafc73_40 e).1, f check_a7be32fafc73_40.subject) :=
  ⟨recorded_iff check_a7be32fafc73_40 e, outcome_independent check_a7be32fafc73_40 e f⟩
example : tests check_a7be32fafc73_40 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .gap, .gap, .pending, .pending] := by rfl

/- 《北京市接诉即办工作条例》
https://flk.npc.gov.cn/detail?id=ff8081817c79349c017c8323dd86381e
原文节选
第二十一条（节选）　本市推进京津冀市民服务热线联动和政务服务、便民服务网上通办，对本市异地养老、医疗报销、交通出行等与群众生活密切相关的诉求提供服务。
地方行动与政策成效分开记录
-/
def check_d0b8878945dc_21 : Rule :=
  ⟨"本市", ["推进"], "京津冀市民服务热线联动和政务服务、便民服务网上通办，对本市异地养老、医疗报销、交通出行等与群众生活密切相关的诉求提供服务"⟩
theorem rule_d0b8878945dc_21 (e : Evidence) (f : String → Fact) :
    ((review check_d0b8878945dc_21 e).1 = .recorded ↔
      check_d0b8878945dc_21.verbs ≠ [] ∧ e.scope check_d0b8878945dc_21.context = .yes ∧
      e.sameSubject check_d0b8878945dc_21.subject = .yes ∧
      ∀ v ∈ check_d0b8878945dc_21.verbs, e.measure v check_d0b8878945dc_21.subject = .yes) ∧
    review check_d0b8878945dc_21 {e with outcome := f} = ((review check_d0b8878945dc_21 e).1, f check_d0b8878945dc_21.subject) :=
  ⟨recorded_iff check_d0b8878945dc_21 e, outcome_independent check_d0b8878945dc_21 e f⟩
example : tests check_d0b8878945dc_21 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《北京市数字经济促进条例》
https://flk.npc.gov.cn/detail?id=ff808181862eda2a018634fb58021e67
原文节选
第十五条（节选）　本市加强数据资源安全保护和开发利用，促进公共数据开放共享，加快数据要素市场培育，推动数据要素有序流动，提高数据要素配置效率，探索建立数据要素收益分配机制。
地方行动与政策成效分开记录
-/
def check_38d40b066a52_15 : Rule :=
  ⟨"本市", ["加强"], "数据资源安全保护和开发利用，促进公共数据开放共享，加快数据要素市场培育，推动数据要素有序流动，提高数据要素配置效率，探索建立数据要素收益分配机制"⟩
theorem rule_38d40b066a52_15 (e : Evidence) (f : String → Fact) :
    ((review check_38d40b066a52_15 e).1 = .recorded ↔
      check_38d40b066a52_15.verbs ≠ [] ∧ e.scope check_38d40b066a52_15.context = .yes ∧
      e.sameSubject check_38d40b066a52_15.subject = .yes ∧
      ∀ v ∈ check_38d40b066a52_15.verbs, e.measure v check_38d40b066a52_15.subject = .yes) ∧
    review check_38d40b066a52_15 {e with outcome := f} = ((review check_38d40b066a52_15 e).1, f check_38d40b066a52_15.subject) :=
  ⟨recorded_iff check_38d40b066a52_15 e, outcome_independent check_38d40b066a52_15 e f⟩
example : tests check_38d40b066a52_15 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《北京市数字经济促进条例》
https://flk.npc.gov.cn/detail?id=ff808181862eda2a018634fb58021e67
原文节选
第三十条（节选）　支持农业、制造业、建筑、能源、金融、医疗、教育、流通等产业领域互联网发展，推进产业数字化转型升级，支持产业互联网平台整合产业资源，提供远程协作、在线设计、线上营销、供应链金融等创新服务，建立健全安全保障体系和产业生态。
地方行动与政策成效分开记录
-/
def check_38d40b066a52_30 : Rule :=
  ⟨"本分句适用的主体和语境，由原条文核定", ["支持"], "农业、制造业、建筑、能源、金融、医疗、教育、流通等产业领域互联网发展，推进产业数字化转型升级，支持产业互联网平台整合产业资源，提供远程协作、在线设计、线上营销、供应链金融等创新服务，建立健全安全保障体系和产业生态"⟩
theorem rule_38d40b066a52_30 (e : Evidence) (f : String → Fact) :
    ((review check_38d40b066a52_30 e).1 = .recorded ↔
      check_38d40b066a52_30.verbs ≠ [] ∧ e.scope check_38d40b066a52_30.context = .yes ∧
      e.sameSubject check_38d40b066a52_30.subject = .yes ∧
      ∀ v ∈ check_38d40b066a52_30.verbs, e.measure v check_38d40b066a52_30.subject = .yes) ∧
    review check_38d40b066a52_30 {e with outcome := f} = ((review check_38d40b066a52_30 e).1, f check_38d40b066a52_30.subject) :=
  ⟨recorded_iff check_38d40b066a52_30 e, outcome_independent check_38d40b066a52_30 e f⟩
example : tests check_38d40b066a52_30 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《北京市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8080817217c6df01722ae016140866
原文节选
第三十九条（节选）　本市坚持开展爱国卫生运动，改善人居环境，完善公共卫生设施，倡导良好饮食习惯，维护社会心理健康，提高公民的文明卫生素质。
地方行动与政策成效分开记录
-/
def check_f169fc7964b5_39 : Rule :=
  ⟨"本市", ["坚持"], "开展爱国卫生运动，改善人居环境，完善公共卫生设施，倡导良好饮食习惯，维护社会心理健康，提高公民的文明卫生素质"⟩
theorem rule_f169fc7964b5_39 (e : Evidence) (f : String → Fact) :
    ((review check_f169fc7964b5_39 e).1 = .recorded ↔
      check_f169fc7964b5_39.verbs ≠ [] ∧ e.scope check_f169fc7964b5_39.context = .yes ∧
      e.sameSubject check_f169fc7964b5_39.subject = .yes ∧
      ∀ v ∈ check_f169fc7964b5_39.verbs, e.measure v check_f169fc7964b5_39.subject = .yes) ∧
    review check_f169fc7964b5_39 {e with outcome := f} = ((review check_f169fc7964b5_39 e).1, f check_f169fc7964b5_39.subject) :=
  ⟨recorded_iff check_f169fc7964b5_39 e, outcome_independent check_f169fc7964b5_39 e f⟩
example : tests check_f169fc7964b5_39 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《北京市无障碍环境建设条例》
https://flk.npc.gov.cn/detail?id=ff8081817c79349c017c832a646e3831
原文节选
第二十八条（节选）　本市加强突发事件中对残疾人、老年人等社会成员的保护；
地方行动与政策成效分开记录
-/
def check_79c697495497_28 : Rule :=
  ⟨"本市", ["加强"], "突发事件中对残疾人、老年人等社会成员的保护"⟩
theorem rule_79c697495497_28 (e : Evidence) (f : String → Fact) :
    ((review check_79c697495497_28 e).1 = .recorded ↔
      check_79c697495497_28.verbs ≠ [] ∧ e.scope check_79c697495497_28.context = .yes ∧
      e.sameSubject check_79c697495497_28.subject = .yes ∧
      ∀ v ∈ check_79c697495497_28.verbs, e.measure v check_79c697495497_28.subject = .yes) ∧
    review check_79c697495497_28 {e with outcome := f} = ((review check_79c697495497_28 e).1, f check_79c697495497_28.subject) :=
  ⟨recorded_iff check_79c697495497_28 e, outcome_independent check_79c697495497_28 e f⟩
example : tests check_79c697495497_28 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《北京市无障碍环境建设条例》
https://flk.npc.gov.cn/detail?id=ff8081817c79349c017c832a646e3831
原文节选
第三十条（节选）　本市加大对读屏软件、阅读终端等视觉无障碍设备，语音转文字软件、语音识别系统、实时字幕等听觉无障碍设备以及可穿戴、便携式监测监护等无障碍终端设备研发的投入，培育无障碍终端设备制造产业，支持残健融合型无障碍智能终端产品的生产。
地方行动与政策成效分开记录
-/
def check_79c697495497_30 : Rule :=
  ⟨"本市", ["加大"], "对读屏软件、阅读终端等视觉无障碍设备，语音转文字软件、语音识别系统、实时字幕等听觉无障碍设备以及可穿戴、便携式监测监护等无障碍终端设备研发的投入，培育无障碍终端设备制造产业，支持残健融合型无障碍智能终端产品的生产"⟩
theorem rule_79c697495497_30 (e : Evidence) (f : String → Fact) :
    ((review check_79c697495497_30 e).1 = .recorded ↔
      check_79c697495497_30.verbs ≠ [] ∧ e.scope check_79c697495497_30.context = .yes ∧
      e.sameSubject check_79c697495497_30.subject = .yes ∧
      ∀ v ∈ check_79c697495497_30.verbs, e.measure v check_79c697495497_30.subject = .yes) ∧
    review check_79c697495497_30 {e with outcome := f} = ((review check_79c697495497_30 e).1, f check_79c697495497_30.subject) :=
  ⟨recorded_iff check_79c697495497_30 e, outcome_independent check_79c697495497_30 e f⟩
example : tests check_79c697495497_30 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《北京市永定河保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ae8b25b019aedbbd0a63cf5
原文节选
第八条（节选）　本市统筹推进永定河保护和流域经济社会发展，合理确定产业布局和业态类型，因地制宜发展特色产业，探索生态产品价值实现路径，促进流域绿色发展。
地方行动与政策成效分开记录
-/
def check_a1d28a3cc3d7_8 : Rule :=
  ⟨"本市", ["统筹"], "推进永定河保护和流域经济社会发展，合理确定产业布局和业态类型，因地制宜发展特色产业，探索生态产品价值实现路径，促进流域绿色发展"⟩
theorem rule_a1d28a3cc3d7_8 (e : Evidence) (f : String → Fact) :
    ((review check_a1d28a3cc3d7_8 e).1 = .recorded ↔
      check_a1d28a3cc3d7_8.verbs ≠ [] ∧ e.scope check_a1d28a3cc3d7_8.context = .yes ∧
      e.sameSubject check_a1d28a3cc3d7_8.subject = .yes ∧
      ∀ v ∈ check_a1d28a3cc3d7_8.verbs, e.measure v check_a1d28a3cc3d7_8.subject = .yes) ∧
    review check_a1d28a3cc3d7_8 {e with outcome := f} = ((review check_a1d28a3cc3d7_8 e).1, f check_a1d28a3cc3d7_8.subject) :=
  ⟨recorded_iff check_a1d28a3cc3d7_8 e, outcome_independent check_a1d28a3cc3d7_8 e f⟩
example : tests check_a1d28a3cc3d7_8 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《北京市永定河保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ae8b25b019aedbbd0a63cf5
原文节选
第九条（节选）　本市强化永定河保护科技创新支撑与引领，支持相关科学技术研发和推广应用，推进雨情水情监测预警体系和数字孪生河流建设，运用现代信息技术提升流域治理管理数字化、智能化水平。
地方行动与政策成效分开记录
-/
def check_a1d28a3cc3d7_9 : Rule :=
  ⟨"本市", ["强化"], "永定河保护科技创新支撑与引领，支持相关科学技术研发和推广应用，推进雨情水情监测预警体系和数字孪生河流建设，运用现代信息技术提升流域治理管理数字化、智能化水平"⟩
theorem rule_a1d28a3cc3d7_9 (e : Evidence) (f : String → Fact) :
    ((review check_a1d28a3cc3d7_9 e).1 = .recorded ↔
      check_a1d28a3cc3d7_9.verbs ≠ [] ∧ e.scope check_a1d28a3cc3d7_9.context = .yes ∧
      e.sameSubject check_a1d28a3cc3d7_9.subject = .yes ∧
      ∀ v ∈ check_a1d28a3cc3d7_9.verbs, e.measure v check_a1d28a3cc3d7_9.subject = .yes) ∧
    review check_a1d28a3cc3d7_9 {e with outcome := f} = ((review check_a1d28a3cc3d7_9 e).1, f check_a1d28a3cc3d7_9.subject) :=
  ⟨recorded_iff check_a1d28a3cc3d7_9 e, outcome_independent check_a1d28a3cc3d7_9 e f⟩
example : tests check_a1d28a3cc3d7_9 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《北京市消防条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760196561690e44c66
原文节选
第九条（节选）　本市鼓励有关企业、事业单位、科研机构开展消防科学技术研究和创新，鼓励消防组织运用先进科技成果提升灭火救援能力。
地方行动与政策成效分开记录
-/
def check_e9ae54ac125c_9 : Rule :=
  ⟨"本市", ["鼓励"], "有关企业、事业单位、科研机构开展消防科学技术研究和创新，鼓励消防组织运用先进科技成果提升灭火救援能力"⟩
theorem rule_e9ae54ac125c_9 (e : Evidence) (f : String → Fact) :
    ((review check_e9ae54ac125c_9 e).1 = .recorded ↔
      check_e9ae54ac125c_9.verbs ≠ [] ∧ e.scope check_e9ae54ac125c_9.context = .yes ∧
      e.sameSubject check_e9ae54ac125c_9.subject = .yes ∧
      ∀ v ∈ check_e9ae54ac125c_9.verbs, e.measure v check_e9ae54ac125c_9.subject = .yes) ∧
    review check_e9ae54ac125c_9 {e with outcome := f} = ((review check_e9ae54ac125c_9 e).1, f check_e9ae54ac125c_9.subject) :=
  ⟨recorded_iff check_e9ae54ac125c_9 e, outcome_independent check_e9ae54ac125c_9 e f⟩
example : tests check_e9ae54ac125c_9 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《北京市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818e750bc6018ef52824412e07
原文节选
第三条（节选）　建立健全社区党组织领导下居民委员会、村民委员会、业主委员会或者物业管理委员会、业主、物业服务人等共同参与的治理架构。
地方行动与政策成效分开记录
-/
def check_f6387d871123_3 : Rule :=
  ⟨"本分句适用的主体和语境，由原条文核定", ["建立健全"], "社区党组织领导下居民委员会、村民委员会、业主委员会或者物业管理委员会、业主、物业服务人等共同参与的治理架构"⟩
theorem rule_f6387d871123_3 (e : Evidence) (f : String → Fact) :
    ((review check_f6387d871123_3 e).1 = .recorded ↔
      check_f6387d871123_3.verbs ≠ [] ∧ e.scope check_f6387d871123_3.context = .yes ∧
      e.sameSubject check_f6387d871123_3.subject = .yes ∧
      ∀ v ∈ check_f6387d871123_3.verbs, e.measure v check_f6387d871123_3.subject = .yes) ∧
    review check_f6387d871123_3 {e with outcome := f} = ((review check_f6387d871123_3 e).1, f check_f6387d871123_3.subject) :=
  ⟨recorded_iff check_f6387d871123_3 e, outcome_independent check_f6387d871123_3 e f⟩
example : tests check_f6387d871123_3 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《北京市献血条例》
https://flk.npc.gov.cn/detail?id=ff8081817db1b755017dbbd1aa8b1a74
原文节选
第四条（节选）　本市鼓励自愿无偿献血行为，倡导全社会尊重、关爱献血者，树立献血光荣、传递爱心、互助互爱的良好社会风尚。
地方行动与政策成效分开记录
-/
def check_04091771d681_4 : Rule :=
  ⟨"本市", ["鼓励"], "自愿无偿献血行为，倡导全社会尊重、关爱献血者，树立献血光荣、传递爱心、互助互爱的良好社会风尚"⟩
theorem rule_04091771d681_4 (e : Evidence) (f : String → Fact) :
    ((review check_04091771d681_4 e).1 = .recorded ↔
      check_04091771d681_4.verbs ≠ [] ∧ e.scope check_04091771d681_4.context = .yes ∧
      e.sameSubject check_04091771d681_4.subject = .yes ∧
      ∀ v ∈ check_04091771d681_4.verbs, e.measure v check_04091771d681_4.subject = .yes) ∧
    review check_04091771d681_4 {e with outcome := f} = ((review check_04091771d681_4 e).1, f check_04091771d681_4.subject) :=
  ⟨recorded_iff check_04091771d681_4 e, outcome_independent check_04091771d681_4 e f⟩
example : tests check_04091771d681_4 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《北京市献血条例》
https://flk.npc.gov.cn/detail?id=ff8081817db1b755017dbbd1aa8b1a74
原文节选
第五条（节选）　提倡十八周岁至五十五周岁的健康个人自愿献血；
地方行动与政策成效分开记录
-/
def check_04091771d681_5 : Rule :=
  ⟨"本分句适用的主体和语境，由原条文核定", ["提倡"], "十八周岁至五十五周岁的健康个人自愿献血"⟩
theorem rule_04091771d681_5 (e : Evidence) (f : String → Fact) :
    ((review check_04091771d681_5 e).1 = .recorded ↔
      check_04091771d681_5.verbs ≠ [] ∧ e.scope check_04091771d681_5.context = .yes ∧
      e.sameSubject check_04091771d681_5.subject = .yes ∧
      ∀ v ∈ check_04091771d681_5.verbs, e.measure v check_04091771d681_5.subject = .yes) ∧
    review check_04091771d681_5 {e with outcome := f} = ((review check_04091771d681_5 e).1, f check_04091771d681_5.subject) :=
  ⟨recorded_iff check_04091771d681_5 e, outcome_independent check_04091771d681_5 e f⟩
example : tests check_04091771d681_5 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《北京市知识产权保护条例》
https://flk.npc.gov.cn/detail?id=ff8081817fd9834101801b5771cb069e
原文节选
第九条（节选）　本市加强京津冀知识产权保护区域合作，开展案件线索移送、调查取证、协助执行、联合执法等工作，共享专家智库、服务机构等资源，推动信息互通、执法互助、监督互动、经验互鉴；
地方行动与政策成效分开记录
-/
def check_37cf4ece56e5_9 : Rule :=
  ⟨"本市", ["加强"], "京津冀知识产权保护区域合作，开展案件线索移送、调查取证、协助执行、联合执法等工作，共享专家智库、服务机构等资源，推动信息互通、执法互助、监督互动、经验互鉴"⟩
theorem rule_37cf4ece56e5_9 (e : Evidence) (f : String → Fact) :
    ((review check_37cf4ece56e5_9 e).1 = .recorded ↔
      check_37cf4ece56e5_9.verbs ≠ [] ∧ e.scope check_37cf4ece56e5_9.context = .yes ∧
      e.sameSubject check_37cf4ece56e5_9.subject = .yes ∧
      ∀ v ∈ check_37cf4ece56e5_9.verbs, e.measure v check_37cf4ece56e5_9.subject = .yes) ∧
    review check_37cf4ece56e5_9 {e with outcome := f} = ((review check_37cf4ece56e5_9 e).1, f check_37cf4ece56e5_9.subject) :=
  ⟨recorded_iff check_37cf4ece56e5_9 e, outcome_independent check_37cf4ece56e5_9 e f⟩
example : tests check_37cf4ece56e5_9 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《北京市知识产权保护条例》
https://flk.npc.gov.cn/detail?id=ff8081817fd9834101801b5771cb069e
原文节选
第二十七条（节选）　本市建立健全知识产权行政保护和司法保护衔接机制，推动知识产权保护管理部门与人民法院、人民检察院、公安机关之间开展知识产权案件移送、线索通报、信息共享。
地方行动与政策成效分开记录
-/
def check_37cf4ece56e5_27 : Rule :=
  ⟨"本市", ["建立健全"], "知识产权行政保护和司法保护衔接机制，推动知识产权保护管理部门与人民法院、人民检察院、公安机关之间开展知识产权案件移送、线索通报、信息共享"⟩
theorem rule_37cf4ece56e5_27 (e : Evidence) (f : String → Fact) :
    ((review check_37cf4ece56e5_27 e).1 = .recorded ↔
      check_37cf4ece56e5_27.verbs ≠ [] ∧ e.scope check_37cf4ece56e5_27.context = .yes ∧
      e.sameSubject check_37cf4ece56e5_27.subject = .yes ∧
      ∀ v ∈ check_37cf4ece56e5_27.verbs, e.measure v check_37cf4ece56e5_27.subject = .yes) ∧
    review check_37cf4ece56e5_27 {e with outcome := f} = ((review check_37cf4ece56e5_27 e).1, f check_37cf4ece56e5_27.subject) :=
  ⟨recorded_iff check_37cf4ece56e5_27 e, outcome_independent check_37cf4ece56e5_27 e f⟩
example : tests check_37cf4ece56e5_27 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《北京市突发公共卫生事件应急条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f880178685f400b1830
原文节选
第十条（节选）　本市推动京津冀突发公共卫生事件应急区域合作，联合开展应急演练，实行信息共享、应急资源合作、应急物资生产联合保障、重大应急策略和措施联动。
地方行动与政策成效分开记录
-/
def check_d0d3c410d074_10 : Rule :=
  ⟨"本市", ["推动"], "京津冀突发公共卫生事件应急区域合作，联合开展应急演练，实行信息共享、应急资源合作、应急物资生产联合保障、重大应急策略和措施联动"⟩
theorem rule_d0d3c410d074_10 (e : Evidence) (f : String → Fact) :
    ((review check_d0d3c410d074_10 e).1 = .recorded ↔
      check_d0d3c410d074_10.verbs ≠ [] ∧ e.scope check_d0d3c410d074_10.context = .yes ∧
      e.sameSubject check_d0d3c410d074_10.subject = .yes ∧
      ∀ v ∈ check_d0d3c410d074_10.verbs, e.measure v check_d0d3c410d074_10.subject = .yes) ∧
    review check_d0d3c410d074_10 {e with outcome := f} = ((review check_d0d3c410d074_10 e).1, f check_d0d3c410d074_10.subject) :=
  ⟨recorded_iff check_d0d3c410d074_10 e, outcome_independent check_d0d3c410d074_10 e f⟩
example : tests check_d0d3c410d074_10 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《北京市突发公共卫生事件应急条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f880178685f400b1830
原文节选
第五十二条（节选）　本市建立健全公共卫生应急物资紧急调用工作机制；
地方行动与政策成效分开记录
-/
def check_d0d3c410d074_52 : Rule :=
  ⟨"本市", ["建立健全"], "公共卫生应急物资紧急调用工作机制"⟩
theorem rule_d0d3c410d074_52 (e : Evidence) (f : String → Fact) :
    ((review check_d0d3c410d074_52 e).1 = .recorded ↔
      check_d0d3c410d074_52.verbs ≠ [] ∧ e.scope check_d0d3c410d074_52.context = .yes ∧
      e.sameSubject check_d0d3c410d074_52.subject = .yes ∧
      ∀ v ∈ check_d0d3c410d074_52.verbs, e.measure v check_d0d3c410d074_52.subject = .yes) ∧
    review check_d0d3c410d074_52 {e with outcome := f} = ((review check_d0d3c410d074_52 e).1, f check_d0d3c410d074_52.subject) :=
  ⟨recorded_iff check_d0d3c410d074_52 e, outcome_independent check_d0d3c410d074_52 e f⟩
example : tests check_d0d3c410d074_52 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《北京市精神卫生条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280f523b4fb8
原文节选
第三十四条（节选）　本市逐步建立以社区康复为基础、家庭康复为依托、精神卫生机构提供专业技术指导的精神疾病康复体系。
地方行动与政策成效分开记录
-/
def check_20a816d10e6c_34 : Rule :=
  ⟨"本市逐步", ["建立"], "以社区康复为基础、家庭康复为依托、精神卫生机构提供专业技术指导的精神疾病康复体系"⟩
theorem rule_20a816d10e6c_34 (e : Evidence) (f : String → Fact) :
    ((review check_20a816d10e6c_34 e).1 = .recorded ↔
      check_20a816d10e6c_34.verbs ≠ [] ∧ e.scope check_20a816d10e6c_34.context = .yes ∧
      e.sameSubject check_20a816d10e6c_34.subject = .yes ∧
      ∀ v ∈ check_20a816d10e6c_34.verbs, e.measure v check_20a816d10e6c_34.subject = .yes) ∧
    review check_20a816d10e6c_34 {e with outcome := f} = ((review check_20a816d10e6c_34 e).1, f check_20a816d10e6c_34.subject) :=
  ⟨recorded_iff check_20a816d10e6c_34 e, outcome_independent check_20a816d10e6c_34 e f⟩
example : tests check_20a816d10e6c_34 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《北京市绿化条例》
https://flk.npc.gov.cn/detail?id=ff8080816eea6bee016eee5574550764
原文节选
第三十九条（节选）　加强对绿地、树木的管理和保护（以下简称管护）。
地方行动与政策成效分开记录
-/
def check_0073d439641f_39 : Rule :=
  ⟨"本分句适用的主体和语境，由原条文核定", ["加强"], "对绿地、树木的管理和保护（以下简称管护）"⟩
theorem rule_0073d439641f_39 (e : Evidence) (f : String → Fact) :
    ((review check_0073d439641f_39 e).1 = .recorded ↔
      check_0073d439641f_39.verbs ≠ [] ∧ e.scope check_0073d439641f_39.context = .yes ∧
      e.sameSubject check_0073d439641f_39.subject = .yes ∧
      ∀ v ∈ check_0073d439641f_39.verbs, e.measure v check_0073d439641f_39.subject = .yes) ∧
    review check_0073d439641f_39 {e with outcome := f} = ((review check_0073d439641f_39 e).1, f check_0073d439641f_39.subject) :=
  ⟨recorded_iff check_0073d439641f_39 e, outcome_independent check_0073d439641f_39 e f⟩
example : tests check_0073d439641f_39 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《北京市自动驾驶汽车条例》
https://flk.npc.gov.cn/detail?id=ff808181927f093101944eefd46737e1
原文节选
第十二条（节选）　本市支持企业、高等学校、科研机构等开展自动驾驶汽车领域基础研究、应用研究，推进关键核心技术攻关。
地方行动与政策成效分开记录
-/
def check_ef82b6b0f7fb_12 : Rule :=
  ⟨"本市", ["支持"], "企业、高等学校、科研机构等开展自动驾驶汽车领域基础研究、应用研究，推进关键核心技术攻关"⟩
theorem rule_ef82b6b0f7fb_12 (e : Evidence) (f : String → Fact) :
    ((review check_ef82b6b0f7fb_12 e).1 = .recorded ↔
      check_ef82b6b0f7fb_12.verbs ≠ [] ∧ e.scope check_ef82b6b0f7fb_12.context = .yes ∧
      e.sameSubject check_ef82b6b0f7fb_12.subject = .yes ∧
      ∀ v ∈ check_ef82b6b0f7fb_12.verbs, e.measure v check_ef82b6b0f7fb_12.subject = .yes) ∧
    review check_ef82b6b0f7fb_12 {e with outcome := f} = ((review check_ef82b6b0f7fb_12 e).1, f check_ef82b6b0f7fb_12.subject) :=
  ⟨recorded_iff check_ef82b6b0f7fb_12 e, outcome_independent check_ef82b6b0f7fb_12 e f⟩
example : tests check_ef82b6b0f7fb_12 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《北京市非物质文化遗产条例》
https://flk.npc.gov.cn/detail?id=2c90e5b9692e8253016999f5c2896912
原文节选
第九条（节选）　本市鼓励成立非物质文化遗产相关行业组织，支持其研究、挖掘、宣传相关非物质文化遗产的历史文化内涵，并依法开展行业服务、加强行业自律、维护行业的合法权益。
地方行动与政策成效分开记录
-/
def check_b5d83e6244aa_9 : Rule :=
  ⟨"本市", ["鼓励"], "成立非物质文化遗产相关行业组织，支持其研究、挖掘、宣传相关非物质文化遗产的历史文化内涵，并依法开展行业服务、加强行业自律、维护行业的合法权益"⟩
theorem rule_b5d83e6244aa_9 (e : Evidence) (f : String → Fact) :
    ((review check_b5d83e6244aa_9 e).1 = .recorded ↔
      check_b5d83e6244aa_9.verbs ≠ [] ∧ e.scope check_b5d83e6244aa_9.context = .yes ∧
      e.sameSubject check_b5d83e6244aa_9.subject = .yes ∧
      ∀ v ∈ check_b5d83e6244aa_9.verbs, e.measure v check_b5d83e6244aa_9.subject = .yes) ∧
    review check_b5d83e6244aa_9 {e with outcome := f} = ((review check_b5d83e6244aa_9 e).1, f check_b5d83e6244aa_9.subject) :=
  ⟨recorded_iff check_b5d83e6244aa_9 e, outcome_independent check_b5d83e6244aa_9 e f⟩
example : tests check_b5d83e6244aa_9 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《北京经济技术开发区条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb6200722a0164882eac9002eb
原文节选
第八条（节选）　市人民政府设立北京经济技术开发区管理委员会（以下简称开发区管委会），代表市人民政府对开发区实行统一领导和管理。
地方行动与政策成效分开记录
-/
def check_a4db9d566f2a_8 : Rule :=
  ⟨"市人民政府", ["设立"], "北京经济技术开发区管理委员会（以下简称开发区管委会），代表市人民政府对开发区实行统一领导和管理"⟩
theorem rule_a4db9d566f2a_8 (e : Evidence) (f : String → Fact) :
    ((review check_a4db9d566f2a_8 e).1 = .recorded ↔
      check_a4db9d566f2a_8.verbs ≠ [] ∧ e.scope check_a4db9d566f2a_8.context = .yes ∧
      e.sameSubject check_a4db9d566f2a_8.subject = .yes ∧
      ∀ v ∈ check_a4db9d566f2a_8.verbs, e.measure v check_a4db9d566f2a_8.subject = .yes) ∧
    review check_a4db9d566f2a_8 {e with outcome := f} = ((review check_a4db9d566f2a_8 e).1, f check_a4db9d566f2a_8.subject) :=
  ⟨recorded_iff check_a4db9d566f2a_8 e, outcome_independent check_a4db9d566f2a_8 e f⟩
example : tests check_a4db9d566f2a_8 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

end LocalLaw.Supplement

import LocalLaw.PolicyMeasures

/- 只核对明列的工作措施。主体省略时，结合完整条文核实主体、权限、条件和例外。
按同一对象分别举证。开展措施和实际结果分开记录，缺乏目标实现的证据不等于没有采取措施。
鼓励、提倡和支持不能据此推导接受方负有强制义务。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.PolicyMeasures
open LocalLaw.Conditional (Fact)

/- 《贵阳市建设生态文明城市条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a0655e389b1d8f
原文节选
第十八条（节选）　推进城乡规划、基础设施和公共服务一体化，鼓励和推广社区支持农户的绿色纽带模式，建设生态乡村，促进城乡要素平等交换，实现城乡统筹、深度融合、互信互惠、共同发展。
地方行动与政策成效分开记录
-/
def check_870b444ca203_18 : Rule :=
  ⟨"本分句适用的主体和语境，由原条文核定", ["推进"], "城乡规划、基础设施和公共服务一体化，鼓励和推广社区支持农户的绿色纽带模式，建设生态乡村，促进城乡要素平等交换，实现城乡统筹、深度融合、互信互惠、共同发展"⟩
theorem rule_870b444ca203_18 (e : Evidence) (f : String → Fact) :
    ((review check_870b444ca203_18 e).1 = .recorded ↔
      check_870b444ca203_18.verbs ≠ [] ∧ e.scope check_870b444ca203_18.context = .yes ∧
      e.sameSubject check_870b444ca203_18.subject = .yes ∧
      ∀ v ∈ check_870b444ca203_18.verbs, e.measure v check_870b444ca203_18.subject = .yes) ∧
    review check_870b444ca203_18 {e with outcome := f} = ((review check_870b444ca203_18 e).1, f check_870b444ca203_18.subject) :=
  ⟨recorded_iff check_870b444ca203_18 e, outcome_independent check_870b444ca203_18 e f⟩
example : tests check_870b444ca203_18 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《贵阳市建设生态文明城市条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a0655e389b1d8f
原文节选
第十九条（节选）　加强以河湖水系、环城林带为重点的水源、林地、绿地、湿地等资源保护和建设，扩大森林、湖泊、湿地面积，提高水功能区水质达标率、森林覆盖率、城市绿地率和林木蓄积量，维护自然生态系统和自然景观，巩固城市生态屏障和长江、珠江上游生态屏障。
地方行动与政策成效分开记录
-/
def check_870b444ca203_19 : Rule :=
  ⟨"本分句适用的主体和语境，由原条文核定", ["加强"], "以河湖水系、环城林带为重点的水源、林地、绿地、湿地等资源保护和建设，扩大森林、湖泊、湿地面积，提高水功能区水质达标率、森林覆盖率、城市绿地率和林木蓄积量，维护自然生态系统和自然景观，巩固城市生态屏障和长江、珠江上游生态屏障"⟩
theorem rule_870b444ca203_19 (e : Evidence) (f : String → Fact) :
    ((review check_870b444ca203_19 e).1 = .recorded ↔
      check_870b444ca203_19.verbs ≠ [] ∧ e.scope check_870b444ca203_19.context = .yes ∧
      e.sameSubject check_870b444ca203_19.subject = .yes ∧
      ∀ v ∈ check_870b444ca203_19.verbs, e.measure v check_870b444ca203_19.subject = .yes) ∧
    review check_870b444ca203_19 {e with outcome := f} = ((review check_870b444ca203_19 e).1, f check_870b444ca203_19.subject) :=
  ⟨recorded_iff check_870b444ca203_19 e, outcome_independent check_870b444ca203_19 e f⟩
example : tests check_870b444ca203_19 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《贵阳市数字经济促进条例》
https://flk.npc.gov.cn/detail?id=ff808181a144173201a17c490df3363e
原文节选
第二十八条（节选）　支持高等院校、科研机构和企业，在集成电路、基础软件、工业软件、人工智能、区块链、大数据、云计算、信息安全等领域开展技术攻关，促进科技成果转化。
地方行动与政策成效分开记录
-/
def check_db32acbd181b_28 : Rule :=
  ⟨"本分句适用的主体和语境，由原条文核定", ["支持"], "高等院校、科研机构和企业，在集成电路、基础软件、工业软件、人工智能、区块链、大数据、云计算、信息安全等领域开展技术攻关，促进科技成果转化"⟩
theorem rule_db32acbd181b_28 (e : Evidence) (f : String → Fact) :
    ((review check_db32acbd181b_28 e).1 = .recorded ↔
      check_db32acbd181b_28.verbs ≠ [] ∧ e.scope check_db32acbd181b_28.context = .yes ∧
      e.sameSubject check_db32acbd181b_28.subject = .yes ∧
      ∀ v ∈ check_db32acbd181b_28.verbs, e.measure v check_db32acbd181b_28.subject = .yes) ∧
    review check_db32acbd181b_28 {e with outcome := f} = ((review check_db32acbd181b_28 e).1, f check_db32acbd181b_28.subject) :=
  ⟨recorded_iff check_db32acbd181b_28 e, outcome_independent check_db32acbd181b_28 e f⟩
example : tests check_db32acbd181b_28 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《贵阳市消防条例》
https://flk.npc.gov.cn/detail?id=ff808181844230ec018488c0f8457283
原文节选
第二十五条（节选）　实行火灾高危单位消防安全评估制度。
地方行动与政策成效分开记录
-/
def check_cf892b4be120_25 : Rule :=
  ⟨"本分句适用的主体和语境，由原条文核定", ["实行"], "火灾高危单位消防安全评估制度"⟩
theorem rule_cf892b4be120_25 (e : Evidence) (f : String → Fact) :
    ((review check_cf892b4be120_25 e).1 = .recorded ↔
      check_cf892b4be120_25.verbs ≠ [] ∧ e.scope check_cf892b4be120_25.context = .yes ∧
      e.sameSubject check_cf892b4be120_25.subject = .yes ∧
      ∀ v ∈ check_cf892b4be120_25.verbs, e.measure v check_cf892b4be120_25.subject = .yes) ∧
    review check_cf892b4be120_25 {e with outcome := f} = ((review check_cf892b4be120_25 e).1, f check_cf892b4be120_25.subject) :=
  ⟨recorded_iff check_cf892b4be120_25 e, outcome_independent check_cf892b4be120_25 e f⟩
example : tests check_cf892b4be120_25 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《贵阳市社区工作条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281e508f5f9f
原文节选
第三十二条（节选）　建立社区门户网站，面向社区提供社会管理资讯和新闻、政策、法规等信息，网上受理社区居民反映或者申办的事项。
地方行动与政策成效分开记录
-/
def check_9eca3a134421_32 : Rule :=
  ⟨"本分句适用的主体和语境，由原条文核定", ["建立"], "社区门户网站，面向社区提供社会管理资讯和新闻、政策、法规等信息，网上受理社区居民反映或者申办的事项"⟩
theorem rule_9eca3a134421_32 (e : Evidence) (f : String → Fact) :
    ((review check_9eca3a134421_32 e).1 = .recorded ↔
      check_9eca3a134421_32.verbs ≠ [] ∧ e.scope check_9eca3a134421_32.context = .yes ∧
      e.sameSubject check_9eca3a134421_32.subject = .yes ∧
      ∀ v ∈ check_9eca3a134421_32.verbs, e.measure v check_9eca3a134421_32.subject = .yes) ∧
    review check_9eca3a134421_32 {e with outcome := f} = ((review check_9eca3a134421_32 e).1, f check_9eca3a134421_32.subject) :=
  ⟨recorded_iff check_9eca3a134421_32 e, outcome_independent check_9eca3a134421_32 e f⟩
example : tests check_9eca3a134421_32 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《贵阳市科技创新促进条例》
https://flk.npc.gov.cn/detail?id=ff808181971b83ab0197b0e612f90208
原文节选
第二十九条（节选）　鼓励企业、科研机构、高等学校等按照规定建立科学家工作站、博士后工作站、博士后流动站等高端人才聚集平台。
地方行动与政策成效分开记录
-/
def check_8cbb6ac70293_29 : Rule :=
  ⟨"本分句适用的主体和语境，由原条文核定", ["鼓励"], "企业、科研机构、高等学校等按照规定建立科学家工作站、博士后工作站、博士后流动站等高端人才聚集平台"⟩
theorem rule_8cbb6ac70293_29 (e : Evidence) (f : String → Fact) :
    ((review check_8cbb6ac70293_29 e).1 = .recorded ↔
      check_8cbb6ac70293_29.verbs ≠ [] ∧ e.scope check_8cbb6ac70293_29.context = .yes ∧
      e.sameSubject check_8cbb6ac70293_29.subject = .yes ∧
      ∀ v ∈ check_8cbb6ac70293_29.verbs, e.measure v check_8cbb6ac70293_29.subject = .yes) ∧
    review check_8cbb6ac70293_29 {e with outcome := f} = ((review check_8cbb6ac70293_29 e).1, f check_8cbb6ac70293_29.subject) :=
  ⟨recorded_iff check_8cbb6ac70293_29 e, outcome_independent check_8cbb6ac70293_29 e f⟩
example : tests check_8cbb6ac70293_29 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《贵阳高新技术产业开发区条例》
https://flk.npc.gov.cn/detail?id=ff8081818364d9030183c9d2e1ba767d
原文节选
第十五条（节选）　高新区设立专项资金，支持企业、高等院校、科研机构以及其他组织在高新区兴办综合孵化器或者各类专业孵化器。
地方行动与政策成效分开记录
-/
def check_fbb5fd33cf3d_15 : Rule :=
  ⟨"高新区", ["设立"], "专项资金，支持企业、高等院校、科研机构以及其他组织在高新区兴办综合孵化器或者各类专业孵化器"⟩
theorem rule_fbb5fd33cf3d_15 (e : Evidence) (f : String → Fact) :
    ((review check_fbb5fd33cf3d_15 e).1 = .recorded ↔
      check_fbb5fd33cf3d_15.verbs ≠ [] ∧ e.scope check_fbb5fd33cf3d_15.context = .yes ∧
      e.sameSubject check_fbb5fd33cf3d_15.subject = .yes ∧
      ∀ v ∈ check_fbb5fd33cf3d_15.verbs, e.measure v check_fbb5fd33cf3d_15.subject = .yes) ∧
    review check_fbb5fd33cf3d_15 {e with outcome := f} = ((review check_fbb5fd33cf3d_15 e).1, f check_fbb5fd33cf3d_15.subject) :=
  ⟨recorded_iff check_fbb5fd33cf3d_15 e, outcome_independent check_fbb5fd33cf3d_15 e f⟩
example : tests check_fbb5fd33cf3d_15 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

end LocalLaw.Supplement

import LocalLaw.PolicyMeasures

/- 只核对明列的工作措施。主体省略时，结合完整条文核实主体、权限、条件和例外。
按同一对象分别举证。开展措施和实际结果分开记录，缺乏目标实现的证据不等于没有采取措施。
鼓励、提倡和支持不能据此推导接受方负有强制义务。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.PolicyMeasures
open LocalLaw.Conditional (Fact)

/- 《西安历史文化名城保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697249019b8d4cd5922612
原文节选
第六十五条（节选）　鼓励利用现代科技手段，实现保护对象的展示利用。
地方行动与政策成效分开记录
-/
def check_d27836e9ba4b_65 : Rule :=
  ⟨"本分句适用的主体和语境，由原条文核定", ["鼓励"], "利用现代科技手段，实现保护对象的展示利用"⟩
theorem rule_d27836e9ba4b_65 (e : Evidence) (f : String → Fact) :
    ((review check_d27836e9ba4b_65 e).1 = .recorded ↔
      check_d27836e9ba4b_65.verbs ≠ [] ∧ e.scope check_d27836e9ba4b_65.context = .yes ∧
      e.sameSubject check_d27836e9ba4b_65.subject = .yes ∧
      ∀ v ∈ check_d27836e9ba4b_65.verbs, e.measure v check_d27836e9ba4b_65.subject = .yes) ∧
    review check_d27836e9ba4b_65 {e with outcome := f} = ((review check_d27836e9ba4b_65 e).1, f check_d27836e9ba4b_65.subject) :=
  ⟨recorded_iff check_d27836e9ba4b_65 e, outcome_independent check_d27836e9ba4b_65 e f⟩
example : tests check_d27836e9ba4b_65 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《西安市中等职业技术教育条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601944f1cf4092a00
原文节选
第八条（节选）　实行先培训后就业、先培训后上岗和学历文凭与职业资格证书并重的制度。
地方行动与政策成效分开记录
-/
def check_ab9b3469abc2_8 : Rule :=
  ⟨"本分句适用的主体和语境，由原条文核定", ["实行"], "先培训后就业、先培训后上岗和学历文凭与职业资格证书并重的制度"⟩
theorem rule_ab9b3469abc2_8 (e : Evidence) (f : String → Fact) :
    ((review check_ab9b3469abc2_8 e).1 = .recorded ↔
      check_ab9b3469abc2_8.verbs ≠ [] ∧ e.scope check_ab9b3469abc2_8.context = .yes ∧
      e.sameSubject check_ab9b3469abc2_8.subject = .yes ∧
      ∀ v ∈ check_ab9b3469abc2_8.verbs, e.measure v check_ab9b3469abc2_8.subject = .yes) ∧
    review check_ab9b3469abc2_8 {e with outcome := f} = ((review check_ab9b3469abc2_8 e).1, f check_ab9b3469abc2_8.subject) :=
  ⟨recorded_iff check_ab9b3469abc2_8 e, outcome_independent check_ab9b3469abc2_8 e f⟩
example : tests check_ab9b3469abc2_8 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《西安市会展业促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818def527b018e54c1a5b37c7a
原文节选
第二十七条（节选）　积极发展绿色会展，鼓励企业制定绿色会展相关标准，推广绿色设计、搭建、展出和服务，推行简约化、低碳化、模块化环保展台，推进会展活动物料回收利用。
地方行动与政策成效分开记录
-/
def check_e3e6db7db8c6_27 : Rule :=
  ⟨"积极", ["发展"], "绿色会展，鼓励企业制定绿色会展相关标准，推广绿色设计、搭建、展出和服务，推行简约化、低碳化、模块化环保展台，推进会展活动物料回收利用"⟩
theorem rule_e3e6db7db8c6_27 (e : Evidence) (f : String → Fact) :
    ((review check_e3e6db7db8c6_27 e).1 = .recorded ↔
      check_e3e6db7db8c6_27.verbs ≠ [] ∧ e.scope check_e3e6db7db8c6_27.context = .yes ∧
      e.sameSubject check_e3e6db7db8c6_27.subject = .yes ∧
      ∀ v ∈ check_e3e6db7db8c6_27.verbs, e.measure v check_e3e6db7db8c6_27.subject = .yes) ∧
    review check_e3e6db7db8c6_27 {e with outcome := f} = ((review check_e3e6db7db8c6_27 e).1, f check_e3e6db7db8c6_27.subject) :=
  ⟨recorded_iff check_e3e6db7db8c6_27 e, outcome_independent check_e3e6db7db8c6_27 e f⟩
example : tests check_e3e6db7db8c6_27 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《西安市养老服务促进条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b019448dbf65d6c78
原文节选
第六十三条（节选）　扶持和引导企业开发、经营适合老年人衣、食、住、行、医疗、保险、文化娱乐等需求的产品和服务。
同一事项的两项地方行动记录
-/
def check_9d9c457ca49c_63 : Rule :=
  ⟨"本分句适用的主体和语境，由原条文核定", ["扶持", "引导"], "企业开发、经营适合老年人衣、食、住、行、医疗、保险、文化娱乐等需求的产品和服务"⟩
theorem rule_9d9c457ca49c_63 (e : Evidence) (f : String → Fact) :
    ((review check_9d9c457ca49c_63 e).1 = .recorded ↔
      check_9d9c457ca49c_63.verbs ≠ [] ∧ e.scope check_9d9c457ca49c_63.context = .yes ∧
      e.sameSubject check_9d9c457ca49c_63.subject = .yes ∧
      ∀ v ∈ check_9d9c457ca49c_63.verbs, e.measure v check_9d9c457ca49c_63.subject = .yes) ∧
    review check_9d9c457ca49c_63 {e with outcome := f} = ((review check_9d9c457ca49c_63 e).1, f check_9d9c457ca49c_63.subject) :=
  ⟨recorded_iff check_9d9c457ca49c_63 e, outcome_independent check_9d9c457ca49c_63 e f⟩
example : tests check_9d9c457ca49c_63 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .gap, .gap, .pending, .pending] := by rfl

/- 《西安市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819150458d019193468ba31c1c
原文节选
第六十八条（节选）　本市实行物业服务重大事件报告制度。
地方行动与政策成效分开记录
-/
def check_299bd6a0a564_68 : Rule :=
  ⟨"本市", ["实行"], "物业服务重大事件报告制度"⟩
theorem rule_299bd6a0a564_68 (e : Evidence) (f : String → Fact) :
    ((review check_299bd6a0a564_68 e).1 = .recorded ↔
      check_299bd6a0a564_68.verbs ≠ [] ∧ e.scope check_299bd6a0a564_68.context = .yes ∧
      e.sameSubject check_299bd6a0a564_68.subject = .yes ∧
      ∀ v ∈ check_299bd6a0a564_68.verbs, e.measure v check_299bd6a0a564_68.subject = .yes) ∧
    review check_299bd6a0a564_68 {e with outcome := f} = ((review check_299bd6a0a564_68 e).1, f check_299bd6a0a564_68.subject) :=
  ⟨recorded_iff check_299bd6a0a564_68 e, outcome_independent check_299bd6a0a564_68 e f⟩
example : tests check_299bd6a0a564_68 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《西安市科技创新促进条例》
https://flk.npc.gov.cn/detail?id=ff80818198a7eafa019913cecd5359c9
原文节选
第五条（节选）　市、区县人民政府加快构建现代化产业体系，巩固提升电子信息、汽车、高端装备、生物医药等产业，打造航空航天、新材料、新能源产业创新高地，促进数字经济和实体经济深度融合，提质升级传统产业、发展壮大新兴产业、培育发展未来产业。
地方行动与政策成效分开记录
-/
def check_545fe7bb1520_5 : Rule :=
  ⟨"市、区县人民政府", ["加快"], "构建现代化产业体系，巩固提升电子信息、汽车、高端装备、生物医药等产业，打造航空航天、新材料、新能源产业创新高地，促进数字经济和实体经济深度融合，提质升级传统产业、发展壮大新兴产业、培育发展未来产业"⟩
theorem rule_545fe7bb1520_5 (e : Evidence) (f : String → Fact) :
    ((review check_545fe7bb1520_5 e).1 = .recorded ↔
      check_545fe7bb1520_5.verbs ≠ [] ∧ e.scope check_545fe7bb1520_5.context = .yes ∧
      e.sameSubject check_545fe7bb1520_5.subject = .yes ∧
      ∀ v ∈ check_545fe7bb1520_5.verbs, e.measure v check_545fe7bb1520_5.subject = .yes) ∧
    review check_545fe7bb1520_5 {e with outcome := f} = ((review check_545fe7bb1520_5 e).1, f check_545fe7bb1520_5.subject) :=
  ⟨recorded_iff check_545fe7bb1520_5 e, outcome_independent check_545fe7bb1520_5 e f⟩
example : tests check_545fe7bb1520_5 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《西安市科技创新促进条例》
https://flk.npc.gov.cn/detail?id=ff80818198a7eafa019913cecd5359c9
原文节选
第八条（节选）　推动重大科研项目联合实施、科技创新平台共建、科技创新成果普惠共享，促进人才、技术等创新要素合理流动和协同发展。
地方行动与政策成效分开记录
-/
def check_545fe7bb1520_8 : Rule :=
  ⟨"本分句适用的主体和语境，由原条文核定", ["推动"], "重大科研项目联合实施、科技创新平台共建、科技创新成果普惠共享，促进人才、技术等创新要素合理流动和协同发展"⟩
theorem rule_545fe7bb1520_8 (e : Evidence) (f : String → Fact) :
    ((review check_545fe7bb1520_8 e).1 = .recorded ↔
      check_545fe7bb1520_8.verbs ≠ [] ∧ e.scope check_545fe7bb1520_8.context = .yes ∧
      e.sameSubject check_545fe7bb1520_8.subject = .yes ∧
      ∀ v ∈ check_545fe7bb1520_8.verbs, e.measure v check_545fe7bb1520_8.subject = .yes) ∧
    review check_545fe7bb1520_8 {e with outcome := f} = ((review check_545fe7bb1520_8 e).1, f check_545fe7bb1520_8.subject) :=
  ⟨recorded_iff check_545fe7bb1520_8 e, outcome_independent check_545fe7bb1520_8 e f⟩
example : tests check_545fe7bb1520_8 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《西安市科技创新促进条例》
https://flk.npc.gov.cn/detail?id=ff80818198a7eafa019913cecd5359c9
原文节选
第九条（节选）　弘扬科学家精神、企业家精神和工匠精神，营造崇尚科学、激励创新、尊重人才、宽容失败的科技创新氛围。
地方行动与政策成效分开记录
-/
def check_545fe7bb1520_9 : Rule :=
  ⟨"本分句适用的主体和语境，由原条文核定", ["弘扬"], "科学家精神、企业家精神和工匠精神，营造崇尚科学、激励创新、尊重人才、宽容失败的科技创新氛围"⟩
theorem rule_545fe7bb1520_9 (e : Evidence) (f : String → Fact) :
    ((review check_545fe7bb1520_9 e).1 = .recorded ↔
      check_545fe7bb1520_9.verbs ≠ [] ∧ e.scope check_545fe7bb1520_9.context = .yes ∧
      e.sameSubject check_545fe7bb1520_9.subject = .yes ∧
      ∀ v ∈ check_545fe7bb1520_9.verbs, e.measure v check_545fe7bb1520_9.subject = .yes) ∧
    review check_545fe7bb1520_9 {e with outcome := f} = ((review check_545fe7bb1520_9 e).1, f check_545fe7bb1520_9.subject) :=
  ⟨recorded_iff check_545fe7bb1520_9 e, outcome_independent check_545fe7bb1520_9 e f⟩
example : tests check_545fe7bb1520_9 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《西安市秦岭生态环境保护条例》
https://flk.npc.gov.cn/detail?id=ff80818191504445019193468dc31281
原文节选
第二十二条（节选）　实行自然资源资产离任审计和生态环境损害责任终身追究制度。
地方行动与政策成效分开记录
-/
def check_d3c2dd0ec7f5_22 : Rule :=
  ⟨"本分句适用的主体和语境，由原条文核定", ["实行"], "自然资源资产离任审计和生态环境损害责任终身追究制度"⟩
theorem rule_d3c2dd0ec7f5_22 (e : Evidence) (f : String → Fact) :
    ((review check_d3c2dd0ec7f5_22 e).1 = .recorded ↔
      check_d3c2dd0ec7f5_22.verbs ≠ [] ∧ e.scope check_d3c2dd0ec7f5_22.context = .yes ∧
      e.sameSubject check_d3c2dd0ec7f5_22.subject = .yes ∧
      ∀ v ∈ check_d3c2dd0ec7f5_22.verbs, e.measure v check_d3c2dd0ec7f5_22.subject = .yes) ∧
    review check_d3c2dd0ec7f5_22 {e with outcome := f} = ((review check_d3c2dd0ec7f5_22 e).1, f check_d3c2dd0ec7f5_22.subject) :=
  ⟨recorded_iff check_d3c2dd0ec7f5_22 e, outcome_independent check_d3c2dd0ec7f5_22 e f⟩
example : tests check_d3c2dd0ec7f5_22 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《西安市限制养犬条例》
https://flk.npc.gov.cn/detail?id=ff808181927f093101944f1cf44d3a58
原文节选
第三十七条（节选）　市公安机关设立犬只收容所，负责流浪犬、走失犬、无证犬等犬只的收容、认领和领养等管理工作。
地方行动与政策成效分开记录
-/
def check_763c0c26e42b_37 : Rule :=
  ⟨"市公安机关", ["设立"], "犬只收容所，负责流浪犬、走失犬、无证犬等犬只的收容、认领和领养等管理工作"⟩
theorem rule_763c0c26e42b_37 (e : Evidence) (f : String → Fact) :
    ((review check_763c0c26e42b_37 e).1 = .recorded ↔
      check_763c0c26e42b_37.verbs ≠ [] ∧ e.scope check_763c0c26e42b_37.context = .yes ∧
      e.sameSubject check_763c0c26e42b_37.subject = .yes ∧
      ∀ v ∈ check_763c0c26e42b_37.verbs, e.measure v check_763c0c26e42b_37.subject = .yes) ∧
    review check_763c0c26e42b_37 {e with outcome := f} = ((review check_763c0c26e42b_37 e).1, f check_763c0c26e42b_37.subject) :=
  ⟨recorded_iff check_763c0c26e42b_37 e, outcome_independent check_763c0c26e42b_37 e f⟩
example : tests check_763c0c26e42b_37 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《西安市集中供热条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f88017868778e2319b8
原文节选
第八条（节选）　鼓励采用热电联产、冷热电三联供、区域锅炉房等多种形式发展集中供热，推广先进、节能、环保的供热用热技术，支持利用太阳能、水能、地热能、生物质能等可再生能源发展集中供热。
地方行动与政策成效分开记录
-/
def check_e4c0864c3966_8 : Rule :=
  ⟨"本分句适用的主体和语境，由原条文核定", ["鼓励"], "采用热电联产、冷热电三联供、区域锅炉房等多种形式发展集中供热，推广先进、节能、环保的供热用热技术，支持利用太阳能、水能、地热能、生物质能等可再生能源发展集中供热"⟩
theorem rule_e4c0864c3966_8 (e : Evidence) (f : String → Fact) :
    ((review check_e4c0864c3966_8 e).1 = .recorded ↔
      check_e4c0864c3966_8.verbs ≠ [] ∧ e.scope check_e4c0864c3966_8.context = .yes ∧
      e.sameSubject check_e4c0864c3966_8.subject = .yes ∧
      ∀ v ∈ check_e4c0864c3966_8.verbs, e.measure v check_e4c0864c3966_8.subject = .yes) ∧
    review check_e4c0864c3966_8 {e with outcome := f} = ((review check_e4c0864c3966_8 e).1, f check_e4c0864c3966_8.subject) :=
  ⟨recorded_iff check_e4c0864c3966_8 e, outcome_independent check_e4c0864c3966_8 e f⟩
example : tests check_e4c0864c3966_8 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《西安市预算审查监督条例》
https://flk.npc.gov.cn/detail?id=ff8081817f3b9178017f79b95a3e53c9
原文节选
第十七条（节选）　实行预算超收收入安排使用报告制度。
地方行动与政策成效分开记录
-/
def check_e4794d8d1fb3_17 : Rule :=
  ⟨"本分句适用的主体和语境，由原条文核定", ["实行"], "预算超收收入安排使用报告制度"⟩
theorem rule_e4794d8d1fb3_17 (e : Evidence) (f : String → Fact) :
    ((review check_e4794d8d1fb3_17 e).1 = .recorded ↔
      check_e4794d8d1fb3_17.verbs ≠ [] ∧ e.scope check_e4794d8d1fb3_17.context = .yes ∧
      e.sameSubject check_e4794d8d1fb3_17.subject = .yes ∧
      ∀ v ∈ check_e4794d8d1fb3_17.verbs, e.measure v check_e4794d8d1fb3_17.subject = .yes) ∧
    review check_e4794d8d1fb3_17 {e with outcome := f} = ((review check_e4794d8d1fb3_17 e).1, f check_e4794d8d1fb3_17.subject) :=
  ⟨recorded_iff check_e4794d8d1fb3_17 e, outcome_independent check_e4794d8d1fb3_17 e f⟩
example : tests check_e4794d8d1fb3_17 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

end LocalLaw.Supplement

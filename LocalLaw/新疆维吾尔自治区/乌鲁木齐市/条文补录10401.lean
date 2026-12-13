import LocalLaw.PolicyMeasures

/- 只核对明列的工作措施。主体省略时，结合完整条文核实主体、权限、条件和例外。
按同一对象分别举证。开展措施和实际结果分开记录，缺乏目标实现的证据不等于没有采取措施。
鼓励、提倡和支持不能据此推导接受方负有强制义务。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.PolicyMeasures
open LocalLaw.Conditional (Fact)

/- 《乌鲁木齐甘泉堡经济技术开发区（工业区）条例》
https://flk.npc.gov.cn/detail?id=ff8081818180a22501818abeb43a5d3b
原文节选
第十条（节选）　国家鼓励发展的新产业、新业态，优先安排发展用地。
工作措施与目标分列核对
-/
def check_e5b16929f94c_10 : Rule :=
  ⟨"国家", ["鼓励"], "发展的新产业、新业态，优先安排发展用地"⟩
theorem rule_e5b16929f94c_10 (e : Evidence) (f : String → Fact) :
    ((review check_e5b16929f94c_10 e).1 = .recorded ↔
      check_e5b16929f94c_10.verbs ≠ [] ∧ e.scope check_e5b16929f94c_10.context = .yes ∧
      e.sameSubject check_e5b16929f94c_10.subject = .yes ∧
      ∀ v ∈ check_e5b16929f94c_10.verbs, e.measure v check_e5b16929f94c_10.subject = .yes) ∧
    review check_e5b16929f94c_10 {e with outcome := f} = ((review check_e5b16929f94c_10 e).1, f check_e5b16929f94c_10.subject) :=
  ⟨recorded_iff check_e5b16929f94c_10 e, outcome_independent check_e5b16929f94c_10 e f⟩
example : tests check_e5b16929f94c_10 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《乌鲁木齐高新技术产业开发区管理条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd4017627495d074a3d
原文节选
第五条（节选）　市人民政府统筹协调高新区重大投资项目的建设，支持高新区重点发展高新技术产业和国家支持发展的战略性新兴产业。
工作措施与目标分列核对
-/
def check_b3838dfe8653_5 : Rule :=
  ⟨"市人民政府", ["统筹"], "协调高新区重大投资项目的建设，支持高新区重点发展高新技术产业和国家支持发展的战略性新兴产业"⟩
theorem rule_b3838dfe8653_5 (e : Evidence) (f : String → Fact) :
    ((review check_b3838dfe8653_5 e).1 = .recorded ↔
      check_b3838dfe8653_5.verbs ≠ [] ∧ e.scope check_b3838dfe8653_5.context = .yes ∧
      e.sameSubject check_b3838dfe8653_5.subject = .yes ∧
      ∀ v ∈ check_b3838dfe8653_5.verbs, e.measure v check_b3838dfe8653_5.subject = .yes) ∧
    review check_b3838dfe8653_5 {e with outcome := f} = ((review check_b3838dfe8653_5 e).1, f check_b3838dfe8653_5.subject) :=
  ⟨recorded_iff check_b3838dfe8653_5 e, outcome_independent check_b3838dfe8653_5 e f⟩
example : tests check_b3838dfe8653_5 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《乌鲁木齐高新技术产业开发区管理条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd4017627495d074a3d
原文节选
第十一条（节选）　高新区管委会健全支持创新发展工作机制，强化市场主导作用和企业创新主体地位，构建产业创新体系。
工作措施与目标分列核对
-/
def check_b3838dfe8653_11 : Rule :=
  ⟨"高新区管委会", ["健全"], "支持创新发展工作机制，强化市场主导作用和企业创新主体地位，构建产业创新体系"⟩
theorem rule_b3838dfe8653_11 (e : Evidence) (f : String → Fact) :
    ((review check_b3838dfe8653_11 e).1 = .recorded ↔
      check_b3838dfe8653_11.verbs ≠ [] ∧ e.scope check_b3838dfe8653_11.context = .yes ∧
      e.sameSubject check_b3838dfe8653_11.subject = .yes ∧
      ∀ v ∈ check_b3838dfe8653_11.verbs, e.measure v check_b3838dfe8653_11.subject = .yes) ∧
    review check_b3838dfe8653_11 {e with outcome := f} = ((review check_b3838dfe8653_11 e).1, f check_b3838dfe8653_11.subject) :=
  ⟨recorded_iff check_b3838dfe8653_11 e, outcome_independent check_b3838dfe8653_11 e f⟩
example : tests check_b3838dfe8653_11 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《乌鲁木齐高新技术产业开发区管理条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd4017627495d074a3d
原文节选
第十二条（节选）　高新区管委会鼓励组建产业创新中心、产业技术创新联盟等新型创新组织，符合条件的创新组织可依法申请登记为法人。
工作措施与目标分列核对
-/
def check_b3838dfe8653_12 : Rule :=
  ⟨"高新区管委会", ["鼓励"], "组建产业创新中心、产业技术创新联盟等新型创新组织，符合条件的创新组织可依法申请登记为法人"⟩
theorem rule_b3838dfe8653_12 (e : Evidence) (f : String → Fact) :
    ((review check_b3838dfe8653_12 e).1 = .recorded ↔
      check_b3838dfe8653_12.verbs ≠ [] ∧ e.scope check_b3838dfe8653_12.context = .yes ∧
      e.sameSubject check_b3838dfe8653_12.subject = .yes ∧
      ∀ v ∈ check_b3838dfe8653_12.verbs, e.measure v check_b3838dfe8653_12.subject = .yes) ∧
    review check_b3838dfe8653_12 {e with outcome := f} = ((review check_b3838dfe8653_12 e).1, f check_b3838dfe8653_12.subject) :=
  ⟨recorded_iff check_b3838dfe8653_12 e, outcome_independent check_b3838dfe8653_12 e f⟩
example : tests check_b3838dfe8653_12 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《乌鲁木齐高新技术产业开发区管理条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd4017627495d074a3d
原文节选
第十六条（节选）　高新区管委会支持企业与高等院校、科研院所开展产学研用合作。
工作措施与目标分列核对
-/
def check_b3838dfe8653_16 : Rule :=
  ⟨"高新区管委会", ["支持"], "企业与高等院校、科研院所开展产学研用合作"⟩
theorem rule_b3838dfe8653_16 (e : Evidence) (f : String → Fact) :
    ((review check_b3838dfe8653_16 e).1 = .recorded ↔
      check_b3838dfe8653_16.verbs ≠ [] ∧ e.scope check_b3838dfe8653_16.context = .yes ∧
      e.sameSubject check_b3838dfe8653_16.subject = .yes ∧
      ∀ v ∈ check_b3838dfe8653_16.verbs, e.measure v check_b3838dfe8653_16.subject = .yes) ∧
    review check_b3838dfe8653_16 {e with outcome := f} = ((review check_b3838dfe8653_16 e).1, f check_b3838dfe8653_16.subject) :=
  ⟨recorded_iff check_b3838dfe8653_16 e, outcome_independent check_b3838dfe8653_16 e f⟩
example : tests check_b3838dfe8653_16 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《乌鲁木齐高新技术产业开发区管理条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd4017627495d074a3d
原文节选
第十八条（节选）　鼓励发展创业投资、知识产权质押等业务，支持多层次资本市场建设。
工作措施与目标分列核对
-/
def check_b3838dfe8653_18 : Rule :=
  ⟨"", ["鼓励"], "发展创业投资、知识产权质押等业务，支持多层次资本市场建设"⟩
theorem rule_b3838dfe8653_18 (e : Evidence) (f : String → Fact) :
    ((review check_b3838dfe8653_18 e).1 = .recorded ↔
      check_b3838dfe8653_18.verbs ≠ [] ∧ e.scope check_b3838dfe8653_18.context = .yes ∧
      e.sameSubject check_b3838dfe8653_18.subject = .yes ∧
      ∀ v ∈ check_b3838dfe8653_18.verbs, e.measure v check_b3838dfe8653_18.subject = .yes) ∧
    review check_b3838dfe8653_18 {e with outcome := f} = ((review check_b3838dfe8653_18 e).1, f check_b3838dfe8653_18.subject) :=
  ⟨recorded_iff check_b3838dfe8653_18 e, outcome_independent check_b3838dfe8653_18 e f⟩
example : tests check_b3838dfe8653_18 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《乌鲁木齐高新技术产业开发区管理条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd4017627495d074a3d
原文节选
第二十条（节选）　高新区管委会应当发挥人才管理改革试验区优势，制定人才队伍发展规划，创新人才引进、培养、激励、评价和交流机制，为各类人才创新创业给予支持并提供便利服务。
工作措施与目标分列核对
-/
def check_b3838dfe8653_20 : Rule :=
  ⟨"高新区管委会应当", ["发挥"], "人才管理改革试验区优势，制定人才队伍发展规划，创新人才引进、培养、激励、评价和交流机制，为各类人才创新创业给予支持并提供便利服务"⟩
theorem rule_b3838dfe8653_20 (e : Evidence) (f : String → Fact) :
    ((review check_b3838dfe8653_20 e).1 = .recorded ↔
      check_b3838dfe8653_20.verbs ≠ [] ∧ e.scope check_b3838dfe8653_20.context = .yes ∧
      e.sameSubject check_b3838dfe8653_20.subject = .yes ∧
      ∀ v ∈ check_b3838dfe8653_20.verbs, e.measure v check_b3838dfe8653_20.subject = .yes) ∧
    review check_b3838dfe8653_20 {e with outcome := f} = ((review check_b3838dfe8653_20 e).1, f check_b3838dfe8653_20.subject) :=
  ⟨recorded_iff check_b3838dfe8653_20 e, outcome_independent check_b3838dfe8653_20 e f⟩
example : tests check_b3838dfe8653_20 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

end LocalLaw.Supplement

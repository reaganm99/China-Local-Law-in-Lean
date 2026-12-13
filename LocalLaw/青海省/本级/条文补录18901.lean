import LocalLaw.PolicyMeasures

/- 只核对明列的工作措施。主体省略时，结合完整条文核实主体、权限、条件和例外。
按同一对象分别举证。开展措施和实际结果分开记录，缺乏目标实现的证据不等于没有采取措施。
鼓励、提倡和支持不能据此推导接受方负有强制义务。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.PolicyMeasures
open LocalLaw.Conditional (Fact)

/- 《青海省优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff8081817b39d32a017b3d3cb86b0222
原文节选
第九条（节选）　各类市场主体依法平等适用国家及本省支持发展的政策，享有平等使用资金、技术、人力资源、土地使用权以及其他自然资源等各类生产要素和公共服务资源的权利。
专门事项的工作原则与地方行动
-/
def check_b0874dab98fa_9 : Rule :=
  ⟨"各类市场主体依法平等适用国家及本省", ["支持"], "发展的政策，享有平等使用资金、技术、人力资源、土地使用权以及其他自然资源等各类生产要素和公共服务资源的权利"⟩
theorem rule_b0874dab98fa_9 (e : Evidence) (f : String → Fact) :
    ((review check_b0874dab98fa_9 e).1 = .recorded ↔
      check_b0874dab98fa_9.verbs ≠ [] ∧ e.scope check_b0874dab98fa_9.context = .yes ∧
      e.sameSubject check_b0874dab98fa_9.subject = .yes ∧
      ∀ v ∈ check_b0874dab98fa_9.verbs, e.measure v check_b0874dab98fa_9.subject = .yes) ∧
    review check_b0874dab98fa_9 {e with outcome := f} = ((review check_b0874dab98fa_9 e).1, f check_b0874dab98fa_9.subject) :=
  ⟨recorded_iff check_b0874dab98fa_9 e, outcome_independent check_b0874dab98fa_9 e f⟩
example : tests check_b0874dab98fa_9 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《青海省地方病防治条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280ecf344f29
原文节选
第十一条（节选）　省人民政府卫生行政管理部门负责制定鼠疫应急预案，报省人民政府批准。
专门事项的工作原则与地方行动
-/
def check_1a5f89e11c3b_11 : Rule :=
  ⟨"省人民政府卫生行政管理部门负责", ["制定"], "鼠疫应急预案，报省人民政府批准"⟩
theorem rule_1a5f89e11c3b_11 (e : Evidence) (f : String → Fact) :
    ((review check_1a5f89e11c3b_11 e).1 = .recorded ↔
      check_1a5f89e11c3b_11.verbs ≠ [] ∧ e.scope check_1a5f89e11c3b_11.context = .yes ∧
      e.sameSubject check_1a5f89e11c3b_11.subject = .yes ∧
      ∀ v ∈ check_1a5f89e11c3b_11.verbs, e.measure v check_1a5f89e11c3b_11.subject = .yes) ∧
    review check_1a5f89e11c3b_11 {e with outcome := f} = ((review check_1a5f89e11c3b_11 e).1, f check_1a5f89e11c3b_11.subject) :=
  ⟨recorded_iff check_1a5f89e11c3b_11 e, outcome_independent check_1a5f89e11c3b_11 e f⟩
example : tests check_1a5f89e11c3b_11 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《青海省鼠疫防控条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f880178f3af1d8f3b55
原文节选
第六条（节选）　县级以上人民政府卫生健康主管部门负责本行政区域内的鼠疫防控、监督管理工作，会同有关部门建立健全鼠疫防控巡查机制，加强监督检查，落实防控措施。
专门事项的工作原则与地方行动
-/
def check_58cc30052bb3_6 : Rule :=
  ⟨"县级以上人民政府卫生健康主管部门", ["负责"], "本行政区域内的鼠疫防控、监督管理工作，会同有关部门建立健全鼠疫防控巡查机制，加强监督检查，落实防控措施"⟩
theorem rule_58cc30052bb3_6 (e : Evidence) (f : String → Fact) :
    ((review check_58cc30052bb3_6 e).1 = .recorded ↔
      check_58cc30052bb3_6.verbs ≠ [] ∧ e.scope check_58cc30052bb3_6.context = .yes ∧
      e.sameSubject check_58cc30052bb3_6.subject = .yes ∧
      ∀ v ∈ check_58cc30052bb3_6.verbs, e.measure v check_58cc30052bb3_6.subject = .yes) ∧
    review check_58cc30052bb3_6 {e with outcome := f} = ((review check_58cc30052bb3_6 e).1, f check_58cc30052bb3_6.subject) :=
  ⟨recorded_iff check_58cc30052bb3_6 e, outcome_independent check_58cc30052bb3_6 e f⟩
example : tests check_58cc30052bb3_6 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

end LocalLaw.Supplement

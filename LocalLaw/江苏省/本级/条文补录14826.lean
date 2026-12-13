import LocalLaw.PolicyMeasures

/- 只核对明列的工作措施。主体省略时，结合完整条文核实主体、权限、条件和例外。
按同一对象分别举证。开展措施和实际结果分开记录，缺乏目标实现的证据不等于没有采取措施。
鼓励、提倡和支持不能据此推导接受方负有强制义务。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.PolicyMeasures
open LocalLaw.Conditional (Fact)

/- 《江苏省企业技术进步条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c84ec10931
原文节选
第九条（节选）　鼓励和引导各类社会资源采取多种方式建立完善中小企业公共技术服务平台。
两项措施逐项核对
-/
def check_7dea78ae7455_9 : Rule :=
  ⟨"", ["鼓励", "引导"], "各类社会资源采取多种方式建立完善中小企业公共技术服务平台"⟩
theorem rule_7dea78ae7455_9 (e : Evidence) (f : String → Fact) :
    ((review check_7dea78ae7455_9 e).1 = .recorded ↔
      check_7dea78ae7455_9.verbs ≠ [] ∧ e.scope check_7dea78ae7455_9.context = .yes ∧
      e.sameSubject check_7dea78ae7455_9.subject = .yes ∧
      ∀ v ∈ check_7dea78ae7455_9.verbs, e.measure v check_7dea78ae7455_9.subject = .yes) ∧
    review check_7dea78ae7455_9 {e with outcome := f} = ((review check_7dea78ae7455_9 e).1, f check_7dea78ae7455_9.subject) :=
  ⟨recorded_iff check_7dea78ae7455_9 e, outcome_independent check_7dea78ae7455_9 e f⟩
example : tests check_7dea78ae7455_9 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .gap, .gap, .pending, .pending] := by rfl

/- 《江苏省企业技术进步条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c84ec10931
原文节选
第十七条（节选）　鼓励企业发明创造。
工作措施与目标分列核对
-/
def check_7dea78ae7455_17 : Rule :=
  ⟨"", ["鼓励"], "企业发明创造"⟩
theorem rule_7dea78ae7455_17 (e : Evidence) (f : String → Fact) :
    ((review check_7dea78ae7455_17 e).1 = .recorded ↔
      check_7dea78ae7455_17.verbs ≠ [] ∧ e.scope check_7dea78ae7455_17.context = .yes ∧
      e.sameSubject check_7dea78ae7455_17.subject = .yes ∧
      ∀ v ∈ check_7dea78ae7455_17.verbs, e.measure v check_7dea78ae7455_17.subject = .yes) ∧
    review check_7dea78ae7455_17 {e with outcome := f} = ((review check_7dea78ae7455_17 e).1, f check_7dea78ae7455_17.subject) :=
  ⟨recorded_iff check_7dea78ae7455_17 e, outcome_independent check_7dea78ae7455_17 e f⟩
example : tests check_7dea78ae7455_17 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《江苏省企业技术进步条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c84ec10931
原文节选
第二十三条（节选）　鼓励金融机构加大对企业技术进步的融资支持力度，优先满足国家和省重点技术进步项目的融资需求。
工作措施与目标分列核对
-/
def check_7dea78ae7455_23 : Rule :=
  ⟨"", ["鼓励"], "金融机构加大对企业技术进步的融资支持力度，优先满足国家和省重点技术进步项目的融资需求"⟩
theorem rule_7dea78ae7455_23 (e : Evidence) (f : String → Fact) :
    ((review check_7dea78ae7455_23 e).1 = .recorded ↔
      check_7dea78ae7455_23.verbs ≠ [] ∧ e.scope check_7dea78ae7455_23.context = .yes ∧
      e.sameSubject check_7dea78ae7455_23.subject = .yes ∧
      ∀ v ∈ check_7dea78ae7455_23.verbs, e.measure v check_7dea78ae7455_23.subject = .yes) ∧
    review check_7dea78ae7455_23 {e with outcome := f} = ((review check_7dea78ae7455_23 e).1, f check_7dea78ae7455_23.subject) :=
  ⟨recorded_iff check_7dea78ae7455_23 e, outcome_independent check_7dea78ae7455_23 e f⟩
example : tests check_7dea78ae7455_23 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

end LocalLaw.Supplement

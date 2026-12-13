import LocalLaw.PolicyMeasures

/- 只核对明列的工作措施。主体省略时，结合完整条文核实主体、权限、条件和例外。
按同一对象分别举证。开展措施和实际结果分开记录，缺乏目标实现的证据不等于没有采取措施。
鼓励、提倡和支持不能据此推导接受方负有强制义务。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.PolicyMeasures
open LocalLaw.Conditional (Fact)

/- 《晋城市沁河流域生态保护与修复条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0931019305955d3c7780
原文节选
第七条（节选）　沁河流域实行河湖长制。
制度和政策行动的记录与成效分核
-/
def check_597826c4111f_7 : Rule :=
  ⟨"沁河流域", ["实行"], "河湖长制"⟩
theorem rule_597826c4111f_7 (e : Evidence) (f : String → Fact) :
    ((review check_597826c4111f_7 e).1 = .recorded ↔
      check_597826c4111f_7.verbs ≠ [] ∧ e.scope check_597826c4111f_7.context = .yes ∧
      e.sameSubject check_597826c4111f_7.subject = .yes ∧
      ∀ v ∈ check_597826c4111f_7.verbs, e.measure v check_597826c4111f_7.subject = .yes) ∧
    review check_597826c4111f_7 {e with outcome := f} = ((review check_597826c4111f_7 e).1, f check_597826c4111f_7.subject) :=
  ⟨recorded_iff check_597826c4111f_7 e, outcome_independent check_597826c4111f_7 e f⟩
example : tests check_597826c4111f_7 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《晋城市生活垃圾分类管理条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f880177f733dcad0f08
原文节选
第五条（节选）　生活垃圾分类坚持政府主导、市场运作、全民参与、城乡统筹、因地制宜、系统推进的原则。
制度和政策行动的记录与成效分核
-/
def check_f9da8cd4ec11_5 : Rule :=
  ⟨"生活垃圾分类", ["坚持"], "政府主导、市场运作、全民参与、城乡统筹、因地制宜、系统推进的原则"⟩
theorem rule_f9da8cd4ec11_5 (e : Evidence) (f : String → Fact) :
    ((review check_f9da8cd4ec11_5 e).1 = .recorded ↔
      check_f9da8cd4ec11_5.verbs ≠ [] ∧ e.scope check_f9da8cd4ec11_5.context = .yes ∧
      e.sameSubject check_f9da8cd4ec11_5.subject = .yes ∧
      ∀ v ∈ check_f9da8cd4ec11_5.verbs, e.measure v check_f9da8cd4ec11_5.subject = .yes) ∧
    review check_f9da8cd4ec11_5 {e with outcome := f} = ((review check_f9da8cd4ec11_5 e).1, f check_f9da8cd4ec11_5.subject) :=
  ⟨recorded_iff check_f9da8cd4ec11_5 e, outcome_independent check_f9da8cd4ec11_5 e f⟩
example : tests check_f9da8cd4ec11_5 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《晋城市电动车管理条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d43017693b10c1825e6
原文节选
第十九条（节选）　电动自行车实行免费注册登记。
制度和政策行动的记录与成效分核
-/
def check_148d9875ddd9_19 : Rule :=
  ⟨"电动自行车", ["实行"], "免费注册登记"⟩
theorem rule_148d9875ddd9_19 (e : Evidence) (f : String → Fact) :
    ((review check_148d9875ddd9_19 e).1 = .recorded ↔
      check_148d9875ddd9_19.verbs ≠ [] ∧ e.scope check_148d9875ddd9_19.context = .yes ∧
      e.sameSubject check_148d9875ddd9_19.subject = .yes ∧
      ∀ v ∈ check_148d9875ddd9_19.verbs, e.measure v check_148d9875ddd9_19.subject = .yes) ∧
    review check_148d9875ddd9_19 {e with outcome := f} = ((review check_148d9875ddd9_19 e).1, f check_148d9875ddd9_19.subject) :=
  ⟨recorded_iff check_148d9875ddd9_19 e, outcome_independent check_148d9875ddd9_19 e f⟩
example : tests check_148d9875ddd9_19 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

end LocalLaw.Supplement

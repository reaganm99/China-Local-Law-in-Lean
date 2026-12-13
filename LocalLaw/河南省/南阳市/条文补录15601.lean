import LocalLaw.PolicyMeasures

/- 只核对明列的工作措施。主体省略时，结合完整条文核实主体、权限、条件和例外。
按同一对象分别举证。开展措施和实际结果分开记录，缺乏目标实现的证据不等于没有采取措施。
鼓励、提倡和支持不能据此推导接受方负有强制义务。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.PolicyMeasures
open LocalLaw.Conditional (Fact)

/- 《南阳市大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a0808ede5a1e52
原文节选
第十五条（节选）　实行大气重污染工业项目清洁生产审核制度。
地方行动与政策成效分开记录
-/
def check_3c1549533e0f_15 : Rule :=
  ⟨"本分句适用的主体和语境，由原条文核定", ["实行"], "大气重污染工业项目清洁生产审核制度"⟩
theorem rule_3c1549533e0f_15 (e : Evidence) (f : String → Fact) :
    ((review check_3c1549533e0f_15 e).1 = .recorded ↔
      check_3c1549533e0f_15.verbs ≠ [] ∧ e.scope check_3c1549533e0f_15.context = .yes ∧
      e.sameSubject check_3c1549533e0f_15.subject = .yes ∧
      ∀ v ∈ check_3c1549533e0f_15.verbs, e.measure v check_3c1549533e0f_15.subject = .yes) ∧
    review check_3c1549533e0f_15 {e with outcome := f} = ((review check_3c1549533e0f_15 e).1, f check_3c1549533e0f_15.subject) :=
  ⟨recorded_iff check_3c1549533e0f_15 e, outcome_independent check_3c1549533e0f_15 e f⟩
example : tests check_3c1549533e0f_15 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《南阳市月季产业发展促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a0d26633b573fd
原文节选
第九条（节选）　鼓励月季生产经营主体实施有机种植。
地方行动与政策成效分开记录
-/
def check_16e515d3cf45_9 : Rule :=
  ⟨"本分句适用的主体和语境，由原条文核定", ["鼓励"], "月季生产经营主体实施有机种植"⟩
theorem rule_16e515d3cf45_9 (e : Evidence) (f : String → Fact) :
    ((review check_16e515d3cf45_9 e).1 = .recorded ↔
      check_16e515d3cf45_9.verbs ≠ [] ∧ e.scope check_16e515d3cf45_9.context = .yes ∧
      e.sameSubject check_16e515d3cf45_9.subject = .yes ∧
      ∀ v ∈ check_16e515d3cf45_9.verbs, e.measure v check_16e515d3cf45_9.subject = .yes) ∧
    review check_16e515d3cf45_9 {e with outcome := f} = ((review check_16e515d3cf45_9 e).1, f check_16e515d3cf45_9.subject) :=
  ⟨recorded_iff check_16e515d3cf45_9 e, outcome_independent check_16e515d3cf45_9 e f⟩
example : tests check_16e515d3cf45_9 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

end LocalLaw.Supplement

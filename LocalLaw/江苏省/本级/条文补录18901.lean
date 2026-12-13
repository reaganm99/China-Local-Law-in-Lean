import LocalLaw.PolicyMeasures

/- 只核对明列的工作措施。主体省略时，结合完整条文核实主体、权限、条件和例外。
按同一对象分别举证。开展措施和实际结果分开记录，缺乏目标实现的证据不等于没有采取措施。
鼓励、提倡和支持不能据此推导接受方负有强制义务。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.PolicyMeasures
open LocalLaw.Conditional (Fact)

/- 《江苏省实施《中华人民共和国全国人民代表大会和地方各级人民代表大会代表法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819c46fcc5019c93fb9d090f19
原文节选
第四条（节选）　地方各级人民代表大会代表行使法律规定的各项权利，履行法律规定的各项义务，接受原选区选民或者原选举单位的监督。
专门事项的工作原则与地方行动
-/
def check_082aca1a2496_4 : Rule :=
  ⟨"地方各级人民代表大会代表", ["行使"], "法律规定的各项权利，履行法律规定的各项义务，接受原选区选民或者原选举单位的监督"⟩
theorem rule_082aca1a2496_4 (e : Evidence) (f : String → Fact) :
    ((review check_082aca1a2496_4 e).1 = .recorded ↔
      check_082aca1a2496_4.verbs ≠ [] ∧ e.scope check_082aca1a2496_4.context = .yes ∧
      e.sameSubject check_082aca1a2496_4.subject = .yes ∧
      ∀ v ∈ check_082aca1a2496_4.verbs, e.measure v check_082aca1a2496_4.subject = .yes) ∧
    review check_082aca1a2496_4 {e with outcome := f} = ((review check_082aca1a2496_4 e).1, f check_082aca1a2496_4.subject) :=
  ⟨recorded_iff check_082aca1a2496_4 e, outcome_independent check_082aca1a2496_4 e f⟩
example : tests check_082aca1a2496_4 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《江苏省市辖区、不设区的市人民代表大会常务委员会街道工作委员会工作条例》
https://flk.npc.gov.cn/detail?id=ff80818182d99e0b0182edd897593ac4
原文节选
第七条（节选）　人大街道工委副主任协助主任工作。
专门事项的工作原则与地方行动
-/
def check_123c48696ff8_7 : Rule :=
  ⟨"人大街道工委副主任", ["协助"], "主任工作"⟩
theorem rule_123c48696ff8_7 (e : Evidence) (f : String → Fact) :
    ((review check_123c48696ff8_7 e).1 = .recorded ↔
      check_123c48696ff8_7.verbs ≠ [] ∧ e.scope check_123c48696ff8_7.context = .yes ∧
      e.sameSubject check_123c48696ff8_7.subject = .yes ∧
      ∀ v ∈ check_123c48696ff8_7.verbs, e.measure v check_123c48696ff8_7.subject = .yes) ∧
    review check_123c48696ff8_7 {e with outcome := f} = ((review check_123c48696ff8_7 e).1, f check_123c48696ff8_7.subject) :=
  ⟨recorded_iff check_123c48696ff8_7 e, outcome_independent check_123c48696ff8_7 e f⟩
example : tests check_123c48696ff8_7 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

end LocalLaw.Supplement

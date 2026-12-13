import LocalLaw.PolicyMeasures

/- 只核对明列的工作措施。主体省略时，结合完整条文核实主体、权限、条件和例外。
按同一对象分别举证。开展措施和实际结果分开记录，缺乏目标实现的证据不等于没有采取措施。
鼓励、提倡和支持不能据此推导接受方负有强制义务。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.PolicyMeasures
open LocalLaw.Conditional (Fact)

/- 《河源市新丰江水库水质保护条例》
https://flk.npc.gov.cn/detail?id=ff808181a1cf000801a210638a63363d
原文节选
第二十六条（节选）　鼓励从事畜禽养殖的单位和个人开展干清粪工艺改造，协同发展种养循环农业，就地就近消纳粪污。
地方行动与政策成效分开记录
-/
def check_55b6f8f85cc9_26 : Rule :=
  ⟨"本分句适用的主体和语境，由原条文核定", ["鼓励"], "从事畜禽养殖的单位和个人开展干清粪工艺改造，协同发展种养循环农业，就地就近消纳粪污"⟩
theorem rule_55b6f8f85cc9_26 (e : Evidence) (f : String → Fact) :
    ((review check_55b6f8f85cc9_26 e).1 = .recorded ↔
      check_55b6f8f85cc9_26.verbs ≠ [] ∧ e.scope check_55b6f8f85cc9_26.context = .yes ∧
      e.sameSubject check_55b6f8f85cc9_26.subject = .yes ∧
      ∀ v ∈ check_55b6f8f85cc9_26.verbs, e.measure v check_55b6f8f85cc9_26.subject = .yes) ∧
    review check_55b6f8f85cc9_26 {e with outcome := f} = ((review check_55b6f8f85cc9_26 e).1, f check_55b6f8f85cc9_26.subject) :=
  ⟨recorded_iff check_55b6f8f85cc9_26 e, outcome_independent check_55b6f8f85cc9_26 e f⟩
example : tests check_55b6f8f85cc9_26 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

end LocalLaw.Supplement

import LocalLaw.PolicyMeasures

/- 只核对明列的工作措施。主体省略时，结合完整条文核实主体、权限、条件和例外。
按同一对象分别举证。开展措施和实际结果分开记录，缺乏目标实现的证据不等于没有采取措施。
鼓励、提倡和支持不能据此推导接受方负有强制义务。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.PolicyMeasures
open LocalLaw.Conditional (Fact)

/- 《七台河市城市绿化条例》
https://flk.npc.gov.cn/detail?id=ff80818188c8b06b01894cbbf3432742
原文节选
第七条（节选）　优化市树、市花种植，突出地方特色。
地方行动与政策成效分开记录
-/
def check_3394170469fc_7 : Rule :=
  ⟨"本分句适用的主体和语境，由原条文核定", ["优化"], "市树、市花种植，突出地方特色"⟩
theorem rule_3394170469fc_7 (e : Evidence) (f : String → Fact) :
    ((review check_3394170469fc_7 e).1 = .recorded ↔
      check_3394170469fc_7.verbs ≠ [] ∧ e.scope check_3394170469fc_7.context = .yes ∧
      e.sameSubject check_3394170469fc_7.subject = .yes ∧
      ∀ v ∈ check_3394170469fc_7.verbs, e.measure v check_3394170469fc_7.subject = .yes) ∧
    review check_3394170469fc_7 {e with outcome := f} = ((review check_3394170469fc_7 e).1, f check_3394170469fc_7.subject) :=
  ⟨recorded_iff check_3394170469fc_7 e, outcome_independent check_3394170469fc_7 e f⟩
example : tests check_3394170469fc_7 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

end LocalLaw.Supplement

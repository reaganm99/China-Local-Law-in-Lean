import LocalLaw.PolicyMeasures

/- 只核对明列的工作措施。主体省略时，结合完整条文核实主体、权限、条件和例外。
按同一对象分别举证。开展措施和实际结果分开记录，缺乏目标实现的证据不等于没有采取措施。
鼓励、提倡和支持不能据此推导接受方负有强制义务。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.PolicyMeasures
open LocalLaw.Conditional (Fact)

/- 《新乡市政务服务条例》
https://flk.npc.gov.cn/detail?id=ff8081818d1708e0018d1a5d7acd0851
原文节选
第十三条（节选）　推进政务服务事项就近办理。
地方行动与政策成效分开记录
-/
def check_2ddb49be5c22_13 : Rule :=
  ⟨"本分句适用的主体和语境，由原条文核定", ["推进"], "政务服务事项就近办理"⟩
theorem rule_2ddb49be5c22_13 (e : Evidence) (f : String → Fact) :
    ((review check_2ddb49be5c22_13 e).1 = .recorded ↔
      check_2ddb49be5c22_13.verbs ≠ [] ∧ e.scope check_2ddb49be5c22_13.context = .yes ∧
      e.sameSubject check_2ddb49be5c22_13.subject = .yes ∧
      ∀ v ∈ check_2ddb49be5c22_13.verbs, e.measure v check_2ddb49be5c22_13.subject = .yes) ∧
    review check_2ddb49be5c22_13 {e with outcome := f} = ((review check_2ddb49be5c22_13 e).1, f check_2ddb49be5c22_13.subject) :=
  ⟨recorded_iff check_2ddb49be5c22_13 e, outcome_independent check_2ddb49be5c22_13 e f⟩
example : tests check_2ddb49be5c22_13 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

end LocalLaw.Supplement

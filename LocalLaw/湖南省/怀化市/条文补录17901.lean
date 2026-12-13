import LocalLaw.PolicyMeasures

/- 只核对明列的工作措施。主体省略时，结合完整条文核实主体、权限、条件和例外。
按同一对象分别举证。开展措施和实际结果分开记录，缺乏目标实现的证据不等于没有采取措施。
鼓励、提倡和支持不能据此推导接受方负有强制义务。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.PolicyMeasures
open LocalLaw.Conditional (Fact)

/- 《怀化国际陆港建设促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24e05b018cd78e11e2265a
原文节选
第十五条（节选）　探索建立怀化国际陆港建设选人用人身份档案封存制度。
制度和政策行动的记录与成效分核
-/
def check_c32f4876f2f3_15 : Rule :=
  ⟨"本分句适用的主体和语境，由原条文核定", ["探索"], "建立怀化国际陆港建设选人用人身份档案封存制度"⟩
theorem rule_c32f4876f2f3_15 (e : Evidence) (f : String → Fact) :
    ((review check_c32f4876f2f3_15 e).1 = .recorded ↔
      check_c32f4876f2f3_15.verbs ≠ [] ∧ e.scope check_c32f4876f2f3_15.context = .yes ∧
      e.sameSubject check_c32f4876f2f3_15.subject = .yes ∧
      ∀ v ∈ check_c32f4876f2f3_15.verbs, e.measure v check_c32f4876f2f3_15.subject = .yes) ∧
    review check_c32f4876f2f3_15 {e with outcome := f} = ((review check_c32f4876f2f3_15 e).1, f check_c32f4876f2f3_15.subject) :=
  ⟨recorded_iff check_c32f4876f2f3_15 e, outcome_independent check_c32f4876f2f3_15 e f⟩
example : tests check_c32f4876f2f3_15 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

end LocalLaw.Supplement

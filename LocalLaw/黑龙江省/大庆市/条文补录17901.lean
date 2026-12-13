import LocalLaw.PolicyMeasures

/- 只核对明列的工作措施。主体省略时，结合完整条文核实主体、权限、条件和例外。
按同一对象分别举证。开展措施和实际结果分开记录，缺乏目标实现的证据不等于没有采取措施。
鼓励、提倡和支持不能据此推导接受方负有强制义务。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.PolicyMeasures
open LocalLaw.Conditional (Fact)

/- 《大庆市数据条例》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f6cf019d85d128b87aca
原文节选
第十九条（节选）　本市依法保护数据来源者合法权益，推动基于知情同意或者存在法定事由的数据流通使用模式，保障数据来源者享有获取或者复制转移由其促成产生数据的权益。
制度和政策行动的记录与成效分核
-/
def check_b7eb3b047e78_19 : Rule :=
  ⟨"本市依法保护数据来源者合法权益，", ["推动"], "基于知情同意或者存在法定事由的数据流通使用模式，保障数据来源者享有获取或者复制转移由其促成产生数据的权益"⟩
theorem rule_b7eb3b047e78_19 (e : Evidence) (f : String → Fact) :
    ((review check_b7eb3b047e78_19 e).1 = .recorded ↔
      check_b7eb3b047e78_19.verbs ≠ [] ∧ e.scope check_b7eb3b047e78_19.context = .yes ∧
      e.sameSubject check_b7eb3b047e78_19.subject = .yes ∧
      ∀ v ∈ check_b7eb3b047e78_19.verbs, e.measure v check_b7eb3b047e78_19.subject = .yes) ∧
    review check_b7eb3b047e78_19 {e with outcome := f} = ((review check_b7eb3b047e78_19 e).1, f check_b7eb3b047e78_19.subject) :=
  ⟨recorded_iff check_b7eb3b047e78_19 e, outcome_independent check_b7eb3b047e78_19 e f⟩
example : tests check_b7eb3b047e78_19 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

end LocalLaw.Supplement

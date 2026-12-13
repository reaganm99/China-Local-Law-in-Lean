import LocalLaw.PolicyMeasures

/- 只核对明列的工作措施。主体省略时，结合完整条文核实主体、权限、条件和例外。
按同一对象分别举证。开展措施和实际结果分开记录，缺乏目标实现的证据不等于没有采取措施。
鼓励、提倡和支持不能据此推导接受方负有强制义务。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.PolicyMeasures
open LocalLaw.Conditional (Fact)

/- 《新余市颐养之家条例》
https://flk.npc.gov.cn/detail?id=ff8081817f420ac8017f52be348c3fa7
原文节选
第二十三条（节选）　倡导成立颐养之家理事会，引导和鼓励入家老年人进行自我管理、自我服务。
地方行动与政策成效分开记录
-/
def check_0ea7872f2569_23 : Rule :=
  ⟨"本分句适用的主体和语境，由原条文核定", ["倡导"], "成立颐养之家理事会，引导和鼓励入家老年人进行自我管理、自我服务"⟩
theorem rule_0ea7872f2569_23 (e : Evidence) (f : String → Fact) :
    ((review check_0ea7872f2569_23 e).1 = .recorded ↔
      check_0ea7872f2569_23.verbs ≠ [] ∧ e.scope check_0ea7872f2569_23.context = .yes ∧
      e.sameSubject check_0ea7872f2569_23.subject = .yes ∧
      ∀ v ∈ check_0ea7872f2569_23.verbs, e.measure v check_0ea7872f2569_23.subject = .yes) ∧
    review check_0ea7872f2569_23 {e with outcome := f} = ((review check_0ea7872f2569_23 e).1, f check_0ea7872f2569_23.subject) :=
  ⟨recorded_iff check_0ea7872f2569_23 e, outcome_independent check_0ea7872f2569_23 e f⟩
example : tests check_0ea7872f2569_23 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

end LocalLaw.Supplement

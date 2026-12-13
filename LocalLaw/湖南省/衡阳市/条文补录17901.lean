import LocalLaw.PolicyMeasures

/- 只核对明列的工作措施。主体省略时，结合完整条文核实主体、权限、条件和例外。
按同一对象分别举证。开展措施和实际结果分开记录，缺乏目标实现的证据不等于没有采取措施。
鼓励、提倡和支持不能据此推导接受方负有强制义务。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.PolicyMeasures
open LocalLaw.Conditional (Fact)

/- 《衡阳市农作物秸秆露天禁烧和综合利用管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817e9b2546017f01aa5f2c7771
原文节选
第十六条（节选）　鼓励推广秸秆基料化利用项目，引导农业生产经营组织和农民发展以秸秆为基料的食用菌生产、秸秆育苗等产业。
制度和政策行动的记录与成效分核
-/
def check_d9b303518fd9_16 : Rule :=
  ⟨"本分句适用的主体和语境，由原条文核定", ["鼓励"], "推广秸秆基料化利用项目，引导农业生产经营组织和农民发展以秸秆为基料的食用菌生产、秸秆育苗等产业"⟩
theorem rule_d9b303518fd9_16 (e : Evidence) (f : String → Fact) :
    ((review check_d9b303518fd9_16 e).1 = .recorded ↔
      check_d9b303518fd9_16.verbs ≠ [] ∧ e.scope check_d9b303518fd9_16.context = .yes ∧
      e.sameSubject check_d9b303518fd9_16.subject = .yes ∧
      ∀ v ∈ check_d9b303518fd9_16.verbs, e.measure v check_d9b303518fd9_16.subject = .yes) ∧
    review check_d9b303518fd9_16 {e with outcome := f} = ((review check_d9b303518fd9_16 e).1, f check_d9b303518fd9_16.subject) :=
  ⟨recorded_iff check_d9b303518fd9_16 e, outcome_independent check_d9b303518fd9_16 e f⟩
example : tests check_d9b303518fd9_16 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

end LocalLaw.Supplement

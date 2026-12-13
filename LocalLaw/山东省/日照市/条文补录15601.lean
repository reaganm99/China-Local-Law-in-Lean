import LocalLaw.PolicyMeasures

/- 只核对明列的工作措施。主体省略时，结合完整条文核实主体、权限、条件和例外。
按同一对象分别举证。开展措施和实际结果分开记录，缺乏目标实现的证据不等于没有采取措施。
鼓励、提倡和支持不能据此推导接受方负有强制义务。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.PolicyMeasures
open LocalLaw.Conditional (Fact)

/- 《日照市机动车停车条例》
https://flk.npc.gov.cn/detail?id=ff8081818364da140183ea2a2ad416dd
原文节选
第三十二条（节选）　鼓励商业设施、写字楼、旅游景区、体育场馆等停车设施在空闲时段向社会开放；
地方行动与政策成效分开记录
-/
def check_59751a7ced43_32 : Rule :=
  ⟨"本分句适用的主体和语境，由原条文核定", ["鼓励"], "商业设施、写字楼、旅游景区、体育场馆等停车设施在空闲时段向社会开放"⟩
theorem rule_59751a7ced43_32 (e : Evidence) (f : String → Fact) :
    ((review check_59751a7ced43_32 e).1 = .recorded ↔
      check_59751a7ced43_32.verbs ≠ [] ∧ e.scope check_59751a7ced43_32.context = .yes ∧
      e.sameSubject check_59751a7ced43_32.subject = .yes ∧
      ∀ v ∈ check_59751a7ced43_32.verbs, e.measure v check_59751a7ced43_32.subject = .yes) ∧
    review check_59751a7ced43_32 {e with outcome := f} = ((review check_59751a7ced43_32 e).1, f check_59751a7ced43_32.subject) :=
  ⟨recorded_iff check_59751a7ced43_32 e, outcome_independent check_59751a7ced43_32 e f⟩
example : tests check_59751a7ced43_32 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

end LocalLaw.Supplement

import LocalLaw.PolicyMeasures

/- 只核对明列的工作措施。主体省略时，结合完整条文核实主体、权限、条件和例外。
按同一对象分别举证。开展措施和实际结果分开记录，缺乏目标实现的证据不等于没有采取措施。
鼓励、提倡和支持不能据此推导接受方负有强制义务。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.PolicyMeasures
open LocalLaw.Conditional (Fact)

/- 《安阳市政务服务条例》
https://flk.npc.gov.cn/detail?id=ff8081817d4c44ae017d508f53830c27
原文节选
第四十五条（节选）　政务服务热线实行24小时工作制，全时段受理政务服务热线事项，做到有诉必接、有问必答。
制度和政策行动的记录与成效分核
-/
def check_d835a1b409e5_45 : Rule :=
  ⟨"政务服务热线", ["实行"], "24小时工作制，全时段受理政务服务热线事项，做到有诉必接、有问必答"⟩
theorem rule_d835a1b409e5_45 (e : Evidence) (f : String → Fact) :
    ((review check_d835a1b409e5_45 e).1 = .recorded ↔
      check_d835a1b409e5_45.verbs ≠ [] ∧ e.scope check_d835a1b409e5_45.context = .yes ∧
      e.sameSubject check_d835a1b409e5_45.subject = .yes ∧
      ∀ v ∈ check_d835a1b409e5_45.verbs, e.measure v check_d835a1b409e5_45.subject = .yes) ∧
    review check_d835a1b409e5_45 {e with outcome := f} = ((review check_d835a1b409e5_45 e).1, f check_d835a1b409e5_45.subject) :=
  ⟨recorded_iff check_d835a1b409e5_45 e, outcome_independent check_d835a1b409e5_45 e f⟩
example : tests check_d835a1b409e5_45 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

end LocalLaw.Supplement

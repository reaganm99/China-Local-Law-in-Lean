import LocalLaw.PolicyMeasures

/- 只核对明列的工作措施。主体省略时，结合完整条文核实主体、权限、条件和例外。
按同一对象分别举证。开展措施和实际结果分开记录，缺乏目标实现的证据不等于没有采取措施。
鼓励、提倡和支持不能据此推导接受方负有强制义务。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.PolicyMeasures
open LocalLaw.Conditional (Fact)

/- 《果洛藏族自治州全域无垃圾管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a04797309208ee
原文节选
第三条（节选）　城乡垃圾处理遵循城乡统筹、属地管理、政府主导、全民参与、分类处理的原则，实行减量化、资源化、无害化控制和管理。
制度和政策行动的记录与成效分核
-/
def check_1710a407b6c0_3 : Rule :=
  ⟨"城乡垃圾处理", ["遵循"], "城乡统筹、属地管理、政府主导、全民参与、分类处理的原则，实行减量化、资源化、无害化控制和管理"⟩
theorem rule_1710a407b6c0_3 (e : Evidence) (f : String → Fact) :
    ((review check_1710a407b6c0_3 e).1 = .recorded ↔
      check_1710a407b6c0_3.verbs ≠ [] ∧ e.scope check_1710a407b6c0_3.context = .yes ∧
      e.sameSubject check_1710a407b6c0_3.subject = .yes ∧
      ∀ v ∈ check_1710a407b6c0_3.verbs, e.measure v check_1710a407b6c0_3.subject = .yes) ∧
    review check_1710a407b6c0_3 {e with outcome := f} = ((review check_1710a407b6c0_3 e).1, f check_1710a407b6c0_3.subject) :=
  ⟨recorded_iff check_1710a407b6c0_3 e, outcome_independent check_1710a407b6c0_3 e f⟩
example : tests check_1710a407b6c0_3 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

end LocalLaw.Supplement

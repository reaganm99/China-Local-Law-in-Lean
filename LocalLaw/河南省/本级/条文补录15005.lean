import LocalLaw.PolicyMeasures

/- 只核对明列的工作措施。主体省略时，结合完整条文核实主体、权限、条件和例外。
按同一对象分别举证。开展措施和实际结果分开记录，缺乏目标实现的证据不等于没有采取措施。
鼓励、提倡和支持不能据此推导接受方负有强制义务。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.PolicyMeasures
open LocalLaw.Conditional (Fact)

/- 《河南省畜牧条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760192acdaa0677fea
原文节选
第二十六条（节选）　鼓励和扶持开发饲草饲料资源。
两项措施逐项核对
-/
def check_f4d2cdaac189_26 : Rule :=
  ⟨"", ["鼓励", "扶持"], "开发饲草饲料资源"⟩
theorem rule_f4d2cdaac189_26 (e : Evidence) (f : String → Fact) :
    ((review check_f4d2cdaac189_26 e).1 = .recorded ↔
      check_f4d2cdaac189_26.verbs ≠ [] ∧ e.scope check_f4d2cdaac189_26.context = .yes ∧
      e.sameSubject check_f4d2cdaac189_26.subject = .yes ∧
      ∀ v ∈ check_f4d2cdaac189_26.verbs, e.measure v check_f4d2cdaac189_26.subject = .yes) ∧
    review check_f4d2cdaac189_26 {e with outcome := f} = ((review check_f4d2cdaac189_26 e).1, f check_f4d2cdaac189_26.subject) :=
  ⟨recorded_iff check_f4d2cdaac189_26 e, outcome_independent check_f4d2cdaac189_26 e f⟩
example : tests check_f4d2cdaac189_26 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .gap, .gap, .pending, .pending] := by rfl

end LocalLaw.Supplement

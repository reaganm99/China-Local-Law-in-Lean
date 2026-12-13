import LocalLaw.PolicyMeasures

/- 只核对明列的工作措施。主体省略时，结合完整条文核实主体、权限、条件和例外。
按同一对象分别举证。开展措施和实际结果分开记录，缺乏目标实现的证据不等于没有采取措施。
鼓励、提倡和支持不能据此推导接受方负有强制义务。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.PolicyMeasures
open LocalLaw.Conditional (Fact)

/- 《南京市妇女权益保障条例》
https://flk.npc.gov.cn/detail?id=ff808181927f093101941699661159d1
原文节选
第二十八条（节选）　本市促进妇女心理健康，普及心理健康卫生知识。
工作措施与目标分列核对
-/
def check_b4f23f7b5c93_28 : Rule :=
  ⟨"本市", ["促进"], "妇女心理健康，普及心理健康卫生知识"⟩
theorem rule_b4f23f7b5c93_28 (e : Evidence) (f : String → Fact) :
    ((review check_b4f23f7b5c93_28 e).1 = .recorded ↔
      check_b4f23f7b5c93_28.verbs ≠ [] ∧ e.scope check_b4f23f7b5c93_28.context = .yes ∧
      e.sameSubject check_b4f23f7b5c93_28.subject = .yes ∧
      ∀ v ∈ check_b4f23f7b5c93_28.verbs, e.measure v check_b4f23f7b5c93_28.subject = .yes) ∧
    review check_b4f23f7b5c93_28 {e with outcome := f} = ((review check_b4f23f7b5c93_28 e).1, f check_b4f23f7b5c93_28.subject) :=
  ⟨recorded_iff check_b4f23f7b5c93_28 e, outcome_independent check_b4f23f7b5c93_28 e f⟩
example : tests check_b4f23f7b5c93_28 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

end LocalLaw.Supplement

import LocalLaw.PolicyMeasures

/- 只核对明列的工作措施。主体省略时，结合完整条文核实主体、权限、条件和例外。
按同一对象分别举证。开展措施和实际结果分开记录，缺乏目标实现的证据不等于没有采取措施。
鼓励、提倡和支持不能据此推导接受方负有强制义务。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.PolicyMeasures
open LocalLaw.Conditional (Fact)

/- 《长春市机动车停车场管理条例》
https://flk.npc.gov.cn/detail?id=ff80818187c29b500188280fc3131a70
原文节选
第七条（节选）　鼓励和推广应用智能化、信息化等先进技术建设和管理停车场。
两项措施逐项核对
-/
def check_a13915b9f595_7 : Rule :=
  ⟨"", ["鼓励", "推广"], "应用智能化、信息化等先进技术建设和管理停车场"⟩
theorem rule_a13915b9f595_7 (e : Evidence) (f : String → Fact) :
    ((review check_a13915b9f595_7 e).1 = .recorded ↔
      check_a13915b9f595_7.verbs ≠ [] ∧ e.scope check_a13915b9f595_7.context = .yes ∧
      e.sameSubject check_a13915b9f595_7.subject = .yes ∧
      ∀ v ∈ check_a13915b9f595_7.verbs, e.measure v check_a13915b9f595_7.subject = .yes) ∧
    review check_a13915b9f595_7 {e with outcome := f} = ((review check_a13915b9f595_7 e).1, f check_a13915b9f595_7.subject) :=
  ⟨recorded_iff check_a13915b9f595_7 e, outcome_independent check_a13915b9f595_7 e f⟩
example : tests check_a13915b9f595_7 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .gap, .gap, .pending, .pending] := by rfl

end LocalLaw.Supplement

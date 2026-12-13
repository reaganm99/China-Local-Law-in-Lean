import LocalLaw.PolicyMeasures

/- 只核对明列的工作措施。主体省略时，结合完整条文核实主体、权限、条件和例外。
按同一对象分别举证。开展措施和实际结果分开记录，缺乏目标实现的证据不等于没有采取措施。
鼓励、提倡和支持不能据此推导接受方负有强制义务。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.PolicyMeasures
open LocalLaw.Conditional (Fact)

/- 《保山市乡村清洁条例》
https://flk.npc.gov.cn/detail?id=ff8081817d9e2664017dc15fcb435a5a
原文节选
第三条（节选）　村清洁工作遵循政府主导、基层自治、多元投入、全民参与的原则。
制度和政策行动的记录与成效分核
-/
def check_84cd01a5f514_3 : Rule :=
  ⟨"村清洁工作", ["遵循"], "政府主导、基层自治、多元投入、全民参与的原则"⟩
theorem rule_84cd01a5f514_3 (e : Evidence) (f : String → Fact) :
    ((review check_84cd01a5f514_3 e).1 = .recorded ↔
      check_84cd01a5f514_3.verbs ≠ [] ∧ e.scope check_84cd01a5f514_3.context = .yes ∧
      e.sameSubject check_84cd01a5f514_3.subject = .yes ∧
      ∀ v ∈ check_84cd01a5f514_3.verbs, e.measure v check_84cd01a5f514_3.subject = .yes) ∧
    review check_84cd01a5f514_3 {e with outcome := f} = ((review check_84cd01a5f514_3 e).1, f check_84cd01a5f514_3.subject) :=
  ⟨recorded_iff check_84cd01a5f514_3 e, outcome_independent check_84cd01a5f514_3 e f⟩
example : tests check_84cd01a5f514_3 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《保山市龙陵松山战役战场遗址保护条例》
https://flk.npc.gov.cn/detail?id=2c90e5b965c6ae13016684ab6c2b05b3
原文节选
第四条（节选）　松山战役战场遗址保护工作，坚持科学规划，规范管理，有效保护，合理利用，损害担责的原则。
制度和政策行动的记录与成效分核
-/
def check_43f55ebdc6cc_4 : Rule :=
  ⟨"松山战役战场遗址保护工作，", ["坚持"], "科学规划，规范管理，有效保护，合理利用，损害担责的原则"⟩
theorem rule_43f55ebdc6cc_4 (e : Evidence) (f : String → Fact) :
    ((review check_43f55ebdc6cc_4 e).1 = .recorded ↔
      check_43f55ebdc6cc_4.verbs ≠ [] ∧ e.scope check_43f55ebdc6cc_4.context = .yes ∧
      e.sameSubject check_43f55ebdc6cc_4.subject = .yes ∧
      ∀ v ∈ check_43f55ebdc6cc_4.verbs, e.measure v check_43f55ebdc6cc_4.subject = .yes) ∧
    review check_43f55ebdc6cc_4 {e with outcome := f} = ((review check_43f55ebdc6cc_4 e).1, f check_43f55ebdc6cc_4.subject) :=
  ⟨recorded_iff check_43f55ebdc6cc_4 e, outcome_independent check_43f55ebdc6cc_4 e f⟩
example : tests check_43f55ebdc6cc_4 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

end LocalLaw.Supplement

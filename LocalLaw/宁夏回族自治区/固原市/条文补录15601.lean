import LocalLaw.PolicyMeasures

/- 只核对明列的工作措施。主体省略时，结合完整条文核实主体、权限、条件和例外。
按同一对象分别举证。开展措施和实际结果分开记录，缺乏目标实现的证据不等于没有采取措施。
鼓励、提倡和支持不能据此推导接受方负有强制义务。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.PolicyMeasures
open LocalLaw.Conditional (Fact)

/- 《固原市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff80818189b5beeb018a0263fc4a613a
原文节选
第五条（节选）　市、县（区）精神文明建设工作指导机构统筹推进本行政区域内的文明行为促进工作，建立文明行为促进工作考评制度和激励奖惩制度。
地方行动与政策成效分开记录
-/
def check_17f1a77338db_5 : Rule :=
  ⟨"市、县（区）精神文明建设工作指导机构", ["统筹"], "推进本行政区域内的文明行为促进工作，建立文明行为促进工作考评制度和激励奖惩制度"⟩
theorem rule_17f1a77338db_5 (e : Evidence) (f : String → Fact) :
    ((review check_17f1a77338db_5 e).1 = .recorded ↔
      check_17f1a77338db_5.verbs ≠ [] ∧ e.scope check_17f1a77338db_5.context = .yes ∧
      e.sameSubject check_17f1a77338db_5.subject = .yes ∧
      ∀ v ∈ check_17f1a77338db_5.verbs, e.measure v check_17f1a77338db_5.subject = .yes) ∧
    review check_17f1a77338db_5 {e with outcome := f} = ((review check_17f1a77338db_5 e).1, f check_17f1a77338db_5.subject) :=
  ⟨recorded_iff check_17f1a77338db_5 e, outcome_independent check_17f1a77338db_5 e f⟩
example : tests check_17f1a77338db_5 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

end LocalLaw.Supplement

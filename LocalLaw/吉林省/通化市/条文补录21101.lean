import LocalLaw.PolicyMeasures

/- 只核对明列的工作措施。主体省略时，结合完整条文核实主体、权限、条件和例外。
按同一对象分别举证。开展措施和实际结果分开记录，缺乏目标实现的证据不等于没有采取措施。
鼓励、提倡和支持不能据此推导接受方负有强制义务。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.PolicyMeasures
open LocalLaw.Conditional (Fact)

/- 《通化市人才发展促进条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c10170853db55110ef
原文节选
第二十八条（节选）　建立健全科学化、社会化、市场化的人才评价机制，发挥政府、市场、专业组织、用人单位等多元评价主体作用，以人才的品德、知识、能力和业绩为重点，分类别、分层次对人才进行评价，并将评价结果作为奖励、激励的重要参考依据。
地方治理明确措施的记录
-/
def check_34d62b761880_28 : Rule :=
  ⟨"按原文核实本地适用主体、条件及例外", ["建立"], "健全科学化、社会化、市场化的人才评价机制"⟩
theorem rule_34d62b761880_28 (e : Evidence) (f : String → Fact) :
    ((review check_34d62b761880_28 e).1 = .recorded ↔
      check_34d62b761880_28.verbs ≠ [] ∧ e.scope check_34d62b761880_28.context = .yes ∧
      e.sameSubject check_34d62b761880_28.subject = .yes ∧
      ∀ v ∈ check_34d62b761880_28.verbs, e.measure v check_34d62b761880_28.subject = .yes) ∧
    review check_34d62b761880_28 {e with outcome := f} = ((review check_34d62b761880_28 e).1, f check_34d62b761880_28.subject) :=
  ⟨recorded_iff check_34d62b761880_28 e, outcome_independent check_34d62b761880_28 e f⟩
example : tests check_34d62b761880_28 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

end LocalLaw.Supplement

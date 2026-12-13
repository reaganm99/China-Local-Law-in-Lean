import LocalLaw.PolicyMeasures

/- 只核对明列的工作措施。主体省略时，结合完整条文核实主体、权限、条件和例外。
按同一对象分别举证。开展措施和实际结果分开记录，缺乏目标实现的证据不等于没有采取措施。
鼓励、提倡和支持不能据此推导接受方负有强制义务。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.PolicyMeasures
open LocalLaw.Conditional (Fact)

/- 《林芝市人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=ff808181971b83ab0197a9dda4595000
原文节选
第四条（节选）　市人民代表大会实行民主集中制原则。
工作措施与目标分列核对
-/
def check_bbf407120c28_4 : Rule :=
  ⟨"市人民代表大会", ["实行"], "民主集中制原则"⟩
theorem rule_bbf407120c28_4 (e : Evidence) (f : String → Fact) :
    ((review check_bbf407120c28_4 e).1 = .recorded ↔
      check_bbf407120c28_4.verbs ≠ [] ∧ e.scope check_bbf407120c28_4.context = .yes ∧
      e.sameSubject check_bbf407120c28_4.subject = .yes ∧
      ∀ v ∈ check_bbf407120c28_4.verbs, e.measure v check_bbf407120c28_4.subject = .yes) ∧
    review check_bbf407120c28_4 {e with outcome := f} = ((review check_bbf407120c28_4 e).1, f check_bbf407120c28_4.subject) :=
  ⟨recorded_iff check_bbf407120c28_4 e, outcome_independent check_bbf407120c28_4 e f⟩
example : tests check_bbf407120c28_4 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

end LocalLaw.Supplement

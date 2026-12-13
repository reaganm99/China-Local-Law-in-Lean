import LocalLaw.PolicyMeasures

/- 只核对明列的工作措施。主体省略时，结合完整条文核实主体、权限、条件和例外。
按同一对象分别举证。开展措施和实际结果分开记录，缺乏目标实现的证据不等于没有采取措施。
鼓励、提倡和支持不能据此推导接受方负有强制义务。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.PolicyMeasures
open LocalLaw.Conditional (Fact)

/- 《西安市秦岭生态环境保护条例》
https://flk.npc.gov.cn/detail?id=ff80818191504445019193468dc31281
原文节选
第八十二条（节选）　提倡文明祭祀和以植树方式取代土葬坟头。
工作措施与目标分列核对
-/
def check_d3c2dd0ec7f5_82 : Rule :=
  ⟨"", ["提倡"], "文明祭祀和以植树方式取代土葬坟头"⟩
theorem rule_d3c2dd0ec7f5_82 (e : Evidence) (f : String → Fact) :
    ((review check_d3c2dd0ec7f5_82 e).1 = .recorded ↔
      check_d3c2dd0ec7f5_82.verbs ≠ [] ∧ e.scope check_d3c2dd0ec7f5_82.context = .yes ∧
      e.sameSubject check_d3c2dd0ec7f5_82.subject = .yes ∧
      ∀ v ∈ check_d3c2dd0ec7f5_82.verbs, e.measure v check_d3c2dd0ec7f5_82.subject = .yes) ∧
    review check_d3c2dd0ec7f5_82 {e with outcome := f} = ((review check_d3c2dd0ec7f5_82 e).1, f check_d3c2dd0ec7f5_82.subject) :=
  ⟨recorded_iff check_d3c2dd0ec7f5_82 e, outcome_independent check_d3c2dd0ec7f5_82 e f⟩
example : tests check_d3c2dd0ec7f5_82 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

end LocalLaw.Supplement

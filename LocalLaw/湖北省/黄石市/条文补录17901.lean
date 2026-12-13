import LocalLaw.PolicyMeasures

/- 只核对明列的工作措施。主体省略时，结合完整条文核实主体、权限、条件和例外。
按同一对象分别举证。开展措施和实际结果分开记录，缺乏目标实现的证据不等于没有采取措施。
鼓励、提倡和支持不能据此推导接受方负有强制义务。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.PolicyMeasures
open LocalLaw.Conditional (Fact)

/- 《黄石市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a04646fb5b671f
原文节选
第三条（节选）　文明行为促进工作遵循党委统一领导、政府组织实施、社会共同参与的原则，坚持法治与德治相结合，建立共建、共治、共享的长效机制。
制度和政策行动的记录与成效分核
-/
def check_c5c7a528b6c9_3 : Rule :=
  ⟨"文明行为促进工作", ["遵循"], "党委统一领导、政府组织实施、社会共同参与的原则，坚持法治与德治相结合，建立共建、共治、共享的长效机制"⟩
theorem rule_c5c7a528b6c9_3 (e : Evidence) (f : String → Fact) :
    ((review check_c5c7a528b6c9_3 e).1 = .recorded ↔
      check_c5c7a528b6c9_3.verbs ≠ [] ∧ e.scope check_c5c7a528b6c9_3.context = .yes ∧
      e.sameSubject check_c5c7a528b6c9_3.subject = .yes ∧
      ∀ v ∈ check_c5c7a528b6c9_3.verbs, e.measure v check_c5c7a528b6c9_3.subject = .yes) ∧
    review check_c5c7a528b6c9_3 {e with outcome := f} = ((review check_c5c7a528b6c9_3 e).1, f check_c5c7a528b6c9_3.subject) :=
  ⟨recorded_iff check_c5c7a528b6c9_3 e, outcome_independent check_c5c7a528b6c9_3 e f⟩
example : tests check_c5c7a528b6c9_3 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

end LocalLaw.Supplement

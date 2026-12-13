import LocalLaw.PolicyMeasures

/- 只核对明列的工作措施。主体省略时，结合完整条文核实主体、权限、条件和例外。
按同一对象分别举证。开展措施和实际结果分开记录，缺乏目标实现的证据不等于没有采取措施。
鼓励、提倡和支持不能据此推导接受方负有强制义务。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.PolicyMeasures
open LocalLaw.Conditional (Fact)

/- 《鹤岗市农村人居环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a143c8a1166cda
原文节选
第三条（节选）　农村人居环境卫生管理坚持政府主导、属地管理、村民主体、社会参与、因地制宜的原则，逐步实现农村人居环境卫生管理的规范化、精细化、长效化。
制度和政策行动的记录与成效分核
-/
def check_82cd2ca53bbc_3 : Rule :=
  ⟨"农村人居环境卫生管理", ["坚持"], "政府主导、属地管理、村民主体、社会参与、因地制宜的原则，逐步实现农村人居环境卫生管理的规范化、精细化、长效化"⟩
theorem rule_82cd2ca53bbc_3 (e : Evidence) (f : String → Fact) :
    ((review check_82cd2ca53bbc_3 e).1 = .recorded ↔
      check_82cd2ca53bbc_3.verbs ≠ [] ∧ e.scope check_82cd2ca53bbc_3.context = .yes ∧
      e.sameSubject check_82cd2ca53bbc_3.subject = .yes ∧
      ∀ v ∈ check_82cd2ca53bbc_3.verbs, e.measure v check_82cd2ca53bbc_3.subject = .yes) ∧
    review check_82cd2ca53bbc_3 {e with outcome := f} = ((review check_82cd2ca53bbc_3 e).1, f check_82cd2ca53bbc_3.subject) :=
  ⟨recorded_iff check_82cd2ca53bbc_3 e, outcome_independent check_82cd2ca53bbc_3 e f⟩
example : tests check_82cd2ca53bbc_3 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

end LocalLaw.Supplement

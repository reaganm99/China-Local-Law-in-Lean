import LocalLaw.PolicyMeasures

/- 只核对明列的工作措施。主体省略时，结合完整条文核实主体、权限、条件和例外。
按同一对象分别举证。开展措施和实际结果分开记录，缺乏目标实现的证据不等于没有采取措施。
鼓励、提倡和支持不能据此推导接受方负有强制义务。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.PolicyMeasures
open LocalLaw.Conditional (Fact)

/- 《黔南布依族苗族自治州天然林保护条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb6200722a0163fc3157cc70ba
原文节选
第九条（节选）　天然林保护实行分级管控，根据生态系统脆弱性、敏感性和服务功能的重要程度，分为一级管控区和二级管控区。
制度和政策行动的记录与成效分核
-/
def check_10e42e71b973_9 : Rule :=
  ⟨"天然林保护", ["实行"], "分级管控，根据生态系统脆弱性、敏感性和服务功能的重要程度，分为一级管控区和二级管控区"⟩
theorem rule_10e42e71b973_9 (e : Evidence) (f : String → Fact) :
    ((review check_10e42e71b973_9 e).1 = .recorded ↔
      check_10e42e71b973_9.verbs ≠ [] ∧ e.scope check_10e42e71b973_9.context = .yes ∧
      e.sameSubject check_10e42e71b973_9.subject = .yes ∧
      ∀ v ∈ check_10e42e71b973_9.verbs, e.measure v check_10e42e71b973_9.subject = .yes) ∧
    review check_10e42e71b973_9 {e with outcome := f} = ((review check_10e42e71b973_9 e).1, f check_10e42e71b973_9.subject) :=
  ⟨recorded_iff check_10e42e71b973_9 e, outcome_independent check_10e42e71b973_9 e f⟩
example : tests check_10e42e71b973_9 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《黔南布依族苗族自治州樟江流域保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a06639a0cb6f9b
原文节选
第五条（节选）　樟江流域全面实行河长制。
制度和政策行动的记录与成效分核
-/
def check_8afa5423811a_5 : Rule :=
  ⟨"樟江流域全面", ["实行"], "河长制"⟩
theorem rule_8afa5423811a_5 (e : Evidence) (f : String → Fact) :
    ((review check_8afa5423811a_5 e).1 = .recorded ↔
      check_8afa5423811a_5.verbs ≠ [] ∧ e.scope check_8afa5423811a_5.context = .yes ∧
      e.sameSubject check_8afa5423811a_5.subject = .yes ∧
      ∀ v ∈ check_8afa5423811a_5.verbs, e.measure v check_8afa5423811a_5.subject = .yes) ∧
    review check_8afa5423811a_5 {e with outcome := f} = ((review check_8afa5423811a_5 e).1, f check_8afa5423811a_5.subject) :=
  ⟨recorded_iff check_8afa5423811a_5 e, outcome_independent check_8afa5423811a_5 e f⟩
example : tests check_8afa5423811a_5 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

end LocalLaw.Supplement

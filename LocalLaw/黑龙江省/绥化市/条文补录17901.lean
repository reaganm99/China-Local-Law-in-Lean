import LocalLaw.PolicyMeasures

/- 只核对明列的工作措施。主体省略时，结合完整条文核实主体、权限、条件和例外。
按同一对象分别举证。开展措施和实际结果分开记录，缺乏目标实现的证据不等于没有采取措施。
鼓励、提倡和支持不能据此推导接受方负有强制义务。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.PolicyMeasures
open LocalLaw.Conditional (Fact)

/- 《绥化市机动车停车管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818bd2739d018bf0b058ac73a3
原文节选
第三条（节选）　坚持政府主导、科学规划、多元共建、合理供给、方便公众的原则，建立以“配建停车设施为主、路外公共停车设施为辅、路内停车为补充”的停车保障系统。
制度和政策行动的记录与成效分核
-/
def check_ccd3b0747a7a_3 : Rule :=
  ⟨"本分句适用的主体和语境，由原条文核定", ["坚持"], "政府主导、科学规划、多元共建、合理供给、方便公众的原则，建立以“配建停车设施为主、路外公共停车设施为辅、路内停车为补充”的停车保障系统"⟩
theorem rule_ccd3b0747a7a_3 (e : Evidence) (f : String → Fact) :
    ((review check_ccd3b0747a7a_3 e).1 = .recorded ↔
      check_ccd3b0747a7a_3.verbs ≠ [] ∧ e.scope check_ccd3b0747a7a_3.context = .yes ∧
      e.sameSubject check_ccd3b0747a7a_3.subject = .yes ∧
      ∀ v ∈ check_ccd3b0747a7a_3.verbs, e.measure v check_ccd3b0747a7a_3.subject = .yes) ∧
    review check_ccd3b0747a7a_3 {e with outcome := f} = ((review check_ccd3b0747a7a_3 e).1, f check_ccd3b0747a7a_3.subject) :=
  ⟨recorded_iff check_ccd3b0747a7a_3 e, outcome_independent check_ccd3b0747a7a_3 e f⟩
example : tests check_ccd3b0747a7a_3 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《绥化市机动车停车管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818bd2739d018bf0b058ac73a3
原文节选
第二十九条（节选）　道路路内停车位有偿使用收入纳入政府非税收入管理，收入上缴财政，实行收入和支出分离制度，并定期向社会公开。
制度和政策行动的记录与成效分核
-/
def check_ccd3b0747a7a_29 : Rule :=
  ⟨"道路路内停车位有偿使用收入纳入政府非税收入管理，收入上缴财政，", ["实行"], "收入和支出分离制度，并定期向社会公开"⟩
theorem rule_ccd3b0747a7a_29 (e : Evidence) (f : String → Fact) :
    ((review check_ccd3b0747a7a_29 e).1 = .recorded ↔
      check_ccd3b0747a7a_29.verbs ≠ [] ∧ e.scope check_ccd3b0747a7a_29.context = .yes ∧
      e.sameSubject check_ccd3b0747a7a_29.subject = .yes ∧
      ∀ v ∈ check_ccd3b0747a7a_29.verbs, e.measure v check_ccd3b0747a7a_29.subject = .yes) ∧
    review check_ccd3b0747a7a_29 {e with outcome := f} = ((review check_ccd3b0747a7a_29 e).1, f check_ccd3b0747a7a_29.subject) :=
  ⟨recorded_iff check_ccd3b0747a7a_29 e, outcome_independent check_ccd3b0747a7a_29 e f⟩
example : tests check_ccd3b0747a7a_29 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

end LocalLaw.Supplement

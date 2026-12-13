import LocalLaw.PolicyMeasures

/- 只核对明列的工作措施。主体省略时，结合完整条文核实主体、权限、条件和例外。
按同一对象分别举证。开展措施和实际结果分开记录，缺乏目标实现的证据不等于没有采取措施。
鼓励、提倡和支持不能据此推导接受方负有强制义务。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.PolicyMeasures
open LocalLaw.Conditional (Fact)

/- 《玉溪市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8081817db1b755017dc15b7270261f
原文节选
第三条（节选）　文明行为促进工作遵循党委领导、政府推进、社会共建、全民参与的原则，坚持法治与德治结合、倡导与治理并举，发挥公民主体作用，形成共建、共治、共享的社会治理格局。
制度和政策行动的记录与成效分核
-/
def check_ebc49b155cab_3 : Rule :=
  ⟨"文明行为促进工作", ["遵循"], "党委领导、政府推进、社会共建、全民参与的原则，坚持法治与德治结合、倡导与治理并举，发挥公民主体作用，形成共建、共治、共享的社会治理格局"⟩
theorem rule_ebc49b155cab_3 (e : Evidence) (f : String → Fact) :
    ((review check_ebc49b155cab_3 e).1 = .recorded ↔
      check_ebc49b155cab_3.verbs ≠ [] ∧ e.scope check_ebc49b155cab_3.context = .yes ∧
      e.sameSubject check_ebc49b155cab_3.subject = .yes ∧
      ∀ v ∈ check_ebc49b155cab_3.verbs, e.measure v check_ebc49b155cab_3.subject = .yes) ∧
    review check_ebc49b155cab_3 {e with outcome := f} = ((review check_ebc49b155cab_3 e).1, f check_ebc49b155cab_3.subject) :=
  ⟨recorded_iff check_ebc49b155cab_3 e, outcome_independent check_ebc49b155cab_3 e f⟩
example : tests check_ebc49b155cab_3 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《玉溪市革命遗址保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a13416bbee7a89
原文节选
第四条（节选）　革命遗址的保护，坚持保护为主、合理利用，政府主导、社会参与，突出重点、属地管理的原则，保持革命遗址的历史真实性、风貌完整性和文化延续性，强化教育功能，注重社会效益。
制度和政策行动的记录与成效分核
-/
def check_5db6512e4cd0_4 : Rule :=
  ⟨"革命遗址的保护，", ["坚持"], "保护为主、合理利用，政府主导、社会参与，突出重点、属地管理的原则，保持革命遗址的历史真实性、风貌完整性和文化延续性，强化教育功能，注重社会效益"⟩
theorem rule_5db6512e4cd0_4 (e : Evidence) (f : String → Fact) :
    ((review check_5db6512e4cd0_4 e).1 = .recorded ↔
      check_5db6512e4cd0_4.verbs ≠ [] ∧ e.scope check_5db6512e4cd0_4.context = .yes ∧
      e.sameSubject check_5db6512e4cd0_4.subject = .yes ∧
      ∀ v ∈ check_5db6512e4cd0_4.verbs, e.measure v check_5db6512e4cd0_4.subject = .yes) ∧
    review check_5db6512e4cd0_4 {e with outcome := f} = ((review check_5db6512e4cd0_4 e).1, f check_5db6512e4cd0_4.subject) :=
  ⟨recorded_iff check_5db6512e4cd0_4 e, outcome_independent check_5db6512e4cd0_4 e f⟩
example : tests check_5db6512e4cd0_4 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

end LocalLaw.Supplement

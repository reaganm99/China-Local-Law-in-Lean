import LocalLaw.PolicyMeasures

/- 只核对明列的工作措施。主体省略时，结合完整条文核实主体、权限、条件和例外。
按同一对象分别举证。开展措施和实际结果分开记录，缺乏目标实现的证据不等于没有采取措施。
鼓励、提倡和支持不能据此推导接受方负有强制义务。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.PolicyMeasures
open LocalLaw.Conditional (Fact)

/- 《池州市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d4301754a406d0b1b3a
原文节选
第十七条（节选）　关爱和尊重残疾人，推进无障碍设施建设，为残疾人参与社会生活提供便利。
制度和政策行动的记录与成效分核
-/
def check_13d2d2e04aa2_17 : Rule :=
  ⟨"关爱和尊重残疾人，", ["推进"], "无障碍设施建设，为残疾人参与社会生活提供便利"⟩
theorem rule_13d2d2e04aa2_17 (e : Evidence) (f : String → Fact) :
    ((review check_13d2d2e04aa2_17 e).1 = .recorded ↔
      check_13d2d2e04aa2_17.verbs ≠ [] ∧ e.scope check_13d2d2e04aa2_17.context = .yes ∧
      e.sameSubject check_13d2d2e04aa2_17.subject = .yes ∧
      ∀ v ∈ check_13d2d2e04aa2_17.verbs, e.measure v check_13d2d2e04aa2_17.subject = .yes) ∧
    review check_13d2d2e04aa2_17 {e with outcome := f} = ((review check_13d2d2e04aa2_17 e).1, f check_13d2d2e04aa2_17.subject) :=
  ⟨recorded_iff check_13d2d2e04aa2_17 e, outcome_independent check_13d2d2e04aa2_17 e f⟩
example : tests check_13d2d2e04aa2_17 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《池州市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d4301754a406d0b1b3a
原文节选
第十八条（节选）　关爱和尊重老年人，推进养老设施建设，完善养老服务功能，为老年人参与社会生活提供便利。
制度和政策行动的记录与成效分核
-/
def check_13d2d2e04aa2_18 : Rule :=
  ⟨"关爱和尊重老年人，", ["推进"], "养老设施建设，完善养老服务功能，为老年人参与社会生活提供便利"⟩
theorem rule_13d2d2e04aa2_18 (e : Evidence) (f : String → Fact) :
    ((review check_13d2d2e04aa2_18 e).1 = .recorded ↔
      check_13d2d2e04aa2_18.verbs ≠ [] ∧ e.scope check_13d2d2e04aa2_18.context = .yes ∧
      e.sameSubject check_13d2d2e04aa2_18.subject = .yes ∧
      ∀ v ∈ check_13d2d2e04aa2_18.verbs, e.measure v check_13d2d2e04aa2_18.subject = .yes) ∧
    review check_13d2d2e04aa2_18 {e with outcome := f} = ((review check_13d2d2e04aa2_18 e).1, f check_13d2d2e04aa2_18.subject) :=
  ⟨recorded_iff check_13d2d2e04aa2_18 e, outcome_independent check_13d2d2e04aa2_18 e f⟩
example : tests check_13d2d2e04aa2_18 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

end LocalLaw.Supplement

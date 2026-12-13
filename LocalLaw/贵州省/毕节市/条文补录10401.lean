import LocalLaw.PolicyMeasures

/- 只核对明列的工作措施。主体省略时，结合完整条文核实主体、权限、条件和例外。
按同一对象分别举证。开展措施和实际结果分开记录，缺乏目标实现的证据不等于没有采取措施。
鼓励、提倡和支持不能据此推导接受方负有强制义务。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.PolicyMeasures
open LocalLaw.Conditional (Fact)

/- 《毕节市地方立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601967b49319d1527
原文节选
第四条（节选）　市人民代表大会及其常务委员会加强对立法工作的组织协调，发挥在立法工作中的主导作用。
工作措施与目标分列核对
-/
def check_637dda4ef60e_4 : Rule :=
  ⟨"市人民代表大会及其常务委员会", ["加强"], "对立法工作的组织协调，发挥在立法工作中的主导作用"⟩
theorem rule_637dda4ef60e_4 (e : Evidence) (f : String → Fact) :
    ((review check_637dda4ef60e_4 e).1 = .recorded ↔
      check_637dda4ef60e_4.verbs ≠ [] ∧ e.scope check_637dda4ef60e_4.context = .yes ∧
      e.sameSubject check_637dda4ef60e_4.subject = .yes ∧
      ∀ v ∈ check_637dda4ef60e_4.verbs, e.measure v check_637dda4ef60e_4.subject = .yes) ∧
    review check_637dda4ef60e_4 {e with outcome := f} = ((review check_637dda4ef60e_4 e).1, f check_637dda4ef60e_4.subject) :=
  ⟨recorded_iff check_637dda4ef60e_4 e, outcome_independent check_637dda4ef60e_4 e f⟩
example : tests check_637dda4ef60e_4 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《毕节市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a069ff634902e2
原文节选
第五条（节选）　提倡厉行节约，反对铺张浪费。
工作措施与目标分列核对
-/
def check_4000e221409e_5 : Rule :=
  ⟨"", ["提倡"], "厉行节约，反对铺张浪费"⟩
theorem rule_4000e221409e_5 (e : Evidence) (f : String → Fact) :
    ((review check_4000e221409e_5 e).1 = .recorded ↔
      check_4000e221409e_5.verbs ≠ [] ∧ e.scope check_4000e221409e_5.context = .yes ∧
      e.sameSubject check_4000e221409e_5.subject = .yes ∧
      ∀ v ∈ check_4000e221409e_5.verbs, e.measure v check_4000e221409e_5.subject = .yes) ∧
    review check_4000e221409e_5 {e with outcome := f} = ((review check_4000e221409e_5 e).1, f check_4000e221409e_5.subject) :=
  ⟨recorded_iff check_4000e221409e_5 e, outcome_independent check_4000e221409e_5 e f⟩
example : tests check_4000e221409e_5 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《毕节市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a069ff634902e2
原文节选
第十八条（节选）　鼓励餐饮服务业推广点餐计量收费，科学合理设计菜单，标明食材份量，注明消费人数，引导消费者适度消费。
工作措施与目标分列核对
-/
def check_4000e221409e_18 : Rule :=
  ⟨"", ["鼓励"], "餐饮服务业推广点餐计量收费，科学合理设计菜单，标明食材份量，注明消费人数，引导消费者适度消费"⟩
theorem rule_4000e221409e_18 (e : Evidence) (f : String → Fact) :
    ((review check_4000e221409e_18 e).1 = .recorded ↔
      check_4000e221409e_18.verbs ≠ [] ∧ e.scope check_4000e221409e_18.context = .yes ∧
      e.sameSubject check_4000e221409e_18.subject = .yes ∧
      ∀ v ∈ check_4000e221409e_18.verbs, e.measure v check_4000e221409e_18.subject = .yes) ∧
    review check_4000e221409e_18 {e with outcome := f} = ((review check_4000e221409e_18 e).1, f check_4000e221409e_18.subject) :=
  ⟨recorded_iff check_4000e221409e_18 e, outcome_independent check_4000e221409e_18 e f⟩
example : tests check_4000e221409e_18 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

end LocalLaw.Supplement

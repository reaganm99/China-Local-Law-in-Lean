import LocalLaw.PolicyMeasures

/- 只核对明列的工作措施。主体省略时，结合完整条文核实主体、权限、条件和例外。
按同一对象分别举证。开展措施和实际结果分开记录，缺乏目标实现的证据不等于没有采取措施。
鼓励、提倡和支持不能据此推导接受方负有强制义务。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.PolicyMeasures
open LocalLaw.Conditional (Fact)

/- 《邯郸市城市供水用水管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817f420ac8017f498d56872c86
原文节选
第四条（节选）　城市供水实行合理开发水源和计划用水、节约用水相结合，保障供水与确保水质相结合的原则，优先保证城市生活用水，统筹兼顾工业用水和其他各项建设用水。
制度和政策行动的记录与成效分核
-/
def check_fa176c358cbc_4 : Rule :=
  ⟨"城市供水", ["实行"], "合理开发水源和计划用水、节约用水相结合，保障供水与确保水质相结合的原则，优先保证城市生活用水，统筹兼顾工业用水和其他各项建设用水"⟩
theorem rule_fa176c358cbc_4 (e : Evidence) (f : String → Fact) :
    ((review check_fa176c358cbc_4 e).1 = .recorded ↔
      check_fa176c358cbc_4.verbs ≠ [] ∧ e.scope check_fa176c358cbc_4.context = .yes ∧
      e.sameSubject check_fa176c358cbc_4.subject = .yes ∧
      ∀ v ∈ check_fa176c358cbc_4.verbs, e.measure v check_fa176c358cbc_4.subject = .yes) ∧
    review check_fa176c358cbc_4 {e with outcome := f} = ((review check_fa176c358cbc_4 e).1, f check_fa176c358cbc_4.subject) :=
  ⟨recorded_iff check_fa176c358cbc_4 e, outcome_independent check_fa176c358cbc_4 e f⟩
example : tests check_fa176c358cbc_4 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《邯郸市基本农田保护管理规定》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161287cba7f3839
原文节选
第十一条（节选）　基本农田保护区的划定工作以乡（镇）为单位进行，县（市）、区土地管理部门会同同级农业行政主管部门，组织乡（镇）人民政府和村民委员会，对辖区内的基本农田逐块定位、划界，设立保护标志，建立管理档案，制定保护措施。
制度和政策行动的记录与成效分核
-/
def check_057d1334abd3_11 : Rule :=
  ⟨"基本农田保护区的划定工作以乡（镇）为单位进行，县（市）、区土地管理部门会同同级农业行政主管部门，组织乡（镇）人民政府和村民委员会，对辖区内的基本农田逐块定位、划界，", ["设立"], "保护标志，建立管理档案，制定保护措施"⟩
theorem rule_057d1334abd3_11 (e : Evidence) (f : String → Fact) :
    ((review check_057d1334abd3_11 e).1 = .recorded ↔
      check_057d1334abd3_11.verbs ≠ [] ∧ e.scope check_057d1334abd3_11.context = .yes ∧
      e.sameSubject check_057d1334abd3_11.subject = .yes ∧
      ∀ v ∈ check_057d1334abd3_11.verbs, e.measure v check_057d1334abd3_11.subject = .yes) ∧
    review check_057d1334abd3_11 {e with outcome := f} = ((review check_057d1334abd3_11 e).1, f check_057d1334abd3_11.subject) :=
  ⟨recorded_iff check_057d1334abd3_11 e, outcome_independent check_057d1334abd3_11 e f⟩
example : tests check_057d1334abd3_11 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《邯郸市学校安全管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612815c8dc568d
原文节选
第三条（节选）　学校安全工作遵循以人为本、积极预防、依法管理、社会参与、各负其责的原则。
制度和政策行动的记录与成效分核
-/
def check_a968ed3179a0_3 : Rule :=
  ⟨"学校安全工作", ["遵循"], "以人为本、积极预防、依法管理、社会参与、各负其责的原则"⟩
theorem rule_a968ed3179a0_3 (e : Evidence) (f : String → Fact) :
    ((review check_a968ed3179a0_3 e).1 = .recorded ↔
      check_a968ed3179a0_3.verbs ≠ [] ∧ e.scope check_a968ed3179a0_3.context = .yes ∧
      e.sameSubject check_a968ed3179a0_3.subject = .yes ∧
      ∀ v ∈ check_a968ed3179a0_3.verbs, e.measure v check_a968ed3179a0_3.subject = .yes) ∧
    review check_a968ed3179a0_3 {e with outcome := f} = ((review check_a968ed3179a0_3 e).1, f check_a968ed3179a0_3.subject) :=
  ⟨recorded_iff check_a968ed3179a0_3 e, outcome_independent check_a968ed3179a0_3 e f⟩
example : tests check_a968ed3179a0_3 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《邯郸市居住证条例》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f588019d9081a9ed6948
原文节选
第六条（节选）　居住证的申领，实行自愿原则。
制度和政策行动的记录与成效分核
-/
def check_6a37607592b5_6 : Rule :=
  ⟨"居住证的申领，", ["实行"], "自愿原则"⟩
theorem rule_6a37607592b5_6 (e : Evidence) (f : String → Fact) :
    ((review check_6a37607592b5_6 e).1 = .recorded ↔
      check_6a37607592b5_6.verbs ≠ [] ∧ e.scope check_6a37607592b5_6.context = .yes ∧
      e.sameSubject check_6a37607592b5_6.subject = .yes ∧
      ∀ v ∈ check_6a37607592b5_6.verbs, e.measure v check_6a37607592b5_6.subject = .yes) ∧
    review check_6a37607592b5_6 {e with outcome := f} = ((review check_6a37607592b5_6 e).1, f check_6a37607592b5_6.subject) :=
  ⟨recorded_iff check_6a37607592b5_6 e, outcome_independent check_6a37607592b5_6 e f⟩
example : tests check_6a37607592b5_6 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《邯郸市水网建设与保护条例》
https://flk.npc.gov.cn/detail?id=ff8081817f3b2e8d017f49a0c96274a4
原文节选
第九条（节选）　水网供水用水实行计量,并按照批准的用水计划用水。
制度和政策行动的记录与成效分核
-/
def check_f6018a5a9fe2_9 : Rule :=
  ⟨"水网供水用水", ["实行"], "计量,并按照批准的用水计划用水"⟩
theorem rule_f6018a5a9fe2_9 (e : Evidence) (f : String → Fact) :
    ((review check_f6018a5a9fe2_9 e).1 = .recorded ↔
      check_f6018a5a9fe2_9.verbs ≠ [] ∧ e.scope check_f6018a5a9fe2_9.context = .yes ∧
      e.sameSubject check_f6018a5a9fe2_9.subject = .yes ∧
      ∀ v ∈ check_f6018a5a9fe2_9.verbs, e.measure v check_f6018a5a9fe2_9.subject = .yes) ∧
    review check_f6018a5a9fe2_9 {e with outcome := f} = ((review check_f6018a5a9fe2_9 e).1, f check_f6018a5a9fe2_9.subject) :=
  ⟨recorded_iff check_f6018a5a9fe2_9 e, outcome_independent check_f6018a5a9fe2_9 e f⟩
example : tests check_f6018a5a9fe2_9 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

end LocalLaw.Supplement

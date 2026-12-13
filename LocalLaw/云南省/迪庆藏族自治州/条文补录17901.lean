import LocalLaw.PolicyMeasures

/- 只核对明列的工作措施。主体省略时，结合完整条文核实主体、权限、条件和例外。
按同一对象分别举证。开展措施和实际结果分开记录，缺乏目标实现的证据不等于没有采取措施。
鼓励、提倡和支持不能据此推导接受方负有强制义务。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.PolicyMeasures
open LocalLaw.Conditional (Fact)

/- 《迪庆藏族自治州乡村清洁条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601928a204f8013a9
原文节选
第三条（节选）　乡村清洁遵循政府主导、基层自治、全民参与、多元投入、因地制宜、统筹推进的原则。
制度和政策行动的记录与成效分核
-/
def check_9c91266d1792_3 : Rule :=
  ⟨"乡村清洁", ["遵循"], "政府主导、基层自治、全民参与、多元投入、因地制宜、统筹推进的原则"⟩
theorem rule_9c91266d1792_3 (e : Evidence) (f : String → Fact) :
    ((review check_9c91266d1792_3 e).1 = .recorded ↔
      check_9c91266d1792_3.verbs ≠ [] ∧ e.scope check_9c91266d1792_3.context = .yes ∧
      e.sameSubject check_9c91266d1792_3.subject = .yes ∧
      ∀ v ∈ check_9c91266d1792_3.verbs, e.measure v check_9c91266d1792_3.subject = .yes) ∧
    review check_9c91266d1792_3 {e with outcome := f} = ((review check_9c91266d1792_3 e).1, f check_9c91266d1792_3.subject) :=
  ⟨recorded_iff check_9c91266d1792_3 e, outcome_independent check_9c91266d1792_3 e f⟩
example : tests check_9c91266d1792_3 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《迪庆藏族自治州乡村清洁条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601928a204f8013a9
原文节选
第十六条（节选）　农村畜禽养殖实行人畜分离，资源化利用畜禽粪便和养殖废弃物。
制度和政策行动的记录与成效分核
-/
def check_9c91266d1792_16 : Rule :=
  ⟨"农村畜禽养殖", ["实行"], "人畜分离，资源化利用畜禽粪便和养殖废弃物"⟩
theorem rule_9c91266d1792_16 (e : Evidence) (f : String → Fact) :
    ((review check_9c91266d1792_16 e).1 = .recorded ↔
      check_9c91266d1792_16.verbs ≠ [] ∧ e.scope check_9c91266d1792_16.context = .yes ∧
      e.sameSubject check_9c91266d1792_16.subject = .yes ∧
      ∀ v ∈ check_9c91266d1792_16.verbs, e.measure v check_9c91266d1792_16.subject = .yes) ∧
    review check_9c91266d1792_16 {e with outcome := f} = ((review check_9c91266d1792_16 e).1, f check_9c91266d1792_16.subject) :=
  ⟨recorded_iff check_9c91266d1792_16 e, outcome_independent check_9c91266d1792_16 e f⟩
example : tests check_9c91266d1792_16 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《迪庆藏族自治州香格里拉城市管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb65c68cfd0166a9f6bb5a07d3
原文节选
第二十条（节选）　城市生活垃圾实行定点投放、统一收集；
制度和政策行动的记录与成效分核
-/
def check_1d9ccb0f1607_20 : Rule :=
  ⟨"城市生活垃圾", ["实行"], "定点投放、统一收集"⟩
theorem rule_1d9ccb0f1607_20 (e : Evidence) (f : String → Fact) :
    ((review check_1d9ccb0f1607_20 e).1 = .recorded ↔
      check_1d9ccb0f1607_20.verbs ≠ [] ∧ e.scope check_1d9ccb0f1607_20.context = .yes ∧
      e.sameSubject check_1d9ccb0f1607_20.subject = .yes ∧
      ∀ v ∈ check_1d9ccb0f1607_20.verbs, e.measure v check_1d9ccb0f1607_20.subject = .yes) ∧
    review check_1d9ccb0f1607_20 {e with outcome := f} = ((review check_1d9ccb0f1607_20 e).1, f check_1d9ccb0f1607_20.subject) :=
  ⟨recorded_iff check_1d9ccb0f1607_20 e, outcome_independent check_1d9ccb0f1607_20 e f⟩
example : tests check_1d9ccb0f1607_20 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

end LocalLaw.Supplement

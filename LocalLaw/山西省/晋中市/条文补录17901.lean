import LocalLaw.PolicyMeasures

/- 只核对明列的工作措施。主体省略时，结合完整条文核实主体、权限、条件和例外。
按同一对象分别举证。开展措施和实际结果分开记录，缺乏目标实现的证据不等于没有采取措施。
鼓励、提倡和支持不能据此推导接受方负有强制义务。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.PolicyMeasures
open LocalLaw.Conditional (Fact)

/- 《晋中市养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd401769775058a1a79
原文节选
第三条（节选）　本市养犬管理实行养犬人自律、政府部门监管、基层组织参与、社会公众监督相结合的原则。
制度和政策行动的记录与成效分核
-/
def check_f11c667e11e8_3 : Rule :=
  ⟨"本市养犬管理", ["实行"], "养犬人自律、政府部门监管、基层组织参与、社会公众监督相结合的原则"⟩
theorem rule_f11c667e11e8_3 (e : Evidence) (f : String → Fact) :
    ((review check_f11c667e11e8_3 e).1 = .recorded ↔
      check_f11c667e11e8_3.verbs ≠ [] ∧ e.scope check_f11c667e11e8_3.context = .yes ∧
      e.sameSubject check_f11c667e11e8_3.subject = .yes ∧
      ∀ v ∈ check_f11c667e11e8_3.verbs, e.measure v check_f11c667e11e8_3.subject = .yes) ∧
    review check_f11c667e11e8_3 {e with outcome := f} = ((review check_f11c667e11e8_3 e).1, f check_f11c667e11e8_3.subject) :=
  ⟨recorded_iff check_f11c667e11e8_3 e, outcome_independent check_f11c667e11e8_3 e f⟩
example : tests check_f11c667e11e8_3 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《晋中市医疗废物管理条例》
https://flk.npc.gov.cn/detail?id=ff80808174681d4a01747affa404133e
原文节选
第十一条（节选）　医疗废物处理依法实行经营许可制度和收集、运送、贮存、处置一体化处理模式。
制度和政策行动的记录与成效分核
-/
def check_d9b4fb1db304_11 : Rule :=
  ⟨"医疗废物处理依法", ["实行"], "经营许可制度和收集、运送、贮存、处置一体化处理模式"⟩
theorem rule_d9b4fb1db304_11 (e : Evidence) (f : String → Fact) :
    ((review check_d9b4fb1db304_11 e).1 = .recorded ↔
      check_d9b4fb1db304_11.verbs ≠ [] ∧ e.scope check_d9b4fb1db304_11.context = .yes ∧
      e.sameSubject check_d9b4fb1db304_11.subject = .yes ∧
      ∀ v ∈ check_d9b4fb1db304_11.verbs, e.measure v check_d9b4fb1db304_11.subject = .yes) ∧
    review check_d9b4fb1db304_11 {e with outcome := f} = ((review check_d9b4fb1db304_11 e).1, f check_d9b4fb1db304_11.subject) :=
  ⟨recorded_iff check_d9b4fb1db304_11 e, outcome_independent check_d9b4fb1db304_11 e f⟩
example : tests check_d9b4fb1db304_11 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《晋中市扬尘污染防治条例》
https://flk.npc.gov.cn/detail?id=ff808081713927d10171a64365900a7f
原文节选
第四条（节选）　扬尘污染防治遵循政府主导、部门监管、公众参与、综合治理的原则，坚持属地管辖、源头控制、预防为主、损害担责。
制度和政策行动的记录与成效分核
-/
def check_8ae9c336785c_4 : Rule :=
  ⟨"扬尘污染防治", ["遵循"], "政府主导、部门监管、公众参与、综合治理的原则，坚持属地管辖、源头控制、预防为主、损害担责"⟩
theorem rule_8ae9c336785c_4 (e : Evidence) (f : String → Fact) :
    ((review check_8ae9c336785c_4 e).1 = .recorded ↔
      check_8ae9c336785c_4.verbs ≠ [] ∧ e.scope check_8ae9c336785c_4.context = .yes ∧
      e.sameSubject check_8ae9c336785c_4.subject = .yes ∧
      ∀ v ∈ check_8ae9c336785c_4.verbs, e.measure v check_8ae9c336785c_4.subject = .yes) ∧
    review check_8ae9c336785c_4 {e with outcome := f} = ((review check_8ae9c336785c_4 e).1, f check_8ae9c336785c_4.subject) :=
  ⟨recorded_iff check_8ae9c336785c_4 e, outcome_independent check_8ae9c336785c_4 e f⟩
example : tests check_8ae9c336785c_4 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《晋中市燃煤污染防治条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba692e7f820169dbdd00d66ddd
原文节选
第三条（节选）　燃煤污染防治坚持政府主导、社会参与、防治结合、综合治理、保障民生的原则。
制度和政策行动的记录与成效分核
-/
def check_dd849316cd96_3 : Rule :=
  ⟨"燃煤污染防治", ["坚持"], "政府主导、社会参与、防治结合、综合治理、保障民生的原则"⟩
theorem rule_dd849316cd96_3 (e : Evidence) (f : String → Fact) :
    ((review check_dd849316cd96_3 e).1 = .recorded ↔
      check_dd849316cd96_3.verbs ≠ [] ∧ e.scope check_dd849316cd96_3.context = .yes ∧
      e.sameSubject check_dd849316cd96_3.subject = .yes ∧
      ∀ v ∈ check_dd849316cd96_3.verbs, e.measure v check_dd849316cd96_3.subject = .yes) ∧
    review check_dd849316cd96_3 {e with outcome := f} = ((review check_dd849316cd96_3 e).1, f check_dd849316cd96_3.subject) :=
  ⟨recorded_iff check_dd849316cd96_3 e, outcome_independent check_dd849316cd96_3 e f⟩
example : tests check_dd849316cd96_3 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

end LocalLaw.Supplement

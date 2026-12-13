import LocalLaw.PolicyMeasures

/- 只核对明列的工作措施。主体省略时，结合完整条文核实主体、权限、条件和例外。
按同一对象分别举证。开展措施和实际结果分开记录，缺乏目标实现的证据不等于没有采取措施。
鼓励、提倡和支持不能据此推导接受方负有强制义务。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.PolicyMeasures
open LocalLaw.Conditional (Fact)

/- 《玉树藏族自治州城镇管理条例》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d01740fbd1cd25a2c
原文节选
第四条（节选）　城镇管理坚持以人为本、服务优先，政府主导、公众参与，依法治理、属地管理的原则。
制度和政策行动的记录与成效分核
-/
def check_925c3ed63582_4 : Rule :=
  ⟨"城镇管理", ["坚持"], "以人为本、服务优先，政府主导、公众参与，依法治理、属地管理的原则"⟩
theorem rule_925c3ed63582_4 (e : Evidence) (f : String → Fact) :
    ((review check_925c3ed63582_4 e).1 = .recorded ↔
      check_925c3ed63582_4.verbs ≠ [] ∧ e.scope check_925c3ed63582_4.context = .yes ∧
      e.sameSubject check_925c3ed63582_4.subject = .yes ∧
      ∀ v ∈ check_925c3ed63582_4.verbs, e.measure v check_925c3ed63582_4.subject = .yes) ∧
    review check_925c3ed63582_4 {e with outcome := f} = ((review check_925c3ed63582_4 e).1, f check_925c3ed63582_4.subject) :=
  ⟨recorded_iff check_925c3ed63582_4 e, outcome_independent check_925c3ed63582_4 e f⟩
example : tests check_925c3ed63582_4 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《玉树藏族自治州城镇管理条例》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d01740fbd1cd25a2c
原文节选
第五条（节选）　城镇管理工作实行以自治州人民政府统一领导，县（市）人民政府为主管理，镇人民政府、街道办事处为基础，部门联动、协调配合、综合执法的体制。
制度和政策行动的记录与成效分核
-/
def check_925c3ed63582_5 : Rule :=
  ⟨"城镇管理工作", ["实行"], "以自治州人民政府统一领导，县（市）人民政府为主管理，镇人民政府、街道办事处为基础，部门联动、协调配合、综合执法的体制"⟩
theorem rule_925c3ed63582_5 (e : Evidence) (f : String → Fact) :
    ((review check_925c3ed63582_5 e).1 = .recorded ↔
      check_925c3ed63582_5.verbs ≠ [] ∧ e.scope check_925c3ed63582_5.context = .yes ∧
      e.sameSubject check_925c3ed63582_5.subject = .yes ∧
      ∀ v ∈ check_925c3ed63582_5.verbs, e.measure v check_925c3ed63582_5.subject = .yes) ∧
    review check_925c3ed63582_5 {e with outcome := f} = ((review check_925c3ed63582_5 e).1, f check_925c3ed63582_5.subject) :=
  ⟨recorded_iff check_925c3ed63582_5 e, outcome_independent check_925c3ed63582_5 e f⟩
example : tests check_925c3ed63582_5 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《玉树藏族自治州野生动物保护条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601945eec8b934a8d
原文节选
第三条（节选）　对野生动物实行保护优先、规范利用、严格监管的原则，鼓励和支持开展野生动物科学研究与应用。
制度和政策行动的记录与成效分核
-/
def check_c31caf11170d_3 : Rule :=
  ⟨"对野生动物", ["实行"], "保护优先、规范利用、严格监管的原则，鼓励和支持开展野生动物科学研究与应用"⟩
theorem rule_c31caf11170d_3 (e : Evidence) (f : String → Fact) :
    ((review check_c31caf11170d_3 e).1 = .recorded ↔
      check_c31caf11170d_3.verbs ≠ [] ∧ e.scope check_c31caf11170d_3.context = .yes ∧
      e.sameSubject check_c31caf11170d_3.subject = .yes ∧
      ∀ v ∈ check_c31caf11170d_3.verbs, e.measure v check_c31caf11170d_3.subject = .yes) ∧
    review check_c31caf11170d_3 {e with outcome := f} = ((review check_c31caf11170d_3 e).1, f check_c31caf11170d_3.subject) :=
  ⟨recorded_iff check_c31caf11170d_3 e, outcome_independent check_c31caf11170d_3 e f⟩
example : tests check_c31caf11170d_3 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

end LocalLaw.Supplement

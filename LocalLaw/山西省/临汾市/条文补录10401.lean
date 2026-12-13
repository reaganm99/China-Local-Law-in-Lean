import LocalLaw.PolicyMeasures

/- 只核对明列的工作措施。主体省略时，结合完整条文核实主体、权限、条件和例外。
按同一对象分别举证。开展措施和实际结果分开记录，缺乏目标实现的证据不等于没有采取措施。
鼓励、提倡和支持不能据此推导接受方负有强制义务。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.PolicyMeasures
open LocalLaw.Conditional (Fact)

/- 《临汾市人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=ff808181907351a50190953cc9a80be9
原文节选
第四条（节选）　市人民代表大会实行民主集中制的原则，充分发扬民主，集体行使职权。
工作措施与目标分列核对
-/
def check_b6a7b4277352_4 : Rule :=
  ⟨"市人民代表大会", ["实行"], "民主集中制的原则，充分发扬民主，集体行使职权"⟩
theorem rule_b6a7b4277352_4 (e : Evidence) (f : String → Fact) :
    ((review check_b6a7b4277352_4 e).1 = .recorded ↔
      check_b6a7b4277352_4.verbs ≠ [] ∧ e.scope check_b6a7b4277352_4.context = .yes ∧
      e.sameSubject check_b6a7b4277352_4.subject = .yes ∧
      ∀ v ∈ check_b6a7b4277352_4.verbs, e.measure v check_b6a7b4277352_4.subject = .yes) ∧
    review check_b6a7b4277352_4 {e with outcome := f} = ((review check_b6a7b4277352_4 e).1, f check_b6a7b4277352_4.subject) :=
  ⟨recorded_iff check_b6a7b4277352_4 e, outcome_independent check_b6a7b4277352_4 e f⟩
example : tests check_b6a7b4277352_4 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《临汾市农村环境卫生综合治理促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a1239e78672934
原文节选
第十五条（节选）　市人民政府住房城乡建设部门统筹指导市农村生活垃圾治理工作。
工作措施与目标分列核对
-/
def check_d2161f2e7789_15 : Rule :=
  ⟨"市人民政府住房城乡建设部门", ["统筹"], "指导市农村生活垃圾治理工作"⟩
theorem rule_d2161f2e7789_15 (e : Evidence) (f : String → Fact) :
    ((review check_d2161f2e7789_15 e).1 = .recorded ↔
      check_d2161f2e7789_15.verbs ≠ [] ∧ e.scope check_d2161f2e7789_15.context = .yes ∧
      e.sameSubject check_d2161f2e7789_15.subject = .yes ∧
      ∀ v ∈ check_d2161f2e7789_15.verbs, e.measure v check_d2161f2e7789_15.subject = .yes) ∧
    review check_d2161f2e7789_15 {e with outcome := f} = ((review check_d2161f2e7789_15 e).1, f check_d2161f2e7789_15.subject) :=
  ⟨recorded_iff check_d2161f2e7789_15 e, outcome_independent check_d2161f2e7789_15 e f⟩
example : tests check_d2161f2e7789_15 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

end LocalLaw.Supplement

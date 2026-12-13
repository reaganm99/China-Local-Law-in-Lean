import LocalLaw.PolicyMeasures

/- 只核对明列的工作措施。主体省略时，结合完整条文核实主体、权限、条件和例外。
按同一对象分别举证。开展措施和实际结果分开记录，缺乏目标实现的证据不等于没有采取措施。
鼓励、提倡和支持不能据此推导接受方负有强制义务。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.PolicyMeasures
open LocalLaw.Conditional (Fact)

/- 《巴彦淖尔市农药污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a0572aa7383bbf
原文节选
第三条（节选）　农药污染防治坚持中国共产党的领导，贯彻习近平生态文明思想，以铸牢中华民族共同体意识为主线，遵循预防为主、安全利用、风险管控、统一管理、分级负责原则。
方针原则的适用记录
-/
def check_96e963d41a3b_3 : Rule :=
  ⟨"农药污染防治坚持中国共产党的领导，", ["贯彻"], "习近平生态文明思想"⟩
theorem rule_96e963d41a3b_3 (e : Evidence) (f : String → Fact) :
    ((review check_96e963d41a3b_3 e).1 = .recorded ↔
      check_96e963d41a3b_3.verbs ≠ [] ∧ e.scope check_96e963d41a3b_3.context = .yes ∧
      e.sameSubject check_96e963d41a3b_3.subject = .yes ∧
      ∀ v ∈ check_96e963d41a3b_3.verbs, e.measure v check_96e963d41a3b_3.subject = .yes) ∧
    review check_96e963d41a3b_3 {e with outcome := f} = ((review check_96e963d41a3b_3 e).1, f check_96e963d41a3b_3.subject) :=
  ⟨recorded_iff check_96e963d41a3b_3 e, outcome_independent check_96e963d41a3b_3 e f⟩
example : tests check_96e963d41a3b_3 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《巴彦淖尔市农药污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a0572aa7383bbf
原文节选
第十九条（节选）　按照市场运作、政府引导、属地管理的原则，建立以“谁使用谁收集、谁经营谁回收、专业机构处置、市场主体承担、公共财政补充”为主要模式的农药包装废弃物回收处置体系。
地方治理明确措施的记录
-/
def check_96e963d41a3b_19 : Rule :=
  ⟨"按照市场运作、政府引导、属地管理的原则，", ["建立"], "以“谁使用谁收集、谁经营谁回收、专业机构处置、市场主体承担、公共财政补充”为主要模式的农药包装废弃物回收处置体系"⟩
theorem rule_96e963d41a3b_19 (e : Evidence) (f : String → Fact) :
    ((review check_96e963d41a3b_19 e).1 = .recorded ↔
      check_96e963d41a3b_19.verbs ≠ [] ∧ e.scope check_96e963d41a3b_19.context = .yes ∧
      e.sameSubject check_96e963d41a3b_19.subject = .yes ∧
      ∀ v ∈ check_96e963d41a3b_19.verbs, e.measure v check_96e963d41a3b_19.subject = .yes) ∧
    review check_96e963d41a3b_19 {e with outcome := f} = ((review check_96e963d41a3b_19 e).1, f check_96e963d41a3b_19.subject) :=
  ⟨recorded_iff check_96e963d41a3b_19 e, outcome_independent check_96e963d41a3b_19 e f⟩
example : tests check_96e963d41a3b_19 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

end LocalLaw.Supplement

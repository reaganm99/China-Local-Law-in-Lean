import LocalLaw.PolicyMeasures

/- 只核对明列的工作措施。主体省略时，结合完整条文核实主体、权限、条件和例外。
按同一对象分别举证。开展措施和实际结果分开记录，缺乏目标实现的证据不等于没有采取措施。
鼓励、提倡和支持不能据此推导接受方负有强制义务。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.PolicyMeasures
open LocalLaw.Conditional (Fact)

/- 《金华市农村生活垃圾分类管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a06b4189ca3421
原文节选
第三条（节选）　农村生活垃圾分类工作遵循政府推动、全民参与、城乡统筹、因地制宜、简便易行的原则，实行减量化、资源化、无害化。
制度和政策行动的记录与成效分核
-/
def check_d597e9f794cd_3 : Rule :=
  ⟨"农村生活垃圾分类工作", ["遵循"], "政府推动、全民参与、城乡统筹、因地制宜、简便易行的原则，实行减量化、资源化、无害化"⟩
theorem rule_d597e9f794cd_3 (e : Evidence) (f : String → Fact) :
    ((review check_d597e9f794cd_3 e).1 = .recorded ↔
      check_d597e9f794cd_3.verbs ≠ [] ∧ e.scope check_d597e9f794cd_3.context = .yes ∧
      e.sameSubject check_d597e9f794cd_3.subject = .yes ∧
      ∀ v ∈ check_d597e9f794cd_3.verbs, e.measure v check_d597e9f794cd_3.subject = .yes) ∧
    review check_d597e9f794cd_3 {e with outcome := f} = ((review check_d597e9f794cd_3 e).1, f check_d597e9f794cd_3.subject) :=
  ⟨recorded_iff check_d597e9f794cd_3 e, outcome_independent check_d597e9f794cd_3 e f⟩
example : tests check_d597e9f794cd_3 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《金华市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd401752a662c5903dc
原文节选
第十八条（节选）　保护生态环境，节约资源，倡导文明健康、绿色低碳的生活方式。
制度和政策行动的记录与成效分核
-/
def check_801df106f9dd_18 : Rule :=
  ⟨"保护生态环境，节约资源，", ["倡导"], "文明健康、绿色低碳的生活方式"⟩
theorem rule_801df106f9dd_18 (e : Evidence) (f : String → Fact) :
    ((review check_801df106f9dd_18 e).1 = .recorded ↔
      check_801df106f9dd_18.verbs ≠ [] ∧ e.scope check_801df106f9dd_18.context = .yes ∧
      e.sameSubject check_801df106f9dd_18.subject = .yes ∧
      ∀ v ∈ check_801df106f9dd_18.verbs, e.measure v check_801df106f9dd_18.subject = .yes) ∧
    review check_801df106f9dd_18 {e with outcome := f} = ((review check_801df106f9dd_18 e).1, f check_801df106f9dd_18.subject) :=
  ⟨recorded_iff check_801df106f9dd_18 e, outcome_independent check_801df106f9dd_18 e f⟩
example : tests check_801df106f9dd_18 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《金华市水环境保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a06b41cbec432a
原文节选
第三条（节选）　水环境保护坚持政府主导、公众参与、保护优先、预防为主、综合治理、生态补偿、损害担责的原则。
制度和政策行动的记录与成效分核
-/
def check_9e23f9250b2d_3 : Rule :=
  ⟨"水环境保护", ["坚持"], "政府主导、公众参与、保护优先、预防为主、综合治理、生态补偿、损害担责的原则"⟩
theorem rule_9e23f9250b2d_3 (e : Evidence) (f : String → Fact) :
    ((review check_9e23f9250b2d_3 e).1 = .recorded ↔
      check_9e23f9250b2d_3.verbs ≠ [] ∧ e.scope check_9e23f9250b2d_3.context = .yes ∧
      e.sameSubject check_9e23f9250b2d_3.subject = .yes ∧
      ∀ v ∈ check_9e23f9250b2d_3.verbs, e.measure v check_9e23f9250b2d_3.subject = .yes) ∧
    review check_9e23f9250b2d_3 {e with outcome := f} = ((review check_9e23f9250b2d_3 e).1, f check_9e23f9250b2d_3.subject) :=
  ⟨recorded_iff check_9e23f9250b2d_3 e, outcome_independent check_9e23f9250b2d_3 e f⟩
example : tests check_9e23f9250b2d_3 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《金华市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819dba0be4019dce1ec9e4390f
原文节选
第三条（节选）　物业管理遵循党建引领、政府监管、业主自治、多方参与、专业服务的原则，倡导以人为本、绿色生态、智慧共享、和睦共治的理念。
制度和政策行动的记录与成效分核
-/
def check_9d30557dfcb1_3 : Rule :=
  ⟨"物业管理", ["遵循"], "党建引领、政府监管、业主自治、多方参与、专业服务的原则，倡导以人为本、绿色生态、智慧共享、和睦共治的理念"⟩
theorem rule_9d30557dfcb1_3 (e : Evidence) (f : String → Fact) :
    ((review check_9d30557dfcb1_3 e).1 = .recorded ↔
      check_9d30557dfcb1_3.verbs ≠ [] ∧ e.scope check_9d30557dfcb1_3.context = .yes ∧
      e.sameSubject check_9d30557dfcb1_3.subject = .yes ∧
      ∀ v ∈ check_9d30557dfcb1_3.verbs, e.measure v check_9d30557dfcb1_3.subject = .yes) ∧
    review check_9d30557dfcb1_3 {e with outcome := f} = ((review check_9d30557dfcb1_3 e).1, f check_9d30557dfcb1_3.subject) :=
  ⟨recorded_iff check_9d30557dfcb1_3 e, outcome_independent check_9d30557dfcb1_3 e f⟩
example : tests check_9d30557dfcb1_3 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

end LocalLaw.Supplement

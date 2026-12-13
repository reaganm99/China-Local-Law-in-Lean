import LocalLaw.PolicyMeasures

/- 只核对明列的工作措施。主体省略时，结合完整条文核实主体、权限、条件和例外。
按同一对象分别举证。开展措施和实际结果分开记录，缺乏目标实现的证据不等于没有采取措施。
鼓励、提倡和支持不能据此推导接受方负有强制义务。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.PolicyMeasures
open LocalLaw.Conditional (Fact)

/- 《阳泉市大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440bbc01a1819d5eda1eeb
原文节选
第十五条（节选）　在城市建成区、县城和城乡结合部、农村地区全面推行清洁取暖，优先利用太阳能、余热、余压、地热等清洁能源供暖。
制度和政策行动的记录与成效分核
-/
def check_e7df511470a1_15 : Rule :=
  ⟨"在城市建成区、县城和城乡结合部、农村地区全面", ["推行"], "清洁取暖，优先利用太阳能、余热、余压、地热等清洁能源供暖"⟩
theorem rule_e7df511470a1_15 (e : Evidence) (f : String → Fact) :
    ((review check_e7df511470a1_15 e).1 = .recorded ↔
      check_e7df511470a1_15.verbs ≠ [] ∧ e.scope check_e7df511470a1_15.context = .yes ∧
      e.sameSubject check_e7df511470a1_15.subject = .yes ∧
      ∀ v ∈ check_e7df511470a1_15.verbs, e.measure v check_e7df511470a1_15.subject = .yes) ∧
    review check_e7df511470a1_15 {e with outcome := f} = ((review check_e7df511470a1_15 e).1, f check_e7df511470a1_15.subject) :=
  ⟨recorded_iff check_e7df511470a1_15 e, outcome_independent check_e7df511470a1_15 e f⟩
example : tests check_e7df511470a1_15 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《阳泉市爱国卫生条例》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d017451a86dc00f2c
原文节选
第二条（节选）　爱国卫生工作实行政府主导、部门协作、属地管理、全民参与、科学治理、社会监督的原则。
制度和政策行动的记录与成效分核
-/
def check_3ae52e018cc5_2 : Rule :=
  ⟨"爱国卫生工作", ["实行"], "政府主导、部门协作、属地管理、全民参与、科学治理、社会监督的原则"⟩
theorem rule_3ae52e018cc5_2 (e : Evidence) (f : String → Fact) :
    ((review check_3ae52e018cc5_2 e).1 = .recorded ↔
      check_3ae52e018cc5_2.verbs ≠ [] ∧ e.scope check_3ae52e018cc5_2.context = .yes ∧
      e.sameSubject check_3ae52e018cc5_2.subject = .yes ∧
      ∀ v ∈ check_3ae52e018cc5_2.verbs, e.measure v check_3ae52e018cc5_2.subject = .yes) ∧
    review check_3ae52e018cc5_2 {e with outcome := f} = ((review check_3ae52e018cc5_2 e).1, f check_3ae52e018cc5_2.subject) :=
  ⟨recorded_iff check_3ae52e018cc5_2 e, outcome_independent check_3ae52e018cc5_2 e f⟩
example : tests check_3ae52e018cc5_2 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《阳泉市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff80818190734f1d0191360341b52dd6
原文节选
第三条（节选）　物业管理遵循党建引领、以人为本、权责统一，以及业主自治、专业服务、政府监管相结合的原则。
制度和政策行动的记录与成效分核
-/
def check_464a96bedbd1_3 : Rule :=
  ⟨"物业管理", ["遵循"], "党建引领、以人为本、权责统一，以及业主自治、专业服务、政府监管相结合的原则"⟩
theorem rule_464a96bedbd1_3 (e : Evidence) (f : String → Fact) :
    ((review check_464a96bedbd1_3 e).1 = .recorded ↔
      check_464a96bedbd1_3.verbs ≠ [] ∧ e.scope check_464a96bedbd1_3.context = .yes ∧
      e.sameSubject check_464a96bedbd1_3.subject = .yes ∧
      ∀ v ∈ check_464a96bedbd1_3.verbs, e.measure v check_464a96bedbd1_3.subject = .yes) ∧
    review check_464a96bedbd1_3 {e with outcome := f} = ((review check_464a96bedbd1_3 e).1, f check_464a96bedbd1_3.subject) :=
  ⟨recorded_iff check_464a96bedbd1_3 e, outcome_independent check_464a96bedbd1_3 e f⟩
example : tests check_464a96bedbd1_3 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

end LocalLaw.Supplement

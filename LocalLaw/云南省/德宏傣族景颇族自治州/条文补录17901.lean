import LocalLaw.PolicyMeasures

/- 只核对明列的工作措施。主体省略时，结合完整条文核实主体、权限、条件和例外。
按同一对象分别举证。开展措施和实际结果分开记录，缺乏目标实现的证据不等于没有采取措施。
鼓励、提倡和支持不能据此推导接受方负有强制义务。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.PolicyMeasures
open LocalLaw.Conditional (Fact)

/- 《德宏傣族景颇族自治州乡村清洁条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c1017089a0f71217ce
原文节选
第三条（节选）　乡村清洁工作遵循政府主导、基层自治、全民参与、多元投入、统筹推进、循序渐进的原则。
制度和政策行动的记录与成效分核
-/
def check_15fd050bfd24_3 : Rule :=
  ⟨"乡村清洁工作", ["遵循"], "政府主导、基层自治、全民参与、多元投入、统筹推进、循序渐进的原则"⟩
theorem rule_15fd050bfd24_3 (e : Evidence) (f : String → Fact) :
    ((review check_15fd050bfd24_3 e).1 = .recorded ↔
      check_15fd050bfd24_3.verbs ≠ [] ∧ e.scope check_15fd050bfd24_3.context = .yes ∧
      e.sameSubject check_15fd050bfd24_3.subject = .yes ∧
      ∀ v ∈ check_15fd050bfd24_3.verbs, e.measure v check_15fd050bfd24_3.subject = .yes) ∧
    review check_15fd050bfd24_3 {e with outcome := f} = ((review check_15fd050bfd24_3 e).1, f check_15fd050bfd24_3.subject) :=
  ⟨recorded_iff check_15fd050bfd24_3 e, outcome_independent check_15fd050bfd24_3 e f⟩
example : tests check_15fd050bfd24_3 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《德宏傣族景颇族自治州野生鸟类保护条例》
https://flk.npc.gov.cn/detail?id=ff8081818e750aac018ec5b24a530a54
原文节选
第五条（节选）　野生鸟类保护遵循政府主导、部门协作、社会参与、保护优先、规范利用、严格监管的原则。
制度和政策行动的记录与成效分核
-/
def check_5ae52315fb27_5 : Rule :=
  ⟨"野生鸟类保护", ["遵循"], "政府主导、部门协作、社会参与、保护优先、规范利用、严格监管的原则"⟩
theorem rule_5ae52315fb27_5 (e : Evidence) (f : String → Fact) :
    ((review check_5ae52315fb27_5 e).1 = .recorded ↔
      check_5ae52315fb27_5.verbs ≠ [] ∧ e.scope check_5ae52315fb27_5.context = .yes ∧
      e.sameSubject check_5ae52315fb27_5.subject = .yes ∧
      ∀ v ∈ check_5ae52315fb27_5.verbs, e.measure v check_5ae52315fb27_5.subject = .yes) ∧
    review check_5ae52315fb27_5 {e with outcome := f} = ((review check_5ae52315fb27_5 e).1, f check_5ae52315fb27_5.subject) :=
  ⟨recorded_iff check_5ae52315fb27_5 e, outcome_independent check_5ae52315fb27_5 e f⟩
example : tests check_5ae52315fb27_5 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

end LocalLaw.Supplement

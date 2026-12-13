import LocalLaw.PolicyMeasures

/- 只核对明列的工作措施。主体省略时，结合完整条文核实主体、权限、条件和例外。
按同一对象分别举证。开展措施和实际结果分开记录，缺乏目标实现的证据不等于没有采取措施。
鼓励、提倡和支持不能据此推导接受方负有强制义务。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.PolicyMeasures
open LocalLaw.Conditional (Fact)

/- 《晋城市地方立法条例》
https://flk.npc.gov.cn/detail?id=ff8081819150415e0191a24e619107c6
原文节选
第二十四条（节选）　对于涉及部门多、社会影响面广、关注度高、立法难度大的重要地方性法规，实行起草小组“双组长”制度。
地方治理明确措施的记录
-/
def check_a4984693d1e8_24 : Rule :=
  ⟨"对于涉及部门多、社会影响面广、关注度高、立法难度大的重要地方性法规，", ["实行"], "起草小组“双组长”制度"⟩
theorem rule_a4984693d1e8_24 (e : Evidence) (f : String → Fact) :
    ((review check_a4984693d1e8_24 e).1 = .recorded ↔
      check_a4984693d1e8_24.verbs ≠ [] ∧ e.scope check_a4984693d1e8_24.context = .yes ∧
      e.sameSubject check_a4984693d1e8_24.subject = .yes ∧
      ∀ v ∈ check_a4984693d1e8_24.verbs, e.measure v check_a4984693d1e8_24.subject = .yes) ∧
    review check_a4984693d1e8_24 {e with outcome := f} = ((review check_a4984693d1e8_24 e).1, f check_a4984693d1e8_24.subject) :=
  ⟨recorded_iff check_a4984693d1e8_24 e, outcome_independent check_a4984693d1e8_24 e f⟩
example : tests check_a4984693d1e8_24 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《晋城市大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8080817486163e01748a948df60337
原文节选
第十三条（节选）　市、县（市、区）人民政府可根据大气污染防治工作需要，划定并公布重点管控区域，实施较其他区域更加严格的管控措施。
地方治理明确措施的记录
-/
def check_4a6dbf91c731_13 : Rule :=
  ⟨"市、县（市、区）人民政府可根据大气污染防治工作需要，划定并公布重点管控区域，", ["实施"], "较其他区域更加严格的管控措施"⟩
theorem rule_4a6dbf91c731_13 (e : Evidence) (f : String → Fact) :
    ((review check_4a6dbf91c731_13 e).1 = .recorded ↔
      check_4a6dbf91c731_13.verbs ≠ [] ∧ e.scope check_4a6dbf91c731_13.context = .yes ∧
      e.sameSubject check_4a6dbf91c731_13.subject = .yes ∧
      ∀ v ∈ check_4a6dbf91c731_13.verbs, e.measure v check_4a6dbf91c731_13.subject = .yes) ∧
    review check_4a6dbf91c731_13 {e with outcome := f} = ((review check_4a6dbf91c731_13 e).1, f check_4a6dbf91c731_13.subject) :=
  ⟨recorded_iff check_4a6dbf91c731_13 e, outcome_independent check_4a6dbf91c731_13 e f⟩
example : tests check_4a6dbf91c731_13 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

end LocalLaw.Supplement

import LocalLaw.PolicyMeasures

/- 只核对明列的工作措施。主体省略时，结合完整条文核实主体、权限、条件和例外。
按同一对象分别举证。开展措施和实际结果分开记录，缺乏目标实现的证据不等于没有采取措施。
鼓励、提倡和支持不能据此推导接受方负有强制义务。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.PolicyMeasures
open LocalLaw.Conditional (Fact)

/- 《张家界市农村村民住房规划建设管理规定》
https://flk.npc.gov.cn/detail?id=ff808081752b7d4301766a3b19ee7ce8
原文节选
第四条（节选）　市、县（区）人民政府组织领导本行政区域内的农村村民住房规划建设管理工作,对农村村民住房规划建设管理的机构设置、人员配备予以保障，将村庄规划和示范图集编制、建筑风格奖励和补助、执法管理等经费纳入财政预算。
工作措施与目标分列核对
-/
def check_0116f0dbdeb8_4 : Rule :=
  ⟨"市、县（区）人民政府", ["组织"], "领导本行政区域内的农村村民住房规划建设管理工作,对农村村民住房规划建设管理的机构设置、人员配备予以保障，将村庄规划和示范图集编制、建筑风格奖励和补助、执法管理等经费纳入财政预算"⟩
theorem rule_0116f0dbdeb8_4 (e : Evidence) (f : String → Fact) :
    ((review check_0116f0dbdeb8_4 e).1 = .recorded ↔
      check_0116f0dbdeb8_4.verbs ≠ [] ∧ e.scope check_0116f0dbdeb8_4.context = .yes ∧
      e.sameSubject check_0116f0dbdeb8_4.subject = .yes ∧
      ∀ v ∈ check_0116f0dbdeb8_4.verbs, e.measure v check_0116f0dbdeb8_4.subject = .yes) ∧
    review check_0116f0dbdeb8_4 {e with outcome := f} = ((review check_0116f0dbdeb8_4 e).1, f check_0116f0dbdeb8_4.subject) :=
  ⟨recorded_iff check_0116f0dbdeb8_4 e, outcome_independent check_0116f0dbdeb8_4 e f⟩
example : tests check_0116f0dbdeb8_4 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《张家界市旅游市场秩序管理规定》
https://flk.npc.gov.cn/detail?id=ff8081819b697249019b87f66b806e9c
原文节选
第三条（节选）　市、县（区）人民政府推进数字旅游体系建设。
工作措施与目标分列核对
-/
def check_a99f6600d799_3 : Rule :=
  ⟨"市、县（区）人民政府", ["推进"], "数字旅游体系建设"⟩
theorem rule_a99f6600d799_3 (e : Evidence) (f : String → Fact) :
    ((review check_a99f6600d799_3 e).1 = .recorded ↔
      check_a99f6600d799_3.verbs ≠ [] ∧ e.scope check_a99f6600d799_3.context = .yes ∧
      e.sameSubject check_a99f6600d799_3.subject = .yes ∧
      ∀ v ∈ check_a99f6600d799_3.verbs, e.measure v check_a99f6600d799_3.subject = .yes) ∧
    review check_a99f6600d799_3 {e with outcome := f} = ((review check_a99f6600d799_3 e).1, f check_a99f6600d799_3.subject) :=
  ⟨recorded_iff check_a99f6600d799_3 e, outcome_independent check_a99f6600d799_3 e f⟩
example : tests check_a99f6600d799_3 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

end LocalLaw.Supplement

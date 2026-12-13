import LocalLaw.PolicyMeasures

/- 只核对明列的工作措施。主体省略时，结合完整条文核实主体、权限、条件和例外。
按同一对象分别举证。开展措施和实际结果分开记录，缺乏目标实现的证据不等于没有采取措施。
鼓励、提倡和支持不能据此推导接受方负有强制义务。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.PolicyMeasures
open LocalLaw.Conditional (Fact)

/- 《儋州市东坡文化资源保护利用规定》
https://flk.npc.gov.cn/detail?id=ff808181971b86bf019763050d6200cb
原文节选
第六条（节选）　镇人民政府、办事处落实属地责任，做好辖区内东坡文化资源保护相关工作，村（居）民委员会予以协助。
工作措施与目标分列核对
-/
def check_8065ca860bdc_6 : Rule :=
  ⟨"镇人民政府、办事处", ["落实"], "属地责任，做好辖区内东坡文化资源保护相关工作，村（居）民委员会予以协助"⟩
theorem rule_8065ca860bdc_6 (e : Evidence) (f : String → Fact) :
    ((review check_8065ca860bdc_6 e).1 = .recorded ↔
      check_8065ca860bdc_6.verbs ≠ [] ∧ e.scope check_8065ca860bdc_6.context = .yes ∧
      e.sameSubject check_8065ca860bdc_6.subject = .yes ∧
      ∀ v ∈ check_8065ca860bdc_6.verbs, e.measure v check_8065ca860bdc_6.subject = .yes) ∧
    review check_8065ca860bdc_6 {e with outcome := f} = ((review check_8065ca860bdc_6 e).1, f check_8065ca860bdc_6.subject) :=
  ⟨recorded_iff check_8065ca860bdc_6 e, outcome_independent check_8065ca860bdc_6 e f⟩
example : tests check_8065ca860bdc_6 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《儋州市优化营商环境若干规定》
https://flk.npc.gov.cn/detail?id=ff80818199e72c4f019a2ab844b212f4
原文节选
第九条（节选）　鼓励行业协会商会搭建相关产业对接交流平台，举办具有影响力的行业活动，开展招商引资、人才引进等工作。
工作措施与目标分列核对
-/
def check_ad6a04e1e67a_9 : Rule :=
  ⟨"", ["鼓励"], "行业协会商会搭建相关产业对接交流平台，举办具有影响力的行业活动，开展招商引资、人才引进等工作"⟩
theorem rule_ad6a04e1e67a_9 (e : Evidence) (f : String → Fact) :
    ((review check_ad6a04e1e67a_9 e).1 = .recorded ↔
      check_ad6a04e1e67a_9.verbs ≠ [] ∧ e.scope check_ad6a04e1e67a_9.context = .yes ∧
      e.sameSubject check_ad6a04e1e67a_9.subject = .yes ∧
      ∀ v ∈ check_ad6a04e1e67a_9.verbs, e.measure v check_ad6a04e1e67a_9.subject = .yes) ∧
    review check_ad6a04e1e67a_9 {e with outcome := f} = ((review check_ad6a04e1e67a_9 e).1, f check_ad6a04e1e67a_9.subject) :=
  ⟨recorded_iff check_ad6a04e1e67a_9 e, outcome_independent check_ad6a04e1e67a_9 e f⟩
example : tests check_ad6a04e1e67a_9 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

end LocalLaw.Supplement

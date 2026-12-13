import LocalLaw.PolicyMeasures

/- 只核对明列的工作措施。主体省略时，结合完整条文核实主体、权限、条件和例外。
按同一对象分别举证。开展措施和实际结果分开记录，缺乏目标实现的证据不等于没有采取措施。
鼓励、提倡和支持不能据此推导接受方负有强制义务。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.PolicyMeasures
open LocalLaw.Conditional (Fact)

/- 《白银市农作物秸秆露天禁烧和利用条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a0426428225f9f
原文节选
第十四条（节选）　市、县（区）人民政府培育龙头企业、农民合作社、家庭农场、专业大户等农作物秸秆利用主体，提高农作物秸秆利用组织化程度。
工作措施与目标分列核对
-/
def check_16ae6e7e3757_14 : Rule :=
  ⟨"市、县（区）人民政府", ["培育"], "龙头企业、农民合作社、家庭农场、专业大户等农作物秸秆利用主体，提高农作物秸秆利用组织化程度"⟩
theorem rule_16ae6e7e3757_14 (e : Evidence) (f : String → Fact) :
    ((review check_16ae6e7e3757_14 e).1 = .recorded ↔
      check_16ae6e7e3757_14.verbs ≠ [] ∧ e.scope check_16ae6e7e3757_14.context = .yes ∧
      e.sameSubject check_16ae6e7e3757_14.subject = .yes ∧
      ∀ v ∈ check_16ae6e7e3757_14.verbs, e.measure v check_16ae6e7e3757_14.subject = .yes) ∧
    review check_16ae6e7e3757_14 {e with outcome := f} = ((review check_16ae6e7e3757_14 e).1, f check_16ae6e7e3757_14.subject) :=
  ⟨recorded_iff check_16ae6e7e3757_14 e, outcome_independent check_16ae6e7e3757_14 e f⟩
example : tests check_16ae6e7e3757_14 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

end LocalLaw.Supplement

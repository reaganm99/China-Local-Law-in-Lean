import LocalLaw.PolicyMeasures

/- 只核对明列的工作措施。主体省略时，结合完整条文核实主体、权限、条件和例外。
按同一对象分别举证。开展措施和实际结果分开记录，缺乏目标实现的证据不等于没有采取措施。
鼓励、提倡和支持不能据此推导接受方负有强制义务。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.PolicyMeasures
open LocalLaw.Conditional (Fact)

/- 《长治市生活垃圾分类管理条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f88017810aff4ce2c23
原文节选
第十四条（节选）　支持与生活垃圾分类相关的科技创新，推动新技术、新工艺的研发与应用。
地方治理明确措施的记录
-/
def check_49cfae28f287_14 : Rule :=
  ⟨"支持与生活垃圾分类相关的科技创新，", ["推动"], "新技术、新工艺的研发与应用"⟩
theorem rule_49cfae28f287_14 (e : Evidence) (f : String → Fact) :
    ((review check_49cfae28f287_14 e).1 = .recorded ↔
      check_49cfae28f287_14.verbs ≠ [] ∧ e.scope check_49cfae28f287_14.context = .yes ∧
      e.sameSubject check_49cfae28f287_14.subject = .yes ∧
      ∀ v ∈ check_49cfae28f287_14.verbs, e.measure v check_49cfae28f287_14.subject = .yes) ∧
    review check_49cfae28f287_14 {e with outcome := f} = ((review check_49cfae28f287_14 e).1, f check_49cfae28f287_14.subject) :=
  ⟨recorded_iff check_49cfae28f287_14 e, outcome_independent check_49cfae28f287_14 e f⟩
example : tests check_49cfae28f287_14 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

end LocalLaw.Supplement

import LocalLaw.PolicyMeasures

/- 只核对明列的工作措施。主体省略时，结合完整条文核实主体、权限、条件和例外。
按同一对象分别举证。开展措施和实际结果分开记录，缺乏目标实现的证据不等于没有采取措施。
鼓励、提倡和支持不能据此推导接受方负有强制义务。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.PolicyMeasures
open LocalLaw.Conditional (Fact)

/- 《保山市乡村清洁条例》
https://flk.npc.gov.cn/detail?id=ff8081817d9e2664017dc15fcb435a5a
原文节选
第二十条（节选）　鼓励村（居）民委员会建立相应的激励机制，对乡村清洁工作成效显著的单位和成绩突出的村（居）民予以表彰和奖励。
工作措施与目标分列核对
-/
def check_84cd01a5f514_20 : Rule :=
  ⟨"", ["鼓励"], "村（居）民委员会建立相应的激励机制，对乡村清洁工作成效显著的单位和成绩突出的村（居）民予以表彰和奖励"⟩
theorem rule_84cd01a5f514_20 (e : Evidence) (f : String → Fact) :
    ((review check_84cd01a5f514_20 e).1 = .recorded ↔
      check_84cd01a5f514_20.verbs ≠ [] ∧ e.scope check_84cd01a5f514_20.context = .yes ∧
      e.sameSubject check_84cd01a5f514_20.subject = .yes ∧
      ∀ v ∈ check_84cd01a5f514_20.verbs, e.measure v check_84cd01a5f514_20.subject = .yes) ∧
    review check_84cd01a5f514_20 {e with outcome := f} = ((review check_84cd01a5f514_20 e).1, f check_84cd01a5f514_20.subject) :=
  ⟨recorded_iff check_84cd01a5f514_20 e, outcome_independent check_84cd01a5f514_20 e f⟩
example : tests check_84cd01a5f514_20 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

end LocalLaw.Supplement

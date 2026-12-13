import LocalLaw.PolicyMeasures

/- 只核对明列的工作措施。主体省略时，结合完整条文核实主体、权限、条件和例外。
按同一对象分别举证。开展措施和实际结果分开记录，缺乏目标实现的证据不等于没有采取措施。
鼓励、提倡和支持不能据此推导接受方负有强制义务。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.PolicyMeasures
open LocalLaw.Conditional (Fact)

/- 《红河哈尼族彝族自治州留守儿童关爱保护条例》
https://flk.npc.gov.cn/detail?id=ff808181987f0d79019898266eba0cca
原文节选
第十二条（节选）　鼓励留守儿童的父母利用假期回家陪伴留守儿童或者把留守儿童接到务工地共同生活，给予留守儿童教育引导和亲情关爱。
工作措施与目标分列核对
-/
def check_641f3b59ba48_12 : Rule :=
  ⟨"", ["鼓励"], "留守儿童的父母利用假期回家陪伴留守儿童或者把留守儿童接到务工地共同生活，给予留守儿童教育引导和亲情关爱"⟩
theorem rule_641f3b59ba48_12 (e : Evidence) (f : String → Fact) :
    ((review check_641f3b59ba48_12 e).1 = .recorded ↔
      check_641f3b59ba48_12.verbs ≠ [] ∧ e.scope check_641f3b59ba48_12.context = .yes ∧
      e.sameSubject check_641f3b59ba48_12.subject = .yes ∧
      ∀ v ∈ check_641f3b59ba48_12.verbs, e.measure v check_641f3b59ba48_12.subject = .yes) ∧
    review check_641f3b59ba48_12 {e with outcome := f} = ((review check_641f3b59ba48_12 e).1, f check_641f3b59ba48_12.subject) :=
  ⟨recorded_iff check_641f3b59ba48_12 e, outcome_independent check_641f3b59ba48_12 e f⟩
example : tests check_641f3b59ba48_12 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

end LocalLaw.Supplement

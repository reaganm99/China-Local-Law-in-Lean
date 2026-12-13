import LocalLaw.PolicyMeasures

/- 只核对明列的工作措施。主体省略时，结合完整条文核实主体、权限、条件和例外。
按同一对象分别举证。开展措施和实际结果分开记录，缺乏目标实现的证据不等于没有采取措施。
鼓励、提倡和支持不能据此推导接受方负有强制义务。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.PolicyMeasures
open LocalLaw.Conditional (Fact)

/- 《锦州市红色资源保护与传承条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24da9e018cf84e93c81f2f
原文节选
第二十八条（节选）　本市充分发挥辽沈战役等相关红色资源丰富的优势，加强与其他地区的交流合作，共同开展红色资源研究、文艺创作、馆际交流、红色旅游等活动，推动区域红色资源保护与传承的协同发展。
地方治理明确措施的记录
-/
def check_5de7790272c4_28 : Rule :=
  ⟨"本市充分发挥辽沈战役等相关红色资源丰富的优势，加强与其他地区的交流合作，共同", ["开展"], "红色资源研究、文艺创作、馆际交流、红色旅游等活动"⟩
theorem rule_5de7790272c4_28 (e : Evidence) (f : String → Fact) :
    ((review check_5de7790272c4_28 e).1 = .recorded ↔
      check_5de7790272c4_28.verbs ≠ [] ∧ e.scope check_5de7790272c4_28.context = .yes ∧
      e.sameSubject check_5de7790272c4_28.subject = .yes ∧
      ∀ v ∈ check_5de7790272c4_28.verbs, e.measure v check_5de7790272c4_28.subject = .yes) ∧
    review check_5de7790272c4_28 {e with outcome := f} = ((review check_5de7790272c4_28 e).1, f check_5de7790272c4_28.subject) :=
  ⟨recorded_iff check_5de7790272c4_28 e, outcome_independent check_5de7790272c4_28 e f⟩
example : tests check_5de7790272c4_28 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

end LocalLaw.Supplement

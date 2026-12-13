import LocalLaw.PolicyMeasures

/- 只核对明列的工作措施。主体省略时，结合完整条文核实主体、权限、条件和例外。
按同一对象分别举证。开展措施和实际结果分开记录，缺乏目标实现的证据不等于没有采取措施。
鼓励、提倡和支持不能据此推导接受方负有强制义务。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.PolicyMeasures
open LocalLaw.Conditional (Fact)

/- 《雅安市新村聚居点管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282e90f271f8
原文节选
第二十八条（节选）　新村聚居点生活垃圾推行户分类、村收集、乡镇转运、县处理的方式，并纳入城镇垃圾处理系统。
制度和政策行动的记录与成效分核
-/
def check_4242d7f52e37_28 : Rule :=
  ⟨"新村聚居点生活垃圾", ["推行"], "户分类、村收集、乡镇转运、县处理的方式，并纳入城镇垃圾处理系统"⟩
theorem rule_4242d7f52e37_28 (e : Evidence) (f : String → Fact) :
    ((review check_4242d7f52e37_28 e).1 = .recorded ↔
      check_4242d7f52e37_28.verbs ≠ [] ∧ e.scope check_4242d7f52e37_28.context = .yes ∧
      e.sameSubject check_4242d7f52e37_28.subject = .yes ∧
      ∀ v ∈ check_4242d7f52e37_28.verbs, e.measure v check_4242d7f52e37_28.subject = .yes) ∧
    review check_4242d7f52e37_28 {e with outcome := f} = ((review check_4242d7f52e37_28 e).1, f check_4242d7f52e37_28.subject) :=
  ⟨recorded_iff check_4242d7f52e37_28 e, outcome_independent check_4242d7f52e37_28 e f⟩
example : tests check_4242d7f52e37_28 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

end LocalLaw.Supplement

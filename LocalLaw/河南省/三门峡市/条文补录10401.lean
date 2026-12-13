import LocalLaw.PolicyMeasures

/- 只核对明列的工作措施。主体省略时，结合完整条文核实主体、权限、条件和例外。
按同一对象分别举证。开展措施和实际结果分开记录，缺乏目标实现的证据不等于没有采取措施。
鼓励、提倡和支持不能据此推导接受方负有强制义务。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.PolicyMeasures
open LocalLaw.Conditional (Fact)

/- 《三门峡市仰韶文化遗址保护条例》
https://flk.npc.gov.cn/detail?id=ff8081818ba420dc018bb1ba7b314ae5
原文节选
第二十六条（节选）　鼓励社会公众、公益性组织为仰韶文化遗址提供政策宣传、义务讲解、服务保障和技术支持等志愿服务。
工作措施与目标分列核对
-/
def check_249386732b22_26 : Rule :=
  ⟨"", ["鼓励"], "社会公众、公益性组织为仰韶文化遗址提供政策宣传、义务讲解、服务保障和技术支持等志愿服务"⟩
theorem rule_249386732b22_26 (e : Evidence) (f : String → Fact) :
    ((review check_249386732b22_26 e).1 = .recorded ↔
      check_249386732b22_26.verbs ≠ [] ∧ e.scope check_249386732b22_26.context = .yes ∧
      e.sameSubject check_249386732b22_26.subject = .yes ∧
      ∀ v ∈ check_249386732b22_26.verbs, e.measure v check_249386732b22_26.subject = .yes) ∧
    review check_249386732b22_26 {e with outcome := f} = ((review check_249386732b22_26 e).1, f check_249386732b22_26.subject) :=
  ⟨recorded_iff check_249386732b22_26 e, outcome_independent check_249386732b22_26 e f⟩
example : tests check_249386732b22_26 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

end LocalLaw.Supplement

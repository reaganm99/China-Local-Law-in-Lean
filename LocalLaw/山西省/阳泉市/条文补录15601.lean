import LocalLaw.PolicyMeasures

/- 只核对明列的工作措施。主体省略时，结合完整条文核实主体、权限、条件和例外。
按同一对象分别举证。开展措施和实际结果分开记录，缺乏目标实现的证据不等于没有采取措施。
鼓励、提倡和支持不能据此推导接受方负有强制义务。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.PolicyMeasures
open LocalLaw.Conditional (Fact)

/- 《阳泉市智能网联汽车管理办法》
https://flk.npc.gov.cn/detail?id=ff8081818c24df58018cce7f027466b2
原文节选
第六条（节选）　鼓励智能网联汽车行业加强行业自律，制定行业管理规范和相关技术标准，引导与鼓励企业开展共性关键技术研发，促进行业公平竞争和健康有序发展。
地方行动与政策成效分开记录
-/
def check_682d85304e29_6 : Rule :=
  ⟨"本分句适用的主体和语境，由原条文核定", ["鼓励"], "智能网联汽车行业加强行业自律，制定行业管理规范和相关技术标准，引导与鼓励企业开展共性关键技术研发，促进行业公平竞争和健康有序发展"⟩
theorem rule_682d85304e29_6 (e : Evidence) (f : String → Fact) :
    ((review check_682d85304e29_6 e).1 = .recorded ↔
      check_682d85304e29_6.verbs ≠ [] ∧ e.scope check_682d85304e29_6.context = .yes ∧
      e.sameSubject check_682d85304e29_6.subject = .yes ∧
      ∀ v ∈ check_682d85304e29_6.verbs, e.measure v check_682d85304e29_6.subject = .yes) ∧
    review check_682d85304e29_6 {e with outcome := f} = ((review check_682d85304e29_6 e).1, f check_682d85304e29_6.subject) :=
  ⟨recorded_iff check_682d85304e29_6 e, outcome_independent check_682d85304e29_6 e f⟩
example : tests check_682d85304e29_6 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

end LocalLaw.Supplement

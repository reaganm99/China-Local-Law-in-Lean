import LocalLaw.PolicyMeasures

/- 只核对明列的工作措施。主体省略时，结合完整条文核实主体、权限、条件和例外。
按同一对象分别举证。开展措施和实际结果分开记录，缺乏目标实现的证据不等于没有采取措施。
鼓励、提倡和支持不能据此推导接受方负有强制义务。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.PolicyMeasures
open LocalLaw.Conditional (Fact)

/- 《淄博市市政基础设施管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819c46f9bb019c51047c784124
原文节选
第十二条（节选）　对依附城市道路设置的各类管线、杆线等设施，在满足相关专业要求的前提下，鼓励采用多杆合一、多箱合一、同类管线同槽同井或者共廊等方式建设。
鼓励和支持措施的记录
-/
def check_a706f4520460_12 : Rule :=
  ⟨"对依附城市道路设置的各类管线、杆线等设施，在满足相关专业要求的前提下，", ["鼓励"], "采用多杆合一、多箱合一、同类管线同槽同井或者共廊等方式建设"⟩
theorem rule_a706f4520460_12 (e : Evidence) (f : String → Fact) :
    ((review check_a706f4520460_12 e).1 = .recorded ↔
      check_a706f4520460_12.verbs ≠ [] ∧ e.scope check_a706f4520460_12.context = .yes ∧
      e.sameSubject check_a706f4520460_12.subject = .yes ∧
      ∀ v ∈ check_a706f4520460_12.verbs, e.measure v check_a706f4520460_12.subject = .yes) ∧
    review check_a706f4520460_12 {e with outcome := f} = ((review check_a706f4520460_12 e).1, f check_a706f4520460_12.subject) :=
  ⟨recorded_iff check_a706f4520460_12 e, outcome_independent check_a706f4520460_12 e f⟩
example : tests check_a706f4520460_12 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

end LocalLaw.Supplement

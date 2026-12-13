import LocalLaw.PolicyMeasures

/- 只核对明列的工作措施。主体省略时，结合完整条文核实主体、权限、条件和例外。
按同一对象分别举证。开展措施和实际结果分开记录，缺乏目标实现的证据不等于没有采取措施。
鼓励、提倡和支持不能据此推导接受方负有强制义务。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.PolicyMeasures
open LocalLaw.Conditional (Fact)

/- 《雅安市蒙顶山茶文化保护条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601940705f17a35ad
原文节选
第六条（节选）　市、县（区）人民政府鼓励和支持公民、法人和其他组织参与蒙顶山茶文化保护工作，对在蒙顶山茶文化保护工作中做出突出贡献的组织和个人给予表扬、奖励。
两项措施逐项核对
-/
def check_38cd5cd7c107_6 : Rule :=
  ⟨"市、县（区）人民政府", ["鼓励", "支持"], "公民、法人和其他组织参与蒙顶山茶文化保护工作，对在蒙顶山茶文化保护工作中做出突出贡献的组织和个人给予表扬、奖励"⟩
theorem rule_38cd5cd7c107_6 (e : Evidence) (f : String → Fact) :
    ((review check_38cd5cd7c107_6 e).1 = .recorded ↔
      check_38cd5cd7c107_6.verbs ≠ [] ∧ e.scope check_38cd5cd7c107_6.context = .yes ∧
      e.sameSubject check_38cd5cd7c107_6.subject = .yes ∧
      ∀ v ∈ check_38cd5cd7c107_6.verbs, e.measure v check_38cd5cd7c107_6.subject = .yes) ∧
    review check_38cd5cd7c107_6 {e with outcome := f} = ((review check_38cd5cd7c107_6 e).1, f check_38cd5cd7c107_6.subject) :=
  ⟨recorded_iff check_38cd5cd7c107_6 e, outcome_independent check_38cd5cd7c107_6 e f⟩
example : tests check_38cd5cd7c107_6 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .gap, .gap, .pending, .pending] := by rfl

end LocalLaw.Supplement

import LocalLaw.PolicyMeasures

/- 只核对明列的工作措施。主体省略时，结合完整条文核实主体、权限、条件和例外。
按同一对象分别举证。开展措施和实际结果分开记录，缺乏目标实现的证据不等于没有采取措施。
鼓励、提倡和支持不能据此推导接受方负有强制义务。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.PolicyMeasures
open LocalLaw.Conditional (Fact)

/- 《临沧市网络餐饮服务食品安全管理规定》
https://flk.npc.gov.cn/detail?id=ff808181999a5c1a0199c7bd8ce237c6
原文节选
第七条（节选）　加强对送餐人员的食品安全和职业道德等培训，保障送餐人员合法权益。
地方行动与政策成效分开记录
-/
def check_15836e2851bd_7 : Rule :=
  ⟨"本分句适用的主体和语境，由原条文核定", ["加强"], "对送餐人员的食品安全和职业道德等培训，保障送餐人员合法权益"⟩
theorem rule_15836e2851bd_7 (e : Evidence) (f : String → Fact) :
    ((review check_15836e2851bd_7 e).1 = .recorded ↔
      check_15836e2851bd_7.verbs ≠ [] ∧ e.scope check_15836e2851bd_7.context = .yes ∧
      e.sameSubject check_15836e2851bd_7.subject = .yes ∧
      ∀ v ∈ check_15836e2851bd_7.verbs, e.measure v check_15836e2851bd_7.subject = .yes) ∧
    review check_15836e2851bd_7 {e with outcome := f} = ((review check_15836e2851bd_7 e).1, f check_15836e2851bd_7.subject) :=
  ⟨recorded_iff check_15836e2851bd_7 e, outcome_independent check_15836e2851bd_7 e f⟩
example : tests check_15836e2851bd_7 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

end LocalLaw.Supplement

import LocalLaw.PolicyMeasures

/- 只核对明列的工作措施。主体省略时，结合完整条文核实主体、权限、条件和例外。
按同一对象分别举证。开展措施和实际结果分开记录，缺乏目标实现的证据不等于没有采取措施。
鼓励、提倡和支持不能据此推导接受方负有强制义务。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.PolicyMeasures
open LocalLaw.Conditional (Fact)

/- 《郑州市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817bf35874017c179318343d1d
原文节选
第四十一条（节选）　鼓励和扶持物业服务人、专业服务机构及其他单位和个人，为物业服务区域内的老年人提供助餐助洁、医疗照料、精神关爱等多种形式的服务。
同一对象的两项工作措施分别核实
-/
def check_b41c2e8766ba_41 : Rule :=
  ⟨"本分句适用的主体和语境，由原条文核定", ["鼓励", "扶持"], "物业服务人、专业服务机构及其他单位和个人，为物业服务区域内的老年人提供助餐助洁、医疗照料、精神关爱等多种形式的服务"⟩
theorem rule_b41c2e8766ba_41 (e : Evidence) (f : String → Fact) :
    ((review check_b41c2e8766ba_41 e).1 = .recorded ↔
      check_b41c2e8766ba_41.verbs ≠ [] ∧ e.scope check_b41c2e8766ba_41.context = .yes ∧
      e.sameSubject check_b41c2e8766ba_41.subject = .yes ∧
      ∀ v ∈ check_b41c2e8766ba_41.verbs, e.measure v check_b41c2e8766ba_41.subject = .yes) ∧
    review check_b41c2e8766ba_41 {e with outcome := f} = ((review check_b41c2e8766ba_41 e).1, f check_b41c2e8766ba_41.subject) :=
  ⟨recorded_iff check_b41c2e8766ba_41 e, outcome_independent check_b41c2e8766ba_41 e f⟩
example : tests check_b41c2e8766ba_41 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .gap, .gap, .pending, .pending] := by rfl

end LocalLaw.Supplement

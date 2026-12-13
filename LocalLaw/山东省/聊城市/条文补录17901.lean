import LocalLaw.PolicyMeasures

/- 只核对明列的工作措施。主体省略时，结合完整条文核实主体、权限、条件和例外。
按同一对象分别举证。开展措施和实际结果分开记录，缺乏目标实现的证据不等于没有采取措施。
鼓励、提倡和支持不能据此推导接受方负有强制义务。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.PolicyMeasures
open LocalLaw.Conditional (Fact)

/- 《聊城市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff808181907351a50190ca1737c95580
原文节选
第三条（节选）　本市物业管理坚持党委领导、政府主导、居民自治、多方参与、协商共建、科技支撑，建立健全社区党组织领导下居民委员会、村民委员会、业主委员会、业主、物业服务人等共同参与的治理机制。
制度和政策行动的记录与成效分核
-/
def check_1d5ed61d42c6_3 : Rule :=
  ⟨"本市物业管理", ["坚持"], "党委领导、政府主导、居民自治、多方参与、协商共建、科技支撑，建立健全社区党组织领导下居民委员会、村民委员会、业主委员会、业主、物业服务人等共同参与的治理机制"⟩
theorem rule_1d5ed61d42c6_3 (e : Evidence) (f : String → Fact) :
    ((review check_1d5ed61d42c6_3 e).1 = .recorded ↔
      check_1d5ed61d42c6_3.verbs ≠ [] ∧ e.scope check_1d5ed61d42c6_3.context = .yes ∧
      e.sameSubject check_1d5ed61d42c6_3.subject = .yes ∧
      ∀ v ∈ check_1d5ed61d42c6_3.verbs, e.measure v check_1d5ed61d42c6_3.subject = .yes) ∧
    review check_1d5ed61d42c6_3 {e with outcome := f} = ((review check_1d5ed61d42c6_3 e).1, f check_1d5ed61d42c6_3.subject) :=
  ⟨recorded_iff check_1d5ed61d42c6_3 e, outcome_independent check_1d5ed61d42c6_3 e f⟩
example : tests check_1d5ed61d42c6_3 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

end LocalLaw.Supplement

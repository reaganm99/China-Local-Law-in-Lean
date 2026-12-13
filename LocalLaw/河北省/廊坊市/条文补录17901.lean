import LocalLaw.PolicyMeasures

/- 只核对明列的工作措施。主体省略时，结合完整条文核实主体、权限、条件和例外。
按同一对象分别举证。开展措施和实际结果分开记录，缺乏目标实现的证据不等于没有采取措施。
鼓励、提倡和支持不能据此推导接受方负有强制义务。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.PolicyMeasures
open LocalLaw.Conditional (Fact)

/- 《廊坊市公共卫生服务促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818b287dfc018b45cc82760af5
原文节选
第三条（节选）　公共卫生服务坚持以人民为中心，为人民健康服务，坚持“预防为主、防治结合”的原则，向城乡居民均等化提供基本公共卫生服务。
制度和政策行动的记录与成效分核
-/
def check_e6dcb20bf463_3 : Rule :=
  ⟨"公共卫生服务", ["坚持"], "以人民为中心，为人民健康服务，坚持“预防为主、防治结合”的原则，向城乡居民均等化提供基本公共卫生服务"⟩
theorem rule_e6dcb20bf463_3 (e : Evidence) (f : String → Fact) :
    ((review check_e6dcb20bf463_3 e).1 = .recorded ↔
      check_e6dcb20bf463_3.verbs ≠ [] ∧ e.scope check_e6dcb20bf463_3.context = .yes ∧
      e.sameSubject check_e6dcb20bf463_3.subject = .yes ∧
      ∀ v ∈ check_e6dcb20bf463_3.verbs, e.measure v check_e6dcb20bf463_3.subject = .yes) ∧
    review check_e6dcb20bf463_3 {e with outcome := f} = ((review check_e6dcb20bf463_3 e).1, f check_e6dcb20bf463_3.subject) :=
  ⟨recorded_iff check_e6dcb20bf463_3 e, outcome_independent check_e6dcb20bf463_3 e f⟩
example : tests check_e6dcb20bf463_3 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《廊坊市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96c128b4c016daa6f02a03073
原文节选
第四条（节选）　文明行为促进工作坚持政府主导、公众参与、奖惩结合、系统推进的原则，形成共建、共治、共享文明建设长效机制。
制度和政策行动的记录与成效分核
-/
def check_f0b9aacd1562_4 : Rule :=
  ⟨"文明行为促进工作", ["坚持"], "政府主导、公众参与、奖惩结合、系统推进的原则，形成共建、共治、共享文明建设长效机制"⟩
theorem rule_f0b9aacd1562_4 (e : Evidence) (f : String → Fact) :
    ((review check_f0b9aacd1562_4 e).1 = .recorded ↔
      check_f0b9aacd1562_4.verbs ≠ [] ∧ e.scope check_f0b9aacd1562_4.context = .yes ∧
      e.sameSubject check_f0b9aacd1562_4.subject = .yes ∧
      ∀ v ∈ check_f0b9aacd1562_4.verbs, e.measure v check_f0b9aacd1562_4.subject = .yes) ∧
    review check_f0b9aacd1562_4 {e with outcome := f} = ((review check_f0b9aacd1562_4 e).1, f check_f0b9aacd1562_4.subject) :=
  ⟨recorded_iff check_f0b9aacd1562_4 e, outcome_independent check_f0b9aacd1562_4 e f⟩
example : tests check_f0b9aacd1562_4 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

end LocalLaw.Supplement

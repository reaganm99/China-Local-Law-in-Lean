import LocalLaw.PolicyMeasures

/- 只核对明列的工作措施。主体省略时，结合完整条文核实主体、权限、条件和例外。
按同一对象分别举证。开展措施和实际结果分开记录，缺乏目标实现的证据不等于没有采取措施。
鼓励、提倡和支持不能据此推导接受方负有强制义务。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.PolicyMeasures
open LocalLaw.Conditional (Fact)

/- 《河北省全民健身条例》
https://flk.npc.gov.cn/detail?id=ff8080817282cc93017291ef20d70a18
原文节选
第十七条（节选）　鼓励社会力量投资建设全民健身设施，依法参与全民健身设施的管理运营。
工作措施与目标分列核对
-/
def check_0ddd2fef7141_17 : Rule :=
  ⟨"", ["鼓励"], "社会力量投资建设全民健身设施，依法参与全民健身设施的管理运营"⟩
theorem rule_0ddd2fef7141_17 (e : Evidence) (f : String → Fact) :
    ((review check_0ddd2fef7141_17 e).1 = .recorded ↔
      check_0ddd2fef7141_17.verbs ≠ [] ∧ e.scope check_0ddd2fef7141_17.context = .yes ∧
      e.sameSubject check_0ddd2fef7141_17.subject = .yes ∧
      ∀ v ∈ check_0ddd2fef7141_17.verbs, e.measure v check_0ddd2fef7141_17.subject = .yes) ∧
    review check_0ddd2fef7141_17 {e with outcome := f} = ((review check_0ddd2fef7141_17 e).1, f check_0ddd2fef7141_17.subject) :=
  ⟨recorded_iff check_0ddd2fef7141_17 e, outcome_independent check_0ddd2fef7141_17 e f⟩
example : tests check_0ddd2fef7141_17 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《河北省电信设施建设和保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281a64555b5d
原文节选
第十八条（节选）　鼓励共建共享的电信设施实行集中管理，统一维护，确保电信设施有效使用、安全运行。
工作措施与目标分列核对
-/
def check_a9ba5b68939c_18 : Rule :=
  ⟨"", ["鼓励"], "共建共享的电信设施实行集中管理，统一维护，确保电信设施有效使用、安全运行"⟩
theorem rule_a9ba5b68939c_18 (e : Evidence) (f : String → Fact) :
    ((review check_a9ba5b68939c_18 e).1 = .recorded ↔
      check_a9ba5b68939c_18.verbs ≠ [] ∧ e.scope check_a9ba5b68939c_18.context = .yes ∧
      e.sameSubject check_a9ba5b68939c_18.subject = .yes ∧
      ∀ v ∈ check_a9ba5b68939c_18.verbs, e.measure v check_a9ba5b68939c_18.subject = .yes) ∧
    review check_a9ba5b68939c_18 {e with outcome := f} = ((review check_a9ba5b68939c_18 e).1, f check_a9ba5b68939c_18.subject) :=
  ⟨recorded_iff check_a9ba5b68939c_18 e, outcome_independent check_a9ba5b68939c_18 e f⟩
example : tests check_a9ba5b68939c_18 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

end LocalLaw.Supplement

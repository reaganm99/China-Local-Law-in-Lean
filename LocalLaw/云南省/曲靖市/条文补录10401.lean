import LocalLaw.PolicyMeasures

/- 只核对明列的工作措施。主体省略时，结合完整条文核实主体、权限、条件和例外。
按同一对象分别举证。开展措施和实际结果分开记录，缺乏目标实现的证据不等于没有采取措施。
鼓励、提倡和支持不能据此推导接受方负有强制义务。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.PolicyMeasures
open LocalLaw.Conditional (Fact)

/- 《曲靖市养老服务促进条例》
https://flk.npc.gov.cn/detail?id=ff8081817e008c43017e0595782a1587
原文节选
第三十一条（节选）　鼓励退休医务人员到医养结合联合体执业，支持在职医务人员到医养结合联合体多点执业。
工作措施与目标分列核对
-/
def check_05e5cb713eb2_31 : Rule :=
  ⟨"", ["鼓励"], "退休医务人员到医养结合联合体执业，支持在职医务人员到医养结合联合体多点执业"⟩
theorem rule_05e5cb713eb2_31 (e : Evidence) (f : String → Fact) :
    ((review check_05e5cb713eb2_31 e).1 = .recorded ↔
      check_05e5cb713eb2_31.verbs ≠ [] ∧ e.scope check_05e5cb713eb2_31.context = .yes ∧
      e.sameSubject check_05e5cb713eb2_31.subject = .yes ∧
      ∀ v ∈ check_05e5cb713eb2_31.verbs, e.measure v check_05e5cb713eb2_31.subject = .yes) ∧
    review check_05e5cb713eb2_31 {e with outcome := f} = ((review check_05e5cb713eb2_31 e).1, f check_05e5cb713eb2_31.subject) :=
  ⟨recorded_iff check_05e5cb713eb2_31 e, outcome_independent check_05e5cb713eb2_31 e f⟩
example : tests check_05e5cb713eb2_31 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《曲靖市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8080816e4e1a67016e5ab68adb3448
原文节选
第十五条（节选）　鼓励、支持见义勇为行为，尊重、保护见义勇为人员。
两项措施逐项核对
-/
def check_d9f392250866_15 : Rule :=
  ⟨"", ["鼓励", "支持"], "见义勇为行为，尊重、保护见义勇为人员"⟩
theorem rule_d9f392250866_15 (e : Evidence) (f : String → Fact) :
    ((review check_d9f392250866_15 e).1 = .recorded ↔
      check_d9f392250866_15.verbs ≠ [] ∧ e.scope check_d9f392250866_15.context = .yes ∧
      e.sameSubject check_d9f392250866_15.subject = .yes ∧
      ∀ v ∈ check_d9f392250866_15.verbs, e.measure v check_d9f392250866_15.subject = .yes) ∧
    review check_d9f392250866_15 {e with outcome := f} = ((review check_d9f392250866_15 e).1, f check_d9f392250866_15.subject) :=
  ⟨recorded_iff check_d9f392250866_15 e, outcome_independent check_d9f392250866_15 e f⟩
example : tests check_d9f392250866_15 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .gap, .gap, .pending, .pending] := by rfl

end LocalLaw.Supplement

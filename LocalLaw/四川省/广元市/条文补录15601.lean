import LocalLaw.PolicyMeasures

/- 只核对明列的工作措施。主体省略时，结合完整条文核实主体、权限、条件和例外。
按同一对象分别举证。开展措施和实际结果分开记录，缺乏目标实现的证据不等于没有采取措施。
鼓励、提倡和支持不能据此推导接受方负有强制义务。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.PolicyMeasures
open LocalLaw.Conditional (Fact)

/- 《广元市优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff808181971b89730197c0010d457cc4
原文节选
第十条（节选）　推进营业执照和许可证件集成办理、同步发放。
地方行动与政策成效分开记录
-/
def check_d8e580e6f49d_10 : Rule :=
  ⟨"本分句适用的主体和语境，由原条文核定", ["推进"], "营业执照和许可证件集成办理、同步发放"⟩
theorem rule_d8e580e6f49d_10 (e : Evidence) (f : String → Fact) :
    ((review check_d8e580e6f49d_10 e).1 = .recorded ↔
      check_d8e580e6f49d_10.verbs ≠ [] ∧ e.scope check_d8e580e6f49d_10.context = .yes ∧
      e.sameSubject check_d8e580e6f49d_10.subject = .yes ∧
      ∀ v ∈ check_d8e580e6f49d_10.verbs, e.measure v check_d8e580e6f49d_10.subject = .yes) ∧
    review check_d8e580e6f49d_10 {e with outcome := f} = ((review check_d8e580e6f49d_10 e).1, f check_d8e580e6f49d_10.subject) :=
  ⟨recorded_iff check_d8e580e6f49d_10 e, outcome_independent check_d8e580e6f49d_10 e f⟩
example : tests check_d8e580e6f49d_10 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《广元市优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff808181971b89730197c0010d457cc4
原文节选
第四十四条（节选）　市、县（区）营商环境投诉举报机构统筹负责受理、转办、督办、分析市场主体涉及营商环境的投诉举报，并将办理结果及时反馈投诉举报人。
地方行动与政策成效分开记录
-/
def check_d8e580e6f49d_44 : Rule :=
  ⟨"市、县（区）营商环境投诉举报机构", ["统筹"], "负责受理、转办、督办、分析市场主体涉及营商环境的投诉举报，并将办理结果及时反馈投诉举报人"⟩
theorem rule_d8e580e6f49d_44 (e : Evidence) (f : String → Fact) :
    ((review check_d8e580e6f49d_44 e).1 = .recorded ↔
      check_d8e580e6f49d_44.verbs ≠ [] ∧ e.scope check_d8e580e6f49d_44.context = .yes ∧
      e.sameSubject check_d8e580e6f49d_44.subject = .yes ∧
      ∀ v ∈ check_d8e580e6f49d_44.verbs, e.measure v check_d8e580e6f49d_44.subject = .yes) ∧
    review check_d8e580e6f49d_44 {e with outcome := f} = ((review check_d8e580e6f49d_44 e).1, f check_d8e580e6f49d_44.subject) :=
  ⟨recorded_iff check_d8e580e6f49d_44 e, outcome_independent check_d8e580e6f49d_44 e f⟩
example : tests check_d8e580e6f49d_44 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《广元市饮用水水源地保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a13e6aa760650e
原文节选
第八条（节选）　建立跨行政区域联席会议制度，协调解决饮用水水源地保护中的重大事项。
地方行动与政策成效分开记录
-/
def check_8c227f46cd81_8 : Rule :=
  ⟨"本分句适用的主体和语境，由原条文核定", ["建立"], "跨行政区域联席会议制度，协调解决饮用水水源地保护中的重大事项"⟩
theorem rule_8c227f46cd81_8 (e : Evidence) (f : String → Fact) :
    ((review check_8c227f46cd81_8 e).1 = .recorded ↔
      check_8c227f46cd81_8.verbs ≠ [] ∧ e.scope check_8c227f46cd81_8.context = .yes ∧
      e.sameSubject check_8c227f46cd81_8.subject = .yes ∧
      ∀ v ∈ check_8c227f46cd81_8.verbs, e.measure v check_8c227f46cd81_8.subject = .yes) ∧
    review check_8c227f46cd81_8 {e with outcome := f} = ((review check_8c227f46cd81_8 e).1, f check_8c227f46cd81_8.subject) :=
  ⟨recorded_iff check_8c227f46cd81_8 e, outcome_independent check_8c227f46cd81_8 e f⟩
example : tests check_8c227f46cd81_8 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

end LocalLaw.Supplement

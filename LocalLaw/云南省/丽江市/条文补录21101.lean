import LocalLaw.PolicyMeasures

/- 只核对明列的工作措施。主体省略时，结合完整条文核实主体、权限、条件和例外。
按同一对象分别举证。开展措施和实际结果分开记录，缺乏目标实现的证据不等于没有采取措施。
鼓励、提倡和支持不能据此推导接受方负有强制义务。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.PolicyMeasures
open LocalLaw.Conditional (Fact)

/- 《丽江市旅游条例》
https://flk.npc.gov.cn/detail?id=ff8081817e9b2546017ea530a5577ea3
原文节选
第三十四条（节选）　支持旅游行业组织发挥服务、引导、协调、监督作用，对其会员的经营行为和服务质量进行自律管理。
鼓励和支持措施的记录
-/
def check_d62a4ddcdbe3_34 : Rule :=
  ⟨"按原文核实本地适用主体、条件及例外", ["支持"], "旅游行业组织发挥服务、引导、协调、监督作用"⟩
theorem rule_d62a4ddcdbe3_34 (e : Evidence) (f : String → Fact) :
    ((review check_d62a4ddcdbe3_34 e).1 = .recorded ↔
      check_d62a4ddcdbe3_34.verbs ≠ [] ∧ e.scope check_d62a4ddcdbe3_34.context = .yes ∧
      e.sameSubject check_d62a4ddcdbe3_34.subject = .yes ∧
      ∀ v ∈ check_d62a4ddcdbe3_34.verbs, e.measure v check_d62a4ddcdbe3_34.subject = .yes) ∧
    review check_d62a4ddcdbe3_34 {e with outcome := f} = ((review check_d62a4ddcdbe3_34 e).1, f check_d62a4ddcdbe3_34.subject) :=
  ⟨recorded_iff check_d62a4ddcdbe3_34 e, outcome_independent check_d62a4ddcdbe3_34 e f⟩
example : tests check_d62a4ddcdbe3_34 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

end LocalLaw.Supplement

import LocalLaw.PolicyMeasures

/- 只核对明列的工作措施。主体省略时，结合完整条文核实主体、权限、条件和例外。
按同一对象分别举证。开展措施和实际结果分开记录，缺乏目标实现的证据不等于没有采取措施。
鼓励、提倡和支持不能据此推导接受方负有强制义务。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.PolicyMeasures
open LocalLaw.Conditional (Fact)

/- 《德州市优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff8081817d2837d2017d3670e4f64044
原文节选
第七条（节选）　加强与黄河流域城市产业、交通物流、商旅文化、生态保护等领域合作，深度融入京津冀协同发展战略，推动全方位开放发展。
地方治理明确措施的记录
-/
def check_8c5dca763ec2_7 : Rule :=
  ⟨"加强与黄河流域城市产业、交通物流、商旅文化、生态保护等领域合作，深度融入京津冀协同发展战略，", ["推动"], "全方位开放发展"⟩
theorem rule_8c5dca763ec2_7 (e : Evidence) (f : String → Fact) :
    ((review check_8c5dca763ec2_7 e).1 = .recorded ↔
      check_8c5dca763ec2_7.verbs ≠ [] ∧ e.scope check_8c5dca763ec2_7.context = .yes ∧
      e.sameSubject check_8c5dca763ec2_7.subject = .yes ∧
      ∀ v ∈ check_8c5dca763ec2_7.verbs, e.measure v check_8c5dca763ec2_7.subject = .yes) ∧
    review check_8c5dca763ec2_7 {e with outcome := f} = ((review check_8c5dca763ec2_7 e).1, f check_8c5dca763ec2_7.subject) :=
  ⟨recorded_iff check_8c5dca763ec2_7 e, outcome_independent check_8c5dca763ec2_7 e f⟩
example : tests check_8c5dca763ec2_7 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

end LocalLaw.Supplement

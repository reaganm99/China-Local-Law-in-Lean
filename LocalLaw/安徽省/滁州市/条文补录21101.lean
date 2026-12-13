import LocalLaw.PolicyMeasures

/- 只核对明列的工作措施。主体省略时，结合完整条文核实主体、权限、条件和例外。
按同一对象分别举证。开展措施和实际结果分开记录，缺乏目标实现的证据不等于没有采取措施。
鼓励、提倡和支持不能据此推导接受方负有强制义务。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.PolicyMeasures
open LocalLaw.Conditional (Fact)

/- 《滁州市优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff8081817dc2b0a3017dc62941790842
原文节选
第三十九条（节选）　全面落实行政执法公示制度、执法全过程记录制度、重大执法决定法制审核制度，促进严格规范公正文明执法，维护行政相对人合法权益。
地方治理明确措施的记录
-/
def check_3a4a2cfe2c46_39 : Rule :=
  ⟨"全面", ["落实"], "行政执法公示制度、执法全过程记录制度、重大执法决定法制审核制度"⟩
theorem rule_3a4a2cfe2c46_39 (e : Evidence) (f : String → Fact) :
    ((review check_3a4a2cfe2c46_39 e).1 = .recorded ↔
      check_3a4a2cfe2c46_39.verbs ≠ [] ∧ e.scope check_3a4a2cfe2c46_39.context = .yes ∧
      e.sameSubject check_3a4a2cfe2c46_39.subject = .yes ∧
      ∀ v ∈ check_3a4a2cfe2c46_39.verbs, e.measure v check_3a4a2cfe2c46_39.subject = .yes) ∧
    review check_3a4a2cfe2c46_39 {e with outcome := f} = ((review check_3a4a2cfe2c46_39 e).1, f check_3a4a2cfe2c46_39.subject) :=
  ⟨recorded_iff check_3a4a2cfe2c46_39 e, outcome_independent check_3a4a2cfe2c46_39 e f⟩
example : tests check_3a4a2cfe2c46_39 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

end LocalLaw.Supplement

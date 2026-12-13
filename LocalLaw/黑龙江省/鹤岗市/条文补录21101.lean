import LocalLaw.PolicyMeasures

/- 只核对明列的工作措施。主体省略时，结合完整条文核实主体、权限、条件和例外。
按同一对象分别举证。开展措施和实际结果分开记录，缺乏目标实现的证据不等于没有采取措施。
鼓励、提倡和支持不能据此推导接受方负有强制义务。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.PolicyMeasures
open LocalLaw.Conditional (Fact)

/- 《鹤岗市河道管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a143c812de6cd1
原文节选
第六条（节选）　河道管理实行河长制，落实河道管理地方主体责任，设立市、县（区）、乡镇（街道办事处）、村（社区居民委）级河长，负责组织领导相应河道的管理保护工作。
地方治理明确措施的记录
-/
def check_b1c99735ff53_6 : Rule :=
  ⟨"河道管理", ["实行"], "河长制"⟩
theorem rule_b1c99735ff53_6 (e : Evidence) (f : String → Fact) :
    ((review check_b1c99735ff53_6 e).1 = .recorded ↔
      check_b1c99735ff53_6.verbs ≠ [] ∧ e.scope check_b1c99735ff53_6.context = .yes ∧
      e.sameSubject check_b1c99735ff53_6.subject = .yes ∧
      ∀ v ∈ check_b1c99735ff53_6.verbs, e.measure v check_b1c99735ff53_6.subject = .yes) ∧
    review check_b1c99735ff53_6 {e with outcome := f} = ((review check_b1c99735ff53_6 e).1, f check_b1c99735ff53_6.subject) :=
  ⟨recorded_iff check_b1c99735ff53_6 e, outcome_independent check_b1c99735ff53_6 e f⟩
example : tests check_b1c99735ff53_6 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

end LocalLaw.Supplement

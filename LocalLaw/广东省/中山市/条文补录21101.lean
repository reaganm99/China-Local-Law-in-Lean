import LocalLaw.PolicyMeasures

/- 只核对明列的工作措施。主体省略时，结合完整条文核实主体、权限、条件和例外。
按同一对象分别举证。开展措施和实际结果分开记录，缺乏目标实现的证据不等于没有采取措施。
鼓励、提倡和支持不能据此推导接受方负有强制义务。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.PolicyMeasures
open LocalLaw.Conditional (Fact)

/- 《中山市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff80818191d62db001921ce7672c53cc
原文节选
第六条（节选）　市人民代表大会常务委员会通过立法规划、年度立法计划的编制和实施，加强对立法工作的统筹安排，提高立法的及时性、针对性。
地方治理明确措施的记录
-/
def check_b88b5d80b6ad_6 : Rule :=
  ⟨"市人民代表大会常务委员会通过立法规划、年度立法计划的编制和实施，", ["加强"], "对立法工作的统筹安排"⟩
theorem rule_b88b5d80b6ad_6 (e : Evidence) (f : String → Fact) :
    ((review check_b88b5d80b6ad_6 e).1 = .recorded ↔
      check_b88b5d80b6ad_6.verbs ≠ [] ∧ e.scope check_b88b5d80b6ad_6.context = .yes ∧
      e.sameSubject check_b88b5d80b6ad_6.subject = .yes ∧
      ∀ v ∈ check_b88b5d80b6ad_6.verbs, e.measure v check_b88b5d80b6ad_6.subject = .yes) ∧
    review check_b88b5d80b6ad_6 {e with outcome := f} = ((review check_b88b5d80b6ad_6 e).1, f check_b88b5d80b6ad_6.subject) :=
  ⟨recorded_iff check_b88b5d80b6ad_6 e, outcome_independent check_b88b5d80b6ad_6 e f⟩
example : tests check_b88b5d80b6ad_6 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

end LocalLaw.Supplement

import LocalLaw.PolicyMeasures

/- 只核对明列的工作措施。主体省略时，结合完整条文核实主体、权限、条件和例外。
按同一对象分别举证。开展措施和实际结果分开记录，缺乏目标实现的证据不等于没有采取措施。
鼓励、提倡和支持不能据此推导接受方负有强制义务。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.PolicyMeasures
open LocalLaw.Conditional (Fact)

/- 《茂名市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff80818191d6169401921c8703413587
原文节选
第十一条（节选）　市人民代表大会常务委员会（以下简称常务委员会）通过立法规划和年度立法计划、专项立法计划等形式，加强对立法工作的统筹安排。
地方治理明确措施的记录
-/
def check_ef6133525b40_11 : Rule :=
  ⟨"市人民代表大会常务委员会（以下简称常务委员会）通过立法规划和年度立法计划、专项立法计划等形式，", ["加强"], "对立法工作的统筹安排"⟩
theorem rule_ef6133525b40_11 (e : Evidence) (f : String → Fact) :
    ((review check_ef6133525b40_11 e).1 = .recorded ↔
      check_ef6133525b40_11.verbs ≠ [] ∧ e.scope check_ef6133525b40_11.context = .yes ∧
      e.sameSubject check_ef6133525b40_11.subject = .yes ∧
      ∀ v ∈ check_ef6133525b40_11.verbs, e.measure v check_ef6133525b40_11.subject = .yes) ∧
    review check_ef6133525b40_11 {e with outcome := f} = ((review check_ef6133525b40_11 e).1, f check_ef6133525b40_11.subject) :=
  ⟨recorded_iff check_ef6133525b40_11 e, outcome_independent check_ef6133525b40_11 e f⟩
example : tests check_ef6133525b40_11 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

end LocalLaw.Supplement

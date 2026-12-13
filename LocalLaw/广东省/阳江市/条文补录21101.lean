import LocalLaw.PolicyMeasures

/- 只核对明列的工作措施。主体省略时，结合完整条文核实主体、权限、条件和例外。
按同一对象分别举证。开展措施和实际结果分开记录，缺乏目标实现的证据不等于没有采取措施。
鼓励、提倡和支持不能据此推导接受方负有强制义务。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.PolicyMeasures
open LocalLaw.Conditional (Fact)

/- 《阳江市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b019444e7700f61fd
原文节选
第八条（节选）　市人民代表大会常务委员会通过立法规划、年度立法计划、专项立法计划的编制和落实，加强对地方立法工作的统筹安排。
地方治理明确措施的记录
-/
def check_39c4f781ddd1_8 : Rule :=
  ⟨"市人民代表大会常务委员会通过立法规划、年度立法计划、专项立法计划的编制和落实，", ["加强"], "对地方立法工作的统筹安排"⟩
theorem rule_39c4f781ddd1_8 (e : Evidence) (f : String → Fact) :
    ((review check_39c4f781ddd1_8 e).1 = .recorded ↔
      check_39c4f781ddd1_8.verbs ≠ [] ∧ e.scope check_39c4f781ddd1_8.context = .yes ∧
      e.sameSubject check_39c4f781ddd1_8.subject = .yes ∧
      ∀ v ∈ check_39c4f781ddd1_8.verbs, e.measure v check_39c4f781ddd1_8.subject = .yes) ∧
    review check_39c4f781ddd1_8 {e with outcome := f} = ((review check_39c4f781ddd1_8 e).1, f check_39c4f781ddd1_8.subject) :=
  ⟨recorded_iff check_39c4f781ddd1_8 e, outcome_independent check_39c4f781ddd1_8 e f⟩
example : tests check_39c4f781ddd1_8 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

end LocalLaw.Supplement

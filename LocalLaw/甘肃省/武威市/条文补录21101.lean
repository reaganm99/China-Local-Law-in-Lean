import LocalLaw.PolicyMeasures

/- 只核对明列的工作措施。主体省略时，结合完整条文核实主体、权限、条件和例外。
按同一对象分别举证。开展措施和实际结果分开记录，缺乏目标实现的证据不等于没有采取措施。
鼓励、提倡和支持不能据此推导接受方负有强制义务。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.PolicyMeasures
open LocalLaw.Conditional (Fact)

/- 《武威市人民代表大会及其常务委员会立法程序规则》
https://flk.npc.gov.cn/detail?id=ff808181907351a501909a4cf2cb2295
原文节选
第十二条（节选）　市人民代表大会及其常务委员会通过聘请立法顾问、建立基层立法联系点、设立立法研究咨询基地等办法和措施，促进科学立法、民主立法。
地方治理明确措施的记录
-/
def check_2655412843ea_12 : Rule :=
  ⟨"市人民代表大会及其常务委员会通过聘请立法顾问、建立基层立法联系点、设立立法研究咨询基地等办法和措施，", ["促进"], "科学立法、民主立法"⟩
theorem rule_2655412843ea_12 (e : Evidence) (f : String → Fact) :
    ((review check_2655412843ea_12 e).1 = .recorded ↔
      check_2655412843ea_12.verbs ≠ [] ∧ e.scope check_2655412843ea_12.context = .yes ∧
      e.sameSubject check_2655412843ea_12.subject = .yes ∧
      ∀ v ∈ check_2655412843ea_12.verbs, e.measure v check_2655412843ea_12.subject = .yes) ∧
    review check_2655412843ea_12 {e with outcome := f} = ((review check_2655412843ea_12 e).1, f check_2655412843ea_12.subject) :=
  ⟨recorded_iff check_2655412843ea_12 e, outcome_independent check_2655412843ea_12 e f⟩
example : tests check_2655412843ea_12 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

end LocalLaw.Supplement

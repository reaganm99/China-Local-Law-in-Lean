import LocalLaw.PolicyMeasures

/- 只核对明列的工作措施。主体省略时，结合完整条文核实主体、权限、条件和例外。
按同一对象分别举证。开展措施和实际结果分开记录，缺乏目标实现的证据不等于没有采取措施。
鼓励、提倡和支持不能据此推导接受方负有强制义务。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.PolicyMeasures
open LocalLaw.Conditional (Fact)

/- 《铁岭市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff808181a0bc9b0a01a0d833ba8a7ee4
原文节选
第二十七条（节选）　建立帮扶礼遇模范人物制度，为其解决实际困难。
地方行动与政策成效分开记录
-/
def check_e609d94b809c_27 : Rule :=
  ⟨"本分句适用的主体和语境，由原条文核定", ["建立"], "帮扶礼遇模范人物制度，为其解决实际困难"⟩
theorem rule_e609d94b809c_27 (e : Evidence) (f : String → Fact) :
    ((review check_e609d94b809c_27 e).1 = .recorded ↔
      check_e609d94b809c_27.verbs ≠ [] ∧ e.scope check_e609d94b809c_27.context = .yes ∧
      e.sameSubject check_e609d94b809c_27.subject = .yes ∧
      ∀ v ∈ check_e609d94b809c_27.verbs, e.measure v check_e609d94b809c_27.subject = .yes) ∧
    review check_e609d94b809c_27 {e with outcome := f} = ((review check_e609d94b809c_27 e).1, f check_e609d94b809c_27.subject) :=
  ⟨recorded_iff check_e609d94b809c_27 e, outcome_independent check_e609d94b809c_27 e f⟩
example : tests check_e609d94b809c_27 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

end LocalLaw.Supplement

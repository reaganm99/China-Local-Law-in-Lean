import LocalLaw.PolicyMeasures

/- 只核对明列的工作措施。主体省略时，结合完整条文核实主体、权限、条件和例外。
按同一对象分别举证。开展措施和实际结果分开记录，缺乏目标实现的证据不等于没有采取措施。
鼓励、提倡和支持不能据此推导接受方负有强制义务。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.PolicyMeasures
open LocalLaw.Conditional (Fact)

/- 《四平玉米主食化产业促进条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72c4f019a0468f1185b3e
原文节选
第十七条（节选）　鼓励有关金融机构增加信贷投入，改善金融服务，为促进四平玉米主食化产业提供信贷支持。
工作措施与目标分列核对
-/
def check_6c291a16b780_17 : Rule :=
  ⟨"", ["鼓励"], "有关金融机构增加信贷投入，改善金融服务，为促进四平玉米主食化产业提供信贷支持"⟩
theorem rule_6c291a16b780_17 (e : Evidence) (f : String → Fact) :
    ((review check_6c291a16b780_17 e).1 = .recorded ↔
      check_6c291a16b780_17.verbs ≠ [] ∧ e.scope check_6c291a16b780_17.context = .yes ∧
      e.sameSubject check_6c291a16b780_17.subject = .yes ∧
      ∀ v ∈ check_6c291a16b780_17.verbs, e.measure v check_6c291a16b780_17.subject = .yes) ∧
    review check_6c291a16b780_17 {e with outcome := f} = ((review check_6c291a16b780_17 e).1, f check_6c291a16b780_17.subject) :=
  ⟨recorded_iff check_6c291a16b780_17 e, outcome_independent check_6c291a16b780_17 e f⟩
example : tests check_6c291a16b780_17 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

end LocalLaw.Supplement

import LocalLaw.PolicyMeasures

/- 只核对明列的工作措施。主体省略时，结合完整条文核实主体、权限、条件和例外。
按同一对象分别举证。开展措施和实际结果分开记录，缺乏目标实现的证据不等于没有采取措施。
鼓励、提倡和支持不能据此推导接受方负有强制义务。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.PolicyMeasures
open LocalLaw.Conditional (Fact)

/- 《连云港石化产业基地高质量发展条例》
https://flk.npc.gov.cn/detail?id=ff808181857bca5e0185851ee7b01616
原文节选
第四条（节选）　市人民政府成立市石化产业发展领导小组，统筹推进石化产业基地以及拓展区建设，协调推进石化产业基地高质量发展重大事项。
地方治理明确措施的记录
-/
def check_b1fcfe8310a3_4 : Rule :=
  ⟨"市人民政府成立市石化产业发展领导小组，", ["统筹"], "推进石化产业基地以及拓展区建设"⟩
theorem rule_b1fcfe8310a3_4 (e : Evidence) (f : String → Fact) :
    ((review check_b1fcfe8310a3_4 e).1 = .recorded ↔
      check_b1fcfe8310a3_4.verbs ≠ [] ∧ e.scope check_b1fcfe8310a3_4.context = .yes ∧
      e.sameSubject check_b1fcfe8310a3_4.subject = .yes ∧
      ∀ v ∈ check_b1fcfe8310a3_4.verbs, e.measure v check_b1fcfe8310a3_4.subject = .yes) ∧
    review check_b1fcfe8310a3_4 {e with outcome := f} = ((review check_b1fcfe8310a3_4 e).1, f check_b1fcfe8310a3_4.subject) :=
  ⟨recorded_iff check_b1fcfe8310a3_4 e, outcome_independent check_b1fcfe8310a3_4 e f⟩
example : tests check_b1fcfe8310a3_4 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

end LocalLaw.Supplement

import LocalLaw.PolicyMeasures

/- 只核对明列的工作措施。主体省略时，结合完整条文核实主体、权限、条件和例外。
按同一对象分别举证。开展措施和实际结果分开记录，缺乏目标实现的证据不等于没有采取措施。
鼓励、提倡和支持不能据此推导接受方负有强制义务。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.PolicyMeasures
open LocalLaw.Conditional (Fact)

/- 《百色市停车场管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96c128b4c016ce225cb1c1d83
原文节选
第三十三条（节选）　道路停车泊位收费实行政府定价，按照同一区域路内停车价格高于路外停车价格的原则，并区分停车种类、停车时段、停车区域等因素确定免费停车时间和停车收费标准。
制度和政策行动的记录与成效分核
-/
def check_d8bfaac483b1_33 : Rule :=
  ⟨"道路停车泊位收费", ["实行"], "政府定价，按照同一区域路内停车价格高于路外停车价格的原则，并区分停车种类、停车时段、停车区域等因素确定免费停车时间和停车收费标准"⟩
theorem rule_d8bfaac483b1_33 (e : Evidence) (f : String → Fact) :
    ((review check_d8bfaac483b1_33 e).1 = .recorded ↔
      check_d8bfaac483b1_33.verbs ≠ [] ∧ e.scope check_d8bfaac483b1_33.context = .yes ∧
      e.sameSubject check_d8bfaac483b1_33.subject = .yes ∧
      ∀ v ∈ check_d8bfaac483b1_33.verbs, e.measure v check_d8bfaac483b1_33.subject = .yes) ∧
    review check_d8bfaac483b1_33 {e with outcome := f} = ((review check_d8bfaac483b1_33 e).1, f check_d8bfaac483b1_33.subject) :=
  ⟨recorded_iff check_d8bfaac483b1_33 e, outcome_independent check_d8bfaac483b1_33 e f⟩
example : tests check_d8bfaac483b1_33 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

end LocalLaw.Supplement

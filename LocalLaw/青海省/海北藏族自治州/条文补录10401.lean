import LocalLaw.PolicyMeasures

/- 只核对明列的工作措施。主体省略时，结合完整条文核实主体、权限、条件和例外。
按同一对象分别举证。开展措施和实际结果分开记录，缺乏目标实现的证据不等于没有采取措施。
鼓励、提倡和支持不能据此推导接受方负有强制义务。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.PolicyMeasures
open LocalLaw.Conditional (Fact)

/- 《海北藏族自治州人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d612018f2d3a045335aa
原文节选
第五条（节选）　州人民代表大会及其常务委员会加强对立法工作的组织协调，发挥在立法工作中的主导作用。
工作措施与目标分列核对
-/
def check_8a2adb595eb6_5 : Rule :=
  ⟨"州人民代表大会及其常务委员会", ["加强"], "对立法工作的组织协调，发挥在立法工作中的主导作用"⟩
theorem rule_8a2adb595eb6_5 (e : Evidence) (f : String → Fact) :
    ((review check_8a2adb595eb6_5 e).1 = .recorded ↔
      check_8a2adb595eb6_5.verbs ≠ [] ∧ e.scope check_8a2adb595eb6_5.context = .yes ∧
      e.sameSubject check_8a2adb595eb6_5.subject = .yes ∧
      ∀ v ∈ check_8a2adb595eb6_5.verbs, e.measure v check_8a2adb595eb6_5.subject = .yes) ∧
    review check_8a2adb595eb6_5 {e with outcome := f} = ((review check_8a2adb595eb6_5 e).1, f check_8a2adb595eb6_5.subject) :=
  ⟨recorded_iff check_8a2adb595eb6_5 e, outcome_independent check_8a2adb595eb6_5 e f⟩
example : tests check_8a2adb595eb6_5 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

end LocalLaw.Supplement

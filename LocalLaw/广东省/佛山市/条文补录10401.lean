import LocalLaw.PolicyMeasures

/- 只核对明列的工作措施。主体省略时，结合完整条文核实主体、权限、条件和例外。
按同一对象分别举证。开展措施和实际结果分开记录，缺乏目标实现的证据不等于没有采取措施。
鼓励、提倡和支持不能据此推导接受方负有强制义务。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.PolicyMeasures
open LocalLaw.Conditional (Fact)

/- 《佛山市养老服务条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601967ff6f8d23dce
原文节选
第二十条（节选）　市、区人民政府应当优先保障经济困难的孤寡、失能或者部分失能、高龄、计划生育特殊家庭老年人，以及特困老年人、低保家庭老年人、低收入老年人、农村留守老年人的居家社区养老服务需求，并根据老年人口自然增长和经济社会发展水平，逐步增加居家社区养老服务内容，扩大服务对象范围。
工作措施与目标分列核对
-/
def check_cb2e96c044b7_20 : Rule :=
  ⟨"市、区人民政府应当优先", ["保障"], "经济困难的孤寡、失能或者部分失能、高龄、计划生育特殊家庭老年人，以及特困老年人、低保家庭老年人、低收入老年人、农村留守老年人的居家社区养老服务需求，并根据老年人口自然增长和经济社会发展水平，逐步增加居家社区养老服务内容，扩大服务对象范围"⟩
theorem rule_cb2e96c044b7_20 (e : Evidence) (f : String → Fact) :
    ((review check_cb2e96c044b7_20 e).1 = .recorded ↔
      check_cb2e96c044b7_20.verbs ≠ [] ∧ e.scope check_cb2e96c044b7_20.context = .yes ∧
      e.sameSubject check_cb2e96c044b7_20.subject = .yes ∧
      ∀ v ∈ check_cb2e96c044b7_20.verbs, e.measure v check_cb2e96c044b7_20.subject = .yes) ∧
    review check_cb2e96c044b7_20 {e with outcome := f} = ((review check_cb2e96c044b7_20 e).1, f check_cb2e96c044b7_20.subject) :=
  ⟨recorded_iff check_cb2e96c044b7_20 e, outcome_independent check_cb2e96c044b7_20 e f⟩
example : tests check_cb2e96c044b7_20 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《佛山市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff80818191d60d4101921cfa76ed692f
原文节选
第四条（节选）　市人民代表大会及其常务委员会加强对立法工作的组织协调，发挥在立法工作中的主导作用。
工作措施与目标分列核对
-/
def check_2dca31dee04a_4 : Rule :=
  ⟨"市人民代表大会及其常务委员会", ["加强"], "对立法工作的组织协调，发挥在立法工作中的主导作用"⟩
theorem rule_2dca31dee04a_4 (e : Evidence) (f : String → Fact) :
    ((review check_2dca31dee04a_4 e).1 = .recorded ↔
      check_2dca31dee04a_4.verbs ≠ [] ∧ e.scope check_2dca31dee04a_4.context = .yes ∧
      e.sameSubject check_2dca31dee04a_4.subject = .yes ∧
      ∀ v ∈ check_2dca31dee04a_4.verbs, e.measure v check_2dca31dee04a_4.subject = .yes) ∧
    review check_2dca31dee04a_4 {e with outcome := f} = ((review check_2dca31dee04a_4 e).1, f check_2dca31dee04a_4.subject) :=
  ⟨recorded_iff check_2dca31dee04a_4 e, outcome_independent check_2dca31dee04a_4 e f⟩
example : tests check_2dca31dee04a_4 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

end LocalLaw.Supplement

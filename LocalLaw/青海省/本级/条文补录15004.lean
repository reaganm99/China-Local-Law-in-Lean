import LocalLaw.PolicyMeasures

/- 只核对明列的工作措施。主体省略时，结合完整条文核实主体、权限、条件和例外。
按同一对象分别举证。开展措施和实际结果分开记录，缺乏目标实现的证据不等于没有采取措施。
鼓励、提倡和支持不能据此推导接受方负有强制义务。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.PolicyMeasures
open LocalLaw.Conditional (Fact)

/- 《青海省清洁能源产业发展促进条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01963d5b9ddc3f8c
原文节选
第十八条（节选）　鼓励建筑业、工业、农业农村等应用清洁能源供热技术替代传统供热技术，鼓励建筑、工业等领域的相关单位根据技术规范，在设计、施工、生产等环节为清洁能源供热项目开发提供条件。
工作措施与目标分列核对
-/
def check_949359fca10f_18 : Rule :=
  ⟨"", ["鼓励"], "建筑业、工业、农业农村等应用清洁能源供热技术替代传统供热技术，鼓励建筑、工业等领域的相关单位根据技术规范，在设计、施工、生产等环节为清洁能源供热项目开发提供条件"⟩
theorem rule_949359fca10f_18 (e : Evidence) (f : String → Fact) :
    ((review check_949359fca10f_18 e).1 = .recorded ↔
      check_949359fca10f_18.verbs ≠ [] ∧ e.scope check_949359fca10f_18.context = .yes ∧
      e.sameSubject check_949359fca10f_18.subject = .yes ∧
      ∀ v ∈ check_949359fca10f_18.verbs, e.measure v check_949359fca10f_18.subject = .yes) ∧
    review check_949359fca10f_18 {e with outcome := f} = ((review check_949359fca10f_18 e).1, f check_949359fca10f_18.subject) :=
  ⟨recorded_iff check_949359fca10f_18 e, outcome_independent check_949359fca10f_18 e f⟩
example : tests check_949359fca10f_18 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

end LocalLaw.Supplement

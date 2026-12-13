import LocalLaw.PolicyMeasures

/- 只核对明列的工作措施。主体省略时，结合完整条文核实主体、权限、条件和例外。
按同一对象分别举证。开展措施和实际结果分开记录，缺乏目标实现的证据不等于没有采取措施。
鼓励、提倡和支持不能据此推导接受方负有强制义务。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.PolicyMeasures
open LocalLaw.Conditional (Fact)

/- 《淮南市中小学校学生人身伤害事故预防与处理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127ea3fee29b8
原文节选
第四条（节选）　预防学生人身伤害事故，保障学生人身安全，是各级人民政府及其有关部门、学校举办者、学校、学生及其父母或者其他监护人以及其他组织和个人的共同责任。
地方治理明确措施的记录
-/
def check_328fb01f80c8_4 : Rule :=
  ⟨"预防学生人身伤害事故，", ["保障"], "学生人身安全"⟩
theorem rule_328fb01f80c8_4 (e : Evidence) (f : String → Fact) :
    ((review check_328fb01f80c8_4 e).1 = .recorded ↔
      check_328fb01f80c8_4.verbs ≠ [] ∧ e.scope check_328fb01f80c8_4.context = .yes ∧
      e.sameSubject check_328fb01f80c8_4.subject = .yes ∧
      ∀ v ∈ check_328fb01f80c8_4.verbs, e.measure v check_328fb01f80c8_4.subject = .yes) ∧
    review check_328fb01f80c8_4 {e with outcome := f} = ((review check_328fb01f80c8_4 e).1, f check_328fb01f80c8_4.subject) :=
  ⟨recorded_iff check_328fb01f80c8_4 e, outcome_independent check_328fb01f80c8_4 e f⟩
example : tests check_328fb01f80c8_4 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

end LocalLaw.Supplement

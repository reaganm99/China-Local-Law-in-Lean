import LocalLaw.PolicyMeasures

/- 只核对明列的工作措施。主体省略时，结合完整条文核实主体、权限、条件和例外。
按同一对象分别举证。开展措施和实际结果分开记录，缺乏目标实现的证据不等于没有采取措施。
鼓励、提倡和支持不能据此推导接受方负有强制义务。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.PolicyMeasures
open LocalLaw.Conditional (Fact)

/- 《株洲市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760193286d9545472f
原文节选
第八条（节选）　市、县（市、区）人民政府及其有关部门应当建立公众参与制度，组织引导公众参与公共设施的规划、建设和管理工作，听取公众意见，主动接受公众监督。
工作措施与目标分列核对
-/
def check_f4e8343e0238_8 : Rule :=
  ⟨"市、县（市、区）人民政府及其有关部门应当", ["建立"], "公众参与制度，组织引导公众参与公共设施的规划、建设和管理工作，听取公众意见，主动接受公众监督"⟩
theorem rule_f4e8343e0238_8 (e : Evidence) (f : String → Fact) :
    ((review check_f4e8343e0238_8 e).1 = .recorded ↔
      check_f4e8343e0238_8.verbs ≠ [] ∧ e.scope check_f4e8343e0238_8.context = .yes ∧
      e.sameSubject check_f4e8343e0238_8.subject = .yes ∧
      ∀ v ∈ check_f4e8343e0238_8.verbs, e.measure v check_f4e8343e0238_8.subject = .yes) ∧
    review check_f4e8343e0238_8 {e with outcome := f} = ((review check_f4e8343e0238_8 e).1, f check_f4e8343e0238_8.subject) :=
  ⟨recorded_iff check_f4e8343e0238_8 e, outcome_independent check_f4e8343e0238_8 e f⟩
example : tests check_f4e8343e0238_8 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

end LocalLaw.Supplement

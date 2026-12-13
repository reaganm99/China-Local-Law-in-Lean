import LocalLaw.PolicyMeasures

/- 只核对明列的工作措施。主体省略时，结合完整条文核实主体、权限、条件和例外。
按同一对象分别举证。开展措施和实际结果分开记录，缺乏目标实现的证据不等于没有采取措施。
鼓励、提倡和支持不能据此推导接受方负有强制义务。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.PolicyMeasures
open LocalLaw.Conditional (Fact)

/- 《海西蒙古族藏族自治州城镇管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282936256c08
原文节选
第五条（节选）　城镇管理由自治州人民政府统一领导，实行属地管理，建立以县级人民政府为主，镇人民政府、街道办事处为基础，部门联动、分级管理，权责一致、执法规范的城镇管理体制。
地方治理明确措施的记录
-/
def check_0a398d4df8c8_5 : Rule :=
  ⟨"城镇管理由自治州人民政府统一领导，", ["实行"], "属地管理"⟩
theorem rule_0a398d4df8c8_5 (e : Evidence) (f : String → Fact) :
    ((review check_0a398d4df8c8_5 e).1 = .recorded ↔
      check_0a398d4df8c8_5.verbs ≠ [] ∧ e.scope check_0a398d4df8c8_5.context = .yes ∧
      e.sameSubject check_0a398d4df8c8_5.subject = .yes ∧
      ∀ v ∈ check_0a398d4df8c8_5.verbs, e.measure v check_0a398d4df8c8_5.subject = .yes) ∧
    review check_0a398d4df8c8_5 {e with outcome := f} = ((review check_0a398d4df8c8_5 e).1, f check_0a398d4df8c8_5.subject) :=
  ⟨recorded_iff check_0a398d4df8c8_5 e, outcome_independent check_0a398d4df8c8_5 e f⟩
example : tests check_0a398d4df8c8_5 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

end LocalLaw.Supplement

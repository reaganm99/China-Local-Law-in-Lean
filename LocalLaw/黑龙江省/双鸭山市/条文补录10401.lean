import LocalLaw.PolicyMeasures

/- 只核对明列的工作措施。主体省略时，结合完整条文核实主体、权限、条件和例外。
按同一对象分别举证。开展措施和实际结果分开记录，缺乏目标实现的证据不等于没有采取措施。
鼓励、提倡和支持不能据此推导接受方负有强制义务。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.PolicyMeasures
open LocalLaw.Conditional (Fact)

/- 《双鸭山市中心城区停车管理条例》
https://flk.npc.gov.cn/detail?id=ff80818180e0a5d00180f40449f22a38
原文节选
第三条（节选）　机动车停车管理坚持政府统筹协调、部门密切配合、社区深度参与、社会协作共治的原则。
工作措施与目标分列核对
-/
def check_f8e95ad0b481_3 : Rule :=
  ⟨"机动车停车管理坚持政府", ["统筹"], "协调、部门密切配合、社区深度参与、社会协作共治的原则"⟩
theorem rule_f8e95ad0b481_3 (e : Evidence) (f : String → Fact) :
    ((review check_f8e95ad0b481_3 e).1 = .recorded ↔
      check_f8e95ad0b481_3.verbs ≠ [] ∧ e.scope check_f8e95ad0b481_3.context = .yes ∧
      e.sameSubject check_f8e95ad0b481_3.subject = .yes ∧
      ∀ v ∈ check_f8e95ad0b481_3.verbs, e.measure v check_f8e95ad0b481_3.subject = .yes) ∧
    review check_f8e95ad0b481_3 {e with outcome := f} = ((review check_f8e95ad0b481_3 e).1, f check_f8e95ad0b481_3.subject) :=
  ⟨recorded_iff check_f8e95ad0b481_3 e, outcome_independent check_f8e95ad0b481_3 e f⟩
example : tests check_f8e95ad0b481_3 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《双鸭山市中心城区停车管理条例》
https://flk.npc.gov.cn/detail?id=ff80818180e0a5d00180f40449f22a38
原文节选
第五条（节选）　鼓励社会组织、志愿者参与维护停车秩序，倡导文明停车等志愿服务。
工作措施与目标分列核对
-/
def check_f8e95ad0b481_5 : Rule :=
  ⟨"", ["鼓励"], "社会组织、志愿者参与维护停车秩序，倡导文明停车等志愿服务"⟩
theorem rule_f8e95ad0b481_5 (e : Evidence) (f : String → Fact) :
    ((review check_f8e95ad0b481_5 e).1 = .recorded ↔
      check_f8e95ad0b481_5.verbs ≠ [] ∧ e.scope check_f8e95ad0b481_5.context = .yes ∧
      e.sameSubject check_f8e95ad0b481_5.subject = .yes ∧
      ∀ v ∈ check_f8e95ad0b481_5.verbs, e.measure v check_f8e95ad0b481_5.subject = .yes) ∧
    review check_f8e95ad0b481_5 {e with outcome := f} = ((review check_f8e95ad0b481_5 e).1, f check_f8e95ad0b481_5.subject) :=
  ⟨recorded_iff check_f8e95ad0b481_5 e, outcome_independent check_f8e95ad0b481_5 e f⟩
example : tests check_f8e95ad0b481_5 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《双鸭山市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818a1cb709018ab1645efd5d08
原文节选
第二十五条（节选）　鼓励和支持全民阅读，倡导终生学习。
两项措施逐项核对
-/
def check_bfd708fa97c9_25 : Rule :=
  ⟨"", ["鼓励", "支持"], "全民阅读，倡导终生学习"⟩
theorem rule_bfd708fa97c9_25 (e : Evidence) (f : String → Fact) :
    ((review check_bfd708fa97c9_25 e).1 = .recorded ↔
      check_bfd708fa97c9_25.verbs ≠ [] ∧ e.scope check_bfd708fa97c9_25.context = .yes ∧
      e.sameSubject check_bfd708fa97c9_25.subject = .yes ∧
      ∀ v ∈ check_bfd708fa97c9_25.verbs, e.measure v check_bfd708fa97c9_25.subject = .yes) ∧
    review check_bfd708fa97c9_25 {e with outcome := f} = ((review check_bfd708fa97c9_25 e).1, f check_bfd708fa97c9_25.subject) :=
  ⟨recorded_iff check_bfd708fa97c9_25 e, outcome_independent check_bfd708fa97c9_25 e f⟩
example : tests check_bfd708fa97c9_25 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .gap, .gap, .pending, .pending] := by rfl

end LocalLaw.Supplement

import LocalLaw.PolicyMeasures

/- 只核对明列的工作措施。主体省略时，结合完整条文核实主体、权限、条件和例外。
按同一对象分别举证。开展措施和实际结果分开记录，缺乏目标实现的证据不等于没有采取措施。
鼓励、提倡和支持不能据此推导接受方负有强制义务。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.PolicyMeasures
open LocalLaw.Conditional (Fact)

/- 《镇江市长江岸线资源保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a084f0bc032954
原文节选
第十一条（节选）　根据河道自然条件、岸线资源现状、保护和开发利用等要求，长江岸线资源分为保护区、保留区、控制利用区和开发利用区，实施分区保护。
地方治理明确措施的记录
-/
def check_6e25e1714a0c_11 : Rule :=
  ⟨"根据河道自然条件、岸线资源现状、保护和开发利用等要求，长江岸线资源分为保护区、保留区、控制利用区和开发利用区，", ["实施"], "分区保护"⟩
theorem rule_6e25e1714a0c_11 (e : Evidence) (f : String → Fact) :
    ((review check_6e25e1714a0c_11 e).1 = .recorded ↔
      check_6e25e1714a0c_11.verbs ≠ [] ∧ e.scope check_6e25e1714a0c_11.context = .yes ∧
      e.sameSubject check_6e25e1714a0c_11.subject = .yes ∧
      ∀ v ∈ check_6e25e1714a0c_11.verbs, e.measure v check_6e25e1714a0c_11.subject = .yes) ∧
    review check_6e25e1714a0c_11 {e with outcome := f} = ((review check_6e25e1714a0c_11 e).1, f check_6e25e1714a0c_11.subject) :=
  ⟨recorded_iff check_6e25e1714a0c_11 e, outcome_independent check_6e25e1714a0c_11 e f⟩
example : tests check_6e25e1714a0c_11 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《镇江市长江岸线资源保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a084f0bc032954
原文节选
第三十一条（节选）　市、县级市（区）建立河湖长制，分级分段统筹做好长江岸线资源的保护和管理工作，组织开展专项检查和集中治理。
地方治理明确措施的记录
-/
def check_6e25e1714a0c_31 : Rule :=
  ⟨"市、县级市（区）建立河湖长制，分级分段统筹做好长江岸线资源的保护和管理工作，", ["组织开展"], "专项检查和集中治理"⟩
theorem rule_6e25e1714a0c_31 (e : Evidence) (f : String → Fact) :
    ((review check_6e25e1714a0c_31 e).1 = .recorded ↔
      check_6e25e1714a0c_31.verbs ≠ [] ∧ e.scope check_6e25e1714a0c_31.context = .yes ∧
      e.sameSubject check_6e25e1714a0c_31.subject = .yes ∧
      ∀ v ∈ check_6e25e1714a0c_31.verbs, e.measure v check_6e25e1714a0c_31.subject = .yes) ∧
    review check_6e25e1714a0c_31 {e with outcome := f} = ((review check_6e25e1714a0c_31 e).1, f check_6e25e1714a0c_31.subject) :=
  ⟨recorded_iff check_6e25e1714a0c_31 e, outcome_independent check_6e25e1714a0c_31 e f⟩
example : tests check_6e25e1714a0c_31 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

end LocalLaw.Supplement

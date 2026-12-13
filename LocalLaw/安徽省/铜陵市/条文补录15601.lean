import LocalLaw.PolicyMeasures

/- 只核对明列的工作措施。主体省略时，结合完整条文核实主体、权限、条件和例外。
按同一对象分别举证。开展措施和实际结果分开记录，缺乏目标实现的证据不等于没有采取措施。
鼓励、提倡和支持不能据此推导接受方负有强制义务。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.PolicyMeasures
open LocalLaw.Conditional (Fact)

/- 《铜陵市优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff80818188d322d50188dd069bcd34f0
原文节选
第十条（节选）　建立鼓励和支持企业自主研发、自主创新、与高校院所开展知识产权转化合作机制，促进知识产权成果转化。
地方行动与政策成效分开记录
-/
def check_6de6d2071930_10 : Rule :=
  ⟨"本分句适用的主体和语境，由原条文核定", ["建立"], "鼓励和支持企业自主研发、自主创新、与高校院所开展知识产权转化合作机制，促进知识产权成果转化"⟩
theorem rule_6de6d2071930_10 (e : Evidence) (f : String → Fact) :
    ((review check_6de6d2071930_10 e).1 = .recorded ↔
      check_6de6d2071930_10.verbs ≠ [] ∧ e.scope check_6de6d2071930_10.context = .yes ∧
      e.sameSubject check_6de6d2071930_10.subject = .yes ∧
      ∀ v ∈ check_6de6d2071930_10.verbs, e.measure v check_6de6d2071930_10.subject = .yes) ∧
    review check_6de6d2071930_10 {e with outcome := f} = ((review check_6de6d2071930_10 e).1, f check_6de6d2071930_10.subject) :=
  ⟨recorded_iff check_6de6d2071930_10 e, outcome_independent check_6de6d2071930_10 e f⟩
example : tests check_6de6d2071930_10 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

end LocalLaw.Supplement

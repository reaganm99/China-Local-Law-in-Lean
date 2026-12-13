import LocalLaw.PolicyMeasures

/- 只核对明列的工作措施。主体省略时，结合完整条文核实主体、权限、条件和例外。
按同一对象分别举证。开展措施和实际结果分开记录，缺乏目标实现的证据不等于没有采取措施。
鼓励、提倡和支持不能据此推导接受方负有强制义务。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.PolicyMeasures
open LocalLaw.Conditional (Fact)

/- 《商洛市住宅物业管理条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72c4f019a2997df740558
原文节选
第九条（节选）　建立健全物业管理矛盾纠纷多元化解机制，综合运用调解、和解、仲裁、公证等非诉讼方式化解物业管理矛盾纠纷，发挥人民调解、行业性专业性调解、行政调解、司法调解的作用，推动源头预防、前端化解、实质解纷，提高基层治理能力。
地方行动与政策成效分开记录
-/
def check_fce4f4cb8ec2_9 : Rule :=
  ⟨"本分句适用的主体和语境，由原条文核定", ["建立健全"], "物业管理矛盾纠纷多元化解机制，综合运用调解、和解、仲裁、公证等非诉讼方式化解物业管理矛盾纠纷，发挥人民调解、行业性专业性调解、行政调解、司法调解的作用，推动源头预防、前端化解、实质解纷，提高基层治理能力"⟩
theorem rule_fce4f4cb8ec2_9 (e : Evidence) (f : String → Fact) :
    ((review check_fce4f4cb8ec2_9 e).1 = .recorded ↔
      check_fce4f4cb8ec2_9.verbs ≠ [] ∧ e.scope check_fce4f4cb8ec2_9.context = .yes ∧
      e.sameSubject check_fce4f4cb8ec2_9.subject = .yes ∧
      ∀ v ∈ check_fce4f4cb8ec2_9.verbs, e.measure v check_fce4f4cb8ec2_9.subject = .yes) ∧
    review check_fce4f4cb8ec2_9 {e with outcome := f} = ((review check_fce4f4cb8ec2_9 e).1, f check_fce4f4cb8ec2_9.subject) :=
  ⟨recorded_iff check_fce4f4cb8ec2_9 e, outcome_independent check_fce4f4cb8ec2_9 e f⟩
example : tests check_fce4f4cb8ec2_9 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

end LocalLaw.Supplement

import LocalLaw.PolicyMeasures

/- 只核对明列的工作措施。主体省略时，结合完整条文核实主体、权限、条件和例外。
按同一对象分别举证。开展措施和实际结果分开记录，缺乏目标实现的证据不等于没有采取措施。
鼓励、提倡和支持不能据此推导接受方负有强制义务。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.PolicyMeasures
open LocalLaw.Conditional (Fact)

/- 《陕西省志愿服务促进条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127dd07071bce
原文节选
第十七条（节选）　提倡优先为残疾人、未成年人、老年人、失业人员和其他有困难需要帮助的社会群体和个人提供志愿服务。
工作措施与目标分列核对
-/
def check_9a8640773da2_17 : Rule :=
  ⟨"", ["提倡"], "优先为残疾人、未成年人、老年人、失业人员和其他有困难需要帮助的社会群体和个人提供志愿服务"⟩
theorem rule_9a8640773da2_17 (e : Evidence) (f : String → Fact) :
    ((review check_9a8640773da2_17 e).1 = .recorded ↔
      check_9a8640773da2_17.verbs ≠ [] ∧ e.scope check_9a8640773da2_17.context = .yes ∧
      e.sameSubject check_9a8640773da2_17.subject = .yes ∧
      ∀ v ∈ check_9a8640773da2_17.verbs, e.measure v check_9a8640773da2_17.subject = .yes) ∧
    review check_9a8640773da2_17 {e with outcome := f} = ((review check_9a8640773da2_17 e).1, f check_9a8640773da2_17.subject) :=
  ⟨recorded_iff check_9a8640773da2_17 e, outcome_independent check_9a8640773da2_17 e f⟩
example : tests check_9a8640773da2_17 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

end LocalLaw.Supplement

import LocalLaw.PolicyMeasures

/- 只核对明列的工作措施。主体省略时，结合完整条文核实主体、权限、条件和例外。
按同一对象分别举证。开展措施和实际结果分开记录，缺乏目标实现的证据不等于没有采取措施。
鼓励、提倡和支持不能据此推导接受方负有强制义务。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.PolicyMeasures
open LocalLaw.Conditional (Fact)

/- 《巴彦淖尔市农药污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a0572aa7383bbf
原文节选
第二十八条（节选）　市、旗县区人民政府鼓励和支持有能力的企业对农药包装废弃物进行资源化利用。
同一事项的两项地方行动记录
-/
def check_96e963d41a3b_28 : Rule :=
  ⟨"市、旗县区人民政府", ["鼓励", "支持"], "有能力的企业对农药包装废弃物进行资源化利用"⟩
theorem rule_96e963d41a3b_28 (e : Evidence) (f : String → Fact) :
    ((review check_96e963d41a3b_28 e).1 = .recorded ↔
      check_96e963d41a3b_28.verbs ≠ [] ∧ e.scope check_96e963d41a3b_28.context = .yes ∧
      e.sameSubject check_96e963d41a3b_28.subject = .yes ∧
      ∀ v ∈ check_96e963d41a3b_28.verbs, e.measure v check_96e963d41a3b_28.subject = .yes) ∧
    review check_96e963d41a3b_28 {e with outcome := f} = ((review check_96e963d41a3b_28 e).1, f check_96e963d41a3b_28.subject) :=
  ⟨recorded_iff check_96e963d41a3b_28 e, outcome_independent check_96e963d41a3b_28 e f⟩
example : tests check_96e963d41a3b_28 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .gap, .gap, .pending, .pending] := by rfl

end LocalLaw.Supplement

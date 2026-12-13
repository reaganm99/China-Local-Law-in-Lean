import LocalLaw.PolicyMeasures

/- 只核对明列的工作措施。主体省略时，结合完整条文核实主体、权限、条件和例外。
按同一对象分别举证。开展措施和实际结果分开记录，缺乏目标实现的证据不等于没有采取措施。
鼓励、提倡和支持不能据此推导接受方负有强制义务。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.PolicyMeasures
open LocalLaw.Conditional (Fact)

/- 《开封市优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff8081819f12cdb7019f4455d5d87694
原文节选
第十一条（节选）　本市依法推进公共数据开放及大数据普惠金融应用，与金融机构共享和普惠金融相关的政务数据、公用事业数据，并依法保护商业秘密、个人信息。
地方行动与政策成效分开记录
-/
def check_d65569935e14_11 : Rule :=
  ⟨"本市依法", ["推进"], "公共数据开放及大数据普惠金融应用，与金融机构共享和普惠金融相关的政务数据、公用事业数据，并依法保护商业秘密、个人信息"⟩
theorem rule_d65569935e14_11 (e : Evidence) (f : String → Fact) :
    ((review check_d65569935e14_11 e).1 = .recorded ↔
      check_d65569935e14_11.verbs ≠ [] ∧ e.scope check_d65569935e14_11.context = .yes ∧
      e.sameSubject check_d65569935e14_11.subject = .yes ∧
      ∀ v ∈ check_d65569935e14_11.verbs, e.measure v check_d65569935e14_11.subject = .yes) ∧
    review check_d65569935e14_11 {e with outcome := f} = ((review check_d65569935e14_11 e).1, f check_d65569935e14_11.subject) :=
  ⟨recorded_iff check_d65569935e14_11 e, outcome_independent check_d65569935e14_11 e f⟩
example : tests check_d65569935e14_11 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

end LocalLaw.Supplement

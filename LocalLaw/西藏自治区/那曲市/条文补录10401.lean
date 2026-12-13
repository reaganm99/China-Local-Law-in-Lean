import LocalLaw.PolicyMeasures

/- 只核对明列的工作措施。主体省略时，结合完整条文核实主体、权限、条件和例外。
按同一对象分别举证。开展措施和实际结果分开记录，缺乏目标实现的证据不等于没有采取措施。
鼓励、提倡和支持不能据此推导接受方负有强制义务。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.PolicyMeasures
open LocalLaw.Conditional (Fact)

/- 《那曲市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818e750bc6018ecbc0d9003e5d
原文节选
第八条（节选）　市、县（区）人民政府鼓励市容和环境卫生事业的科学技术研究，支持科学技术和先进管理经验推广应用。
工作措施与目标分列核对
-/
def check_758078a36296_8 : Rule :=
  ⟨"市、县（区）人民政府", ["鼓励"], "市容和环境卫生事业的科学技术研究，支持科学技术和先进管理经验推广应用"⟩
theorem rule_758078a36296_8 (e : Evidence) (f : String → Fact) :
    ((review check_758078a36296_8 e).1 = .recorded ↔
      check_758078a36296_8.verbs ≠ [] ∧ e.scope check_758078a36296_8.context = .yes ∧
      e.sameSubject check_758078a36296_8.subject = .yes ∧
      ∀ v ∈ check_758078a36296_8.verbs, e.measure v check_758078a36296_8.subject = .yes) ∧
    review check_758078a36296_8 {e with outcome := f} = ((review check_758078a36296_8 e).1, f check_758078a36296_8.subject) :=
  ⟨recorded_iff check_758078a36296_8 e, outcome_independent check_758078a36296_8 e f⟩
example : tests check_758078a36296_8 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

end LocalLaw.Supplement

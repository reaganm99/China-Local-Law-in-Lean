import LocalLaw.BasisActions

/- 按原文确认办理记录是否依据所列授权、事实或规则。外部先核实完整适用条件、例外与办理主体。
授权包括原文指明的职责分工。按实际需要等办理时，先查相应事实，再核对行为与该项依据的关系。
仅核对本地条文所指的办理关系，不展开所引规则，不认定效力或违法。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.BasisActions
open LocalLaw.Conditional (Fact)

/- 《延安市行政审批中介服务规定》
https://flk.npc.gov.cn/detail?id=ff80818199e72c4f019a342651284118
原文节选
第十三条（节选）　中介服务领域的行业协会按照法律、法规和章程，建立和完善中介服务执业标准、自律规范和惩戒规则，加强会员单位及从业人员的管理，配合行业主管部门开展监督管理工作。
明示办理依据和办理记录
-/
def check_46148f3ee559_13 : Rule :=
  ⟨"中介服务领域的行业协会", .standard, "按照法律、法规和章程", "建立和完善中介服务执业标准、自律规范和惩戒规则，加强会员单位及从业人员的管理，配合行业主管部门开展监督管理工作"⟩
theorem rule_46148f3ee559_13 (e : Evidence) :
    review check_46148f3ee559_13 e = .recorded ↔ e.scope check_46148f3ee559_13.context = .yes ∧ e.sameCase = .yes ∧
      basisFact check_46148f3ee559_13 e = .yes ∧ e.record check_46148f3ee559_13.action = .yes ∧
      e.follows check_46148f3ee559_13.basis check_46148f3ee559_13.action = .yes :=
  recorded_iff check_46148f3ee559_13 e
example : tests check_46148f3ee559_13 =
    [.recorded, .outside, .pending, .unrelated, .pending,
     .recorded, .recorded, .recorded, .recorded, .sourceDoesNotApply, .pending, .notRecorded, .pending, .wrongBasis, .pending] := by rfl

end LocalLaw.Supplement

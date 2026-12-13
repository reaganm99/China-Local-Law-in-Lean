import LocalLaw.BasisActions

/- 按原文确认办理记录是否依据所列授权、事实或规则。外部先核实完整适用条件、例外与办理主体。
授权包括原文指明的职责分工。按实际需要等办理时，先查相应事实，再核对行为与该项依据的关系。
仅核对本地条文所指的办理关系，不展开所引规则，不认定效力或违法。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.BasisActions
open LocalLaw.Conditional (Fact)

/- 《河南省社会科学普及条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127ec1dac2bd2
原文节选
第二十三条（节选）　鼓励社会科学普及志愿者组织及志愿者按照社会科学普及规划的安排，开展社会科学普及活动。
明示办理依据和办理记录
-/
def check_6dc7fcfb8e83_23 : Rule :=
  ⟨"鼓励社会科学普及志愿者组织及志愿者", .standard, "按照社会科学普及规划的安排", "开展社会科学普及活动"⟩
theorem rule_6dc7fcfb8e83_23 (e : Evidence) :
    review check_6dc7fcfb8e83_23 e = .recorded ↔ e.scope check_6dc7fcfb8e83_23.context = .yes ∧ e.sameCase = .yes ∧
      basisFact check_6dc7fcfb8e83_23 e = .yes ∧ e.record check_6dc7fcfb8e83_23.action = .yes ∧
      e.follows check_6dc7fcfb8e83_23.basis check_6dc7fcfb8e83_23.action = .yes :=
  recorded_iff check_6dc7fcfb8e83_23 e
example : tests check_6dc7fcfb8e83_23 =
    [.recorded, .outside, .pending, .unrelated, .pending,
     .recorded, .recorded, .recorded, .recorded, .sourceDoesNotApply, .pending, .notRecorded, .pending, .wrongBasis, .pending] := by rfl

end LocalLaw.Supplement

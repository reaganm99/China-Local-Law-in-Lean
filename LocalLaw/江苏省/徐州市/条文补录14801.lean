import LocalLaw.BasisActions

/- 按原文确认办理记录是否依据所列授权、事实或规则。外部先核实完整适用条件、例外与办理主体。
授权包括原文指明的职责分工。按实际需要等办理时，先查相应事实，再核对行为与该项依据的关系。
仅核对本地条文所指的办理关系，不展开所引规则，不认定效力或违法。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.BasisActions
open LocalLaw.Conditional (Fact)

/- 《徐州市河道采砂管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d279a311d0
原文节选
第四条（节选）　市、县（市）人民政府水行政主管部门（以下简称水行政主管部门）按照分级管理原则负责本市管辖河道采砂管理工作。
明示办理依据和办理记录
-/
def check_0080b88d8c11_4 : Rule :=
  ⟨"市、县（市）人民政府水行政主管部门（以下简称水行政主管部门）", .standard, "按照分级管理原则", "负责本市管辖河道采砂管理工作"⟩
theorem rule_0080b88d8c11_4 (e : Evidence) :
    review check_0080b88d8c11_4 e = .recorded ↔ e.scope check_0080b88d8c11_4.context = .yes ∧ e.sameCase = .yes ∧
      basisFact check_0080b88d8c11_4 e = .yes ∧ e.record check_0080b88d8c11_4.action = .yes ∧
      e.follows check_0080b88d8c11_4.basis check_0080b88d8c11_4.action = .yes :=
  recorded_iff check_0080b88d8c11_4 e
example : tests check_0080b88d8c11_4 =
    [.recorded, .outside, .pending, .unrelated, .pending,
     .recorded, .recorded, .recorded, .recorded, .sourceDoesNotApply, .pending, .notRecorded, .pending, .wrongBasis, .pending] := by rfl

end LocalLaw.Supplement

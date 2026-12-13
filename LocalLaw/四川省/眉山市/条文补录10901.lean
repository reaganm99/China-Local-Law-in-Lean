import LocalLaw.BasisActions

/- 按原文确认办理记录是否依据所列授权、事实或规则。外部先核实完整适用条件、例外与办理主体。
授权包括原文指明的职责分工。按实际需要等办理时，先查相应事实，再核对行为与该项依据的关系。
仅核对本地条文所指的办理关系，不展开所引规则，不认定效力或违法。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.BasisActions
open LocalLaw.Conditional (Fact)

/- 《眉山市优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff80818191d60d410191defea8f72260
原文节选
第三十六条（节选）　（四）按照有关规定依法为市场主体提供不动产登记信息线上线下自助查询服务。
明示办理依据和办理记录
-/
def check_3d593e3ad18e_36 : Rule :=
  ⟨"（四）", .standard, "按照有关规定", "依法为市场主体提供不动产登记信息线上线下自助查询服务"⟩
theorem rule_3d593e3ad18e_36 (e : Evidence) :
    review check_3d593e3ad18e_36 e = .recorded ↔ e.scope check_3d593e3ad18e_36.context = .yes ∧ e.sameCase = .yes ∧
      basisFact check_3d593e3ad18e_36 e = .yes ∧ e.record check_3d593e3ad18e_36.action = .yes ∧
      e.follows check_3d593e3ad18e_36.basis check_3d593e3ad18e_36.action = .yes :=
  recorded_iff check_3d593e3ad18e_36 e
example : tests check_3d593e3ad18e_36 =
    [.recorded, .outside, .pending, .unrelated, .pending,
     .recorded, .recorded, .recorded, .recorded, .sourceDoesNotApply, .pending, .notRecorded, .pending, .wrongBasis, .pending] := by rfl

end LocalLaw.Supplement

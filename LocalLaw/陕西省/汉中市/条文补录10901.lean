import LocalLaw.BasisActions

/- 按原文确认办理记录是否依据所列授权、事实或规则。外部先核实完整适用条件、例外与办理主体。
授权包括原文指明的职责分工。按实际需要等办理时，先查相应事实，再核对行为与该项依据的关系。
仅核对本地条文所指的办理关系，不展开所引规则，不认定效力或违法。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.BasisActions
open LocalLaw.Conditional (Fact)

/- 《汉中市青木川历史文化名镇保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819c46f9bb019cf4c022d64f57
原文节选
第九条（节选）　具体范围和界限按照《宁强县青木川镇历史文化名镇保护规划》确定并予以公告。
明示办理依据和办理记录
-/
def check_eba5f5834ae0_9 : Rule :=
  ⟨"具体范围和界限", .standard, "按照《宁强县青木川镇历史文化名镇保护规划》", "确定并予以公告"⟩
theorem rule_eba5f5834ae0_9 (e : Evidence) :
    review check_eba5f5834ae0_9 e = .recorded ↔ e.scope check_eba5f5834ae0_9.context = .yes ∧ e.sameCase = .yes ∧
      basisFact check_eba5f5834ae0_9 e = .yes ∧ e.record check_eba5f5834ae0_9.action = .yes ∧
      e.follows check_eba5f5834ae0_9.basis check_eba5f5834ae0_9.action = .yes :=
  recorded_iff check_eba5f5834ae0_9 e
example : tests check_eba5f5834ae0_9 =
    [.recorded, .outside, .pending, .unrelated, .pending,
     .recorded, .recorded, .recorded, .recorded, .sourceDoesNotApply, .pending, .notRecorded, .pending, .wrongBasis, .pending] := by rfl

end LocalLaw.Supplement

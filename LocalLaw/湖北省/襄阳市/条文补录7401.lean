import LocalLaw.ActionBasis

/- 仅核对明示的办理依据与行动记录。不从节选补写义务。
须先核实前文、主体、权限、例外、适用版本和期限，依据与行动限于同一件事。
未发现材料不等于已确认未办理。证据不足填待核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ActionBasis

/- 《襄阳古城保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a08a39a0df5ad3
原文节选
第十七条（节选）　纳入保护名录的各级文物，依照文物保护相关法律、法规规定予以保护。
明列依据与办理记录核对
-/
def check_afa446c5bbe6_17 : Rule :=
  ⟨"纳入保护名录的各级文物，", .record, .rule, "依照文物保护相关法律、法规规定", "予以保护"⟩
theorem rule_afa446c5bbe6_17 (e : Evidence) :
    review check_afa446c5bbe6_17 e = .matched ↔ confirmed check_afa446c5bbe6_17 e :=
  matched_iff check_afa446c5bbe6_17 e
example : tests check_afa446c5bbe6_17 =
    [.matched, .outside, .pending, .noRecord, .pending, .pending, .deviation, .pending,
     .matched, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis] := by rfl

end LocalLaw.Supplement

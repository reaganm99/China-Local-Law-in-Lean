import LocalLaw.ActionBasis

/- 仅核对明示的办理依据与行动记录。不从节选补写义务。
须先核实前文、主体、权限、例外、适用版本和期限，依据与行动限于同一件事。
未发现材料不等于已确认未办理。证据不足填待核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ActionBasis

/- 《淮安市文物保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282caa006fcc
原文节选
第三十五条（节选）　根据科学研究、举办展览等需要，在确保文物安全的情况下，
实际情况和需要核对
-/
def check_0cf3cf18efbb_35 : Rule :=
  ⟨"", .record, .need, "根据科学研究、举办展览等需要", "在确保文物安全的情况下"⟩
theorem rule_0cf3cf18efbb_35 (e : Evidence) :
    review check_0cf3cf18efbb_35 e = .matched ↔ confirmed check_0cf3cf18efbb_35 e :=
  matched_iff check_0cf3cf18efbb_35 e
example : tests check_0cf3cf18efbb_35 =
    [.matched, .outside, .pending, .noRecord, .pending, .pending, .deviation, .pending,
     .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .matched, .wrongBasis, .wrongBasis, .wrongBasis] := by rfl

end LocalLaw.Supplement

import LocalLaw.ActionBasis

/- 仅核对明示的办理依据与行动记录。不从节选补写义务。
须先核实前文、主体、权限、例外、适用版本和期限，依据与行动限于同一件事。
未发现材料不等于已确认未办理。证据不足填待核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ActionBasis

/- 《马鞍山市采石风景名胜区条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb6a291f86016a66e9b5c6063d
原文节选
第二条（节选）　根据保护风景名胜资源和生态环境的需要，在风景名胜区外围确定外围保护地带，
实际情况和需要核对
-/
def check_0d0b2a2ed124_2 : Rule :=
  ⟨"", .record, .need, "根据保护风景名胜资源和生态环境的需要", "在风景名胜区外围确定外围保护地带"⟩
theorem rule_0d0b2a2ed124_2 (e : Evidence) :
    review check_0d0b2a2ed124_2 e = .matched ↔ confirmed check_0d0b2a2ed124_2 e :=
  matched_iff check_0d0b2a2ed124_2 e
example : tests check_0d0b2a2ed124_2 =
    [.matched, .outside, .pending, .noRecord, .pending, .pending, .deviation, .pending,
     .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .matched, .wrongBasis, .wrongBasis, .wrongBasis] := by rfl

end LocalLaw.Supplement

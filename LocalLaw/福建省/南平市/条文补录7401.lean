import LocalLaw.ActionBasis

/- 仅核对明示的办理依据与行动记录。不从节选补写义务。
须先核实前文、主体、权限、例外、适用版本和期限，依据与行动限于同一件事。
未发现材料不等于已确认未办理。证据不足填待核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ActionBasis

/- 《南平市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760193f828a03d6439
原文节选
第三十三条（节选）　常务委员会审议法规案，可以根据需要采取分组会议、全体会议形式，
明列依据与可选行为核对
-/
def check_650a97aa7304_33 : Rule :=
  ⟨"常务委员会审议法规案，", .option, .need, "根据需要", "采取分组会议、全体会议形式"⟩
theorem rule_650a97aa7304_33 (e : Evidence) :
    review check_650a97aa7304_33 e = .matched ↔ confirmed check_650a97aa7304_33 e :=
  matched_iff check_650a97aa7304_33 e
example : tests check_650a97aa7304_33 =
    [.matched, .outside, .pending, .unused, .pending, .pending, .deviation, .pending,
     .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .matched, .wrongBasis, .wrongBasis, .wrongBasis] := by rfl

end LocalLaw.Supplement

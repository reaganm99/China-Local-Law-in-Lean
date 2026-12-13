import LocalLaw.ActionBasis

/- 仅核对明示的办理依据与行动记录。不从节选补写义务。
须先核实前文、主体、权限、例外、适用版本和期限，依据与行动限于同一件事。
未发现材料不等于已确认未办理。证据不足填待核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ActionBasis

/- 《南京市奖励和保护见义勇为人员条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c4b8ae058f
原文节选
第二十九条（节选）　用人单位应当根据实际情况对因见义勇为致残不能适应原工作岗位的人员，
实际情况和需要核对
-/
def check_7f7dfbdd987e_29 : Rule :=
  ⟨"用人单位", .duty, .circumstance, "根据实际情况", "对因见义勇为致残不能适应原工作岗位的人员"⟩
theorem rule_7f7dfbdd987e_29 (e : Evidence) :
    review check_7f7dfbdd987e_29 e = .matched ↔ confirmed check_7f7dfbdd987e_29 e :=
  matched_iff check_7f7dfbdd987e_29 e
example : tests check_7f7dfbdd987e_29 =
    [.matched, .outside, .pending, .missing, .pending, .pending, .deviation, .pending,
     .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .matched, .wrongBasis, .wrongBasis] := by rfl

end LocalLaw.Supplement

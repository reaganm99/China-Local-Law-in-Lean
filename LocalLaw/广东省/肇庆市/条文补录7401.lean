import LocalLaw.ActionBasis

/- 仅核对明示的办理依据与行动记录。不从节选补写义务。
须先核实前文、主体、权限、例外、适用版本和期限，依据与行动限于同一件事。
未发现材料不等于已确认未办理。证据不足填待核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ActionBasis

/- 《肇庆市农村人居环境治理条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72aa4019a7604ab9f1027
原文节选
第二十九条（节选）　经农村集体经济组织按照规定进行民主讨论决定，
明列依据与办理记录核对
-/
def check_2049b3595901_29 : Rule :=
  ⟨"经农村集体经济组织", .record, .rule, "按照规定", "进行民主讨论决定"⟩
theorem rule_2049b3595901_29 (e : Evidence) :
    review check_2049b3595901_29 e = .matched ↔ confirmed check_2049b3595901_29 e :=
  matched_iff check_2049b3595901_29 e
example : tests check_2049b3595901_29 =
    [.matched, .outside, .pending, .noRecord, .pending, .pending, .deviation, .pending,
     .matched, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis] := by rfl

end LocalLaw.Supplement

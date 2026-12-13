import LocalLaw.ActionBasis

/- 仅核对明示的办理依据与行动记录。不从节选补写义务。
须先核实前文、主体、权限、例外、适用版本和期限，依据与行动限于同一件事。
未发现材料不等于已确认未办理。证据不足填待核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ActionBasis

/- 《杭州市农村公路条例》
https://flk.npc.gov.cn/detail?id=ff8081818d170bdb018d5300475b632c
原文节选
第三十条（节选）　负责日常养护的单位或者个人应当按照规定开展农村公路路况巡查，
明列依据与办理记录核对
-/
def check_70255d153d62_30 : Rule :=
  ⟨"负责日常养护的单位或者个人", .duty, .rule, "按照规定", "开展农村公路路况巡查"⟩
theorem rule_70255d153d62_30 (e : Evidence) :
    review check_70255d153d62_30 e = .matched ↔ confirmed check_70255d153d62_30 e :=
  matched_iff check_70255d153d62_30 e
example : tests check_70255d153d62_30 =
    [.matched, .outside, .pending, .missing, .pending, .pending, .deviation, .pending,
     .matched, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis] := by rfl

end LocalLaw.Supplement

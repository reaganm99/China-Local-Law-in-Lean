import LocalLaw.ActionBasis

/- 仅核对明示的办理依据与行动记录。不从节选补写义务。
须先核实前文、主体、权限、例外、适用版本和期限，依据与行动限于同一件事。
未发现材料不等于已确认未办理。证据不足填待核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ActionBasis

/- 《广西壮族自治区实施《中华人民共和国红十字会法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819e48b493019ed50019e30bc3
原文节选
第三条（节选）　自治区、设区的市、县（市、区）建立红十字会，按照规定设置独立账户，
明列依据与办理记录核对
-/
def check_bedbd3cbe742_3 : Rule :=
  ⟨"自治区、设区的市、县（市、区）建立红十字会，", .record, .rule, "按照规定", "设置独立账户"⟩
theorem rule_bedbd3cbe742_3 (e : Evidence) :
    review check_bedbd3cbe742_3 e = .matched ↔ confirmed check_bedbd3cbe742_3 e :=
  matched_iff check_bedbd3cbe742_3 e
example : tests check_bedbd3cbe742_3 =
    [.matched, .outside, .pending, .noRecord, .pending, .pending, .deviation, .pending,
     .matched, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis] := by rfl

end LocalLaw.Supplement

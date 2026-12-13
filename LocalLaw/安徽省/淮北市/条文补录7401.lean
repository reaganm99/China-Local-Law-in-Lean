import LocalLaw.ActionBasis

/- 仅核对明示的办理依据与行动记录。不从节选补写义务。
须先核实前文、主体、权限、例外、适用版本和期限，依据与行动限于同一件事。
未发现材料不等于已确认未办理。证据不足填待核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ActionBasis

/- 《淮北市户外广告和牌匾标识管理条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd401754a3595541a98
原文节选
第二十三条（节选）　利用牌匾标识推介商品及服务的，按照户外广告设置相关规定管理。
明列依据与办理记录核对
-/
def check_5ccb4ed885ae_23 : Rule :=
  ⟨"利用牌匾标识推介商品及服务的，", .record, .rule, "按照户外广告设置相关规定", "管理"⟩
theorem rule_5ccb4ed885ae_23 (e : Evidence) :
    review check_5ccb4ed885ae_23 e = .matched ↔ confirmed check_5ccb4ed885ae_23 e :=
  matched_iff check_5ccb4ed885ae_23 e
example : tests check_5ccb4ed885ae_23 =
    [.matched, .outside, .pending, .noRecord, .pending, .pending, .deviation, .pending,
     .matched, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis] := by rfl

end LocalLaw.Supplement

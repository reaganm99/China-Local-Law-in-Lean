import LocalLaw.ActionBasis

/- 仅核对明示的办理依据与行动记录。不从节选补写义务。
须先核实前文、主体、权限、例外、适用版本和期限，依据与行动限于同一件事。
未发现材料不等于已确认未办理。证据不足填待核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ActionBasis

/- 《运城市盐湖保护条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f8801780182dce11e26
原文节选
第二十条（节选）　直接取用盐湖保护范围内地下淡水资源的单位和个人，应当按照国家取水许可制度和水资源有偿使用制度的规定，向有批准权限的人民政府行政审批服务主管部门申请领取取水许可证，
明列依据与办理记录核对
-/
def check_4e761cd0c6ec_20 : Rule :=
  ⟨"直接取用盐湖保护范围内地下淡水资源的单位和个人，", .duty, .rule, "按照国家取水许可制度和水资源有偿使用制度的规定", "向有批准权限的人民政府行政审批服务主管部门申请领取取水许可证"⟩
theorem rule_4e761cd0c6ec_20 (e : Evidence) :
    review check_4e761cd0c6ec_20 e = .matched ↔ confirmed check_4e761cd0c6ec_20 e :=
  matched_iff check_4e761cd0c6ec_20 e
example : tests check_4e761cd0c6ec_20 =
    [.matched, .outside, .pending, .missing, .pending, .pending, .deviation, .pending,
     .matched, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis] := by rfl

end LocalLaw.Supplement

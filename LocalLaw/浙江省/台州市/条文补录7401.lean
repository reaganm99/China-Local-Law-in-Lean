import LocalLaw.ActionBasis

/- 仅核对明示的办理依据与行动记录。不从节选补写义务。
须先核实前文、主体、权限、例外、适用版本和期限，依据与行动限于同一件事。
未发现材料不等于已确认未办理。证据不足填待核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ActionBasis

/- 《台州市企业信用促进条例》
https://flk.npc.gov.cn/detail?id=ff80808171b9f1300171c565239e0827
原文节选
第九条（节选）　企业公共信用信息管理按照《浙江省公共信用信息管理条例》有关规定执行。
明列依据与办理记录核对
-/
def check_e1917e0f8ae2_9 : Rule :=
  ⟨"企业公共信用信息管理", .record, .rule, "按照《浙江省公共信用信息管理条例》有关规定", "执行"⟩
theorem rule_e1917e0f8ae2_9 (e : Evidence) :
    review check_e1917e0f8ae2_9 e = .matched ↔ confirmed check_e1917e0f8ae2_9 e :=
  matched_iff check_e1917e0f8ae2_9 e
example : tests check_e1917e0f8ae2_9 =
    [.matched, .outside, .pending, .noRecord, .pending, .pending, .deviation, .pending,
     .matched, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis] := by rfl

end LocalLaw.Supplement

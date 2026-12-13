import LocalLaw.ActionBasis

/- 仅核对明示的办理依据与行动记录。不从节选补写义务。
须先核实前文、主体、权限、例外、适用版本和期限，依据与行动限于同一件事。
未发现材料不等于已确认未办理。证据不足填待核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ActionBasis

/- 《吉林省农村集体经济组织承包合同条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e2e96e21e4
原文节选
第四十九条（节选）　本条例与国家规定相抵触时，按国家规定执行。
明列依据与办理记录核对
-/
def check_4d9ebb1a4ac5_49 : Rule :=
  ⟨"本条例与国家规定相抵触时，", .record, .rule, "按国家规定", "执行"⟩
theorem rule_4d9ebb1a4ac5_49 (e : Evidence) :
    review check_4d9ebb1a4ac5_49 e = .matched ↔ confirmed check_4d9ebb1a4ac5_49 e :=
  matched_iff check_4d9ebb1a4ac5_49 e
example : tests check_4d9ebb1a4ac5_49 =
    [.matched, .outside, .pending, .noRecord, .pending, .pending, .deviation, .pending,
     .matched, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis] := by rfl

end LocalLaw.Supplement

import LocalLaw.ActionBasis

/- 仅核对明示的办理依据与行动记录。不从节选补写义务。
须先核实前文、主体、权限、例外、适用版本和期限，依据与行动限于同一件事。
未发现材料不等于已确认未办理。证据不足填待核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ActionBasis

/- 《嘉兴市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff8081819014efb401905dfe16f35b58
原文节选
第六条（节选）　协同制定地方性法规的，依照《浙江省地方立法条例》的相关规定执行。
明列依据与办理记录核对
-/
def check_75f964af02f9_6 : Rule :=
  ⟨"协同制定地方性法规的，", .record, .rule, "依照《浙江省地方立法条例》的相关规定", "执行"⟩
theorem rule_75f964af02f9_6 (e : Evidence) :
    review check_75f964af02f9_6 e = .matched ↔ confirmed check_75f964af02f9_6 e :=
  matched_iff check_75f964af02f9_6 e
example : tests check_75f964af02f9_6 =
    [.matched, .outside, .pending, .noRecord, .pending, .pending, .deviation, .pending,
     .matched, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis] := by rfl

end LocalLaw.Supplement

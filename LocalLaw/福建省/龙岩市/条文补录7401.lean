import LocalLaw.ActionBasis

/- 仅核对明示的办理依据与行动记录。不从节选补写义务。
须先核实前文、主体、权限、例外、适用版本和期限，依据与行动限于同一件事。
未发现材料不等于已确认未办理。证据不足填待核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ActionBasis

/- 《龙岩市奇和洞遗址保护条例》
https://flk.npc.gov.cn/detail?id=ff8081817d283644017d370f5df33a0a
原文节选
第八条（节选）　奇和洞遗址保护范围和建设控制地带的界线依照法定程序确定，
明列依据与办理记录核对
-/
def check_dc40a8f26159_8 : Rule :=
  ⟨"奇和洞遗址保护范围和建设控制地带的界线", .record, .process, "依照法定程序", "确定"⟩
theorem rule_dc40a8f26159_8 (e : Evidence) :
    review check_dc40a8f26159_8 e = .matched ↔ confirmed check_dc40a8f26159_8 e :=
  matched_iff check_dc40a8f26159_8 e
example : tests check_dc40a8f26159_8 =
    [.matched, .outside, .pending, .noRecord, .pending, .pending, .deviation, .pending,
     .wrongBasis, .wrongBasis, .wrongBasis, .matched, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis] := by rfl

end LocalLaw.Supplement

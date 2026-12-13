import LocalLaw.ActionBasis

/- 仅核对明示的办理依据与行动记录。不从节选补写义务。
须先核实前文、主体、权限、例外、适用版本和期限，依据与行动限于同一件事。
未发现材料不等于已确认未办理。证据不足填待核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ActionBasis

/- 《百色市立法条例》
https://flk.npc.gov.cn/detail?id=ff8081819b5e239c019b684d02c22acc
原文节选
第七十二条（节选）　自治县自治条例、单行条例制定程序依照《中华人民共和国立法法》和《广西壮族自治区立法条例》的有关规定执行。
明列依据与办理记录核对
-/
def check_a34a827487c2_72 : Rule :=
  ⟨"自治县自治条例、单行条例制定程序", .record, .rule, "依照《中华人民共和国立法法》和《广西壮族自治区立法条例》的有关规定", "执行"⟩
theorem rule_a34a827487c2_72 (e : Evidence) :
    review check_a34a827487c2_72 e = .matched ↔ confirmed check_a34a827487c2_72 e :=
  matched_iff check_a34a827487c2_72 e
example : tests check_a34a827487c2_72 =
    [.matched, .outside, .pending, .noRecord, .pending, .pending, .deviation, .pending,
     .matched, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis] := by rfl

end LocalLaw.Supplement

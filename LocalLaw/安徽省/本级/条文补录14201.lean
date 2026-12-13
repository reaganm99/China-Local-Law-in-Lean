import LocalLaw.ActionBasis

/- 仅核对明示的办理依据与行动记录。不从节选补写义务。
须先核实前文、主体、权限、例外、适用版本和期限，依据与行动限于同一件事。
未发现材料不等于已确认未办理。证据不足填待核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ActionBasis

/- 《安徽省规章设定罚款限额规定》
https://flk.npc.gov.cn/detail?id=ff8081818073c85f018074668dfa10d4
原文节选
第四条（节选）　修订前，按原规定执行。
明列依据与办理记录核对
-/
def check_ac66b35af08c_4 : Rule :=
  ⟨"修订前，", .record, .rule, "按原规定", "执行"⟩
theorem rule_ac66b35af08c_4 (e : Evidence) :
    review check_ac66b35af08c_4 e = .matched ↔ confirmed check_ac66b35af08c_4 e :=
  matched_iff check_ac66b35af08c_4 e
example : tests check_ac66b35af08c_4 =
    [.matched, .outside, .pending, .noRecord, .pending, .pending, .deviation, .pending,
     .matched, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis] := by rfl

end LocalLaw.Supplement

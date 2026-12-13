import LocalLaw.ActionBasis

/- 仅核对明示的办理依据与行动记录。不从节选补写义务。
须先核实前文、主体、权限、例外、适用版本和期限，依据与行动限于同一件事。
未发现材料不等于已确认未办理。证据不足填待核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ActionBasis

/- 《铜川市地方立法条例》
https://flk.npc.gov.cn/detail?id=ff8081819150444501919713659a1a8e
原文节选
第二条（节选）　市人民政府规章的制定、修改、废止和解释，依照有关法律、法规以及本条例的相关规定执行。
明列依据与办理记录核对
-/
def check_75f8636c416e_2 : Rule :=
  ⟨"市人民政府规章的制定、修改、废止和解释，", .record, .rule, "依照有关法律、法规以及本条例的相关规定", "执行"⟩
theorem rule_75f8636c416e_2 (e : Evidence) :
    review check_75f8636c416e_2 e = .matched ↔ confirmed check_75f8636c416e_2 e :=
  matched_iff check_75f8636c416e_2 e
example : tests check_75f8636c416e_2 =
    [.matched, .outside, .pending, .noRecord, .pending, .pending, .deviation, .pending,
     .matched, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis] := by rfl

end LocalLaw.Supplement

import LocalLaw.ActionBasis

/- 仅核对明示的办理依据与行动记录。不从节选补写义务。
须先核实前文、主体、权限、例外、适用版本和期限，依据与行动限于同一件事。
未发现材料不等于已确认未办理。证据不足填待核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ActionBasis

/- 《周口市港口和航道条例》
https://flk.npc.gov.cn/detail?id=ff8081817e9b236f017ed929cb64047c
原文节选
第三十六条（节选）　船闸管理单位或者经营人应当根据相关技术标准制定船闸养护管理制度和技术规程，
明列依据与办理记录核对
-/
def check_d8893af754f2_36 : Rule :=
  ⟨"船闸管理单位或者经营人", .duty, .standard, "根据相关技术标准", "制定船闸养护管理制度和技术规程"⟩
theorem rule_d8893af754f2_36 (e : Evidence) :
    review check_d8893af754f2_36 e = .matched ↔ confirmed check_d8893af754f2_36 e :=
  matched_iff check_d8893af754f2_36 e
example : tests check_d8893af754f2_36 =
    [.matched, .outside, .pending, .missing, .pending, .pending, .deviation, .pending,
     .wrongBasis, .matched, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis] := by rfl

end LocalLaw.Supplement

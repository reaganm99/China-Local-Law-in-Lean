import LocalLaw.ActionBasis

/- 仅核对明示的办理依据与行动记录。不从节选补写义务。
须先核实前文、主体、权限、例外、适用版本和期限，依据与行动限于同一件事。
未发现材料不等于已确认未办理。证据不足填待核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ActionBasis

/- 《邢台市地方立法条例》
https://flk.npc.gov.cn/detail?id=ff808181971b83ab019781f445150fcc
原文节选
第七十一条（节选）　市人民代表大会及其常务委员会可以根据区域协调发展的需要，在立法权限内开展协同立法，
明列依据与可选行为核对
-/
def check_fa1053320658_71 : Rule :=
  ⟨"市人民代表大会及其常务委员会", .option, .need, "根据区域协调发展的需要", "在立法权限内开展协同立法"⟩
theorem rule_fa1053320658_71 (e : Evidence) :
    review check_fa1053320658_71 e = .matched ↔ confirmed check_fa1053320658_71 e :=
  matched_iff check_fa1053320658_71 e
example : tests check_fa1053320658_71 =
    [.matched, .outside, .pending, .unused, .pending, .pending, .deviation, .pending,
     .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .matched, .wrongBasis, .wrongBasis, .wrongBasis] := by rfl

/- 《邢台市百泉泉域水资源保护条例》
https://flk.npc.gov.cn/detail?id=ff808181971b83ab019781f1bfad0f96
原文节选
第六条（节选）　各级河长工作机构的设立依照国家和省河长制的有关规定执行。
明列依据与办理记录核对
-/
def check_256c269c871b_6 : Rule :=
  ⟨"各级河长工作机构的设立", .record, .rule, "依照国家和省河长制的有关规定", "执行"⟩
theorem rule_256c269c871b_6 (e : Evidence) :
    review check_256c269c871b_6 e = .matched ↔ confirmed check_256c269c871b_6 e :=
  matched_iff check_256c269c871b_6 e
example : tests check_256c269c871b_6 =
    [.matched, .outside, .pending, .noRecord, .pending, .pending, .deviation, .pending,
     .matched, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis] := by rfl

end LocalLaw.Supplement

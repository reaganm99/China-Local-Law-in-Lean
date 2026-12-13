import LocalLaw.ActionBasis

/- 仅核对明示的办理依据与行动记录。不从节选补写义务。
须先核实前文、主体、权限、例外、适用版本和期限，依据与行动限于同一件事。
未发现材料不等于已确认未办理。证据不足填待核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ActionBasis

/- 《鹤壁市地方立法条例》
https://flk.npc.gov.cn/detail?id=ff8081819f12c6b4019f444e52bc5aa4
原文节选
第六十一条（节选）　市人民政府规章的制定、修改和废止，依照《中华人民共和国立法法》、国务院和省政府的有关规定执行。
明列依据与办理记录核对
-/
def check_5839faa4836e_61 : Rule :=
  ⟨"市人民政府规章的制定、修改和废止，", .record, .rule, "依照《中华人民共和国立法法》、国务院和省政府的有关规定", "执行"⟩
theorem rule_5839faa4836e_61 (e : Evidence) :
    review check_5839faa4836e_61 e = .matched ↔ confirmed check_5839faa4836e_61 e :=
  matched_iff check_5839faa4836e_61 e
example : tests check_5839faa4836e_61 =
    [.matched, .outside, .pending, .noRecord, .pending, .pending, .deviation, .pending,
     .matched, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis] := by rfl

/- 《鹤壁市大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a06c725bc83e02
原文节选
第十二条（节选）　具体办法按照市人民政府的相关规定执行。
明列依据与办理记录核对
-/
def check_1b642e31db52_12 : Rule :=
  ⟨"具体办法", .record, .rule, "按照市人民政府的相关规定", "执行"⟩
theorem rule_1b642e31db52_12 (e : Evidence) :
    review check_1b642e31db52_12 e = .matched ↔ confirmed check_1b642e31db52_12 e :=
  matched_iff check_1b642e31db52_12 e
example : tests check_1b642e31db52_12 =
    [.matched, .outside, .pending, .noRecord, .pending, .pending, .deviation, .pending,
     .matched, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis] := by rfl

end LocalLaw.Supplement

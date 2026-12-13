import LocalLaw.ActionBasis

/- 仅核对明示的办理依据与行动记录。不从节选补写义务。
须先核实前文、主体、权限、例外、适用版本和期限，依据与行动限于同一件事。
未发现材料不等于已确认未办理。证据不足填待核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ActionBasis

/- 《佛山市河涌水污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081817e8f9b80017e947bb5c72a31
原文节选
第二十七条（节选）　区人民政府按照法律法规和国家有关规定划定本行政区域内的畜禽禁养区和水产养殖禁养区，
明列依据与办理记录核对
-/
def check_a0cb29cc9591_27 : Rule :=
  ⟨"区人民政府", .record, .rule, "按照法律法规和国家有关规定", "划定本行政区域内的畜禽禁养区和水产养殖禁养区"⟩
theorem rule_a0cb29cc9591_27 (e : Evidence) :
    review check_a0cb29cc9591_27 e = .matched ↔ confirmed check_a0cb29cc9591_27 e :=
  matched_iff check_a0cb29cc9591_27 e
example : tests check_a0cb29cc9591_27 =
    [.matched, .outside, .pending, .noRecord, .pending, .pending, .deviation, .pending,
     .matched, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis] := by rfl

end LocalLaw.Supplement

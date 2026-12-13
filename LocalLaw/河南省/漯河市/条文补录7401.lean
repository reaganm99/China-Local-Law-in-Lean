import LocalLaw.ActionBasis

/- 仅核对明示的办理依据与行动记录。不从节选补写义务。
须先核实前文、主体、权限、例外、适用版本和期限，依据与行动限于同一件事。
未发现材料不等于已确认未办理。证据不足填待核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ActionBasis

/- 《漯河市城乡规划条例》
https://flk.npc.gov.cn/detail?id=ff808181798d7c3f01799dae2aff0d7a
原文节选
第九条（节选）　市、县人民政府依照法定程序制定近期建设规划，
明列依据与办理记录核对
-/
def check_a828623c4362_9 : Rule :=
  ⟨"市、县人民政府", .record, .process, "依照法定程序", "制定近期建设规划"⟩
theorem rule_a828623c4362_9 (e : Evidence) :
    review check_a828623c4362_9 e = .matched ↔ confirmed check_a828623c4362_9 e :=
  matched_iff check_a828623c4362_9 e
example : tests check_a828623c4362_9 =
    [.matched, .outside, .pending, .noRecord, .pending, .pending, .deviation, .pending,
     .wrongBasis, .wrongBasis, .wrongBasis, .matched, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis] := by rfl

/- 《漯河市澧河集中式饮用水水源地保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a08e2a62cd4d1a
原文节选
第十三条（节选）　市人民政府及澧河干支流所在地县、区人民政府应当根据保护饮用水水源的需要，在准保护区内采取工程措施或者建造湿地、水源涵养林等生态保护措施，
实际情况和需要核对
-/
def check_3f0334e0b49b_13 : Rule :=
  ⟨"市人民政府及澧河干支流所在地县、区人民政府", .duty, .need, "根据保护饮用水水源的需要", "在准保护区内采取工程措施或者建造湿地、水源涵养林等生态保护措施"⟩
theorem rule_3f0334e0b49b_13 (e : Evidence) :
    review check_3f0334e0b49b_13 e = .matched ↔ confirmed check_3f0334e0b49b_13 e :=
  matched_iff check_3f0334e0b49b_13 e
example : tests check_3f0334e0b49b_13 =
    [.matched, .outside, .pending, .missing, .pending, .pending, .deviation, .pending,
     .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .matched, .wrongBasis, .wrongBasis, .wrongBasis] := by rfl

end LocalLaw.Supplement

import LocalLaw.ActionBasis

/- 仅核对明示的办理依据与行动记录。不从节选补写义务。
须先核实前文、主体、权限、例外、适用版本和期限，依据与行动限于同一件事。
未发现材料不等于已确认未办理。证据不足填待核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ActionBasis

/- 《蚌埠市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a0853d46172d80
原文节选
第五条（节选）　市、县、区精神文明建设指导委员会成员单位按照职责分工做好文明行为促进相关工作。
明列依据与办理记录核对
-/
def check_21fdee3ac3dc_5 : Rule :=
  ⟨"市、县、区精神文明建设指导委员会成员单位", .record, .division, "按照职责分工", "做好文明行为促进相关工作"⟩
theorem rule_21fdee3ac3dc_5 (e : Evidence) :
    review check_21fdee3ac3dc_5 e = .matched ↔ confirmed check_21fdee3ac3dc_5 e :=
  matched_iff check_21fdee3ac3dc_5 e
example : tests check_21fdee3ac3dc_5 =
    [.matched, .outside, .pending, .noRecord, .pending, .pending, .deviation, .pending,
     .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .matched, .wrongBasis] := by rfl

/- 《蚌埠市非物质文化遗产条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba67fb093a01681bc14eb80258
原文节选
第二十一条（节选）　市、县、区人民政府根据需要，为非物质文化遗产利用、发展，
实际情况和需要核对
-/
def check_c1217b4f2188_21 : Rule :=
  ⟨"市、县、区人民政府", .record, .need, "根据需要", "为非物质文化遗产利用、发展"⟩
theorem rule_c1217b4f2188_21 (e : Evidence) :
    review check_c1217b4f2188_21 e = .matched ↔ confirmed check_c1217b4f2188_21 e :=
  matched_iff check_c1217b4f2188_21 e
example : tests check_c1217b4f2188_21 =
    [.matched, .outside, .pending, .noRecord, .pending, .pending, .deviation, .pending,
     .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .matched, .wrongBasis, .wrongBasis, .wrongBasis] := by rfl

end LocalLaw.Supplement

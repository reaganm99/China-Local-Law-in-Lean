import LocalLaw.ActionBasis

/- 仅核对明示的办理依据与行动记录。不从节选补写义务。
须先核实前文、主体、权限、例外、适用版本和期限，依据与行动限于同一件事。
未发现材料不等于已确认未办理。证据不足填待核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ActionBasis

/- 《宁夏回族自治区劳动合同条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96214c5010163910cb5113c93
原文节选
第二十二条（节选）　劳动者按照用人单位的要求，履行了劳动义务，
明列依据与办理记录核对
-/
def check_99e644f36e45_22 : Rule :=
  ⟨"劳动者", .record, .requirement, "按照用人单位的要求", "履行了劳动义务"⟩
theorem rule_99e644f36e45_22 (e : Evidence) :
    review check_99e644f36e45_22 e = .matched ↔ confirmed check_99e644f36e45_22 e :=
  matched_iff check_99e644f36e45_22 e
example : tests check_99e644f36e45_22 =
    [.matched, .outside, .pending, .noRecord, .pending, .pending, .deviation, .pending,
     .wrongBasis, .wrongBasis, .matched, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis] := by rfl

/- 《宁夏回族自治区水工程管理条例》
https://flk.npc.gov.cn/detail?id=ff80818181951e170181a491a00643a0
原文节选
第十条（节选）　水工程项目建成后，应当按照有关规定进行验收，
明列依据与办理记录核对
-/
def check_1c7120a31bcb_10 : Rule :=
  ⟨"水工程项目建成后，", .duty, .rule, "按照有关规定", "进行验收"⟩
theorem rule_1c7120a31bcb_10 (e : Evidence) :
    review check_1c7120a31bcb_10 e = .matched ↔ confirmed check_1c7120a31bcb_10 e :=
  matched_iff check_1c7120a31bcb_10 e
example : tests check_1c7120a31bcb_10 =
    [.matched, .outside, .pending, .missing, .pending, .pending, .deviation, .pending,
     .matched, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis] := by rfl

/- 《宁夏回族自治区水工程管理条例》
https://flk.npc.gov.cn/detail?id=ff80818181951e170181a491a00643a0
原文节选
第三十七条（节选）　用水户应当按规定缴纳水费，
明列依据与办理记录核对
-/
def check_1c7120a31bcb_37 : Rule :=
  ⟨"用水户", .duty, .rule, "按规定", "缴纳水费"⟩
theorem rule_1c7120a31bcb_37 (e : Evidence) :
    review check_1c7120a31bcb_37 e = .matched ↔ confirmed check_1c7120a31bcb_37 e :=
  matched_iff check_1c7120a31bcb_37 e
example : tests check_1c7120a31bcb_37 =
    [.matched, .outside, .pending, .missing, .pending, .pending, .deviation, .pending,
     .matched, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis] := by rfl

end LocalLaw.Supplement

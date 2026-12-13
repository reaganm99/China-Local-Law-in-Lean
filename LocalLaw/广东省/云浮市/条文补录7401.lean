import LocalLaw.ActionBasis

/- 仅核对明示的办理依据与行动记录。不从节选补写义务。
须先核实前文、主体、权限、例外、适用版本和期限，依据与行动限于同一件事。
未发现材料不等于已确认未办理。证据不足填待核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ActionBasis

/- 《云浮市排水与污水处理条例》
https://flk.npc.gov.cn/detail?id=ff808181a1cf065401a2107d03c80423
原文节选
第二十九条（节选）　排水户应当按照排水许可证的要求向城镇公共排水设施排放污水，
明列依据与办理记录核对
-/
def check_a17d194bf51c_29 : Rule :=
  ⟨"排水户", .duty, .requirement, "按照排水许可证的要求", "向城镇公共排水设施排放污水"⟩
theorem rule_a17d194bf51c_29 (e : Evidence) :
    review check_a17d194bf51c_29 e = .matched ↔ confirmed check_a17d194bf51c_29 e :=
  matched_iff check_a17d194bf51c_29 e
example : tests check_a17d194bf51c_29 =
    [.matched, .outside, .pending, .missing, .pending, .pending, .deviation, .pending,
     .wrongBasis, .wrongBasis, .matched, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis] := by rfl

/- 《云浮市生活垃圾分类管理条例》
https://flk.npc.gov.cn/detail?id=ff808181a1cf04ce01a2107fb38f0948
原文节选
第二十二条（节选）　农村公共场所按照村民会议或者村民代表会议的决定、村规民约的规定进行清扫和保洁。
明列依据与办理记录核对
-/
def check_00da94801d25_22 : Rule :=
  ⟨"农村公共场所", .record, .rule, "按照村民会议或者村民代表会议的决定、村规民约的规定", "进行清扫和保洁"⟩
theorem rule_00da94801d25_22 (e : Evidence) :
    review check_00da94801d25_22 e = .matched ↔ confirmed check_00da94801d25_22 e :=
  matched_iff check_00da94801d25_22 e
example : tests check_00da94801d25_22 =
    [.matched, .outside, .pending, .noRecord, .pending, .pending, .deviation, .pending,
     .matched, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis] := by rfl

end LocalLaw.Supplement

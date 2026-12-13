import LocalLaw.ActionBasis

/- 仅核对明示的办理依据与行动记录。不从节选补写义务。
须先核实前文、主体、权限、例外、适用版本和期限，依据与行动限于同一件事。
未发现材料不等于已确认未办理。证据不足填待核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ActionBasis

/- 《白城市城市管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817e9b2546017e9e7ff0b8068f
原文节选
第二十五条（节选）　实行城市管理网格化机制，市、区、街道和乡（镇）、社区应当按照要求划定网格区域，
明列依据与办理记录核对
-/
def check_3bc1c66bd82d_25 : Rule :=
  ⟨"实行城市管理网格化机制，市、区、街道和乡（镇）、社区", .duty, .requirement, "按照要求", "划定网格区域"⟩
theorem rule_3bc1c66bd82d_25 (e : Evidence) :
    review check_3bc1c66bd82d_25 e = .matched ↔ confirmed check_3bc1c66bd82d_25 e :=
  matched_iff check_3bc1c66bd82d_25 e
example : tests check_3bc1c66bd82d_25 =
    [.matched, .outside, .pending, .missing, .pending, .pending, .deviation, .pending,
     .wrongBasis, .wrongBasis, .matched, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis] := by rfl

/- 《白城市居家养老服务条例》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f6cf019d89be2e4b14f4
原文节选
第二十六条（节选）　对符合条件的居家养老服务机构和老年助餐服务机构，按照规定落实税费优惠政策，
明列依据与办理记录核对
-/
def check_9cdedb8abc3d_26 : Rule :=
  ⟨"对符合条件的居家养老服务机构和老年助餐服务机构，", .record, .rule, "按照规定", "落实税费优惠政策"⟩
theorem rule_9cdedb8abc3d_26 (e : Evidence) :
    review check_9cdedb8abc3d_26 e = .matched ↔ confirmed check_9cdedb8abc3d_26 e :=
  matched_iff check_9cdedb8abc3d_26 e
example : tests check_9cdedb8abc3d_26 =
    [.matched, .outside, .pending, .noRecord, .pending, .pending, .deviation, .pending,
     .matched, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis] := by rfl

end LocalLaw.Supplement

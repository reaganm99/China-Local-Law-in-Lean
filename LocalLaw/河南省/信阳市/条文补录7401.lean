import LocalLaw.ActionBasis

/- 仅核对明示的办理依据与行动记录。不从节选补写义务。
须先核实前文、主体、权限、例外、适用版本和期限，依据与行动限于同一件事。
未发现材料不等于已确认未办理。证据不足填待核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ActionBasis

/- 《信阳市政务服务条例》
https://flk.npc.gov.cn/detail?id=ff808181857bbb76018594d384dd2c9a
原文节选
第八条（节选）　推进乡镇（街道）、村（社区）便民服务中心（站）规范化建设，按照一乡镇（街道）一中心、一村（社区）一站点的标准，实现便民服务中心（站）全覆盖。
明列依据与办理记录核对
-/
def check_1b4553b9c3f5_8 : Rule :=
  ⟨"推进乡镇（街道）、村（社区）便民服务中心（站）规范化建设，", .record, .standard, "按照一乡镇（街道）一中心、一村（社区）一站点的标准", "实现便民服务中心（站）全覆盖"⟩
theorem rule_1b4553b9c3f5_8 (e : Evidence) :
    review check_1b4553b9c3f5_8 e = .matched ↔ confirmed check_1b4553b9c3f5_8 e :=
  matched_iff check_1b4553b9c3f5_8 e
example : tests check_1b4553b9c3f5_8 =
    [.matched, .outside, .pending, .noRecord, .pending, .pending, .deviation, .pending,
     .wrongBasis, .matched, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis] := by rfl

end LocalLaw.Supplement

import LocalLaw.ActionBasis

/- 仅核对明示的办理依据与行动记录。不从节选补写义务。
须先核实前文、主体、权限、例外、适用版本和期限，依据与行动限于同一件事。
未发现材料不等于已确认未办理。证据不足填待核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ActionBasis

/- 《资阳市中心城区市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a0478d4b1a3875
原文节选
第三十八条（节选）　生活垃圾按照减量化、资源化、无害化的要求，推行分类投放、分类收集、分类运输、分类处理。
明列依据与办理记录核对
-/
def check_c5a06f06bd49_38 : Rule :=
  ⟨"生活垃圾", .record, .requirement, "按照减量化、资源化、无害化的要求", "推行分类投放、分类收集、分类运输、分类处理"⟩
theorem rule_c5a06f06bd49_38 (e : Evidence) :
    review check_c5a06f06bd49_38 e = .matched ↔ confirmed check_c5a06f06bd49_38 e :=
  matched_iff check_c5a06f06bd49_38 e
example : tests check_c5a06f06bd49_38 =
    [.matched, .outside, .pending, .noRecord, .pending, .pending, .deviation, .pending,
     .wrongBasis, .wrongBasis, .matched, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis] := by rfl

end LocalLaw.Supplement

import LocalLaw.ActionBasis

/- 仅核对明示的办理依据与行动记录。不从节选补写义务。
须先核实前文、主体、权限、例外、适用版本和期限，依据与行动限于同一件事。
未发现材料不等于已确认未办理。证据不足填待核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ActionBasis

/- 《天津市实施《中华人民共和国母婴保健法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161288d4f1043b4
原文节选
第三十五条（节选）　市和区妇女儿童保健和计划生育技术服务机构，按照职责分工对母婴保健工作进行质量监测和技术指导。
明列依据与办理记录核对
-/
def check_2f6c88a4c174_35 : Rule :=
  ⟨"市和区妇女儿童保健和计划生育技术服务机构，", .record, .division, "按照职责分工", "对母婴保健工作进行质量监测和技术指导"⟩
theorem rule_2f6c88a4c174_35 (e : Evidence) :
    review check_2f6c88a4c174_35 e = .matched ↔ confirmed check_2f6c88a4c174_35 e :=
  matched_iff check_2f6c88a4c174_35 e
example : tests check_2f6c88a4c174_35 =
    [.matched, .outside, .pending, .noRecord, .pending, .pending, .deviation, .pending,
     .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .matched, .wrongBasis] := by rfl

end LocalLaw.Supplement

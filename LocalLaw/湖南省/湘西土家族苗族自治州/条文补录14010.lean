import LocalLaw.DistrictRemit

/- 仅核对节选中列出的主体、角色和事项。明列地域时另查地域。
管辖、层级、简称和适用前提由外部核实，不由分工推断其他机关的权限。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.DistrictRemit

/- 《湘西土家族苗族自治州农村村民住房建设若干规定》
https://flk.npc.gov.cn/detail?id=ff80808175265dd401766a443da571eb
原文节选
第六条（节选）　村民委员会协助乡镇人民政府开展农村村民住房建设的管理监督和服务工作，
分工和事项分别核对
-/
def check_26d9d4c6c0ea_6 : Rule :=
  ⟨"村民委员会", "", .assist, none, "乡镇人民政府开展农村村民住房建设的管理监督和服务工作"⟩
theorem rule_26d9d4c6c0ea_6 (e : Evidence) :
    review check_26d9d4c6c0ea_6 e = .matched ↔ confirmed check_26d9d4c6c0ea_6 e :=
  matched_iff check_26d9d4c6c0ea_6 e
example : tests check_26d9d4c6c0ea_6 =
    [.matched, .outside, .pending, .otherOffice, .pending, .otherTask, .pending,
     .matched, .matched, .pending, .otherRole, .otherRole, .matched, .otherRole, .otherRole] := by rfl

end LocalLaw.Supplement

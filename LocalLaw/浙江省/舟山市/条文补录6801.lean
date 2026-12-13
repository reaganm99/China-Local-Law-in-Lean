import LocalLaw.DistrictRemit

/- 仅核对节选中列出的主体、角色和事项。明列地域时另查地域。
管辖、层级、简称和适用前提由外部核实，不由分工推断其他机关的权限。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.DistrictRemit

/- 《舟山市网格化服务管理条例》
https://flk.npc.gov.cn/detail?id=ff80818187c29b140187e577d9f15599
原文节选
第六条（节选）　村(居)民委员会协助乡镇人民政府、街道办事处开展网格化服务管理工作,发动和组织村(居)民共同参与网格化服务管理。
分工和事项分别核对
-/
def check_17ccaf099dbb_6 : Rule :=
  ⟨"村(居)民委员会", "", .assist, none, "乡镇人民政府、街道办事处开展网格化服务管理工作,发动和组织村(居)民共同参与网格化服务管理"⟩
theorem rule_17ccaf099dbb_6 (e : Evidence) :
    review check_17ccaf099dbb_6 e = .matched ↔ confirmed check_17ccaf099dbb_6 e :=
  matched_iff check_17ccaf099dbb_6 e
example : tests check_17ccaf099dbb_6 =
    [.matched, .outside, .pending, .otherOffice, .pending, .otherTask, .pending,
     .matched, .matched, .pending, .otherRole, .otherRole, .matched, .otherRole, .otherRole] := by rfl

end LocalLaw.Supplement

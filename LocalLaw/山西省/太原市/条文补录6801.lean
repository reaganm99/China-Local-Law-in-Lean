import LocalLaw.DistrictRemit

/- 仅核对节选中列出的主体、角色和事项。明列地域时另查地域。
管辖、层级、简称和适用前提由外部核实，不由分工推断其他机关的权限。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.DistrictRemit

/- 《太原市保护中小学教育环境办法》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612871e77e2ff4
原文节选
第五条（节选）　各级人民政府的教育行政部门主管中小学教育环境保护工作。
分工和事项分别核对
-/
def check_4a7065597de8_5 : Rule :=
  ⟨"各级人民政府的教育行政部门", "", .inCharge, none, "中小学教育环境保护工作"⟩
theorem rule_4a7065597de8_5 (e : Evidence) :
    review check_4a7065597de8_5 e = .matched ↔ confirmed check_4a7065597de8_5 e :=
  matched_iff check_4a7065597de8_5 e
example : tests check_4a7065597de8_5 =
    [.matched, .outside, .pending, .otherOffice, .pending, .otherTask, .pending,
     .matched, .matched, .pending, .otherRole, .matched, .otherRole, .otherRole, .otherRole] := by rfl

/- 《太原市养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff8080817321d5560173327c9b510e31
原文节选
第四十四条（节选）　城乡管理部门负责设摊占道经营犬只以及养犬人放任犬只在公共场所随意便溺等影响市容环境卫生行为的监督管理，
分工和事项分别核对
-/
def check_8d9d6755b5dc_44 : Rule :=
  ⟨"城乡管理部门", "", .responsible, none, "设摊占道经营犬只以及养犬人放任犬只在公共场所随意便溺等影响市容环境卫生行为的监督管理"⟩
theorem rule_8d9d6755b5dc_44 (e : Evidence) :
    review check_8d9d6755b5dc_44 e = .matched ↔ confirmed check_8d9d6755b5dc_44 e :=
  matched_iff check_8d9d6755b5dc_44 e
example : tests check_8d9d6755b5dc_44 =
    [.matched, .outside, .pending, .otherOffice, .pending, .otherTask, .pending,
     .matched, .matched, .pending, .matched, .otherRole, .otherRole, .otherRole, .otherRole] := by rfl

/- 《太原市户外广告设施设置管理办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161287094432eae
原文节选
第十条（节选）　县（市）规划行政部门组织编制本行政区域内的户外广告设施阵地规划，
分工和事项分别核对
-/
def check_ade98f2ce3fb_10 : Rule :=
  ⟨"县（市）规划行政部门", "", .organize, none, "编制本行政区域内的户外广告设施阵地规划"⟩
theorem rule_ade98f2ce3fb_10 (e : Evidence) :
    review check_ade98f2ce3fb_10 e = .matched ↔ confirmed check_ade98f2ce3fb_10 e :=
  matched_iff check_ade98f2ce3fb_10 e
example : tests check_ade98f2ce3fb_10 =
    [.matched, .outside, .pending, .otherOffice, .pending, .otherTask, .pending,
     .matched, .matched, .pending, .otherRole, .otherRole, .otherRole, .matched, .otherRole] := by rfl

/- 《太原市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=4028855b61cc679a0161cc7b57490095
原文节选
第五条（节选）　本市构建政府统一组织实施、各方协同配合、社会积极参与的工作机制，
分工和事项分别核对
-/
def check_d817394c7037_5 : Rule :=
  ⟨"本市构建政府", "统一", .organize, none, "实施、各方协同配合、社会积极参与的工作机制"⟩
theorem rule_d817394c7037_5 (e : Evidence) :
    review check_d817394c7037_5 e = .matched ↔ confirmed check_d817394c7037_5 e :=
  matched_iff check_d817394c7037_5 e
example : tests check_d817394c7037_5 =
    [.matched, .outside, .pending, .otherOffice, .pending, .otherTask, .pending,
     .matched, .matched, .pending, .otherRole, .otherRole, .otherRole, .matched, .otherRole] := by rfl

end LocalLaw.Supplement

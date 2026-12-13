import LocalLaw.DistrictRemit

/- 仅核对节选中列出的主体、角色和事项。明列地域时另查地域。
管辖、层级、简称和适用前提由外部核实，不由分工推断其他机关的权限。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.DistrictRemit

/- 《福州市全日制民办教育若干规定》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612805e9da4798
原文节选
第四条（节选）　市教育行政部门主管本市民办教育工作。
分工和事项分别核对
-/
def check_03b79c1e8901_4 : Rule :=
  ⟨"市教育行政部门", "", .inCharge, none, "本市民办教育工作"⟩
theorem rule_03b79c1e8901_4 (e : Evidence) :
    review check_03b79c1e8901_4 e = .matched ↔ confirmed check_03b79c1e8901_4 e :=
  matched_iff check_03b79c1e8901_4 e
example : tests check_03b79c1e8901_4 =
    [.matched, .outside, .pending, .otherOffice, .pending, .otherTask, .pending,
     .matched, .matched, .pending, .otherRole, .matched, .otherRole, .otherRole, .otherRole] := by rfl

/- 《福州市地下热水(温泉)管理办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127ecef872ca7
原文节选
第五条（节选）　市地质矿产部门负责温泉的普查勘探，
分工和事项分别核对
-/
def check_dd06532b5e90_5 : Rule :=
  ⟨"市地质矿产部门", "", .responsible, none, "温泉的普查勘探"⟩
theorem rule_dd06532b5e90_5 (e : Evidence) :
    review check_dd06532b5e90_5 e = .matched ↔ confirmed check_dd06532b5e90_5 e :=
  matched_iff check_dd06532b5e90_5 e
example : tests check_dd06532b5e90_5 =
    [.matched, .outside, .pending, .otherOffice, .pending, .otherTask, .pending,
     .matched, .matched, .pending, .matched, .otherRole, .otherRole, .otherRole, .otherRole] := by rfl

/- 《福州市城乡规划条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612802d94b4479
原文节选
第十四条（节选）　县（市）城乡规划主管部门组织编制县人民政府所在地镇或者县级市的控制性详细规划，
分工和事项分别核对
-/
def check_563a7d952d40_14 : Rule :=
  ⟨"县（市）城乡规划主管部门", "", .organize, none, "编制县人民政府所在地镇或者县级市的控制性详细规划"⟩
theorem rule_563a7d952d40_14 (e : Evidence) :
    review check_563a7d952d40_14 e = .matched ↔ confirmed check_563a7d952d40_14 e :=
  matched_iff check_563a7d952d40_14 e
example : tests check_563a7d952d40_14 =
    [.matched, .outside, .pending, .otherOffice, .pending, .otherTask, .pending,
     .matched, .matched, .pending, .otherRole, .otherRole, .otherRole, .matched, .otherRole] := by rfl

/- 《福州市除四害条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f9b7d03a77
原文节选
第十条（节选）　市容环境卫生行政主管部门负责垃圾处理场、转运站以及道路两侧和居民区的公共厕所、倒桶点等环境卫生设施的除四害工作，
分工和事项分别核对
-/
def check_d4bce5fd1a53_10 : Rule :=
  ⟨"市容环境卫生行政主管部门", "", .responsible, none, "垃圾处理场、转运站以及道路两侧和居民区的公共厕所、倒桶点等环境卫生设施的除四害工作"⟩
theorem rule_d4bce5fd1a53_10 (e : Evidence) :
    review check_d4bce5fd1a53_10 e = .matched ↔ confirmed check_d4bce5fd1a53_10 e :=
  matched_iff check_d4bce5fd1a53_10 e
example : tests check_d4bce5fd1a53_10 =
    [.matched, .outside, .pending, .otherOffice, .pending, .otherTask, .pending,
     .matched, .matched, .pending, .matched, .otherRole, .otherRole, .otherRole, .otherRole] := by rfl

end LocalLaw.Supplement

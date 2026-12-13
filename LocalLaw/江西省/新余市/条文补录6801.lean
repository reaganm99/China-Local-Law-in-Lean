import LocalLaw.DistrictRemit

/- 仅核对节选中列出的主体、角色和事项。明列地域时另查地域。
管辖、层级、简称和适用前提由外部核实，不由分工推断其他机关的权限。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.DistrictRemit

/- 《新余市畜禽养殖污染防治条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba64fa820601657accd0e90c89
原文节选
第六条（节选）　农业主管部门负责本行政区域内的畜禽养殖监督管理工作，
分工和明示地域核对
-/
def check_bbfb52fcf1b7_6 : Rule :=
  ⟨"农业主管部门", "", .responsible, (some "本行政区域内的"), "畜禽养殖监督管理工作"⟩
theorem rule_bbfb52fcf1b7_6 (e : Evidence) :
    review check_bbfb52fcf1b7_6 e = .matched ↔ confirmed check_bbfb52fcf1b7_6 e :=
  matched_iff check_bbfb52fcf1b7_6 e
example : tests check_bbfb52fcf1b7_6 =
    [.matched, .outside, .pending, .otherOffice, .pending, .otherTask, .pending,
     .outsideArea, .pending, .pending, .matched, .otherRole, .otherRole, .otherRole, .otherRole] := by rfl

/- 《新余市立法条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127efe4022fb3
原文节选
第六条（节选）　常务委员会法制工作机构负责编制立法规划项目库和拟订年度立法计划，
分工和事项分别核对
-/
def check_f74f5f7998ea_6 : Rule :=
  ⟨"常务委员会法制工作机构", "", .responsible, none, "编制立法规划项目库和拟订年度立法计划"⟩
theorem rule_f74f5f7998ea_6 (e : Evidence) :
    review check_f74f5f7998ea_6 e = .matched ↔ confirmed check_f74f5f7998ea_6 e :=
  matched_iff check_f74f5f7998ea_6 e
example : tests check_f74f5f7998ea_6 =
    [.matched, .outside, .pending, .otherOffice, .pending, .otherTask, .pending,
     .matched, .matched, .pending, .matched, .otherRole, .otherRole, .otherRole, .otherRole] := by rfl

end LocalLaw.Supplement

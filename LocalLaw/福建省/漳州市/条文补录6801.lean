import LocalLaw.DistrictRemit

/- 仅核对节选中列出的主体、角色和事项。明列地域时另查地域。
管辖、层级、简称和适用前提由外部核实，不由分工推断其他机关的权限。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.DistrictRemit

/- 《漳州市海绵城市建设管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760192b7157e942754
原文节选
第二十四条（节选）　海绵城市建设主管部门负责建立健全海绵城市设施运行维护的监督考核机制，
分工和事项分别核对
-/
def check_643663e2c9d1_24 : Rule :=
  ⟨"海绵城市建设主管部门", "", .responsible, none, "建立健全海绵城市设施运行维护的监督考核机制"⟩
theorem rule_643663e2c9d1_24 (e : Evidence) :
    review check_643663e2c9d1_24 e = .matched ↔ confirmed check_643663e2c9d1_24 e :=
  matched_iff check_643663e2c9d1_24 e
example : tests check_643663e2c9d1_24 =
    [.matched, .outside, .pending, .otherOffice, .pending, .otherTask, .pending,
     .matched, .matched, .pending, .matched, .otherRole, .otherRole, .otherRole, .otherRole] := by rfl

end LocalLaw.Supplement

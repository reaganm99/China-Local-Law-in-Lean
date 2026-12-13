import LocalLaw.DistrictRemit

/- 仅核对节选中列出的主体、角色和事项。明列地域时另查地域。
管辖、层级、简称和适用前提由外部核实，不由分工推断其他机关的权限。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.DistrictRemit

/- 《阜阳市饮用水水源保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a08551f7ab2e65
原文节选
第二十六条（节选）　市人民政府生态环境主管部门负责开展饮用水水源环境状况评估和环境监测，
分工和事项分别核对
-/
def check_52420e97313a_26 : Rule :=
  ⟨"市人民政府生态环境主管部门", "", .responsible, none, "开展饮用水水源环境状况评估和环境监测"⟩
theorem rule_52420e97313a_26 (e : Evidence) :
    review check_52420e97313a_26 e = .matched ↔ confirmed check_52420e97313a_26 e :=
  matched_iff check_52420e97313a_26 e
example : tests check_52420e97313a_26 =
    [.matched, .outside, .pending, .otherOffice, .pending, .otherTask, .pending,
     .matched, .matched, .pending, .matched, .otherRole, .otherRole, .otherRole, .otherRole] := by rfl

end LocalLaw.Supplement

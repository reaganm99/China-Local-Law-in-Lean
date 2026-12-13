import LocalLaw.DistrictRemit

/- 仅核对节选中列出的主体、角色和事项。明列地域时另查地域。
管辖、层级、简称和适用前提由外部核实，不由分工推断其他机关的权限。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.DistrictRemit

/- 《贺州市历史文化街区和历史建筑保护条例》
https://flk.npc.gov.cn/detail?id=ff8081817f420ac8017f531af52b6b8e
原文节选
第十条（节选）　市住房城乡建设主管部门负责建立、维护全市统一的历史文化街区和历史建筑保护信息平台，
分工和事项分别核对
-/
def check_cea88217bc4f_10 : Rule :=
  ⟨"市住房城乡建设主管部门", "", .responsible, none, "建立、维护全市统一的历史文化街区和历史建筑保护信息平台"⟩
theorem rule_cea88217bc4f_10 (e : Evidence) :
    review check_cea88217bc4f_10 e = .matched ↔ confirmed check_cea88217bc4f_10 e :=
  matched_iff check_cea88217bc4f_10 e
example : tests check_cea88217bc4f_10 =
    [.matched, .outside, .pending, .otherOffice, .pending, .otherTask, .pending,
     .matched, .matched, .pending, .matched, .otherRole, .otherRole, .otherRole, .otherRole] := by rfl

/- 《贺州市龟石水库饮用水水源保护规定》
https://flk.npc.gov.cn/detail?id=ff808181971b89730197bfed45be7b9f
原文节选
第十三条（节选）　龟石水库饮用水水源保护区和准保护区所在的乡镇人民政府协助做好生活污水收集管网和污水集中处理设施运营的相关工作。
分工和事项分别核对
-/
def check_9547c38a30c2_13 : Rule :=
  ⟨"龟石水库饮用水水源保护区和准保护区所在的乡镇人民政府", "", .assist, none, "做好生活污水收集管网和污水集中处理设施运营的相关工作"⟩
theorem rule_9547c38a30c2_13 (e : Evidence) :
    review check_9547c38a30c2_13 e = .matched ↔ confirmed check_9547c38a30c2_13 e :=
  matched_iff check_9547c38a30c2_13 e
example : tests check_9547c38a30c2_13 =
    [.matched, .outside, .pending, .otherOffice, .pending, .otherTask, .pending,
     .matched, .matched, .pending, .otherRole, .otherRole, .matched, .otherRole, .otherRole] := by rfl

end LocalLaw.Supplement

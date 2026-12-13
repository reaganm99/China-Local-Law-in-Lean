import LocalLaw.DistrictRemit

/- 仅核对节选中列出的主体、角色和事项。明列地域时另查地域。
管辖、层级、简称和适用前提由外部核实，不由分工推断其他机关的权限。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.DistrictRemit

/- 《陇南市养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff808181842c261c0184648202a1162d
原文节选
第九条（节选）　城市管理部门负责养犬登记和年审、犬只收容留检、禁养犬没收投送、犬只影响公共场所环境卫生的管理，
分工和事项分别核对
-/
def check_e400bf82e349_9 : Rule :=
  ⟨"城市管理部门", "", .responsible, none, "养犬登记和年审、犬只收容留检、禁养犬没收投送、犬只影响公共场所环境卫生的管理"⟩
theorem rule_e400bf82e349_9 (e : Evidence) :
    review check_e400bf82e349_9 e = .matched ↔ confirmed check_e400bf82e349_9 e :=
  matched_iff check_e400bf82e349_9 e
example : tests check_e400bf82e349_9 =
    [.matched, .outside, .pending, .otherOffice, .pending, .otherTask, .pending,
     .matched, .matched, .pending, .matched, .otherRole, .otherRole, .otherRole, .otherRole] := by rfl

/- 《陇南市养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff808181842c261c0184648202a1162d
原文节选
第十二条（节选）　市场监督管理部门负责犬只经营者的注册登记，
分工和事项分别核对
-/
def check_e400bf82e349_12 : Rule :=
  ⟨"市场监督管理部门", "", .responsible, none, "犬只经营者的注册登记"⟩
theorem rule_e400bf82e349_12 (e : Evidence) :
    review check_e400bf82e349_12 e = .matched ↔ confirmed check_e400bf82e349_12 e :=
  matched_iff check_e400bf82e349_12 e
example : tests check_e400bf82e349_12 =
    [.matched, .outside, .pending, .otherOffice, .pending, .otherTask, .pending,
     .matched, .matched, .pending, .matched, .otherRole, .otherRole, .otherRole, .otherRole] := by rfl

end LocalLaw.Supplement

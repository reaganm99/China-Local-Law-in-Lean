import LocalLaw.DistrictRemit

/- 仅核对节选中列出的主体、角色和事项。明列地域时另查地域。
管辖、层级、简称和适用前提由外部核实，不由分工推断其他机关的权限。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.DistrictRemit

/- 《沧州市城市建筑垃圾管理条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d4301756e17372f3f26
原文节选
第五条（节选）　城市管理行政主管部门负责建筑垃圾处置的监督管理工作，
分工和事项分别核对
-/
def check_449bf207f876_5 : Rule :=
  ⟨"城市管理行政主管部门", "", .responsible, none, "建筑垃圾处置的监督管理工作"⟩
theorem rule_449bf207f876_5 (e : Evidence) :
    review check_449bf207f876_5 e = .matched ↔ confirmed check_449bf207f876_5 e :=
  matched_iff check_449bf207f876_5 e
example : tests check_449bf207f876_5 =
    [.matched, .outside, .pending, .otherOffice, .pending, .otherTask, .pending,
     .matched, .matched, .pending, .matched, .otherRole, .otherRole, .otherRole, .otherRole] := by rfl

/- 《沧州市大气污染防治若干规定》
https://flk.npc.gov.cn/detail?id=ff80808177e75f8801790768f06c5fc0
原文节选
第四条（节选）　县级生态环境执法机构负责监督检查所辖区域内生态环境保护法律法规执行情况，
分工和事项分别核对
-/
def check_c1b8c3268ce2_4 : Rule :=
  ⟨"县级生态环境执法机构", "", .responsible, none, "监督检查所辖区域内生态环境保护法律法规执行情况"⟩
theorem rule_c1b8c3268ce2_4 (e : Evidence) :
    review check_c1b8c3268ce2_4 e = .matched ↔ confirmed check_c1b8c3268ce2_4 e :=
  matched_iff check_c1b8c3268ce2_4 e
example : tests check_c1b8c3268ce2_4 =
    [.matched, .outside, .pending, .otherOffice, .pending, .otherTask, .pending,
     .matched, .matched, .pending, .matched, .otherRole, .otherRole, .otherRole, .otherRole] := by rfl

end LocalLaw.Supplement

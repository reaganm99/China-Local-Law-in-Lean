import LocalLaw.DistrictRemit

/- 仅核对节选中列出的主体、角色和事项。明列地域时另查地域。
管辖、层级、简称和适用前提由外部核实，不由分工推断其他机关的权限。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.DistrictRemit

/- 《唐山市12345政务服务便民热线条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72c4f019a04a598856185
原文节选
第十二条（节选）　市12345热线工作机构统一组织受理诉求，
分工和事项分别核对
-/
def check_1880feb9a82f_12 : Rule :=
  ⟨"市12345热线工作机构", "统一", .organize, none, "受理诉求"⟩
theorem rule_1880feb9a82f_12 (e : Evidence) :
    review check_1880feb9a82f_12 e = .matched ↔ confirmed check_1880feb9a82f_12 e :=
  matched_iff check_1880feb9a82f_12 e
example : tests check_1880feb9a82f_12 =
    [.matched, .outside, .pending, .otherOffice, .pending, .otherTask, .pending,
     .matched, .matched, .pending, .otherRole, .otherRole, .otherRole, .matched, .otherRole] := by rfl

/- 《清东陵保护管理办法》
https://flk.npc.gov.cn/detail?id=ff8081819aedd494019b024eff1a130c
原文节选
第八条（节选）　唐山清东陵保护区管理委员会负责组织编制清东陵文物保护规划，
分工和事项分别核对
-/
def check_6b15441ca0f6_8 : Rule :=
  ⟨"唐山清东陵保护区管理委员会", "", .responsible, none, "组织编制清东陵文物保护规划"⟩
theorem rule_6b15441ca0f6_8 (e : Evidence) :
    review check_6b15441ca0f6_8 e = .matched ↔ confirmed check_6b15441ca0f6_8 e :=
  matched_iff check_6b15441ca0f6_8 e
example : tests check_6b15441ca0f6_8 =
    [.matched, .outside, .pending, .otherOffice, .pending, .otherTask, .pending,
     .matched, .matched, .pending, .matched, .otherRole, .otherRole, .otherRole, .otherRole] := by rfl

end LocalLaw.Supplement

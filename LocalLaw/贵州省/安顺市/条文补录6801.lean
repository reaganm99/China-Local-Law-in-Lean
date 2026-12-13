import LocalLaw.DistrictRemit

/- 仅核对节选中列出的主体、角色和事项。明列地域时另查地域。
管辖、层级、简称和适用前提由外部核实，不由分工推断其他机关的权限。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.DistrictRemit

/- 《安顺市一流旅游城市建设促进条例》
https://flk.npc.gov.cn/detail?id=ff80818198a7ecd401990977674e5469
原文节选
第三十九条（节选）　旅游主管部门组织实施旅游国际标准、国家标准和地方标准，
分工和事项分别核对
-/
def check_285f6b16bec4_39 : Rule :=
  ⟨"旅游主管部门", "", .organize, none, "实施旅游国际标准、国家标准和地方标准"⟩
theorem rule_285f6b16bec4_39 (e : Evidence) :
    review check_285f6b16bec4_39 e = .matched ↔ confirmed check_285f6b16bec4_39 e :=
  matched_iff check_285f6b16bec4_39 e
example : tests check_285f6b16bec4_39 =
    [.matched, .outside, .pending, .otherOffice, .pending, .otherTask, .pending,
     .matched, .matched, .pending, .otherRole, .otherRole, .otherRole, .matched, .otherRole] := by rfl

/- 《安顺市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a060e2c46773f2
原文节选
第七条（节选）　县级以上精神文明建设工作指导机构负责本辖区文明行为促进工作的指导、协调、督促、检查和考评。
分工和事项分别核对
-/
def check_edc6d03ca419_7 : Rule :=
  ⟨"县级以上精神文明建设工作指导机构", "", .responsible, none, "本辖区文明行为促进工作的指导、协调、督促、检查和考评"⟩
theorem rule_edc6d03ca419_7 (e : Evidence) :
    review check_edc6d03ca419_7 e = .matched ↔ confirmed check_edc6d03ca419_7 e :=
  matched_iff check_edc6d03ca419_7 e
example : tests check_edc6d03ca419_7 =
    [.matched, .outside, .pending, .otherOffice, .pending, .otherTask, .pending,
     .matched, .matched, .pending, .matched, .otherRole, .otherRole, .otherRole, .otherRole] := by rfl

end LocalLaw.Supplement

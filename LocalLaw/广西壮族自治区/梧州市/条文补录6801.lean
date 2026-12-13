import LocalLaw.DistrictRemit

/- 仅核对节选中列出的主体、角色和事项。明列地域时另查地域。
管辖、层级、简称和适用前提由外部核实，不由分工推断其他机关的权限。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.DistrictRemit

/- 《梧州市六堡茶文化保护条例》
https://flk.npc.gov.cn/detail?id=ff8081817dfa1225017dfb105db0051f
原文节选
第四条（节选）　村（居）民委员会协助开展六堡茶文化的保护、传承、发展和利用工作。
分工和事项分别核对
-/
def check_679791455ea8_4 : Rule :=
  ⟨"村（居）民委员会", "", .assist, none, "开展六堡茶文化的保护、传承、发展和利用工作"⟩
theorem rule_679791455ea8_4 (e : Evidence) :
    review check_679791455ea8_4 e = .matched ↔ confirmed check_679791455ea8_4 e :=
  matched_iff check_679791455ea8_4 e
example : tests check_679791455ea8_4 =
    [.matched, .outside, .pending, .otherOffice, .pending, .otherTask, .pending,
     .matched, .matched, .pending, .otherRole, .otherRole, .matched, .otherRole, .otherRole] := by rfl

/- 《梧州市六堡茶文化保护条例》
https://flk.npc.gov.cn/detail?id=ff8081817dfa1225017dfb105db0051f
原文节选
第二十五条（节选）　文化主管部门负责六堡茶非物质文化遗产代表性传承人的申报、认定工作，
分工和事项分别核对
-/
def check_679791455ea8_25 : Rule :=
  ⟨"文化主管部门", "", .responsible, none, "六堡茶非物质文化遗产代表性传承人的申报、认定工作"⟩
theorem rule_679791455ea8_25 (e : Evidence) :
    review check_679791455ea8_25 e = .matched ↔ confirmed check_679791455ea8_25 e :=
  matched_iff check_679791455ea8_25 e
example : tests check_679791455ea8_25 =
    [.matched, .outside, .pending, .otherOffice, .pending, .otherTask, .pending,
     .matched, .matched, .pending, .matched, .otherRole, .otherRole, .otherRole, .otherRole] := by rfl

end LocalLaw.Supplement

import LocalLaw.DistrictRemit

/- 仅核对节选中列出的主体、角色和事项。明列地域时另查地域。
管辖、层级、简称和适用前提由外部核实，不由分工推断其他机关的权限。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.DistrictRemit

/- 《雅安市农村生活垃圾分类处理若干规定》
https://flk.npc.gov.cn/detail?id=ff808181a144173201a1570360aa4b8a
原文节选
第十一条（节选）　村（居）民委员会负责垃圾清运员的日常管理，
分工和事项分别核对
-/
def check_e2921eecb814_11 : Rule :=
  ⟨"村（居）民委员会", "", .responsible, none, "垃圾清运员的日常管理"⟩
theorem rule_e2921eecb814_11 (e : Evidence) :
    review check_e2921eecb814_11 e = .matched ↔ confirmed check_e2921eecb814_11 e :=
  matched_iff check_e2921eecb814_11 e
example : tests check_e2921eecb814_11 =
    [.matched, .outside, .pending, .otherOffice, .pending, .otherTask, .pending,
     .matched, .matched, .pending, .matched, .otherRole, .otherRole, .otherRole, .otherRole] := by rfl

/- 《雅安市新村聚居点管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282e90f271f8
原文节选
第六条（节选）　村民委员会协助乡镇人民政府开展新村聚居点管理工作，
分工和事项分别核对
-/
def check_4242d7f52e37_6 : Rule :=
  ⟨"村民委员会", "", .assist, none, "乡镇人民政府开展新村聚居点管理工作"⟩
theorem rule_4242d7f52e37_6 (e : Evidence) :
    review check_4242d7f52e37_6 e = .matched ↔ confirmed check_4242d7f52e37_6 e :=
  matched_iff check_4242d7f52e37_6 e
example : tests check_4242d7f52e37_6 =
    [.matched, .outside, .pending, .otherOffice, .pending, .otherTask, .pending,
     .matched, .matched, .pending, .otherRole, .otherRole, .matched, .otherRole, .otherRole] := by rfl

/- 《雅安市村级河（湖）长制条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96c128b4c016e01dca9d95393
原文节选
第五条（节选）　乡级河长制办公室具体负责村级河（湖）长管理、报告事项的协调处理等日常工作。
分工和事项分别核对
-/
def check_8ed7f38ad01a_5 : Rule :=
  ⟨"乡级河长制办公室", "具体", .responsible, none, "村级河（湖）长管理、报告事项的协调处理等日常工作"⟩
theorem rule_8ed7f38ad01a_5 (e : Evidence) :
    review check_8ed7f38ad01a_5 e = .matched ↔ confirmed check_8ed7f38ad01a_5 e :=
  matched_iff check_8ed7f38ad01a_5 e
example : tests check_8ed7f38ad01a_5 =
    [.matched, .outside, .pending, .otherOffice, .pending, .otherTask, .pending,
     .matched, .matched, .pending, .matched, .otherRole, .otherRole, .otherRole, .otherRole] := by rfl

end LocalLaw.Supplement

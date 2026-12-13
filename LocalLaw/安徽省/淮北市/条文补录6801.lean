import LocalLaw.DistrictRemit

/- 仅核对节选中列出的主体、角色和事项。明列地域时另查地域。
管辖、层级、简称和适用前提由外部核实，不由分工推断其他机关的权限。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.DistrictRemit

/- 《淮北市淮海战役红色资源保护条例》
https://flk.npc.gov.cn/detail?id=ff80818194a5cf290194da0d44ac46fd
原文节选
第六条（节选）　联席会议负责统筹、指导、协调、推动淮海战役红色资源保护和传承工作，
分工和事项分别核对
-/
def check_d47625cdd606_6 : Rule :=
  ⟨"联席会议", "", .responsible, none, "统筹、指导、协调、推动淮海战役红色资源保护和传承工作"⟩
theorem rule_d47625cdd606_6 (e : Evidence) :
    review check_d47625cdd606_6 e = .matched ↔ confirmed check_d47625cdd606_6 e :=
  matched_iff check_d47625cdd606_6 e
example : tests check_d47625cdd606_6 =
    [.matched, .outside, .pending, .otherOffice, .pending, .otherTask, .pending,
     .matched, .matched, .pending, .matched, .otherRole, .otherRole, .otherRole, .otherRole] := by rfl

/- 《淮北市电梯安全条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba65c68cf70167e306af0b451c
原文节选
第二十三条（节选）　使用单位负责落实电梯的日常运行、维护保养、检验检测、一般修理等费用。
分工和事项分别核对
-/
def check_daae9d32e122_23 : Rule :=
  ⟨"使用单位", "", .responsible, none, "落实电梯的日常运行、维护保养、检验检测、一般修理等费用"⟩
theorem rule_daae9d32e122_23 (e : Evidence) :
    review check_daae9d32e122_23 e = .matched ↔ confirmed check_daae9d32e122_23 e :=
  matched_iff check_daae9d32e122_23 e
example : tests check_daae9d32e122_23 =
    [.matched, .outside, .pending, .otherOffice, .pending, .otherTask, .pending,
     .matched, .matched, .pending, .matched, .otherRole, .otherRole, .otherRole, .otherRole] := by rfl

/- 《淮北市绿化条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128221e6763fe
原文节选
第二十条（节选）　村民委员会组织村民开展农村绿化建设，
分工和事项分别核对
-/
def check_846c0842bf23_20 : Rule :=
  ⟨"村民委员会", "", .organize, none, "村民开展农村绿化建设"⟩
theorem rule_846c0842bf23_20 (e : Evidence) :
    review check_846c0842bf23_20 e = .matched ↔ confirmed check_846c0842bf23_20 e :=
  matched_iff check_846c0842bf23_20 e
example : tests check_846c0842bf23_20 =
    [.matched, .outside, .pending, .otherOffice, .pending, .otherTask, .pending,
     .matched, .matched, .pending, .otherRole, .otherRole, .otherRole, .matched, .otherRole] := by rfl

end LocalLaw.Supplement

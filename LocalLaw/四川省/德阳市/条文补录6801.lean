import LocalLaw.DistrictRemit

/- 仅核对节选中列出的主体、角色和事项。明列地域时另查地域。
管辖、层级、简称和适用前提由外部核实，不由分工推断其他机关的权限。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.DistrictRemit

/- 《德阳市城市管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a0424d76ff5257
原文节选
第五条（节选）　居（村）民委员会协助乡（镇）人民政府、街道办事处动员社区成员参与城市管理，
分工和事项分别核对
-/
def check_44fc5c5e9d0f_5 : Rule :=
  ⟨"居（村）民委员会", "", .assist, none, "乡（镇）人民政府、街道办事处动员社区成员参与城市管理"⟩
theorem rule_44fc5c5e9d0f_5 (e : Evidence) :
    review check_44fc5c5e9d0f_5 e = .matched ↔ confirmed check_44fc5c5e9d0f_5 e :=
  matched_iff check_44fc5c5e9d0f_5 e
example : tests check_44fc5c5e9d0f_5 =
    [.matched, .outside, .pending, .otherOffice, .pending, .otherTask, .pending,
     .matched, .matched, .pending, .otherRole, .otherRole, .matched, .otherRole, .otherRole] := by rfl

/- 《德阳市大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff808181a0bc9b0a01a13e79250e3a48
原文节选
第十三条（节选）　城市管理部门负责依法确定的城市化管理区域内餐饮服务业油烟污染执法工作，
分工和事项分别核对
-/
def check_2f28138581ab_13 : Rule :=
  ⟨"城市管理部门", "", .responsible, none, "依法确定的城市化管理区域内餐饮服务业油烟污染执法工作"⟩
theorem rule_2f28138581ab_13 (e : Evidence) :
    review check_2f28138581ab_13 e = .matched ↔ confirmed check_2f28138581ab_13 e :=
  matched_iff check_2f28138581ab_13 e
example : tests check_2f28138581ab_13 =
    [.matched, .outside, .pending, .otherOffice, .pending, .otherTask, .pending,
     .matched, .matched, .pending, .matched, .otherRole, .otherRole, .otherRole, .otherRole] := by rfl

end LocalLaw.Supplement

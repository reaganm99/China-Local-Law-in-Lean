import LocalLaw.DistrictRemit

/- 仅核对节选中列出的主体、角色和事项。明列地域时另查地域。
管辖、层级、简称和适用前提由外部核实，不由分工推断其他机关的权限。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.DistrictRemit

/- 《清远市城乡建筑垃圾管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f1276019444e259f87668
原文节选
第五条（节选）　村（居）民委员会协助乡镇人民政府、街道办事处以及有关主管部门做好城乡建筑垃圾管理的相关工作，
分工和事项分别核对
-/
def check_2fe13f818a82_5 : Rule :=
  ⟨"村（居）民委员会", "", .assist, none, "乡镇人民政府、街道办事处以及有关主管部门做好城乡建筑垃圾管理的相关工作"⟩
theorem rule_2fe13f818a82_5 (e : Evidence) :
    review check_2fe13f818a82_5 e = .matched ↔ confirmed check_2fe13f818a82_5 e :=
  matched_iff check_2fe13f818a82_5 e
example : tests check_2fe13f818a82_5 =
    [.matched, .outside, .pending, .otherOffice, .pending, .otherTask, .pending,
     .matched, .matched, .pending, .otherRole, .otherRole, .matched, .otherRole, .otherRole] := by rfl

/- 《清远市城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb6a291f86016be020481b3222
原文节选
第四十一条（节选）　市容和环境卫生行政主管部门具体负责水域市容环境卫生和水域垃圾的清捞、收集、运输等活动的监督管理。
分工和事项分别核对
-/
def check_e48ce5b602c7_41 : Rule :=
  ⟨"市容和环境卫生行政主管部门", "具体", .responsible, none, "水域市容环境卫生和水域垃圾的清捞、收集、运输等活动的监督管理"⟩
theorem rule_e48ce5b602c7_41 (e : Evidence) :
    review check_e48ce5b602c7_41 e = .matched ↔ confirmed check_e48ce5b602c7_41 e :=
  matched_iff check_e48ce5b602c7_41 e
example : tests check_e48ce5b602c7_41 =
    [.matched, .outside, .pending, .otherOffice, .pending, .otherTask, .pending,
     .matched, .matched, .pending, .matched, .otherRole, .otherRole, .otherRole, .otherRole] := by rfl

/- 《清远市村庄规划建设管理条例》
https://flk.npc.gov.cn/detail?id=ff808081736ba74201740af5a89a5331
原文节选
第六条（节选）　村民委员会协助乡镇人民政府做好村庄规划和建设的管理工作，
分工和事项分别核对
-/
def check_410b59294965_6 : Rule :=
  ⟨"村民委员会", "", .assist, none, "乡镇人民政府做好村庄规划和建设的管理工作"⟩
theorem rule_410b59294965_6 (e : Evidence) :
    review check_410b59294965_6 e = .matched ↔ confirmed check_410b59294965_6 e :=
  matched_iff check_410b59294965_6 e
example : tests check_410b59294965_6 =
    [.matched, .outside, .pending, .otherOffice, .pending, .otherTask, .pending,
     .matched, .matched, .pending, .otherRole, .otherRole, .matched, .otherRole, .otherRole] := by rfl

/- 《清远市饮用水源水质保护条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb6a291f86016be01b560d3210
原文节选
第二十七条（节选）　生态环境主管部门负责饮用水源保护区的水质监测工作，
分工和事项分别核对
-/
def check_7cddae4f5473_27 : Rule :=
  ⟨"生态环境主管部门", "", .responsible, none, "饮用水源保护区的水质监测工作"⟩
theorem rule_7cddae4f5473_27 (e : Evidence) :
    review check_7cddae4f5473_27 e = .matched ↔ confirmed check_7cddae4f5473_27 e :=
  matched_iff check_7cddae4f5473_27 e
example : tests check_7cddae4f5473_27 =
    [.matched, .outside, .pending, .otherOffice, .pending, .otherTask, .pending,
     .matched, .matched, .pending, .matched, .otherRole, .otherRole, .otherRole, .otherRole] := by rfl

end LocalLaw.Supplement

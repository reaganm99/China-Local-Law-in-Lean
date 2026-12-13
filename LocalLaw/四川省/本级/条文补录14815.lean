import LocalLaw.DistrictRemit

/- 仅核对节选中列出的主体、角色和事项。明列地域时另查地域。
管辖、层级、简称和适用前提由外部核实，不由分工推断其他机关的权限。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.DistrictRemit

/- 《四川省城乡规划条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128253d586799
原文节选
第九条（节选）　县以上地方人民政府城乡规划委员会承担城乡规划重大事项的审议和论证工作。
分工和事项分别核对
-/
def check_8797dac80494_9 : Rule :=
  ⟨"县以上地方人民政府城乡规划委员会", "", .undertake, none, "城乡规划重大事项的审议和论证工作"⟩
theorem rule_8797dac80494_9 (e : Evidence) :
    review check_8797dac80494_9 e = .matched ↔ confirmed check_8797dac80494_9 e :=
  matched_iff check_8797dac80494_9 e
example : tests check_8797dac80494_9 =
    [.matched, .outside, .pending, .otherOffice, .pending, .otherTask, .pending,
     .matched, .matched, .pending, .otherRole, .otherRole, .otherRole, .otherRole, .matched] := by rfl

/- 《四川省邮政条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760194070036d6353a
原文节选
第三条（节选）　邮政管理部门负责本行政区域内的邮政普遍服务和邮政市场的监督管理工作，
分工和明示地域核对
-/
def check_128215ca4c03_3 : Rule :=
  ⟨"邮政管理部门", "", .responsible, (some "本行政区域内的"), "邮政普遍服务和邮政市场的监督管理工作"⟩
theorem rule_128215ca4c03_3 (e : Evidence) :
    review check_128215ca4c03_3 e = .matched ↔ confirmed check_128215ca4c03_3 e :=
  matched_iff check_128215ca4c03_3 e
example : tests check_128215ca4c03_3 =
    [.matched, .outside, .pending, .otherOffice, .pending, .otherTask, .pending,
     .outsideArea, .pending, .pending, .matched, .otherRole, .otherRole, .otherRole, .otherRole] := by rfl

end LocalLaw.Supplement

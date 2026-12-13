import LocalLaw.DistrictRemit

/- 仅核对节选中列出的主体、角色和事项。明列地域时另查地域。
管辖、层级、简称和适用前提由外部核实，不由分工推断其他机关的权限。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.DistrictRemit

/- 《金昌市养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601932edad6d4682d
原文节选
第十条（节选）　市场监管部门负责犬只经营者的注册登记，
分工和事项分别核对
-/
def check_2f4a81e183ee_10 : Rule :=
  ⟨"市场监管部门", "", .responsible, none, "犬只经营者的注册登记"⟩
theorem rule_2f4a81e183ee_10 (e : Evidence) :
    review check_2f4a81e183ee_10 e = .matched ↔ confirmed check_2f4a81e183ee_10 e :=
  matched_iff check_2f4a81e183ee_10 e
example : tests check_2f4a81e183ee_10 =
    [.matched, .outside, .pending, .otherOffice, .pending, .otherTask, .pending,
     .matched, .matched, .pending, .matched, .otherRole, .otherRole, .otherRole, .otherRole] := by rfl

/- 《金昌市城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817fd9834101804eca0b176d2c
原文节选
第六条（节选）　建制镇所在地村民委员会协助镇人民政府、居民委员会协助街道办事处开展城市市容和环境卫生工作，
分工和事项分别核对
-/
def check_70b5883bd33c_6 : Rule :=
  ⟨"建制镇所在地村民委员会", "", .assist, none, "镇人民政府、居民委员会协助街道办事处开展城市市容和环境卫生工作"⟩
theorem rule_70b5883bd33c_6 (e : Evidence) :
    review check_70b5883bd33c_6 e = .matched ↔ confirmed check_70b5883bd33c_6 e :=
  matched_iff check_70b5883bd33c_6 e
example : tests check_70b5883bd33c_6 =
    [.matched, .outside, .pending, .otherOffice, .pending, .otherTask, .pending,
     .matched, .matched, .pending, .otherRole, .otherRole, .matched, .otherRole, .otherRole] := by rfl

/- 《金昌市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72aa4019a7c03b77c31bf
原文节选
第五条（节选）　村（居）民委员会协助乡（镇）人民政府或者街道办事处开展与物业服务管理相关的工作。
分工和事项分别核对
-/
def check_376494846322_5 : Rule :=
  ⟨"村（居）民委员会", "", .assist, none, "乡（镇）人民政府或者街道办事处开展与物业服务管理相关的工作"⟩
theorem rule_376494846322_5 (e : Evidence) :
    review check_376494846322_5 e = .matched ↔ confirmed check_376494846322_5 e :=
  matched_iff check_376494846322_5 e
example : tests check_376494846322_5 =
    [.matched, .outside, .pending, .otherOffice, .pending, .otherTask, .pending,
     .matched, .matched, .pending, .otherRole, .otherRole, .matched, .otherRole, .otherRole] := by rfl

end LocalLaw.Supplement

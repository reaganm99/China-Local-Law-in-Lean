import LocalLaw.DistrictRemit

/- 仅核对节选中列出的主体、角色和事项。明列地域时另查地域。
管辖、层级、简称和适用前提由外部核实，不由分工推断其他机关的权限。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.DistrictRemit

/- 《包头市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff808181907350630190915f2479754c
原文节选
第九条（节选）　常务委员会法制工作机构负责编制立法规划、拟订立法计划的具体工作，
分工和事项分别核对
-/
def check_3cb1c0258161_9 : Rule :=
  ⟨"常务委员会法制工作机构", "", .responsible, none, "编制立法规划、拟订立法计划的具体工作"⟩
theorem rule_3cb1c0258161_9 (e : Evidence) :
    review check_3cb1c0258161_9 e = .matched ↔ confirmed check_3cb1c0258161_9 e :=
  matched_iff check_3cb1c0258161_9 e
example : tests check_3cb1c0258161_9 =
    [.matched, .outside, .pending, .otherOffice, .pending, .otherTask, .pending,
     .matched, .matched, .pending, .matched, .otherRole, .otherRole, .otherRole, .otherRole] := by rfl

/- 《包头市供水条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a056db4adc76bf
原文节选
第六条（节选）　市人民政府供水主管部门负责全市的供水监督管理工作，
分工和明示地域核对
-/
def check_dd076b7da067_6 : Rule :=
  ⟨"市人民政府供水主管部门", "", .responsible, (some "全市的"), "供水监督管理工作"⟩
theorem rule_dd076b7da067_6 (e : Evidence) :
    review check_dd076b7da067_6 e = .matched ↔ confirmed check_dd076b7da067_6 e :=
  matched_iff check_dd076b7da067_6 e
example : tests check_dd076b7da067_6 =
    [.matched, .outside, .pending, .otherOffice, .pending, .otherTask, .pending,
     .outsideArea, .pending, .pending, .matched, .otherRole, .otherRole, .otherRole, .otherRole] := by rfl

/- 《包头市城市更新条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b44c019ed9766b4d4e4d
原文节选
第四条（节选）　旗县区人民政府具体负责本行政区域内的城市更新工作。
分工和明示地域核对
-/
def check_ece0151f5db6_4 : Rule :=
  ⟨"旗县区人民政府", "具体", .responsible, (some "本行政区域内的"), "城市更新工作"⟩
theorem rule_ece0151f5db6_4 (e : Evidence) :
    review check_ece0151f5db6_4 e = .matched ↔ confirmed check_ece0151f5db6_4 e :=
  matched_iff check_ece0151f5db6_4 e
example : tests check_ece0151f5db6_4 =
    [.matched, .outside, .pending, .otherOffice, .pending, .otherTask, .pending,
     .outsideArea, .pending, .pending, .matched, .otherRole, .otherRole, .otherRole, .otherRole] := by rfl

/- 《包头市永久基本农田保护条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96c128b4c016cbd7f85ad1097
原文节选
第四条（节选）　嘎查村民委员会协助做好所在嘎查村的永久基本农田保护工作。
分工和事项分别核对
-/
def check_e86f86c458f6_4 : Rule :=
  ⟨"嘎查村民委员会", "", .assist, none, "做好所在嘎查村的永久基本农田保护工作"⟩
theorem rule_e86f86c458f6_4 (e : Evidence) :
    review check_e86f86c458f6_4 e = .matched ↔ confirmed check_e86f86c458f6_4 e :=
  matched_iff check_e86f86c458f6_4 e
example : tests check_e86f86c458f6_4 =
    [.matched, .outside, .pending, .otherOffice, .pending, .otherTask, .pending,
     .matched, .matched, .pending, .otherRole, .otherRole, .matched, .otherRole, .otherRole] := by rfl

/- 《包头市老年人权益保障条例》
https://flk.npc.gov.cn/detail?id=ff80818198a7eafa0198cbbdc4bb4360
原文节选
第六条（节选）　市和旗县区人民政府负责老龄工作的机构，
分工和事项分别核对
-/
def check_a54a85d9a01c_6 : Rule :=
  ⟨"市和旗县区人民政府", "", .responsible, none, "老龄工作的机构"⟩
theorem rule_a54a85d9a01c_6 (e : Evidence) :
    review check_a54a85d9a01c_6 e = .matched ↔ confirmed check_a54a85d9a01c_6 e :=
  matched_iff check_a54a85d9a01c_6 e
example : tests check_a54a85d9a01c_6 =
    [.matched, .outside, .pending, .otherOffice, .pending, .otherTask, .pending,
     .matched, .matched, .pending, .matched, .otherRole, .otherRole, .otherRole, .otherRole] := by rfl

end LocalLaw.Supplement

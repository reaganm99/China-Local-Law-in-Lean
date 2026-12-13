import LocalLaw.DistrictRemit

/- 仅核对节选中列出的主体、角色和事项。明列地域时另查地域。
管辖、层级、简称和适用前提由外部核实，不由分工推断其他机关的权限。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.DistrictRemit

/- 《成都市《中华人民共和国渔业法》实施办法》
https://flk.npc.gov.cn/detail?id=ff808181a0bc9b0a01a13e5c7c6c381b
原文节选
第五条（节选）　市人民政府渔业行政主管部门主管全市的渔业工作；
分工和明示地域核对
-/
def check_10943c2a2fd2_5 : Rule :=
  ⟨"市人民政府渔业行政主管部门", "", .inCharge, (some "全市的"), "渔业工作"⟩
theorem rule_10943c2a2fd2_5 (e : Evidence) :
    review check_10943c2a2fd2_5 e = .matched ↔ confirmed check_10943c2a2fd2_5 e :=
  matched_iff check_10943c2a2fd2_5 e
example : tests check_10943c2a2fd2_5 =
    [.matched, .outside, .pending, .otherOffice, .pending, .otherTask, .pending,
     .outsideArea, .pending, .pending, .otherRole, .matched, .otherRole, .otherRole, .otherRole] := by rfl

/- 《成都市人民代表大会常务委员会任免国家机关工作人员条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24da9e018ca3eb1f48530e
原文节选
第三十五条（节选）　市人大常委会人事代表工作委员会负责承办国家机关工作人员任免的具体工作。
分工和事项分别核对
-/
def check_fd803b1c39d5_35 : Rule :=
  ⟨"市人大常委会人事代表工作委员会", "", .responsible, none, "承办国家机关工作人员任免的具体工作"⟩
theorem rule_fd803b1c39d5_35 (e : Evidence) :
    review check_fd803b1c39d5_35 e = .matched ↔ confirmed check_fd803b1c39d5_35 e :=
  matched_iff check_fd803b1c39d5_35 e
example : tests check_fd803b1c39d5_35 =
    [.matched, .outside, .pending, .otherOffice, .pending, .otherTask, .pending,
     .matched, .matched, .pending, .matched, .otherRole, .otherRole, .otherRole, .otherRole] := by rfl

/- 《成都市住房租赁条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b493019ed9d137ae2a0e
原文节选
第六条（节选）　居（村）民委员会依法协助做好住房租赁管理相关工作，
分工和事项分别核对
-/
def check_5fd4f1b8ea7f_6 : Rule :=
  ⟨"居（村）民委员会", "依法", .assist, none, "做好住房租赁管理相关工作"⟩
theorem rule_5fd4f1b8ea7f_6 (e : Evidence) :
    review check_5fd4f1b8ea7f_6 e = .matched ↔ confirmed check_5fd4f1b8ea7f_6 e :=
  matched_iff check_5fd4f1b8ea7f_6 e
example : tests check_5fd4f1b8ea7f_6 =
    [.matched, .outside, .pending, .otherOffice, .pending, .otherTask, .pending,
     .matched, .matched, .pending, .otherRole, .otherRole, .matched, .otherRole, .otherRole] := by rfl

/- 《成都市城市轨道交通管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24e05b018ca3f8f1456a9c
原文节选
第十五条（节选）　市住建主管部门负责组织编制城市轨道交通建设规划，
分工和事项分别核对
-/
def check_41d7b33bcc53_15 : Rule :=
  ⟨"市住建主管部门", "", .responsible, none, "组织编制城市轨道交通建设规划"⟩
theorem rule_41d7b33bcc53_15 (e : Evidence) :
    review check_41d7b33bcc53_15 e = .matched ↔ confirmed check_41d7b33bcc53_15 e :=
  matched_iff check_41d7b33bcc53_15 e
example : tests check_41d7b33bcc53_15 =
    [.matched, .outside, .pending, .otherOffice, .pending, .otherTask, .pending,
     .matched, .matched, .pending, .matched, .otherRole, .otherRole, .otherRole, .otherRole] := by rfl

/- 《成都市妇女权益保障条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612821d39d63a8
原文节选
第四条（节选）　市和区（市）县人民政府妇女儿童工作委员会负责组织、指导、协调、督促有关部门做好妇女权益的保障工作，
分工和事项分别核对
-/
def check_02a158a1f9fd_4 : Rule :=
  ⟨"市和区（市）县人民政府妇女儿童工作委员会", "", .responsible, none, "组织、指导、协调、督促有关部门做好妇女权益的保障工作"⟩
theorem rule_02a158a1f9fd_4 (e : Evidence) :
    review check_02a158a1f9fd_4 e = .matched ↔ confirmed check_02a158a1f9fd_4 e :=
  matched_iff check_02a158a1f9fd_4 e
example : tests check_02a158a1f9fd_4 =
    [.matched, .outside, .pending, .otherOffice, .pending, .otherTask, .pending,
     .matched, .matched, .pending, .matched, .otherRole, .otherRole, .otherRole, .otherRole] := by rfl

/- 《成都市宗教活动场所管理规定》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161287350e83149
原文节选
第三条（节选）　市和区（市）县人民政府宗教事务部门依法负责本行政区域内的宗教活动场所行政管理工作，
分工和明示地域核对
-/
def check_6703b884312d_3 : Rule :=
  ⟨"市和区（市）县人民政府宗教事务部门", "依法", .responsible, (some "本行政区域内的"), "宗教活动场所行政管理工作"⟩
theorem rule_6703b884312d_3 (e : Evidence) :
    review check_6703b884312d_3 e = .matched ↔ confirmed check_6703b884312d_3 e :=
  matched_iff check_6703b884312d_3 e
example : tests check_6703b884312d_3 =
    [.matched, .outside, .pending, .otherOffice, .pending, .otherTask, .pending,
     .outsideArea, .pending, .pending, .matched, .otherRole, .otherRole, .otherRole, .otherRole] := by rfl

/- 《成都市法律援助条例》
https://flk.npc.gov.cn/detail?id=ff80808174861d1101748f892bc10737
原文节选
第七条（节选）　法律援助机构负责受理、审查法律援助申请，
分工和事项分别核对
-/
def check_05f22fa19209_7 : Rule :=
  ⟨"法律援助机构", "", .responsible, none, "受理、审查法律援助申请"⟩
theorem rule_05f22fa19209_7 (e : Evidence) :
    review check_05f22fa19209_7 e = .matched ↔ confirmed check_05f22fa19209_7 e :=
  matched_iff check_05f22fa19209_7 e
example : tests check_05f22fa19209_7 =
    [.matched, .outside, .pending, .otherOffice, .pending, .otherTask, .pending,
     .matched, .matched, .pending, .matched, .otherRole, .otherRole, .otherRole, .otherRole] := by rfl

/- 《成都市爱国卫生管理规定》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612823c8cc65ed
原文节选
第六条（节选）　市和区（市）县卫生行政主管部门具体负责本行政区域内的爱国卫生工作；
分工和明示地域核对
-/
def check_d5860e7b2867_6 : Rule :=
  ⟨"市和区（市）县卫生行政主管部门", "具体", .responsible, (some "本行政区域内的"), "爱国卫生工作"⟩
theorem rule_d5860e7b2867_6 (e : Evidence) :
    review check_d5860e7b2867_6 e = .matched ↔ confirmed check_d5860e7b2867_6 e :=
  matched_iff check_d5860e7b2867_6 e
example : tests check_d5860e7b2867_6 =
    [.matched, .outside, .pending, .otherOffice, .pending, .otherTask, .pending,
     .outsideArea, .pending, .pending, .matched, .otherRole, .otherRole, .otherRole, .otherRole] := by rfl

/- 《成都市科技创新中心建设条例》
https://flk.npc.gov.cn/detail?id=ff8081817bdd7fb7017bde77ac06703a
原文节选
第七条（节选）　市人民政府组织编制科技创新中心建设规划，
分工和事项分别核对
-/
def check_74e310a9e7a9_7 : Rule :=
  ⟨"市人民政府", "", .organize, none, "编制科技创新中心建设规划"⟩
theorem rule_74e310a9e7a9_7 (e : Evidence) :
    review check_74e310a9e7a9_7 e = .matched ↔ confirmed check_74e310a9e7a9_7 e :=
  matched_iff check_74e310a9e7a9_7 e
example : tests check_74e310a9e7a9_7 =
    [.matched, .outside, .pending, .otherOffice, .pending, .otherTask, .pending,
     .matched, .matched, .pending, .otherRole, .otherRole, .otherRole, .matched, .otherRole] := by rfl

/- 《成都市都江堰灌区保护条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440bbc01a15714662f43a0
原文节选
第二十六条（节选）　灌区所在的区（市）县人民政府负责编制本行政区域内川西林盘保护利用实施方案，
分工和事项分别核对
-/
def check_54ccddac04ca_26 : Rule :=
  ⟨"灌区所在的区（市）县人民政府", "", .responsible, none, "编制本行政区域内川西林盘保护利用实施方案"⟩
theorem rule_54ccddac04ca_26 (e : Evidence) :
    review check_54ccddac04ca_26 e = .matched ↔ confirmed check_54ccddac04ca_26 e :=
  matched_iff check_54ccddac04ca_26 e
example : tests check_54ccddac04ca_26 =
    [.matched, .outside, .pending, .otherOffice, .pending, .otherTask, .pending,
     .matched, .matched, .pending, .matched, .otherRole, .otherRole, .otherRole, .otherRole] := by rfl

end LocalLaw.Supplement

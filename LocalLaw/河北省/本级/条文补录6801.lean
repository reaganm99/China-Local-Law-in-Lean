import LocalLaw.DistrictRemit

/- 仅核对节选中列出的主体、角色和事项。明列地域时另查地域。
管辖、层级、简称和适用前提由外部核实，不由分工推断其他机关的权限。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.DistrictRemit

/- 《河北省促进散装水泥发展条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127ff33ce4071
原文节选
第四条（节选）　县级以上人民政府散装水泥行政主管部门负责本行政区域内促进散装水泥发展的监督管理工作，
分工和明示地域核对
-/
def check_9a942f8bab6c_4 : Rule :=
  ⟨"县级以上人民政府散装水泥行政主管部门", "", .responsible, (some "本行政区域内"), "促进散装水泥发展的监督管理工作"⟩
theorem rule_9a942f8bab6c_4 (e : Evidence) :
    review check_9a942f8bab6c_4 e = .matched ↔ confirmed check_9a942f8bab6c_4 e :=
  matched_iff check_9a942f8bab6c_4 e
example : tests check_9a942f8bab6c_4 =
    [.matched, .outside, .pending, .otherOffice, .pending, .otherTask, .pending,
     .outsideArea, .pending, .pending, .matched, .otherRole, .otherRole, .otherRole, .otherRole] := by rfl

/- 《河北省国民经济和社会发展计划审查监督条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440bbc01a152199a9f255c
原文节选
第四条（节选）　省人民代表大会常务委员会财政经济工作机构承担计划审查监督具体工作。
分工和事项分别核对
-/
def check_d0deee9a156b_4 : Rule :=
  ⟨"省人民代表大会常务委员会财政经济工作机构", "", .undertake, none, "计划审查监督具体工作"⟩
theorem rule_d0deee9a156b_4 (e : Evidence) :
    review check_d0deee9a156b_4 e = .matched ↔ confirmed check_d0deee9a156b_4 e :=
  matched_iff check_d0deee9a156b_4 e
example : tests check_d0deee9a156b_4 =
    [.matched, .outside, .pending, .otherOffice, .pending, .otherTask, .pending,
     .matched, .matched, .pending, .otherRole, .otherRole, .otherRole, .otherRole, .matched] := by rfl

/- 《河北省矿产资源管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818e750bc6018ebc99bcca7308
原文节选
第七条（节选）　省地质矿产主管部门，负责本省行政区域内矿产资源和矿业权管理、矿产资源勘查的行业管理、矿产资源开发利用和保护的监督管理以及地质环境的监测、评价和监督管理工作，
分工和事项分别核对
-/
def check_b5e7776a47e1_7 : Rule :=
  ⟨"省地质矿产主管部门", "", .responsible, none, "本省行政区域内矿产资源和矿业权管理、矿产资源勘查的行业管理、矿产资源开发利用和保护的监督管理以及地质环境的监测、评价和监督管理工作"⟩
theorem rule_b5e7776a47e1_7 (e : Evidence) :
    review check_b5e7776a47e1_7 e = .matched ↔ confirmed check_b5e7776a47e1_7 e :=
  matched_iff check_b5e7776a47e1_7 e
example : tests check_b5e7776a47e1_7 =
    [.matched, .outside, .pending, .otherOffice, .pending, .otherTask, .pending,
     .matched, .matched, .pending, .matched, .otherRole, .otherRole, .otherRole, .otherRole] := by rfl

/- 《河北省科学技术进步条例》
https://flk.npc.gov.cn/detail?id=ff80808172b5f6e301730e544cf228f1
原文节选
第十六条（节选）　县级以上人才管理部门负责协同有关职能部门研究拟订并组织实施人才发展战略、规划、计划和政策措施，
分工和事项分别核对
-/
def check_cbd3cffa2f55_16 : Rule :=
  ⟨"县级以上人才管理部门", "", .responsible, none, "协同有关职能部门研究拟订并组织实施人才发展战略、规划、计划和政策措施"⟩
theorem rule_cbd3cffa2f55_16 (e : Evidence) :
    review check_cbd3cffa2f55_16 e = .matched ↔ confirmed check_cbd3cffa2f55_16 e :=
  matched_iff check_cbd3cffa2f55_16 e
example : tests check_cbd3cffa2f55_16 =
    [.matched, .outside, .pending, .otherOffice, .pending, .otherTask, .pending,
     .matched, .matched, .pending, .matched, .otherRole, .otherRole, .otherRole, .otherRole] := by rfl

/- 《河北省防震减灾条例》
https://flk.npc.gov.cn/detail?id=ff80808174686e4f01746c5735ed0179
原文节选
第四条（节选）　县级以上人民政府应急管理部门承担本级抗震救灾指挥机构的日常工作。
分工和事项分别核对
-/
def check_61f683a2d737_4 : Rule :=
  ⟨"县级以上人民政府应急管理部门", "", .undertake, none, "本级抗震救灾指挥机构的日常工作"⟩
theorem rule_61f683a2d737_4 (e : Evidence) :
    review check_61f683a2d737_4 e = .matched ↔ confirmed check_61f683a2d737_4 e :=
  matched_iff check_61f683a2d737_4 e
example : tests check_61f683a2d737_4 =
    [.matched, .outside, .pending, .otherOffice, .pending, .otherTask, .pending,
     .matched, .matched, .pending, .otherRole, .otherRole, .otherRole, .otherRole, .matched] := by rfl

end LocalLaw.Supplement

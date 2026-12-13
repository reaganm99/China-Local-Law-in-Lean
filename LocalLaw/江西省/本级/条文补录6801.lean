import LocalLaw.DistrictRemit

/- 仅核对节选中列出的主体、角色和事项。明列地域时另查地域。
管辖、层级、简称和适用前提由外部核实，不由分工推断其他机关的权限。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.DistrictRemit

/- 《江西省人民代表大会常务委员会主任会议议事规则》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612862f9312205
原文节选
第十一条（节选）　常务委员会办公厅负责主任会议的记录，
分工和事项分别核对
-/
def check_cd2936a0c4cb_11 : Rule :=
  ⟨"常务委员会办公厅", "", .responsible, none, "主任会议的记录"⟩
theorem rule_cd2936a0c4cb_11 (e : Evidence) :
    review check_cd2936a0c4cb_11 e = .matched ↔ confirmed check_cd2936a0c4cb_11 e :=
  matched_iff check_cd2936a0c4cb_11 e
example : tests check_cd2936a0c4cb_11 =
    [.matched, .outside, .pending, .otherOffice, .pending, .otherTask, .pending,
     .matched, .matched, .pending, .matched, .otherRole, .otherRole, .otherRole, .otherRole] := by rfl

/- 《江西省公路条例》
https://flk.npc.gov.cn/detail?id=ff808181927f1276019556d74576451e
原文节选
第四条（节选）　省人民政府交通运输主管部门主管全省公路工作，
分工和明示地域核对
-/
def check_831da815302e_4 : Rule :=
  ⟨"省人民政府交通运输主管部门", "", .inCharge, (some "全省"), "公路工作"⟩
theorem rule_831da815302e_4 (e : Evidence) :
    review check_831da815302e_4 e = .matched ↔ confirmed check_831da815302e_4 e :=
  matched_iff check_831da815302e_4 e
example : tests check_831da815302e_4 =
    [.matched, .outside, .pending, .otherOffice, .pending, .otherTask, .pending,
     .outsideArea, .pending, .pending, .otherRole, .matched, .otherRole, .otherRole, .otherRole] := by rfl

/- 《江西省反间谍工作条例》
https://flk.npc.gov.cn/detail?id=ff8081819228918701922d71d1f10f22
原文节选
第五条（节选）　省国家安全机关主管本省行政区域内的反间谍工作。
分工和事项分别核对
-/
def check_a2d805f53855_5 : Rule :=
  ⟨"省国家安全机关", "", .inCharge, none, "本省行政区域内的反间谍工作"⟩
theorem rule_a2d805f53855_5 (e : Evidence) :
    review check_a2d805f53855_5 e = .matched ↔ confirmed check_a2d805f53855_5 e :=
  matched_iff check_a2d805f53855_5 e
example : tests check_a2d805f53855_5 =
    [.matched, .outside, .pending, .otherOffice, .pending, .otherTask, .pending,
     .matched, .matched, .pending, .otherRole, .matched, .otherRole, .otherRole, .otherRole] := by rfl

/- 《江西省发展个体私营经济条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161286e5dd32c9c
原文节选
第四条（节选）　各级人民政府负责组织本条例的实施，
分工和事项分别核对
-/
def check_68b5880eb965_4 : Rule :=
  ⟨"各级人民政府", "", .responsible, none, "组织本条例的实施"⟩
theorem rule_68b5880eb965_4 (e : Evidence) :
    review check_68b5880eb965_4 e = .matched ↔ confirmed check_68b5880eb965_4 e :=
  matched_iff check_68b5880eb965_4 e
example : tests check_68b5880eb965_4 =
    [.matched, .outside, .pending, .otherOffice, .pending, .otherTask, .pending,
     .matched, .matched, .pending, .matched, .otherRole, .otherRole, .otherRole, .otherRole] := by rfl

/- 《江西省城乡规划条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612874b4a3329d
原文节选
第十条（节选）　省人民政府组织编制省域城镇体系规划，
分工和事项分别核对
-/
def check_e1b3cf9d3cad_10 : Rule :=
  ⟨"省人民政府", "", .organize, none, "编制省域城镇体系规划"⟩
theorem rule_e1b3cf9d3cad_10 (e : Evidence) :
    review check_e1b3cf9d3cad_10 e = .matched ↔ confirmed check_e1b3cf9d3cad_10 e :=
  matched_iff check_e1b3cf9d3cad_10 e
example : tests check_e1b3cf9d3cad_10 =
    [.matched, .outside, .pending, .otherOffice, .pending, .otherTask, .pending,
     .matched, .matched, .pending, .otherRole, .otherRole, .otherRole, .matched, .otherRole] := by rfl

/- 《江西省实施《中华人民共和国城市居民委员会组织法》办法》
https://flk.npc.gov.cn/detail?id=ff80818191d62db00191d9a506900884
原文节选
第二条（节选）　居民委员会协助市、区人民政府或者街道办事处开展工作。
分工和事项分别核对
-/
def check_cd1eb8dfc463_2 : Rule :=
  ⟨"居民委员会", "", .assist, none, "市、区人民政府或者街道办事处开展工作"⟩
theorem rule_cd1eb8dfc463_2 (e : Evidence) :
    review check_cd1eb8dfc463_2 e = .matched ↔ confirmed check_cd1eb8dfc463_2 e :=
  matched_iff check_cd1eb8dfc463_2 e
example : tests check_cd1eb8dfc463_2 =
    [.matched, .outside, .pending, .otherOffice, .pending, .otherTask, .pending,
     .matched, .matched, .pending, .otherRole, .otherRole, .matched, .otherRole, .otherRole] := by rfl

/- 《江西省实施《中华人民共和国工会法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161286c599e2ac3
原文节选
第二十四条（节选）　工会委员会负责本单位职工代表大会的日常工作，
分工和事项分别核对
-/
def check_3d0fd4af6e80_24 : Rule :=
  ⟨"工会委员会", "", .responsible, none, "本单位职工代表大会的日常工作"⟩
theorem rule_3d0fd4af6e80_24 (e : Evidence) :
    review check_3d0fd4af6e80_24 e = .matched ↔ confirmed check_3d0fd4af6e80_24 e :=
  matched_iff check_3d0fd4af6e80_24 e
example : tests check_3d0fd4af6e80_24 =
    [.matched, .outside, .pending, .otherOffice, .pending, .otherTask, .pending,
     .matched, .matched, .pending, .matched, .otherRole, .otherRole, .otherRole, .otherRole] := by rfl

/- 《江西省审计条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb6200722a01644f12a02d78d0
原文节选
第十一条（节选）　审计机关对本级人民政府财政部门具体组织本级预算执行的情况，
分工和事项分别核对
-/
def check_b27ad4300a79_11 : Rule :=
  ⟨"审计机关对本级人民政府财政部门", "具体", .organize, none, "本级预算执行的情况"⟩
theorem rule_b27ad4300a79_11 (e : Evidence) :
    review check_b27ad4300a79_11 e = .matched ↔ confirmed check_b27ad4300a79_11 e :=
  matched_iff check_b27ad4300a79_11 e
example : tests check_b27ad4300a79_11 =
    [.matched, .outside, .pending, .otherOffice, .pending, .otherTask, .pending,
     .matched, .matched, .pending, .otherRole, .otherRole, .otherRole, .matched, .otherRole] := by rfl

/- 《江西省就业促进条例》
https://flk.npc.gov.cn/detail?id=ff80818191d62db001920ac8c62b249d
原文节选
第四十一条（节选）　公共就业服务机构具体负责青年职业见习的组织实施，
分工和事项分别核对
-/
def check_57e3d3b5b0ff_41 : Rule :=
  ⟨"公共就业服务机构", "具体", .responsible, none, "青年职业见习的组织实施"⟩
theorem rule_57e3d3b5b0ff_41 (e : Evidence) :
    review check_57e3d3b5b0ff_41 e = .matched ↔ confirmed check_57e3d3b5b0ff_41 e :=
  matched_iff check_57e3d3b5b0ff_41 e
example : tests check_57e3d3b5b0ff_41 =
    [.matched, .outside, .pending, .otherOffice, .pending, .otherTask, .pending,
     .matched, .matched, .pending, .matched, .otherRole, .otherRole, .otherRole, .otherRole] := by rfl

/- 《江西省旅游条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697220019bc4d239ac13c5
原文节选
第五十二条（节选）　县级以上人民政府统一负责旅游安全工作，
分工和事项分别核对
-/
def check_d2e73a7c2a80_52 : Rule :=
  ⟨"县级以上人民政府", "统一", .responsible, none, "旅游安全工作"⟩
theorem rule_d2e73a7c2a80_52 (e : Evidence) :
    review check_d2e73a7c2a80_52 e = .matched ↔ confirmed check_d2e73a7c2a80_52 e :=
  matched_iff check_d2e73a7c2a80_52 e
example : tests check_d2e73a7c2a80_52 =
    [.matched, .outside, .pending, .otherOffice, .pending, .otherTask, .pending,
     .matched, .matched, .pending, .matched, .otherRole, .otherRole, .otherRole, .otherRole] := by rfl

/- 《江西省武夷山国家公园条例》
https://flk.npc.gov.cn/detail?id=ff80818191d60d410191e53d5046491c
原文节选
第五条（节选）　武夷山国家公园管理机构负责武夷山国家公园自然资源资产管理、生态保护修复、特许经营管理、社会参与管理、科研监测、科普宣教等工作，
分工和事项分别核对
-/
def check_48e7f3ed55fa_5 : Rule :=
  ⟨"武夷山国家公园管理机构", "", .responsible, none, "武夷山国家公园自然资源资产管理、生态保护修复、特许经营管理、社会参与管理、科研监测、科普宣教等工作"⟩
theorem rule_48e7f3ed55fa_5 (e : Evidence) :
    review check_48e7f3ed55fa_5 e = .matched ↔ confirmed check_48e7f3ed55fa_5 e :=
  matched_iff check_48e7f3ed55fa_5 e
example : tests check_48e7f3ed55fa_5 =
    [.matched, .outside, .pending, .otherOffice, .pending, .otherTask, .pending,
     .matched, .matched, .pending, .matched, .otherRole, .otherRole, .otherRole, .otherRole] := by rfl

/- 《江西省法制宣传教育工作条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebb5db15308c2
原文节选
第十五条（节选）　个体私营经济协会负责对私营企业主和个体工商户的法律知识培训、考核工作。
分工和事项分别核对
-/
def check_cfff438c4e64_15 : Rule :=
  ⟨"个体私营经济协会", "", .responsible, none, "对私营企业主和个体工商户的法律知识培训、考核工作"⟩
theorem rule_cfff438c4e64_15 (e : Evidence) :
    review check_cfff438c4e64_15 e = .matched ↔ confirmed check_cfff438c4e64_15 e :=
  matched_iff check_cfff438c4e64_15 e
example : tests check_cfff438c4e64_15 =
    [.matched, .outside, .pending, .otherOffice, .pending, .otherTask, .pending,
     .matched, .matched, .pending, .matched, .otherRole, .otherRole, .otherRole, .otherRole] := by rfl

/- 《江西省法律援助条例》
https://flk.npc.gov.cn/detail?id=ff8081818bd266a3018bdc0b516f3db3
原文节选
第四条（节选）　法律援助机构负责受理、审查法律援助申请，
分工和事项分别核对
-/
def check_95320414b178_4 : Rule :=
  ⟨"法律援助机构", "", .responsible, none, "受理、审查法律援助申请"⟩
theorem rule_95320414b178_4 (e : Evidence) :
    review check_95320414b178_4 e = .matched ↔ confirmed check_95320414b178_4 e :=
  matched_iff check_95320414b178_4 e
example : tests check_95320414b178_4 =
    [.matched, .outside, .pending, .otherOffice, .pending, .otherTask, .pending,
     .matched, .matched, .pending, .matched, .otherRole, .otherRole, .otherRole, .otherRole] := by rfl

/- 《江西省赣抚平原灌区管理条例》
https://flk.npc.gov.cn/detail?id=ff80818191d62db001920ad73dd024c7
原文节选
第六条（节选）　省管理局负责灌区水利工程及取水和用水的统一管理和保护，
分工和事项分别核对
-/
def check_8b6d3b098901_6 : Rule :=
  ⟨"省管理局", "", .responsible, none, "灌区水利工程及取水和用水的统一管理和保护"⟩
theorem rule_8b6d3b098901_6 (e : Evidence) :
    review check_8b6d3b098901_6 e = .matched ↔ confirmed check_8b6d3b098901_6 e :=
  matched_iff check_8b6d3b098901_6 e
example : tests check_8b6d3b098901_6 =
    [.matched, .outside, .pending, .otherOffice, .pending, .otherTask, .pending,
     .matched, .matched, .pending, .matched, .otherRole, .otherRole, .otherRole, .otherRole] := by rfl

/- 《江西省预算审查监督条例》
https://flk.npc.gov.cn/detail?id=ff8081818a1cb546018a2c20faa54356
原文节选
第五条（节选）　县级以上人民代表大会常务委员会预算工作委员会协助本级人民代表大会财政经济委员会承担上述具体工作，
分工和事项分别核对
-/
def check_3bed69c150c6_5 : Rule :=
  ⟨"县级以上人民代表大会常务委员会预算工作委员会", "", .assist, none, "本级人民代表大会财政经济委员会承担上述具体工作"⟩
theorem rule_3bed69c150c6_5 (e : Evidence) :
    review check_3bed69c150c6_5 e = .matched ↔ confirmed check_3bed69c150c6_5 e :=
  matched_iff check_3bed69c150c6_5 e
example : tests check_3bed69c150c6_5 =
    [.matched, .outside, .pending, .otherOffice, .pending, .otherTask, .pending,
     .matched, .matched, .pending, .otherRole, .otherRole, .matched, .otherRole, .otherRole] := by rfl

end LocalLaw.Supplement

import LocalLaw.DistrictRemit

/- 仅核对节选中列出的主体、角色和事项。明列地域时另查地域。
管辖、层级、简称和适用前提由外部核实，不由分工推断其他机关的权限。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.DistrictRemit

/- 《中国（广东）自由贸易试验区条例》
https://flk.npc.gov.cn/detail?id=ff8080816f21a161016f226017df0554
原文节选
第八条（节选）　自贸试验区片区管理机构负责决定片区发展的重大问题，
分工和事项分别核对
-/
def check_15853e7aa7af_8 : Rule :=
  ⟨"自贸试验区片区管理机构", "", .responsible, none, "决定片区发展的重大问题"⟩
theorem rule_15853e7aa7af_8 (e : Evidence) :
    review check_15853e7aa7af_8 e = .matched ↔ confirmed check_15853e7aa7af_8 e :=
  matched_iff check_15853e7aa7af_8 e
example : tests check_15853e7aa7af_8 =
    [.matched, .outside, .pending, .otherOffice, .pending, .otherTask, .pending,
     .matched, .matched, .pending, .matched, .otherRole, .otherRole, .otherRole, .otherRole] := by rfl

/- 《广东省产品质量监督条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161284011ed7f8f
原文节选
第十八条（节选）　法定产品质量监督检验机构承担产品质量监督检验任务，
分工和事项分别核对
-/
def check_8eac5d407c67_18 : Rule :=
  ⟨"法定产品质量监督检验机构", "", .undertake, none, "产品质量监督检验任务"⟩
theorem rule_8eac5d407c67_18 (e : Evidence) :
    review check_8eac5d407c67_18 e = .matched ↔ confirmed check_8eac5d407c67_18 e :=
  matched_iff check_8eac5d407c67_18 e
example : tests check_8eac5d407c67_18 =
    [.matched, .outside, .pending, .otherOffice, .pending, .otherTask, .pending,
     .matched, .matched, .pending, .otherRole, .otherRole, .otherRole, .otherRole, .matched] := by rfl

/- 《广东省反走私综合治理条例》
https://flk.npc.gov.cn/detail?id=ff808181989c88400198a7db4e7e0ffe
原文节选
第十七条（节选）　县级以上反走私综合治理工作机构应当组织有关执法部门开展联合行动或者专项行动，
分工和事项分别核对
-/
def check_88046a98248f_17 : Rule :=
  ⟨"县级以上反走私综合治理工作机构", "应当", .organize, none, "有关执法部门开展联合行动或者专项行动"⟩
theorem rule_88046a98248f_17 (e : Evidence) :
    review check_88046a98248f_17 e = .matched ↔ confirmed check_88046a98248f_17 e :=
  matched_iff check_88046a98248f_17 e
example : tests check_88046a98248f_17 =
    [.matched, .outside, .pending, .otherOffice, .pending, .otherTask, .pending,
     .matched, .matched, .pending, .otherRole, .otherRole, .otherRole, .matched, .otherRole] := by rfl

/- 《广东省实施《中华人民共和国循环经济促进法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e112bb1ff4
原文节选
第十六条（节选）　各级人民政府市容环境卫生部门负责本行政区域内的生活垃圾、建筑废弃物处置的管理工作，
分工和明示地域核对
-/
def check_c16cb11b4deb_16 : Rule :=
  ⟨"各级人民政府市容环境卫生部门", "", .responsible, (some "本行政区域内的"), "生活垃圾、建筑废弃物处置的管理工作"⟩
theorem rule_c16cb11b4deb_16 (e : Evidence) :
    review check_c16cb11b4deb_16 e = .matched ↔ confirmed check_c16cb11b4deb_16 e :=
  matched_iff check_c16cb11b4deb_16 e
example : tests check_c16cb11b4deb_16 =
    [.matched, .outside, .pending, .otherOffice, .pending, .otherTask, .pending,
     .outsideArea, .pending, .pending, .matched, .otherRole, .otherRole, .otherRole, .otherRole] := by rfl

/- 《广东省家庭教育促进条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760195fac2954b3fcd
原文节选
第三十五条（节选）　县级以上人民政府负责妇女儿童工作的机构协调、指导、督促教育行政、民政等部门和妇女联合会完善特殊需求家庭教育指导服务机制，
分工和事项分别核对
-/
def check_b7f049e921a7_35 : Rule :=
  ⟨"县级以上人民政府", "", .responsible, none, "妇女儿童工作的机构协调、指导、督促教育行政、民政等部门和妇女联合会完善特殊需求家庭教育指导服务机制"⟩
theorem rule_b7f049e921a7_35 (e : Evidence) :
    review check_b7f049e921a7_35 e = .matched ↔ confirmed check_b7f049e921a7_35 e :=
  matched_iff check_b7f049e921a7_35 e
example : tests check_b7f049e921a7_35 =
    [.matched, .outside, .pending, .otherOffice, .pending, .otherTask, .pending,
     .matched, .matched, .pending, .matched, .otherRole, .otherRole, .otherRole, .otherRole] := by rfl

/- 《广东省房地产评估条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d4301766aaf47e07e87
原文节选
第三条（节选）　县以上人民政府房地产管理部门负责本条例的组织实施。
分工和事项分别核对
-/
def check_975a2db0da3d_3 : Rule :=
  ⟨"县以上人民政府房地产管理部门", "", .responsible, none, "本条例的组织实施"⟩
theorem rule_975a2db0da3d_3 (e : Evidence) :
    review check_975a2db0da3d_3 e = .matched ↔ confirmed check_975a2db0da3d_3 e :=
  matched_iff check_975a2db0da3d_3 e
example : tests check_975a2db0da3d_3 =
    [.matched, .outside, .pending, .otherOffice, .pending, .otherTask, .pending,
     .matched, .matched, .pending, .matched, .otherRole, .otherRole, .otherRole, .otherRole] := by rfl

/- 《广东省档案条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161284e29fa0cdb
原文节选
第六条（节选）　省人民政府档案行政管理部门主管全省档案事业，
分工和明示地域核对
-/
def check_a0809deadbb0_6 : Rule :=
  ⟨"省人民政府档案行政管理部门", "", .inCharge, (some "全省"), "档案事业"⟩
theorem rule_a0809deadbb0_6 (e : Evidence) :
    review check_a0809deadbb0_6 e = .matched ↔ confirmed check_a0809deadbb0_6 e :=
  matched_iff check_a0809deadbb0_6 e
example : tests check_a0809deadbb0_6 =
    [.matched, .outside, .pending, .otherOffice, .pending, .otherTask, .pending,
     .outsideArea, .pending, .pending, .otherRole, .matched, .otherRole, .otherRole, .otherRole] := by rfl

/- 《广东省水文条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612851baff1175
原文节选
第四条（节选）　省人民政府水行政主管部门主管本省的水文工作，
分工和明示地域核对
-/
def check_a1b48d54ba55_4 : Rule :=
  ⟨"省人民政府水行政主管部门", "", .inCharge, (some "本省的"), "水文工作"⟩
theorem rule_a1b48d54ba55_4 (e : Evidence) :
    review check_a1b48d54ba55_4 e = .matched ↔ confirmed check_a1b48d54ba55_4 e :=
  matched_iff check_a1b48d54ba55_4 e
example : tests check_a1b48d54ba55_4 =
    [.matched, .outside, .pending, .otherOffice, .pending, .otherTask, .pending,
     .outsideArea, .pending, .pending, .otherRole, .matched, .otherRole, .otherRole, .otherRole] := by rfl

/- 《广东省河道管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816f135f46016f2146878e18e8
原文节选
第八条（节选）　河长制办公室负责河长制湖长制工作的组织实施，
分工和事项分别核对
-/
def check_0a4d2fb00dff_8 : Rule :=
  ⟨"河长制办公室", "", .responsible, none, "河长制湖长制工作的组织实施"⟩
theorem rule_0a4d2fb00dff_8 (e : Evidence) :
    review check_0a4d2fb00dff_8 e = .matched ↔ confirmed check_0a4d2fb00dff_8 e :=
  matched_iff check_0a4d2fb00dff_8 e
example : tests check_0a4d2fb00dff_8 =
    [.matched, .outside, .pending, .otherOffice, .pending, .otherTask, .pending,
     .matched, .matched, .pending, .matched, .otherRole, .otherRole, .otherRole, .otherRole] := by rfl

/- 《广东省测绘条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612842236201a6
原文节选
第三条（节选）　省人民政府测绘行政主管部门，负责全省测绘工作的统一监督管理。
分工和明示地域核对
-/
def check_ba3a17fc959b_3 : Rule :=
  ⟨"省人民政府测绘行政主管部门", "", .responsible, (some "全省"), "测绘工作的统一监督管理"⟩
theorem rule_ba3a17fc959b_3 (e : Evidence) :
    review check_ba3a17fc959b_3 e = .matched ↔ confirmed check_ba3a17fc959b_3 e :=
  matched_iff check_ba3a17fc959b_3 e
example : tests check_ba3a17fc959b_3 =
    [.matched, .outside, .pending, .otherOffice, .pending, .otherTask, .pending,
     .outsideArea, .pending, .pending, .matched, .otherRole, .otherRole, .otherRole, .otherRole] := by rfl

/- 《广东省湿地保护条例》
https://flk.npc.gov.cn/detail?id=ff808181842c261c0185055d2b7b78f8
原文节选
第六条（节选）　湿地保护管理机构负责其管理范围内湿地的保护，
分工和事项分别核对
-/
def check_282842e0aa2d_6 : Rule :=
  ⟨"湿地保护管理机构", "", .responsible, none, "其管理范围内湿地的保护"⟩
theorem rule_282842e0aa2d_6 (e : Evidence) :
    review check_282842e0aa2d_6 e = .matched ↔ confirmed check_282842e0aa2d_6 e :=
  matched_iff check_282842e0aa2d_6 e
example : tests check_282842e0aa2d_6 =
    [.matched, .outside, .pending, .otherOffice, .pending, .otherTask, .pending,
     .matched, .matched, .pending, .matched, .otherRole, .otherRole, .otherRole, .otherRole] := by rfl

/- 《广东省盐业管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161285727161677
原文节选
第五条（节选）　省人民政府盐业行政主管部门负责本省盐业管理和本条例的组织实施。
分工和事项分别核对
-/
def check_c7a0b5ac66f3_5 : Rule :=
  ⟨"省人民政府盐业行政主管部门", "", .responsible, none, "本省盐业管理和本条例的组织实施"⟩
theorem rule_c7a0b5ac66f3_5 (e : Evidence) :
    review check_c7a0b5ac66f3_5 e = .matched ↔ confirmed check_c7a0b5ac66f3_5 e :=
  matched_iff check_c7a0b5ac66f3_5 e
example : tests check_c7a0b5ac66f3_5 =
    [.matched, .outside, .pending, .otherOffice, .pending, .otherTask, .pending,
     .matched, .matched, .pending, .matched, .otherRole, .otherRole, .otherRole, .otherRole] := by rfl

/- 《广东省社会养老保险条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612841dd9a015f
原文节选
第四条（节选）　社会保险行政部门主管社会养老保险工作，
分工和事项分别核对
-/
def check_dbc68c29efae_4 : Rule :=
  ⟨"社会保险行政部门", "", .inCharge, none, "社会养老保险工作"⟩
theorem rule_dbc68c29efae_4 (e : Evidence) :
    review check_dbc68c29efae_4 e = .matched ↔ confirmed check_dbc68c29efae_4 e :=
  matched_iff check_dbc68c29efae_4 e
example : tests check_dbc68c29efae_4 =
    [.matched, .outside, .pending, .otherOffice, .pending, .otherTask, .pending,
     .matched, .matched, .pending, .otherRole, .matched, .otherRole, .otherRole, .otherRole] := by rfl

/- 《广东省铁路安全管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5b965c6ae130166b04e5703089f
原文节选
第九条（节选）　交通运输部门负责地方铁路建设工程安全生产监管工作，
分工和事项分别核对
-/
def check_e0da50bc38ba_9 : Rule :=
  ⟨"交通运输部门", "", .responsible, none, "地方铁路建设工程安全生产监管工作"⟩
theorem rule_e0da50bc38ba_9 (e : Evidence) :
    review check_e0da50bc38ba_9 e = .matched ↔ confirmed check_e0da50bc38ba_9 e :=
  matched_iff check_e0da50bc38ba_9 e
example : tests check_e0da50bc38ba_9 =
    [.matched, .outside, .pending, .otherOffice, .pending, .otherTask, .pending,
     .matched, .matched, .pending, .matched, .otherRole, .otherRole, .otherRole, .otherRole] := by rfl

/- 《广东省铁路安全管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5b965c6ae130166b04e5703089f
原文节选
第十条（节选）　海事管理机构负责铁路桥梁水域通航安全的监督管理工作，
分工和事项分别核对
-/
def check_e0da50bc38ba_10 : Rule :=
  ⟨"海事管理机构", "", .responsible, none, "铁路桥梁水域通航安全的监督管理工作"⟩
theorem rule_e0da50bc38ba_10 (e : Evidence) :
    review check_e0da50bc38ba_10 e = .matched ↔ confirmed check_e0da50bc38ba_10 e :=
  matched_iff check_e0da50bc38ba_10 e
example : tests check_e0da50bc38ba_10 =
    [.matched, .outside, .pending, .otherOffice, .pending, .otherTask, .pending,
     .matched, .matched, .pending, .matched, .otherRole, .otherRole, .otherRole, .otherRole] := by rfl

/- 《广东省高等学校学生实习与毕业生就业见习条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ec49f16762298
原文节选
第三十一条（节选）　县级以上人民政府人力资源和社会保障主管部门具体负责见习的组织和管理工作，
分工和事项分别核对
-/
def check_ba9d2c273243_31 : Rule :=
  ⟨"县级以上人民政府人力资源和社会保障主管部门", "具体", .responsible, none, "见习的组织和管理工作"⟩
theorem rule_ba9d2c273243_31 (e : Evidence) :
    review check_ba9d2c273243_31 e = .matched ↔ confirmed check_ba9d2c273243_31 e :=
  matched_iff check_ba9d2c273243_31 e
example : tests check_ba9d2c273243_31 =
    [.matched, .outside, .pending, .otherOffice, .pending, .otherTask, .pending,
     .matched, .matched, .pending, .matched, .otherRole, .otherRole, .otherRole, .otherRole] := by rfl

end LocalLaw.Supplement

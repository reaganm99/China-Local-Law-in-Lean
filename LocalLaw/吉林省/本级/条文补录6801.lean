import LocalLaw.DistrictRemit

/- 仅核对节选中列出的主体、角色和事项。明列地域时另查地域。
管辖、层级、简称和适用前提由外部核实，不由分工推断其他机关的权限。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.DistrictRemit

/- 《吉林省乡、民族乡、镇人民代表大会工作条例》
https://flk.npc.gov.cn/detail?id=ff8081818996d8fa0189a0cbfbd20fac
原文节选
第二十二条（节选）　乡镇人民代表大会主席团负责召集下一次人民代表大会会议，
分工和事项分别核对
-/
def check_337714c0de42_22 : Rule :=
  ⟨"乡镇人民代表大会主席团", "", .responsible, none, "召集下一次人民代表大会会议"⟩
theorem rule_337714c0de42_22 (e : Evidence) :
    review check_337714c0de42_22 e = .matched ↔ confirmed check_337714c0de42_22 e :=
  matched_iff check_337714c0de42_22 e
example : tests check_337714c0de42_22 =
    [.matched, .outside, .pending, .otherOffice, .pending, .otherTask, .pending,
     .matched, .matched, .pending, .matched, .otherRole, .otherRole, .otherRole, .otherRole] := by rfl

/- 《吉林省农业机械管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817ac3a228017ac6b02d040d91
原文节选
第四条（节选）　县级以上人民政府农业机械行政主管部门，负责本行政区域内的农业机械管理工作。
分工和明示地域核对
-/
def check_5659c0141131_4 : Rule :=
  ⟨"县级以上人民政府农业机械行政主管部门", "", .responsible, (some "本行政区域内的"), "农业机械管理工作"⟩
theorem rule_5659c0141131_4 (e : Evidence) :
    review check_5659c0141131_4 e = .matched ↔ confirmed check_5659c0141131_4 e :=
  matched_iff check_5659c0141131_4 e
example : tests check_5659c0141131_4 =
    [.matched, .outside, .pending, .otherOffice, .pending, .otherTask, .pending,
     .outsideArea, .pending, .pending, .matched, .otherRole, .otherRole, .otherRole, .otherRole] := by rfl

/- 《吉林省农村审计条例》
https://flk.npc.gov.cn/detail?id=ff8080816f21a161016f319e1dd215aa
原文节选
第四条（节选）　县级以上人民政府农村审计主管部门负责本行政区域内的农村审计工作，
分工和明示地域核对
-/
def check_533c0384460f_4 : Rule :=
  ⟨"县级以上人民政府农村审计主管部门", "", .responsible, (some "本行政区域内的"), "农村审计工作"⟩
theorem rule_533c0384460f_4 (e : Evidence) :
    review check_533c0384460f_4 e = .matched ↔ confirmed check_533c0384460f_4 e :=
  matched_iff check_533c0384460f_4 e
example : tests check_533c0384460f_4 =
    [.matched, .outside, .pending, .otherOffice, .pending, .otherTask, .pending,
     .outsideArea, .pending, .pending, .matched, .otherRole, .otherRole, .otherRole, .otherRole] := by rfl

/- 《吉林省农村扶贫开发条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e2ffe121ff
原文节选
第五条（节选）　各级人民政府负责本行政区域内农村扶贫开发工作，
分工和明示地域核对
-/
def check_60469e0e59da_5 : Rule :=
  ⟨"各级人民政府", "", .responsible, (some "本行政区域内"), "农村扶贫开发工作"⟩
theorem rule_60469e0e59da_5 (e : Evidence) :
    review check_60469e0e59da_5 e = .matched ↔ confirmed check_60469e0e59da_5 e :=
  matched_iff check_60469e0e59da_5 e
example : tests check_60469e0e59da_5 =
    [.matched, .outside, .pending, .otherOffice, .pending, .otherTask, .pending,
     .outsideArea, .pending, .pending, .matched, .otherRole, .otherRole, .otherRole, .otherRole] := by rfl

/- 《吉林省哲学社会科学普及条例》
https://flk.npc.gov.cn/detail?id=ff8081818b2884d0018b5f26ff2c4f26
原文节选
第八条（节选）　县级以上哲学社会科学工作主管部门负责本行政区域内哲学社会科学普及日常工作，
分工和明示地域核对
-/
def check_1496b6826732_8 : Rule :=
  ⟨"县级以上哲学社会科学工作主管部门", "", .responsible, (some "本行政区域内"), "哲学社会科学普及日常工作"⟩
theorem rule_1496b6826732_8 (e : Evidence) :
    review check_1496b6826732_8 e = .matched ↔ confirmed check_1496b6826732_8 e :=
  matched_iff check_1496b6826732_8 e
example : tests check_1496b6826732_8 =
    [.matched, .outside, .pending, .otherOffice, .pending, .otherTask, .pending,
     .outsideArea, .pending, .pending, .matched, .otherRole, .otherRole, .otherRole, .otherRole] := by rfl

/- 《吉林省城乡规划条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d441431356
原文节选
第十五条（节选）　省人民政府组织编制省域城镇体系规划，
分工和事项分别核对
-/
def check_65f2c8c814b3_15 : Rule :=
  ⟨"省人民政府", "", .organize, none, "编制省域城镇体系规划"⟩
theorem rule_65f2c8c814b3_15 (e : Evidence) :
    review check_65f2c8c814b3_15 e = .matched ↔ confirmed check_65f2c8c814b3_15 e :=
  matched_iff check_65f2c8c814b3_15 e
example : tests check_65f2c8c814b3_15 =
    [.matched, .outside, .pending, .otherOffice, .pending, .otherTask, .pending,
     .matched, .matched, .pending, .otherRole, .otherRole, .otherRole, .matched, .otherRole] := by rfl

/- 《吉林省大数据条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24da9e018c8a31c6946943
原文节选
第二十条（节选）　省大数据主管部门负责规划、推进全省政务云网基础设施建设管理，
分工和事项分别核对
-/
def check_d64efb7df639_20 : Rule :=
  ⟨"省大数据主管部门", "", .responsible, none, "规划、推进全省政务云网基础设施建设管理"⟩
theorem rule_d64efb7df639_20 (e : Evidence) :
    review check_d64efb7df639_20 e = .matched ↔ confirmed check_d64efb7df639_20 e :=
  matched_iff check_d64efb7df639_20 e
example : tests check_d64efb7df639_20 =
    [.matched, .outside, .pending, .otherOffice, .pending, .otherTask, .pending,
     .matched, .matched, .pending, .matched, .otherRole, .otherRole, .otherRole, .otherRole] := by rfl

/- 《吉林省大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081818364d9f601841754c1f72cb7
原文节选
第三十二条（节选）　县级人民政府负责本辖区秸秆焚烧大气污染防治监督管理工作，
分工和事项分别核对
-/
def check_0ca52f429a69_32 : Rule :=
  ⟨"县级人民政府", "", .responsible, none, "本辖区秸秆焚烧大气污染防治监督管理工作"⟩
theorem rule_0ca52f429a69_32 (e : Evidence) :
    review check_0ca52f429a69_32 e = .matched ↔ confirmed check_0ca52f429a69_32 e :=
  matched_iff check_0ca52f429a69_32 e
example : tests check_0ca52f429a69_32 =
    [.matched, .outside, .pending, .otherOffice, .pending, .otherTask, .pending,
     .matched, .matched, .pending, .matched, .otherRole, .otherRole, .otherRole, .otherRole] := by rfl

/- 《吉林省大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081818364d9f601841754c1f72cb7
原文节选
第三十五条（节选）　生态环境主管部门负责组织建设与管理本行政区域大气环境质量和大气污染源监测网，
分工和事项分别核对
-/
def check_0ca52f429a69_35 : Rule :=
  ⟨"生态环境主管部门", "", .responsible, none, "组织建设与管理本行政区域大气环境质量和大气污染源监测网"⟩
theorem rule_0ca52f429a69_35 (e : Evidence) :
    review check_0ca52f429a69_35 e = .matched ↔ confirmed check_0ca52f429a69_35 e :=
  matched_iff check_0ca52f429a69_35 e
example : tests check_0ca52f429a69_35 =
    [.matched, .outside, .pending, .otherOffice, .pending, .otherTask, .pending,
     .matched, .matched, .pending, .matched, .otherRole, .otherRole, .otherRole, .otherRole] := by rfl

/- 《吉林省实施《中华人民共和国全国人民代表大会和地方各级人民代表大会代表法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f271883245
原文节选
第二十二条（节选）　县级以上地方各级人民代表大会常务委员会组织本级人民代表大会代表开展闭会期间的活动。
分工和事项分别核对
-/
def check_1ff4c66268bc_22 : Rule :=
  ⟨"县级以上地方各级人民代表大会常务委员会", "", .organize, none, "本级人民代表大会代表开展闭会期间的活动"⟩
theorem rule_1ff4c66268bc_22 (e : Evidence) :
    review check_1ff4c66268bc_22 e = .matched ↔ confirmed check_1ff4c66268bc_22 e :=
  matched_iff check_1ff4c66268bc_22 e
example : tests check_1ff4c66268bc_22 =
    [.matched, .outside, .pending, .otherOffice, .pending, .otherTask, .pending,
     .matched, .matched, .pending, .otherRole, .otherRole, .otherRole, .matched, .otherRole] := by rfl

/- 《吉林省实施《中华人民共和国各级人民代表大会常务委员会监督法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d33ebd1274
原文节选
第四十五条（节选）　常务委员会办事机构负责规范性文件的接收、登记，
分工和事项分别核对
-/
def check_8c311be551e7_45 : Rule :=
  ⟨"常务委员会办事机构", "", .responsible, none, "规范性文件的接收、登记"⟩
theorem rule_8c311be551e7_45 (e : Evidence) :
    review check_8c311be551e7_45 e = .matched ↔ confirmed check_8c311be551e7_45 e :=
  matched_iff check_8c311be551e7_45 e
example : tests check_8c311be551e7_45 =
    [.matched, .outside, .pending, .otherOffice, .pending, .otherTask, .pending,
     .matched, .matched, .pending, .matched, .otherRole, .otherRole, .otherRole, .otherRole] := by rfl

/- 《吉林省实施《中华人民共和国档案法》办法》
https://flk.npc.gov.cn/detail?id=ff808181a1440bbc01a15d45eac86da2
原文节选
第六条（节选）　省级档案主管部门主管全省档案工作，
分工和明示地域核对
-/
def check_beb67fa0e75a_6 : Rule :=
  ⟨"省级档案主管部门", "", .inCharge, (some "全省"), "档案工作"⟩
theorem rule_beb67fa0e75a_6 (e : Evidence) :
    review check_beb67fa0e75a_6 e = .matched ↔ confirmed check_beb67fa0e75a_6 e :=
  matched_iff check_beb67fa0e75a_6 e
example : tests check_beb67fa0e75a_6 =
    [.matched, .outside, .pending, .otherOffice, .pending, .otherTask, .pending,
     .outsideArea, .pending, .pending, .otherRole, .matched, .otherRole, .otherRole, .otherRole] := by rfl

/- 《吉林省散居少数民族权益保障条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01941f63dd936ff4
原文节选
第四条（节选）　县级以上人民政府民族事务主管部门，主管其行政区域内的散居少数民族事务，
分工和事项分别核对
-/
def check_510bd08061f5_4 : Rule :=
  ⟨"县级以上人民政府民族事务主管部门", "", .inCharge, none, "其行政区域内的散居少数民族事务"⟩
theorem rule_510bd08061f5_4 (e : Evidence) :
    review check_510bd08061f5_4 e = .matched ↔ confirmed check_510bd08061f5_4 e :=
  matched_iff check_510bd08061f5_4 e
example : tests check_510bd08061f5_4 =
    [.matched, .outside, .pending, .otherOffice, .pending, .otherTask, .pending,
     .matched, .matched, .pending, .otherRole, .matched, .otherRole, .otherRole, .otherRole] := by rfl

/- 《吉林省松花江流域水生态环境保护条例》
https://flk.npc.gov.cn/detail?id=ff80818198a7ecd40199033b33a63fd7
原文节选
第二十二条（节选）　省人民政府组织有关部门加强松花江流域饮用水水源保护，
分工和事项分别核对
-/
def check_d30df981da4e_22 : Rule :=
  ⟨"省人民政府", "", .organize, none, "有关部门加强松花江流域饮用水水源保护"⟩
theorem rule_d30df981da4e_22 (e : Evidence) :
    review check_d30df981da4e_22 e = .matched ↔ confirmed check_d30df981da4e_22 e :=
  matched_iff check_d30df981da4e_22 e
example : tests check_d30df981da4e_22 =
    [.matched, .outside, .pending, .otherOffice, .pending, .otherTask, .pending,
     .matched, .matched, .pending, .otherRole, .otherRole, .otherRole, .matched, .otherRole] := by rfl

/- 《吉林省森林管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96c128b4c016c69eb85c20453
原文节选
第四条（节选）　各级人民政府的林业和草原主管部门，负责本辖区的林业工作。
分工和明示地域核对
-/
def check_686679d1da66_4 : Rule :=
  ⟨"各级人民政府的林业和草原主管部门", "", .responsible, (some "本辖区的"), "林业工作"⟩
theorem rule_686679d1da66_4 (e : Evidence) :
    review check_686679d1da66_4 e = .matched ↔ confirmed check_686679d1da66_4 e :=
  matched_iff check_686679d1da66_4 e
example : tests check_686679d1da66_4 =
    [.matched, .outside, .pending, .otherOffice, .pending, .otherTask, .pending,
     .outsideArea, .pending, .pending, .matched, .otherRole, .otherRole, .otherRole, .otherRole] := by rfl

/- 《吉林省森林管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96c128b4c016c69eb85c20453
原文节选
第十三条（节选）　省林业和草原主管部门统一组织全省森林资源清查，
分工和明示地域核对
-/
def check_686679d1da66_13 : Rule :=
  ⟨"省林业和草原主管部门", "统一", .organize, (some "全省"), "森林资源清查"⟩
theorem rule_686679d1da66_13 (e : Evidence) :
    review check_686679d1da66_13 e = .matched ↔ confirmed check_686679d1da66_13 e :=
  matched_iff check_686679d1da66_13 e
example : tests check_686679d1da66_13 =
    [.matched, .outside, .pending, .otherOffice, .pending, .otherTask, .pending,
     .outsideArea, .pending, .pending, .otherRole, .otherRole, .otherRole, .matched, .otherRole] := by rfl

/- 《吉林省民营经济促进条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440bbc01a15d2f77a36b8a
原文节选
第九条（节选）　省人民政府组织统计、发展改革等部门完善本省民营经济统计指标，
分工和事项分别核对
-/
def check_18a634f3a76b_9 : Rule :=
  ⟨"省人民政府", "", .organize, none, "统计、发展改革等部门完善本省民营经济统计指标"⟩
theorem rule_18a634f3a76b_9 (e : Evidence) :
    review check_18a634f3a76b_9 e = .matched ↔ confirmed check_18a634f3a76b_9 e :=
  matched_iff check_18a634f3a76b_9 e
example : tests check_18a634f3a76b_9 =
    [.matched, .outside, .pending, .otherOffice, .pending, .otherTask, .pending,
     .matched, .matched, .pending, .otherRole, .otherRole, .otherRole, .matched, .otherRole] := by rfl

/- 《吉林省水文条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016c69bbdd4b37fd
原文节选
第四条（节选）　省人民政府水行政主管部门主管本省水文工作，
分工和事项分别核对
-/
def check_fdf66984b7a3_4 : Rule :=
  ⟨"省人民政府水行政主管部门", "", .inCharge, none, "本省水文工作"⟩
theorem rule_fdf66984b7a3_4 (e : Evidence) :
    review check_fdf66984b7a3_4 e = .matched ↔ confirmed check_fdf66984b7a3_4 e :=
  matched_iff check_fdf66984b7a3_4 e
example : tests check_fdf66984b7a3_4 =
    [.matched, .outside, .pending, .otherOffice, .pending, .otherTask, .pending,
     .matched, .matched, .pending, .otherRole, .matched, .otherRole, .otherRole, .otherRole] := by rfl

/- 《吉林省河湖长制条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016bbaa9e8ae2cee
原文节选
第三十七条（节选）　河长制办公室负责考核的组织协调工作，
分工和事项分别核对
-/
def check_9a0e18412545_37 : Rule :=
  ⟨"河长制办公室", "", .responsible, none, "考核的组织协调工作"⟩
theorem rule_9a0e18412545_37 (e : Evidence) :
    review check_9a0e18412545_37 e = .matched ↔ confirmed check_9a0e18412545_37 e :=
  matched_iff check_9a0e18412545_37 e
example : tests check_9a0e18412545_37 =
    [.matched, .outside, .pending, .otherOffice, .pending, .otherTask, .pending,
     .matched, .matched, .pending, .matched, .otherRole, .otherRole, .otherRole, .otherRole] := by rfl

/- 《吉林省消防条例》
https://flk.npc.gov.cn/detail?id=ff80818198a7eafa0198eabe1ed2412c
原文节选
第四条（节选）　各级人民政府负责本行政区域内的消防工作，
分工和明示地域核对
-/
def check_25a3e998ed82_4 : Rule :=
  ⟨"各级人民政府", "", .responsible, (some "本行政区域内的"), "消防工作"⟩
theorem rule_25a3e998ed82_4 (e : Evidence) :
    review check_25a3e998ed82_4 e = .matched ↔ confirmed check_25a3e998ed82_4 e :=
  matched_iff check_25a3e998ed82_4 e
example : tests check_25a3e998ed82_4 =
    [.matched, .outside, .pending, .otherOffice, .pending, .otherTask, .pending,
     .outsideArea, .pending, .pending, .matched, .otherRole, .otherRole, .otherRole, .otherRole] := by rfl

/- 《吉林省矿产资源储量管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161284e3a970cec
原文节选
第二十三条（节选）　省地质矿产主管部门负责全省矿产资源储量统计资料的汇总，
分工和明示地域核对
-/
def check_958672ca2485_23 : Rule :=
  ⟨"省地质矿产主管部门", "", .responsible, (some "全省"), "矿产资源储量统计资料的汇总"⟩
theorem rule_958672ca2485_23 (e : Evidence) :
    review check_958672ca2485_23 e = .matched ↔ confirmed check_958672ca2485_23 e :=
  matched_iff check_958672ca2485_23 e
example : tests check_958672ca2485_23 =
    [.matched, .outside, .pending, .otherOffice, .pending, .otherTask, .pending,
     .outsideArea, .pending, .pending, .matched, .otherRole, .otherRole, .otherRole, .otherRole] := by rfl

/- 《吉林省陆生野生动物保护条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24df58018c8a20791f51e6
原文节选
第六条（节选）　县级以上人民政府陆生野生动物保护主管部门主管本行政区域内陆生野生动物保护工作。
分工和明示地域核对
-/
def check_47e0ed5558c2_6 : Rule :=
  ⟨"县级以上人民政府陆生野生动物保护主管部门", "", .inCharge, (some "本行政区域内"), "陆生野生动物保护工作"⟩
theorem rule_47e0ed5558c2_6 (e : Evidence) :
    review check_47e0ed5558c2_6 e = .matched ↔ confirmed check_47e0ed5558c2_6 e :=
  matched_iff check_47e0ed5558c2_6 e
example : tests check_47e0ed5558c2_6 =
    [.matched, .outside, .pending, .otherOffice, .pending, .otherTask, .pending,
     .outsideArea, .pending, .pending, .otherRole, .matched, .otherRole, .otherRole, .otherRole] := by rfl

/- 《吉林省预算审查监督条例》
https://flk.npc.gov.cn/detail?id=2c90e5b9617a3e4901618841d70101c5
原文节选
第十二条（节选）　乡（镇）人民代表大会主席团组织本级人大代表听取选民和基层单位的意见，
分工和事项分别核对
-/
def check_18f635aab24a_12 : Rule :=
  ⟨"乡（镇）人民代表大会主席团", "", .organize, none, "本级人大代表听取选民和基层单位的意见"⟩
theorem rule_18f635aab24a_12 (e : Evidence) :
    review check_18f635aab24a_12 e = .matched ↔ confirmed check_18f635aab24a_12 e :=
  matched_iff check_18f635aab24a_12 e
example : tests check_18f635aab24a_12 =
    [.matched, .outside, .pending, .otherOffice, .pending, .otherTask, .pending,
     .matched, .matched, .pending, .otherRole, .otherRole, .otherRole, .matched, .otherRole] := by rfl

end LocalLaw.Supplement

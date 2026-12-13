import LocalLaw.ActionBasis

/- 仅核对明示的办理依据与行动记录。不从节选补写义务。
须先核实前文、主体、权限、例外、适用版本和期限，依据与行动限于同一件事。
未发现材料不等于已确认未办理。证据不足填待核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ActionBasis

/- 《广东省产品质量监督条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161284011ed7f8f
原文节选
第四十条（节选）　伪造检验数据或者伪造检验结论的，按照《产品质量法》的相关规定处理。
明列依据与办理记录核对
-/
def check_8eac5d407c67_40 : Rule :=
  ⟨"伪造检验数据或者伪造检验结论的，", .record, .rule, "按照《产品质量法》的相关规定", "处理"⟩
theorem rule_8eac5d407c67_40 (e : Evidence) :
    review check_8eac5d407c67_40 e = .matched ↔ confirmed check_8eac5d407c67_40 e :=
  matched_iff check_8eac5d407c67_40 e
example : tests check_8eac5d407c67_40 =
    [.matched, .outside, .pending, .noRecord, .pending, .pending, .deviation, .pending,
     .matched, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis] := by rfl

/- 《广东省人才发展条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb65c68cfd0167ba2b6c41254d
原文节选
第五条（节选）　省、市、县（市、区）人民政府有关部门按照各自职责，加强人才服务保障，
明列依据与办理记录核对
-/
def check_e065a9c9c60c_5 : Rule :=
  ⟨"省、市、县（市、区）人民政府有关部门", .record, .division, "按照各自职责", "加强人才服务保障"⟩
theorem rule_e065a9c9c60c_5 (e : Evidence) :
    review check_e065a9c9c60c_5 e = .matched ↔ confirmed check_e065a9c9c60c_5 e :=
  matched_iff check_e065a9c9c60c_5 e
example : tests check_e065a9c9c60c_5 =
    [.matched, .outside, .pending, .noRecord, .pending, .pending, .deviation, .pending,
     .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .matched, .wrongBasis] := by rfl

/- 《广东省人民代表大会常务委员会议事规则》
https://flk.npc.gov.cn/detail?id=ff8081818774f54101878ce3207024fb
原文节选
第二条（节选）　省人民代表大会常务委员会（以下简称常务委员会）坚持中国共产党的领导，依照法定职权和法定程序举行会议、开展工作。
明列依据与办理记录核对
-/
def check_b244498400a5_2 : Rule :=
  ⟨"省人民代表大会常务委员会（以下简称常务委员会）坚持中国共产党的领导，", .record, .process, "依照法定职权和法定程序", "举行会议、开展工作"⟩
theorem rule_b244498400a5_2 (e : Evidence) :
    review check_b244498400a5_2 e = .matched ↔ confirmed check_b244498400a5_2 e :=
  matched_iff check_b244498400a5_2 e
example : tests check_b244498400a5_2 =
    [.matched, .outside, .pending, .noRecord, .pending, .pending, .deviation, .pending,
     .wrongBasis, .wrongBasis, .wrongBasis, .matched, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis] := by rfl

/- 《广东省人民代表大会常务委员会议事规则》
https://flk.npc.gov.cn/detail?id=ff8081818774f54101878ce3207024fb
原文节选
第二十四条（节选）　地方性法规案的提出和审议以及审查地方性法规、自治条例和单行条例的具体程序，按照《广东省地方立法条例》的规定执行。
明列依据与办理记录核对
-/
def check_b244498400a5_24 : Rule :=
  ⟨"地方性法规案的提出和审议以及审查地方性法规、自治条例和单行条例的具体程序，", .record, .rule, "按照《广东省地方立法条例》的规定", "执行"⟩
theorem rule_b244498400a5_24 (e : Evidence) :
    review check_b244498400a5_24 e = .matched ↔ confirmed check_b244498400a5_24 e :=
  matched_iff check_b244498400a5_24 e
example : tests check_b244498400a5_24 =
    [.matched, .outside, .pending, .noRecord, .pending, .pending, .deviation, .pending,
     .matched, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis] := by rfl

/- 《广东省人民代表大会常务委员会议事规则》
https://flk.npc.gov.cn/detail?id=ff8081818774f54101878ce3207024fb
原文节选
第二十五条（节选）　人事任免案、撤职案的提出和审议，按照《广东省各级人民代表大会常务委员会人事任免办法》的规定执行。
明列依据与办理记录核对
-/
def check_b244498400a5_25 : Rule :=
  ⟨"人事任免案、撤职案的提出和审议，", .record, .rule, "按照《广东省各级人民代表大会常务委员会人事任免办法》的规定", "执行"⟩
theorem rule_b244498400a5_25 (e : Evidence) :
    review check_b244498400a5_25 e = .matched ↔ confirmed check_b244498400a5_25 e :=
  matched_iff check_b244498400a5_25 e
example : tests check_b244498400a5_25 =
    [.matched, .outside, .pending, .noRecord, .pending, .pending, .deviation, .pending,
     .matched, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis] := by rfl

/- 《广东省促进民族地区发展条例》
https://flk.npc.gov.cn/detail?id=ff8081819b5e2525019b696677be3d06
原文节选
第二十八条（节选）　民族地区农业转移人口到城镇定居的，按照规定享受与城镇居民同等的社会保障待遇。
明列依据与办理记录核对
-/
def check_f9501bf9e19b_28 : Rule :=
  ⟨"民族地区农业转移人口到城镇定居的，", .record, .rule, "按照规定", "享受与城镇居民同等的社会保障待遇"⟩
theorem rule_f9501bf9e19b_28 (e : Evidence) :
    review check_f9501bf9e19b_28 e = .matched ↔ confirmed check_f9501bf9e19b_28 e :=
  matched_iff check_f9501bf9e19b_28 e
example : tests check_f9501bf9e19b_28 =
    [.matched, .outside, .pending, .noRecord, .pending, .pending, .deviation, .pending,
     .matched, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis] := by rfl

/- 《广东省促进粤港澳气象合作发展条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72c4f019a48dd019471bc
原文节选
第十条（节选）　省气象主管机构根据跨区域大型赛事、节庆等重大活动的需要，推动与香港特别行政区、澳门特别行政区气象部门联合开展气象保障服务。
实际情况和需要核对
-/
def check_4559c37c485e_10 : Rule :=
  ⟨"省气象主管机构", .record, .need, "根据跨区域大型赛事、节庆等重大活动的需要", "推动与香港特别行政区、澳门特别行政区气象部门联合开展气象保障服务"⟩
theorem rule_4559c37c485e_10 (e : Evidence) :
    review check_4559c37c485e_10 e = .matched ↔ confirmed check_4559c37c485e_10 e :=
  matched_iff check_4559c37c485e_10 e
example : tests check_4559c37c485e_10 =
    [.matched, .outside, .pending, .noRecord, .pending, .pending, .deviation, .pending,
     .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .matched, .wrongBasis, .wrongBasis, .wrongBasis] := by rfl

/- 《广东省农村集体资产管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161285733a81686
原文节选
第四条（节选）　县级以上人民政府其他有关部门和单位按照各自职责对农村集体资产管理工作进行指导和监督。
明列依据与办理记录核对
-/
def check_4726bd58a5b3_4 : Rule :=
  ⟨"县级以上人民政府其他有关部门和单位", .record, .division, "按照各自职责", "对农村集体资产管理工作进行指导和监督"⟩
theorem rule_4726bd58a5b3_4 (e : Evidence) :
    review check_4726bd58a5b3_4 e = .matched ↔ confirmed check_4726bd58a5b3_4 e :=
  matched_iff check_4726bd58a5b3_4 e
example : tests check_4726bd58a5b3_4 =
    [.matched, .outside, .pending, .noRecord, .pending, .pending, .deviation, .pending,
     .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .matched, .wrongBasis] := by rfl

/- 《广东省厂务公开条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e8c061280b
原文节选
第五条（节选）　县级以上人民政府及其经济贸易、监察、劳动和社会保障、财政、审计、卫生等行政部门，根据各自职责实施本条例。
明列依据与办理记录核对
-/
def check_49e727816ee5_5 : Rule :=
  ⟨"县级以上人民政府及其经济贸易、监察、劳动和社会保障、财政、审计、卫生等行政部门，", .record, .division, "根据各自职责", "实施本条例"⟩
theorem rule_49e727816ee5_5 (e : Evidence) :
    review check_49e727816ee5_5 e = .matched ↔ confirmed check_49e727816ee5_5 e :=
  matched_iff check_49e727816ee5_5 e
example : tests check_49e727816ee5_5 =
    [.matched, .outside, .pending, .noRecord, .pending, .pending, .deviation, .pending,
     .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .matched, .wrongBasis] := by rfl

/- 《广东省历史文化名城名镇名村保护条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760195fac543303ff9
原文节选
第十五条（节选）　国家历史文化名城以及中国历史文化名镇、名村和中国历史文化街区保护规划的编制、审批，按照《历史文化名城名镇名村保护条例》以及国家有关规定执行。
明列依据与办理记录核对
-/
def check_4d2c208bd80d_15 : Rule :=
  ⟨"国家历史文化名城以及中国历史文化名镇、名村和中国历史文化街区保护规划的编制、审批，", .record, .rule, "按照《历史文化名城名镇名村保护条例》以及国家有关规定", "执行"⟩
theorem rule_4d2c208bd80d_15 (e : Evidence) :
    review check_4d2c208bd80d_15 e = .matched ↔ confirmed check_4d2c208bd80d_15 e :=
  matched_iff check_4d2c208bd80d_15 e
example : tests check_4d2c208bd80d_15 =
    [.matched, .outside, .pending, .noRecord, .pending, .pending, .deviation, .pending,
     .matched, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis] := by rfl

/- 《广东省司法鉴定管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817fd9859b01803bf2c1af4ee2
原文节选
第四十八条（节选）　误工补贴按照最高人民法院有关规定执行，
明列依据与办理记录核对
-/
def check_30a0141263f9_48 : Rule :=
  ⟨"误工补贴", .record, .rule, "按照最高人民法院有关规定", "执行"⟩
theorem rule_30a0141263f9_48 (e : Evidence) :
    review check_30a0141263f9_48 e = .matched ↔ confirmed check_30a0141263f9_48 e :=
  matched_iff check_30a0141263f9_48 e
example : tests check_30a0141263f9_48 =
    [.matched, .outside, .pending, .noRecord, .pending, .pending, .deviation, .pending,
     .matched, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis] := by rfl

/- 《广东省各级人民代表大会常务委员会人事任免办法》
https://flk.npc.gov.cn/detail?id=ff8081818225750b018286ef5f173fdd
原文节选
第六条（节选）　根据全国人民代表大会常务委员会的有关规定，任免专门人民法院审判人员的有关职务。
明列依据与办理记录核对
-/
def check_a81b6e60a31f_6 : Rule :=
  ⟨"", .record, .rule, "根据全国人民代表大会常务委员会的有关规定", "任免专门人民法院审判人员的有关职务"⟩
theorem rule_a81b6e60a31f_6 (e : Evidence) :
    review check_a81b6e60a31f_6 e = .matched ↔ confirmed check_a81b6e60a31f_6 e :=
  matched_iff check_a81b6e60a31f_6 e
example : tests check_a81b6e60a31f_6 =
    [.matched, .outside, .pending, .noRecord, .pending, .pending, .deviation, .pending,
     .matched, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis] := by rfl

/- 《广东省各级人民代表大会常务委员会规范性文件备案审查条例》
https://flk.npc.gov.cn/detail?id=ff808181915044450191550208ce078e
原文节选
第十九条（节选）　审查要求由县级以上人民代表大会有关的专门委员会、常务委员会工作机构按照职责分工进行审查、提出意见。
明列依据与办理记录核对
-/
def check_b392c501fc4c_19 : Rule :=
  ⟨"审查要求由县级以上人民代表大会有关的专门委员会、常务委员会工作机构", .record, .division, "按照职责分工", "进行审查、提出意见"⟩
theorem rule_b392c501fc4c_19 (e : Evidence) :
    review check_b392c501fc4c_19 e = .matched ↔ confirmed check_b392c501fc4c_19 e :=
  matched_iff check_b392c501fc4c_19 e
example : tests check_b392c501fc4c_19 =
    [.matched, .outside, .pending, .noRecord, .pending, .pending, .deviation, .pending,
     .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .matched, .wrongBasis] := by rfl

/- 《广东省各级人民代表大会选举实施细则》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612846d5c605f2
原文节选
第三十四条（节选）　选民根据选举委员会的规定，凭身份证或者选民证领取选票。
明列依据与办理记录核对
-/
def check_de57a38d7235_34 : Rule :=
  ⟨"选民", .record, .rule, "根据选举委员会的规定", "凭身份证或者选民证领取选票"⟩
theorem rule_de57a38d7235_34 (e : Evidence) :
    review check_de57a38d7235_34 e = .matched ↔ confirmed check_de57a38d7235_34 e :=
  matched_iff check_de57a38d7235_34 e
example : tests check_de57a38d7235_34 =
    [.matched, .outside, .pending, .noRecord, .pending, .pending, .deviation, .pending,
     .matched, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis] := by rfl

/- 《广东省土地管理条例》
https://flk.npc.gov.cn/detail?id=ff80818181669aeb0181709149613fb6
原文节选
第十条（节选）　专项规划由县级以上人民政府自然资源主管部门或者其他相关主管部门按照职责分工组织编制。
明列依据与办理记录核对
-/
def check_1495b88b4382_10 : Rule :=
  ⟨"专项规划由县级以上人民政府自然资源主管部门或者其他相关主管部门", .record, .division, "按照职责分工", "组织编制"⟩
theorem rule_1495b88b4382_10 (e : Evidence) :
    review check_1495b88b4382_10 e = .matched ↔ confirmed check_1495b88b4382_10 e :=
  matched_iff check_1495b88b4382_10 e
example : tests check_1495b88b4382_10 =
    [.matched, .outside, .pending, .noRecord, .pending, .pending, .deviation, .pending,
     .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .matched, .wrongBasis] := by rfl

/- 《广东省地名管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e6ed142614
原文节选
第十八条（节选）　行政区划名称的命名、更名，按照国家有关行政区划管理的规定办理。
明列依据与办理记录核对
-/
def check_de589094c9ee_18 : Rule :=
  ⟨"行政区划名称的命名、更名，", .record, .rule, "按照国家有关行政区划管理的规定", "办理"⟩
theorem rule_de589094c9ee_18 (e : Evidence) :
    review check_de589094c9ee_18 e = .matched ↔ confirmed check_de589094c9ee_18 e :=
  matched_iff check_de589094c9ee_18 e
example : tests check_de589094c9ee_18 =
    [.matched, .outside, .pending, .noRecord, .pending, .pending, .deviation, .pending,
     .matched, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis] := by rfl

/- 《广东省地方立法条例》
https://flk.npc.gov.cn/detail?id=ff8081818b288414018b37b0b2101ee0
原文节选
第二条（节选）　省人民政府和设区的市的人民政府规章的制定、修改和废止，依照立法法、国务院的有关规定执行。
明列依据与办理记录核对
-/
def check_a9ef6a47ad76_2 : Rule :=
  ⟨"省人民政府和设区的市的人民政府规章的制定、修改和废止，", .record, .rule, "依照立法法、国务院的有关规定", "执行"⟩
theorem rule_a9ef6a47ad76_2 (e : Evidence) :
    review check_a9ef6a47ad76_2 e = .matched ↔ confirmed check_a9ef6a47ad76_2 e :=
  matched_iff check_a9ef6a47ad76_2 e
example : tests check_a9ef6a47ad76_2 =
    [.matched, .outside, .pending, .noRecord, .pending, .pending, .deviation, .pending,
     .matched, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis] := by rfl

/- 《广东省大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff808181a1cf000801a21098d5353a21
原文节选
第二十条（节选）　地级以上市人民政府根据大气污染防治需要，限制高污染锅炉、炉窑的使用。
实际情况和需要核对
-/
def check_2365ca7868c5_20 : Rule :=
  ⟨"地级以上市人民政府", .record, .need, "根据大气污染防治需要", "限制高污染锅炉、炉窑的使用"⟩
theorem rule_2365ca7868c5_20 (e : Evidence) :
    review check_2365ca7868c5_20 e = .matched ↔ confirmed check_2365ca7868c5_20 e :=
  matched_iff check_2365ca7868c5_20 e
example : tests check_2365ca7868c5_20 =
    [.matched, .outside, .pending, .noRecord, .pending, .pending, .deviation, .pending,
     .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .matched, .wrongBasis, .wrongBasis, .wrongBasis] := by rfl

/- 《广东省实施《中华人民共和国城市居民委员会组织法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128371c4876a1
原文节选
第五条（节选）　居民委员会成员可以根据需要安排为专职或者兼职。
明列依据与可选行为核对
-/
def check_abc328e3d9af_5 : Rule :=
  ⟨"居民委员会成员", .option, .need, "根据需要", "安排为专职或者兼职"⟩
theorem rule_abc328e3d9af_5 (e : Evidence) :
    review check_abc328e3d9af_5 e = .matched ↔ confirmed check_abc328e3d9af_5 e :=
  matched_iff check_abc328e3d9af_5 e
example : tests check_abc328e3d9af_5 =
    [.matched, .outside, .pending, .unused, .pending, .pending, .deviation, .pending,
     .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .matched, .wrongBasis, .wrongBasis, .wrongBasis] := by rfl

/- 《广东省实施《中华人民共和国就业促进法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e10a581feb
原文节选
第三条（节选）　市、县（区）人民政府根据促进就业工作的需要，建立相应协调机制，
实际情况和需要核对
-/
def check_2445601d2c54_3 : Rule :=
  ⟨"市、县（区）人民政府", .record, .need, "根据促进就业工作的需要", "建立相应协调机制"⟩
theorem rule_2445601d2c54_3 (e : Evidence) :
    review check_2445601d2c54_3 e = .matched ↔ confirmed check_2445601d2c54_3 e :=
  matched_iff check_2445601d2c54_3 e
example : tests check_2445601d2c54_3 =
    [.matched, .outside, .pending, .noRecord, .pending, .pending, .deviation, .pending,
     .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .matched, .wrongBasis, .wrongBasis, .wrongBasis] := by rfl

/- 《广东省实施《中华人民共和国就业促进法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e10a581feb
原文节选
第十五条（节选）　对社会职业中介机构为就业困难人员、其他登记失业人员和在法定劳动年龄内的本省户籍农村劳动者提供免费职业介绍服务的，按照规定给予职业介绍补贴。
明列依据与办理记录核对
-/
def check_2445601d2c54_15 : Rule :=
  ⟨"对社会职业中介机构为就业困难人员、其他登记失业人员和在法定劳动年龄内的本省户籍农村劳动者提供免费职业介绍服务的，", .record, .rule, "按照规定", "给予职业介绍补贴"⟩
theorem rule_2445601d2c54_15 (e : Evidence) :
    review check_2445601d2c54_15 e = .matched ↔ confirmed check_2445601d2c54_15 e :=
  matched_iff check_2445601d2c54_15 e
example : tests check_2445601d2c54_15 =
    [.matched, .outside, .pending, .noRecord, .pending, .pending, .deviation, .pending,
     .matched, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis] := by rfl

/- 《广东省实施《中华人民共和国就业促进法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e10a581feb
原文节选
第三十三条（节选）　驻粤外国企业常驻代表机构招用中国雇员，应当按照国家规定，委托省人民政府或者国务院批准指定的机构办理有关手续，
明列依据与办理记录核对
-/
def check_2445601d2c54_33 : Rule :=
  ⟨"驻粤外国企业常驻代表机构招用中国雇员，", .duty, .rule, "按照国家规定", "委托省人民政府或者国务院批准指定的机构办理有关手续"⟩
theorem rule_2445601d2c54_33 (e : Evidence) :
    review check_2445601d2c54_33 e = .matched ↔ confirmed check_2445601d2c54_33 e :=
  matched_iff check_2445601d2c54_33 e
example : tests check_2445601d2c54_33 =
    [.matched, .outside, .pending, .missing, .pending, .pending, .deviation, .pending,
     .matched, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis] := by rfl

/- 《广东省实施《中华人民共和国循环经济促进法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e112bb1ff4
原文节选
第十九条（节选）　县级以上人民政府循环经济发展综合管理部门和其他相关部门依据各自职责，对强制回收的产品或者包装物回收情况依法进行监督检查。
明列依据与办理记录核对
-/
def check_c16cb11b4deb_19 : Rule :=
  ⟨"县级以上人民政府循环经济发展综合管理部门和其他相关部门", .record, .division, "依据各自职责", "对强制回收的产品或者包装物回收情况依法进行监督检查"⟩
theorem rule_c16cb11b4deb_19 (e : Evidence) :
    review check_c16cb11b4deb_19 e = .matched ↔ confirmed check_c16cb11b4deb_19 e :=
  matched_iff check_c16cb11b4deb_19 e
example : tests check_c16cb11b4deb_19 =
    [.matched, .outside, .pending, .noRecord, .pending, .pending, .deviation, .pending,
     .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .matched, .wrongBasis] := by rfl

/- 《广东省实施《中华人民共和国循环经济促进法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e112bb1ff4
原文节选
第四十二条（节选）　符合国家循环经济发展政策的企业及项目，按照现行国家税收规定享受税收优惠，
明列依据与办理记录核对
-/
def check_c16cb11b4deb_42 : Rule :=
  ⟨"符合国家循环经济发展政策的企业及项目，", .record, .rule, "按照现行国家税收规定", "享受税收优惠"⟩
theorem rule_c16cb11b4deb_42 (e : Evidence) :
    review check_c16cb11b4deb_42 e = .matched ↔ confirmed check_c16cb11b4deb_42 e :=
  matched_iff check_c16cb11b4deb_42 e
example : tests check_c16cb11b4deb_42 =
    [.matched, .outside, .pending, .noRecord, .pending, .pending, .deviation, .pending,
     .matched, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis] := by rfl

/- 《广东省工艺美术保护和发展条例》
https://flk.npc.gov.cn/detail?id=ff80818179c0e42e0179effc9ce5780e
原文节选
第三十二条（节选）　县级以上人民政府有关部门根据工艺美术产业发展需要，指导和支持工艺美术社会组织申请注册集体商标、证明商标、地理标志专用标志，
实际情况和需要核对
-/
def check_b2616f76cfd7_32 : Rule :=
  ⟨"县级以上人民政府有关部门", .record, .need, "根据工艺美术产业发展需要", "指导和支持工艺美术社会组织申请注册集体商标、证明商标、地理标志专用标志"⟩
theorem rule_b2616f76cfd7_32 (e : Evidence) :
    review check_b2616f76cfd7_32 e = .matched ↔ confirmed check_b2616f76cfd7_32 e :=
  matched_iff check_b2616f76cfd7_32 e
example : tests check_b2616f76cfd7_32 =
    [.matched, .outside, .pending, .noRecord, .pending, .pending, .deviation, .pending,
     .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .matched, .wrongBasis, .wrongBasis, .wrongBasis] := by rfl

/- 《广东省征兵工作规定》
https://flk.npc.gov.cn/detail?id=ff8081819dba0be4019dd21d108c6829
原文节选
第八条（节选）　县级以上人民政府征兵办公室按照规定对普通高等学校、技工院校的征兵工作给予适当补助，
明列依据与办理记录核对
-/
def check_6d95c28e5955_8 : Rule :=
  ⟨"县级以上人民政府征兵办公室", .record, .rule, "按照规定", "对普通高等学校、技工院校的征兵工作给予适当补助"⟩
theorem rule_6d95c28e5955_8 (e : Evidence) :
    review check_6d95c28e5955_8 e = .matched ↔ confirmed check_6d95c28e5955_8 e :=
  matched_iff check_6d95c28e5955_8 e
example : tests check_6d95c28e5955_8 =
    [.matched, .outside, .pending, .noRecord, .pending, .pending, .deviation, .pending,
     .matched, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis] := by rfl

/- 《广东省征兵工作规定》
https://flk.npc.gov.cn/detail?id=ff8081819dba0be4019dd21d108c6829
原文节选
第二十三条（节选）　应征公民在工作时间按照规定参加征兵体格检查、役前教育等征兵活动视为在本单位正常出勤，
明列依据与办理记录核对
-/
def check_6d95c28e5955_23 : Rule :=
  ⟨"应征公民在工作时间", .record, .rule, "按照规定", "参加征兵体格检查、役前教育等征兵活动视为在本单位正常出勤"⟩
theorem rule_6d95c28e5955_23 (e : Evidence) :
    review check_6d95c28e5955_23 e = .matched ↔ confirmed check_6d95c28e5955_23 e :=
  matched_iff check_6d95c28e5955_23 e
example : tests check_6d95c28e5955_23 =
    [.matched, .outside, .pending, .noRecord, .pending, .pending, .deviation, .pending,
     .matched, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis] := by rfl

/- 《广东省志愿服务条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d430176609eff7276bf
原文节选
第十一条（节选）　在志愿服务组织中，根据中国共产党章程的规定，设立中国共产党的基层组织，
明列依据与办理记录核对
-/
def check_2965f1952397_11 : Rule :=
  ⟨"在志愿服务组织中，", .record, .rule, "根据中国共产党章程的规定", "设立中国共产党的基层组织"⟩
theorem rule_2965f1952397_11 (e : Evidence) :
    review check_2965f1952397_11 e = .matched ↔ confirmed check_2965f1952397_11 e :=
  matched_iff check_2965f1952397_11 e
example : tests check_2965f1952397_11 =
    [.matched, .outside, .pending, .noRecord, .pending, .pending, .deviation, .pending,
     .matched, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis] := by rfl

/- 《广东省房地产开发经营条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d43017660b8c6b97752
原文节选
第十一条（节选）　开发经营企业依法取得土地使用权后不进行开发建设的，按国家有关规定处理。
明列依据与办理记录核对
-/
def check_b412aa7e86aa_11 : Rule :=
  ⟨"开发经营企业依法取得土地使用权后不进行开发建设的，", .record, .rule, "按国家有关规定", "处理"⟩
theorem rule_b412aa7e86aa_11 (e : Evidence) :
    review check_b412aa7e86aa_11 e = .matched ↔ confirmed check_b412aa7e86aa_11 e :=
  matched_iff check_b412aa7e86aa_11 e
example : tests check_b412aa7e86aa_11 =
    [.matched, .outside, .pending, .noRecord, .pending, .pending, .deviation, .pending,
     .matched, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis] := by rfl

/- 《广东省散居少数民族权益保障条例》
https://flk.npc.gov.cn/detail?id=ff808181842c261c0185055ab37e78eb
原文节选
第十二条（节选）　本条所述企业按照国家有关规定享受税收优惠。
明列依据与办理记录核对
-/
def check_6476eff2df5f_12 : Rule :=
  ⟨"本条所述企业", .record, .rule, "按照国家有关规定", "享受税收优惠"⟩
theorem rule_6476eff2df5f_12 (e : Evidence) :
    review check_6476eff2df5f_12 e = .matched ↔ confirmed check_6476eff2df5f_12 e :=
  matched_iff check_6476eff2df5f_12 e
example : tests check_6476eff2df5f_12 =
    [.matched, .outside, .pending, .noRecord, .pending, .pending, .deviation, .pending,
     .matched, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis] := by rfl

/- 《广东省查处生产销售假冒伪劣商品违法行为条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24df58018c5d2c313032d2
原文节选
第六十四条（节选）　依法没收的假冒伪劣商品和生产工具、设备、原材料、半成品，依照有关规定处理，
明列依据与办理记录核对
-/
def check_cc1bc7fc310f_64 : Rule :=
  ⟨"依法没收的假冒伪劣商品和生产工具、设备、原材料、半成品，", .record, .rule, "依照有关规定", "处理"⟩
theorem rule_cc1bc7fc310f_64 (e : Evidence) :
    review check_cc1bc7fc310f_64 e = .matched ↔ confirmed check_cc1bc7fc310f_64 e :=
  matched_iff check_cc1bc7fc310f_64 e
example : tests check_cc1bc7fc310f_64 =
    [.matched, .outside, .pending, .noRecord, .pending, .pending, .deviation, .pending,
     .matched, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis] := by rfl

/- 《广东省气象管理规定》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d778021673
原文节选
第九条（节选）　县级以上气象主管机构根据国家和地方气象事业发展需要，增设或迁移气象探测站点和重新布设气象设备，
实际情况和需要核对
-/
def check_0a929c6257c0_9 : Rule :=
  ⟨"县级以上气象主管机构", .record, .need, "根据国家和地方气象事业发展需要", "增设或迁移气象探测站点和重新布设气象设备"⟩
theorem rule_0a929c6257c0_9 (e : Evidence) :
    review check_0a929c6257c0_9 e = .matched ↔ confirmed check_0a929c6257c0_9 e :=
  matched_iff check_0a929c6257c0_9 e
example : tests check_0a929c6257c0_9 =
    [.matched, .outside, .pending, .noRecord, .pending, .pending, .deviation, .pending,
     .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .matched, .wrongBasis, .wrongBasis, .wrongBasis] := by rfl

/- 《广东省法律援助条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d612018f7a23b72a74f7
原文节选
第十一条（节选）　县级以上人民政府对在法律援助工作中做出突出贡献的组织和个人，按照有关规定给予表彰、奖励。
明列依据与办理记录核对
-/
def check_722b769ff7dd_11 : Rule :=
  ⟨"县级以上人民政府对在法律援助工作中做出突出贡献的组织和个人，", .record, .rule, "按照有关规定", "给予表彰、奖励"⟩
theorem rule_722b769ff7dd_11 (e : Evidence) :
    review check_722b769ff7dd_11 e = .matched ↔ confirmed check_722b769ff7dd_11 e :=
  matched_iff check_722b769ff7dd_11 e
example : tests check_722b769ff7dd_11 =
    [.matched, .outside, .pending, .noRecord, .pending, .pending, .deviation, .pending,
     .matched, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis] := by rfl

/- 《广东省流动人口服务管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816f21a161016f224028cc0312
原文节选
第三十二条（节选）　符合本省引进人才专业需求的流动人口的居住登记和服务管理依照省人民政府的有关规定执行。
明列依据与办理记录核对
-/
def check_a6d1dc385501_32 : Rule :=
  ⟨"符合本省引进人才专业需求的流动人口的居住登记和服务管理", .record, .rule, "依照省人民政府的有关规定", "执行"⟩
theorem rule_a6d1dc385501_32 (e : Evidence) :
    review check_a6d1dc385501_32 e = .matched ↔ confirmed check_a6d1dc385501_32 e :=
  matched_iff check_a6d1dc385501_32 e
example : tests check_a6d1dc385501_32 =
    [.matched, .outside, .pending, .noRecord, .pending, .pending, .deviation, .pending,
     .matched, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis] := by rfl

/- 《广东省海域使用管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817ca258e9017ca6fa12540ed1
原文节选
第二十九条（节选）　海域使用金标准和征收、使用管理，按照国家和省人民政府有关规定执行。
明列依据与办理记录核对
-/
def check_fc170a2f30e4_29 : Rule :=
  ⟨"海域使用金标准和征收、使用管理，", .record, .rule, "按照国家和省人民政府有关规定", "执行"⟩
theorem rule_fc170a2f30e4_29 (e : Evidence) :
    review check_fc170a2f30e4_29 e = .matched ↔ confirmed check_fc170a2f30e4_29 e :=
  matched_iff check_fc170a2f30e4_29 e
example : tests check_fc170a2f30e4_29 =
    [.matched, .outside, .pending, .noRecord, .pending, .pending, .deviation, .pending,
     .matched, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis] := by rfl

/- 《广东省深汕特别合作区条例》
https://flk.npc.gov.cn/detail?id=ff8081818b288414018b37a7c6db1e3c
原文节选
第九条（节选）　依照法定程序向合作区派出监察机构或者监察专员。
明列依据与办理记录核对
-/
def check_4b047e1ff6a9_9 : Rule :=
  ⟨"", .record, .process, "依照法定程序", "向合作区派出监察机构或者监察专员"⟩
theorem rule_4b047e1ff6a9_9 (e : Evidence) :
    review check_4b047e1ff6a9_9 e = .matched ↔ confirmed check_4b047e1ff6a9_9 e :=
  matched_iff check_4b047e1ff6a9_9 e
example : tests check_4b047e1ff6a9_9 =
    [.matched, .outside, .pending, .noRecord, .pending, .pending, .deviation, .pending,
     .wrongBasis, .wrongBasis, .wrongBasis, .matched, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis] := by rfl

/- 《广东省爱国卫生工作条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb65c68cfd0167f8acdd9f6682
原文节选
第五十六条（节选）　学校、学前教育机构应当按照国家和省有关要求开设健康教育课程、开展健康教育活动，
明列依据与办理记录核对
-/
def check_27e71cb82a11_56 : Rule :=
  ⟨"学校、学前教育机构", .duty, .requirement, "按照国家和省有关要求", "开设健康教育课程、开展健康教育活动"⟩
theorem rule_27e71cb82a11_56 (e : Evidence) :
    review check_27e71cb82a11_56 e = .matched ↔ confirmed check_27e71cb82a11_56 e :=
  matched_iff check_27e71cb82a11_56 e
example : tests check_27e71cb82a11_56 =
    [.matched, .outside, .pending, .missing, .pending, .pending, .deviation, .pending,
     .wrongBasis, .wrongBasis, .matched, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis] := by rfl

/- 《广东省生态环境教育条例》
https://flk.npc.gov.cn/detail?id=ff8081818b2884d0018b37aa90d11cd9
原文节选
第十九条（节选）　对在生态环境教育工作中做出突出贡献的集体和个人，按照有关规定予以表彰奖励。
明列依据与办理记录核对
-/
def check_0e0f04755d60_19 : Rule :=
  ⟨"对在生态环境教育工作中做出突出贡献的集体和个人，", .record, .rule, "按照有关规定", "予以表彰奖励"⟩
theorem rule_0e0f04755d60_19 (e : Evidence) :
    review check_0e0f04755d60_19 e = .matched ↔ confirmed check_0e0f04755d60_19 e :=
  matched_iff check_0e0f04755d60_19 e
example : tests check_0e0f04755d60_19 =
    [.matched, .outside, .pending, .noRecord, .pending, .pending, .deviation, .pending,
     .matched, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis] := by rfl

/- 《广东省盐业管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161285727161677
原文节选
第十九条（节选）　纯碱、烧碱生产用盐按国家有关规定实行合同订货并限于纯碱、烧碱生产企业内自用，
明列依据与办理记录核对
-/
def check_c7a0b5ac66f3_19 : Rule :=
  ⟨"纯碱、烧碱生产用盐", .record, .rule, "按国家有关规定", "实行合同订货并限于纯碱、烧碱生产企业内自用"⟩
theorem rule_c7a0b5ac66f3_19 (e : Evidence) :
    review check_c7a0b5ac66f3_19 e = .matched ↔ confirmed check_c7a0b5ac66f3_19 e :=
  matched_iff check_c7a0b5ac66f3_19 e
example : tests check_c7a0b5ac66f3_19 =
    [.matched, .outside, .pending, .noRecord, .pending, .pending, .deviation, .pending,
     .matched, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis] := by rfl

/- 《广东省社会养老保险条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612841dd9a015f
原文节选
第十条（节选）　被保险人上年度月平均工资高于或者低于省政府规定标准的，按照省政府规定执行。
明列依据与办理记录核对
-/
def check_dbc68c29efae_10 : Rule :=
  ⟨"被保险人上年度月平均工资高于或者低于省政府规定标准的，", .record, .rule, "按照省政府规定", "执行"⟩
theorem rule_dbc68c29efae_10 (e : Evidence) :
    review check_dbc68c29efae_10 e = .matched ↔ confirmed check_dbc68c29efae_10 e :=
  matched_iff check_dbc68c29efae_10 e
example : tests check_dbc68c29efae_10 =
    [.matched, .outside, .pending, .noRecord, .pending, .pending, .deviation, .pending,
     .matched, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis] := by rfl

/- 《广东省社会养老保险条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612841dd9a015f
原文节选
第二十一条（节选）　养老保险基金管理按国家规定执行。
明列依据与办理记录核对
-/
def check_dbc68c29efae_21 : Rule :=
  ⟨"养老保险基金管理", .record, .rule, "按国家规定", "执行"⟩
theorem rule_dbc68c29efae_21 (e : Evidence) :
    review check_dbc68c29efae_21 e = .matched ↔ confirmed check_dbc68c29efae_21 e :=
  matched_iff check_dbc68c29efae_21 e
example : tests check_dbc68c29efae_21 =
    [.matched, .outside, .pending, .noRecord, .pending, .pending, .deviation, .pending,
     .matched, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis] := by rfl

/- 《广东省社会救助条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd40175643832ae301d
原文节选
第三十二条（节选）　因灾遇难、失踪人员的亲属按照有关规定享受因灾遇难、失踪人员亲属抚慰金。
明列依据与办理记录核对
-/
def check_8df9b92c80c1_32 : Rule :=
  ⟨"因灾遇难、失踪人员的亲属", .record, .rule, "按照有关规定", "享受因灾遇难、失踪人员亲属抚慰金"⟩
theorem rule_8df9b92c80c1_32 (e : Evidence) :
    review check_8df9b92c80c1_32 e = .matched ↔ confirmed check_8df9b92c80c1_32 e :=
  matched_iff check_8df9b92c80c1_32 e
example : tests check_8df9b92c80c1_32 =
    [.matched, .outside, .pending, .noRecord, .pending, .pending, .deviation, .pending,
     .matched, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis] := by rfl

/- 《广东省航道管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d4e77113ed
原文节选
第十五条（节选）　或委托该辖区的航道部门设置和管理，按有关规定承担设置和维护费用。
明列依据与办理记录核对
-/
def check_07285a1726b2_15 : Rule :=
  ⟨"或委托该辖区的航道部门设置和管理，", .record, .rule, "按有关规定", "承担设置和维护费用"⟩
theorem rule_07285a1726b2_15 (e : Evidence) :
    review check_07285a1726b2_15 e = .matched ↔ confirmed check_07285a1726b2_15 e :=
  matched_iff check_07285a1726b2_15 e
example : tests check_07285a1726b2_15 =
    [.matched, .outside, .pending, .noRecord, .pending, .pending, .deviation, .pending,
     .matched, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis] := by rfl

/- 《广东省行政机构设置和编制管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128575f6b16af
原文节选
第二十九条（节选）　行政机构的领导职数，按照《中华人民共和国地方各级人民代表大会和地方各级人民政府组织法》的有关规定确定。
明列依据与办理记录核对
-/
def check_1606ed57b61b_29 : Rule :=
  ⟨"行政机构的领导职数，", .record, .rule, "按照《中华人民共和国地方各级人民代表大会和地方各级人民政府组织法》的有关规定", "确定"⟩
theorem rule_1606ed57b61b_29 (e : Evidence) :
    review check_1606ed57b61b_29 e = .matched ↔ confirmed check_1606ed57b61b_29 e :=
  matched_iff check_1606ed57b61b_29 e
example : tests check_1606ed57b61b_29 =
    [.matched, .outside, .pending, .noRecord, .pending, .pending, .deviation, .pending,
     .matched, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis] := by rfl

/- 《广东省计算机信息系统安全保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e6d06925f5
原文节选
第二十四条（节选）　计算机信息系统安全等级保护中密码的配备、使用和管理等，应当按照国家密码管理的有关规定执行。
明列依据与办理记录核对
-/
def check_ff0f08617738_24 : Rule :=
  ⟨"计算机信息系统安全等级保护中密码的配备、使用和管理等，", .duty, .rule, "按照国家密码管理的有关规定", "执行"⟩
theorem rule_ff0f08617738_24 (e : Evidence) :
    review check_ff0f08617738_24 e = .matched ↔ confirmed check_ff0f08617738_24 e :=
  matched_iff check_ff0f08617738_24 e
example : tests check_ff0f08617738_24 =
    [.matched, .outside, .pending, .missing, .pending, .pending, .deviation, .pending,
     .matched, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis] := by rfl

/- 《广东省防汛防旱防风条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb692e8155016a0a6ce5f37161
原文节选
第八条（节选）　地级以上市人民政府防汛防旱防风指挥机构可以根据当地实际情况，确定并公布本行政区域提前进入汛期或者延后结束汛期。
明列依据与可选行为核对
-/
def check_86217c80e785_8 : Rule :=
  ⟨"地级以上市人民政府防汛防旱防风指挥机构", .option, .circumstance, "根据当地实际情况", "确定并公布本行政区域提前进入汛期或者延后结束汛期"⟩
theorem rule_86217c80e785_8 (e : Evidence) :
    review check_86217c80e785_8 e = .matched ↔ confirmed check_86217c80e785_8 e :=
  matched_iff check_86217c80e785_8 e
example : tests check_86217c80e785_8 =
    [.matched, .outside, .pending, .unused, .pending, .pending, .deviation, .pending,
     .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .matched, .wrongBasis, .wrongBasis] := by rfl

/- 《湛江经济技术开发区条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127de24841ce9
原文节选
第三十一条（节选）　可以根据生产、科研、经营的需要，自行确定其机构设置和人员编制，
明列依据与可选行为核对
-/
def check_9c7d64412b9d_31 : Rule :=
  ⟨"", .option, .need, "根据生产、科研、经营的需要", "自行确定其机构设置和人员编制"⟩
theorem rule_9c7d64412b9d_31 (e : Evidence) :
    review check_9c7d64412b9d_31 e = .matched ↔ confirmed check_9c7d64412b9d_31 e :=
  matched_iff check_9c7d64412b9d_31 e
example : tests check_9c7d64412b9d_31 =
    [.matched, .outside, .pending, .unused, .pending, .pending, .deviation, .pending,
     .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .matched, .wrongBasis, .wrongBasis, .wrongBasis] := by rfl

end LocalLaw.Supplement

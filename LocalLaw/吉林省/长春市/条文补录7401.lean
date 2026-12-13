import LocalLaw.ActionBasis

/- 仅核对明示的办理依据与行动记录。不从节选补写义务。
须先核实前文、主体、权限、例外、适用版本和期限，依据与行动限于同一件事。
未发现材料不等于已确认未办理。证据不足填待核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ActionBasis

/- 《长春市人民代表大会常务委员会议事规则》
https://flk.npc.gov.cn/detail?id=ff80818187c296200188243c0d955e3e
原文节选
第二条（节选）　常务委员会坚持中国共产党的领导，依照法定职权和法定程序举行会议、开展工作。
明列依据与办理记录核对
-/
def check_9873515ea450_2 : Rule :=
  ⟨"常务委员会坚持中国共产党的领导，", .record, .process, "依照法定职权和法定程序", "举行会议、开展工作"⟩
theorem rule_9873515ea450_2 (e : Evidence) :
    review check_9873515ea450_2 e = .matched ↔ confirmed check_9873515ea450_2 e :=
  matched_iff check_9873515ea450_2 e
example : tests check_9873515ea450_2 =
    [.matched, .outside, .pending, .noRecord, .pending, .pending, .deviation, .pending,
     .wrongBasis, .wrongBasis, .wrongBasis, .matched, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis] := by rfl

/- 《长春市养老服务条例》
https://flk.npc.gov.cn/detail?id=ff8081818e750aac018ef46e32d22e46
原文节选
第六十五条（节选）　市、县（市）区人民政府对符合条件的养老服务从业人员，按照有关规定给予补贴和奖励。
明列依据与办理记录核对
-/
def check_1f7058b70cb9_65 : Rule :=
  ⟨"市、县（市）区人民政府对符合条件的养老服务从业人员，", .record, .rule, "按照有关规定", "给予补贴和奖励"⟩
theorem rule_1f7058b70cb9_65 (e : Evidence) :
    review check_1f7058b70cb9_65 e = .matched ↔ confirmed check_1f7058b70cb9_65 e :=
  matched_iff check_1f7058b70cb9_65 e
example : tests check_1f7058b70cb9_65 =
    [.matched, .outside, .pending, .noRecord, .pending, .pending, .deviation, .pending,
     .matched, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis] := by rfl

/- 《长春市农业技术推广条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612814b7a25557
原文节选
第十五条（节选）　农业技术推广机构的人员编制，按国家编制管理有关规定核定，
明列依据与办理记录核对
-/
def check_f2cfa542b52f_15 : Rule :=
  ⟨"农业技术推广机构的人员编制，", .record, .rule, "按国家编制管理有关规定", "核定"⟩
theorem rule_f2cfa542b52f_15 (e : Evidence) :
    review check_f2cfa542b52f_15 e = .matched ↔ confirmed check_f2cfa542b52f_15 e :=
  matched_iff check_f2cfa542b52f_15 e
example : tests check_f2cfa542b52f_15 =
    [.matched, .outside, .pending, .noRecord, .pending, .pending, .deviation, .pending,
     .matched, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis] := by rfl

/- 《长春市历史文化名城保护条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01941098681647e2
原文节选
第十四条（节选）　保护对象的申报和批准，按照有关规定执行。
明列依据与办理记录核对
-/
def check_f7ea3c4dc2b8_14 : Rule :=
  ⟨"保护对象的申报和批准，", .record, .rule, "按照有关规定", "执行"⟩
theorem rule_f7ea3c4dc2b8_14 (e : Evidence) :
    review check_f7ea3c4dc2b8_14 e = .matched ↔ confirmed check_f7ea3c4dc2b8_14 e :=
  matched_iff check_f7ea3c4dc2b8_14 e
example : tests check_f7ea3c4dc2b8_14 =
    [.matched, .outside, .pending, .noRecord, .pending, .pending, .deviation, .pending,
     .matched, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis] := by rfl

/- 《长春市地名管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697220019bba35c22e1f9d
原文节选
第二十五条（节选）　地名档案按照国家和省有关部门的规定进行管理、利用，
明列依据与办理记录核对
-/
def check_9a81fb0719e0_25 : Rule :=
  ⟨"地名档案", .record, .rule, "按照国家和省有关部门的规定", "进行管理、利用"⟩
theorem rule_9a81fb0719e0_25 (e : Evidence) :
    review check_9a81fb0719e0_25 e = .matched ↔ confirmed check_9a81fb0719e0_25 e :=
  matched_iff check_9a81fb0719e0_25 e
example : tests check_9a81fb0719e0_25 =
    [.matched, .outside, .pending, .noRecord, .pending, .pending, .deviation, .pending,
     .matched, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis] := by rfl

/- 《长春市城市公共汽电车客运管理条例》
https://flk.npc.gov.cn/detail?id=ff80818198a7eafa0198f05fcd425f10
原文节选
第四十八条（节选）　客运班线公交化改造线路的运营服务及管理，按照国家和省相关规定执行，
明列依据与办理记录核对
-/
def check_73c706626289_48 : Rule :=
  ⟨"客运班线公交化改造线路的运营服务及管理，", .record, .rule, "按照国家和省相关规定", "执行"⟩
theorem rule_73c706626289_48 (e : Evidence) :
    review check_73c706626289_48 e = .matched ↔ confirmed check_73c706626289_48 e :=
  matched_iff check_73c706626289_48 e
example : tests check_73c706626289_48 =
    [.matched, .outside, .pending, .noRecord, .pending, .pending, .deviation, .pending,
     .matched, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis] := by rfl

/- 《长春市学前教育条例》
https://flk.npc.gov.cn/detail?id=ff8081817ac3a53a017ac6bb4f230e42
原文节选
第三十六条（节选）　幼儿园缴纳水、电、燃气等公用事业费用，按照中小学缴纳公用事业费用的有关规定执行。
明列依据与办理记录核对
-/
def check_d9106782bc39_36 : Rule :=
  ⟨"幼儿园缴纳水、电、燃气等公用事业费用，", .record, .rule, "按照中小学缴纳公用事业费用的有关规定", "执行"⟩
theorem rule_d9106782bc39_36 (e : Evidence) :
    review check_d9106782bc39_36 e = .matched ↔ confirmed check_d9106782bc39_36 e :=
  matched_iff check_d9106782bc39_36 e
example : tests check_d9106782bc39_36 =
    [.matched, .outside, .pending, .noRecord, .pending, .pending, .deviation, .pending,
     .matched, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis] := by rfl

/- 《长春市少数民族权益保障条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b019666b5abd64bb9
原文节选
第八条（节选）　公民的民族成份依照国家有关规定确定，
明列依据与办理记录核对
-/
def check_0f14257b68c7_8 : Rule :=
  ⟨"公民的民族成份", .record, .rule, "依照国家有关规定", "确定"⟩
theorem rule_0f14257b68c7_8 (e : Evidence) :
    review check_0f14257b68c7_8 e = .matched ↔ confirmed check_0f14257b68c7_8 e :=
  matched_iff check_0f14257b68c7_8 e
example : tests check_0f14257b68c7_8 =
    [.matched, .outside, .pending, .noRecord, .pending, .pending, .deviation, .pending,
     .matched, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis] := by rfl

/- 《长春市少数民族权益保障条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b019666b5abd64bb9
原文节选
第二十二条（节选）　民族乡依照法律、法规和国家其他有关规定管理和保护本乡的自然资源，
明列依据与办理记录核对
-/
def check_0f14257b68c7_22 : Rule :=
  ⟨"民族乡", .record, .rule, "依照法律、法规和国家其他有关规定", "管理和保护本乡的自然资源"⟩
theorem rule_0f14257b68c7_22 (e : Evidence) :
    review check_0f14257b68c7_22 e = .matched ↔ confirmed check_0f14257b68c7_22 e :=
  matched_iff check_0f14257b68c7_22 e
example : tests check_0f14257b68c7_22 =
    [.matched, .outside, .pending, .noRecord, .pending, .pending, .deviation, .pending,
     .matched, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis] := by rfl

/- 《长春市少数民族权益保障条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b019666b5abd64bb9
原文节选
第二十六条（节选）　对义务教育后阶段报考各级各类学校的少数民族考生，可以根据有关规定给予照顾。
明列依据与可选行为核对
-/
def check_0f14257b68c7_26 : Rule :=
  ⟨"对义务教育后阶段报考各级各类学校的少数民族考生，", .option, .rule, "根据有关规定", "给予照顾"⟩
theorem rule_0f14257b68c7_26 (e : Evidence) :
    review check_0f14257b68c7_26 e = .matched ↔ confirmed check_0f14257b68c7_26 e :=
  matched_iff check_0f14257b68c7_26 e
example : tests check_0f14257b68c7_26 =
    [.matched, .outside, .pending, .unused, .pending, .pending, .deviation, .pending,
     .matched, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis] := by rfl

/- 《长春市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f1276019666b4445c7e1a
原文节选
第六十一条（节选）　按照环境卫生设施建设定额指标和设置标准配套建设的环境卫生设施，
明列依据与办理记录核对
-/
def check_19bd959a2791_61 : Rule :=
  ⟨"", .record, .standard, "按照环境卫生设施建设定额指标和设置标准", "配套建设的环境卫生设施"⟩
theorem rule_19bd959a2791_61 (e : Evidence) :
    review check_19bd959a2791_61 e = .matched ↔ confirmed check_19bd959a2791_61 e :=
  matched_iff check_19bd959a2791_61 e
example : tests check_19bd959a2791_61 =
    [.matched, .outside, .pending, .noRecord, .pending, .pending, .deviation, .pending,
     .wrongBasis, .matched, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis] := by rfl

/- 《长春市市政设施管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817e00906b017e051de6b70bb3
原文节选
第十六条（节选）　规划道路红线或者现状道路边线与合法建筑物外缘之间的开放式场地，产权单位应当按照市政设施的标准管理和维修养护，
明列依据与办理记录核对
-/
def check_232aed0c9b24_16 : Rule :=
  ⟨"规划道路红线或者现状道路边线与合法建筑物外缘之间的开放式场地，产权单位", .duty, .standard, "按照市政设施的标准", "管理和维修养护"⟩
theorem rule_232aed0c9b24_16 (e : Evidence) :
    review check_232aed0c9b24_16 e = .matched ↔ confirmed check_232aed0c9b24_16 e :=
  matched_iff check_232aed0c9b24_16 e
example : tests check_232aed0c9b24_16 =
    [.matched, .outside, .pending, .missing, .pending, .pending, .deviation, .pending,
     .wrongBasis, .matched, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis] := by rfl

/- 《长春市残疾人保障若干规定》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f680a936dd
原文节选
第十三条（节选）　对个体就业和灵活就业的贫困残疾人，按照国家和省、市的有关规定给予基本养老保险缴费补贴。
明列依据与办理记录核对
-/
def check_173809891173_13 : Rule :=
  ⟨"对个体就业和灵活就业的贫困残疾人，", .record, .rule, "按照国家和省、市的有关规定", "给予基本养老保险缴费补贴"⟩
theorem rule_173809891173_13 (e : Evidence) :
    review check_173809891173_13 e = .matched ↔ confirmed check_173809891173_13 e :=
  matched_iff check_173809891173_13 e
example : tests check_173809891173_13 =
    [.matched, .outside, .pending, .noRecord, .pending, .pending, .deviation, .pending,
     .matched, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis] := by rfl

/- 《长春市生活垃圾分类管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96c128b4c016c6a96f8da04dc
原文节选
第二十条（节选）　公共机构、相关企业及居民小区应当按照要求配套设置生活垃圾分类收集容器。
明列依据与办理记录核对
-/
def check_37a5d2476fb6_20 : Rule :=
  ⟨"公共机构、相关企业及居民小区", .duty, .requirement, "按照要求", "配套设置生活垃圾分类收集容器"⟩
theorem rule_37a5d2476fb6_20 (e : Evidence) :
    review check_37a5d2476fb6_20 e = .matched ↔ confirmed check_37a5d2476fb6_20 e :=
  matched_iff check_37a5d2476fb6_20 e
example : tests check_37a5d2476fb6_20 =
    [.matched, .outside, .pending, .missing, .pending, .pending, .deviation, .pending,
     .wrongBasis, .wrongBasis, .matched, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis] := by rfl

/- 《长春市科技创新条例》
https://flk.npc.gov.cn/detail?id=ff80818180e0a44101812380c6742232
原文节选
第六十三条（节选）　对开发科技保险新产品的保险机构、投保的科技企业，按照有关规定给予支持。
明列依据与办理记录核对
-/
def check_61cff7ee9619_63 : Rule :=
  ⟨"对开发科技保险新产品的保险机构、投保的科技企业，", .record, .rule, "按照有关规定", "给予支持"⟩
theorem rule_61cff7ee9619_63 (e : Evidence) :
    review check_61cff7ee9619_63 e = .matched ↔ confirmed check_61cff7ee9619_63 e :=
  matched_iff check_61cff7ee9619_63 e
example : tests check_61cff7ee9619_63 =
    [.matched, .outside, .pending, .noRecord, .pending, .pending, .deviation, .pending,
     .matched, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis] := by rfl

/- 《长春市统计管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c10170850120710ca8
原文节选
第九条（节选）　国家机关、企业事业单位和其他组织以及个体工商户和个人等统计调查对象，应当依据有关法律、法规和国家有关规定，真实、准确、完整、及时地提供统计资料，
明列依据与办理记录核对
-/
def check_b878de13e74a_9 : Rule :=
  ⟨"国家机关、企业事业单位和其他组织以及个体工商户和个人等统计调查对象，", .duty, .rule, "依据有关法律、法规和国家有关规定", "真实、准确、完整、及时地提供统计资料"⟩
theorem rule_b878de13e74a_9 (e : Evidence) :
    review check_b878de13e74a_9 e = .matched ↔ confirmed check_b878de13e74a_9 e :=
  matched_iff check_b878de13e74a_9 e
example : tests check_b878de13e74a_9 =
    [.matched, .outside, .pending, .missing, .pending, .pending, .deviation, .pending,
     .matched, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis] := by rfl

/- 《长春市肉品管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96a292396016bbac8087e2cf5
原文节选
第九条（节选）　设立畜禽屠宰厂(场)的条件，按照《吉林省畜禽屠宰管理条例》的规定执行。
明列依据与办理记录核对
-/
def check_d77b6c85b624_9 : Rule :=
  ⟨"设立畜禽屠宰厂(场)的条件，", .record, .rule, "按照《吉林省畜禽屠宰管理条例》的规定", "执行"⟩
theorem rule_d77b6c85b624_9 (e : Evidence) :
    review check_d77b6c85b624_9 e = .matched ↔ confirmed check_d77b6c85b624_9 e :=
  matched_iff check_d77b6c85b624_9 e
example : tests check_d77b6c85b624_9 =
    [.matched, .outside, .pending, .noRecord, .pending, .pending, .deviation, .pending,
     .matched, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis] := by rfl

/- 《长春市轨道交通管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f69d4036ff
原文节选
第五条（节选）　轨道交通沿线各县（市）、区人民政府应当按照市人民政府规定，在资金、土地、建设、安全管理等方面配合做好轨道交通建设、运营的相关工作。
明列依据与办理记录核对
-/
def check_2ed894ca30c5_5 : Rule :=
  ⟨"轨道交通沿线各县（市）、区人民政府", .duty, .rule, "按照市人民政府规定", "在资金、土地、建设、安全管理等方面配合做好轨道交通建设、运营的相关工作"⟩
theorem rule_2ed894ca30c5_5 (e : Evidence) :
    review check_2ed894ca30c5_5 e = .matched ↔ confirmed check_2ed894ca30c5_5 e :=
  matched_iff check_2ed894ca30c5_5 e
example : tests check_2ed894ca30c5_5 =
    [.matched, .outside, .pending, .missing, .pending, .pending, .deviation, .pending,
     .matched, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis] := by rfl

/- 《长春市饮用水水源保护条例》
https://flk.npc.gov.cn/detail?id=ff8081817e581772017e754f370278ba
原文节选
第三条（节选）　本条例规定之外的其他分散式饮用水水源的保护和管理依照国家有关规定执行。
明列依据与办理记录核对
-/
def check_5c11ad1a5271_3 : Rule :=
  ⟨"本条例规定之外的其他分散式饮用水水源的保护和管理", .record, .rule, "依照国家有关规定", "执行"⟩
theorem rule_5c11ad1a5271_3 (e : Evidence) :
    review check_5c11ad1a5271_3 e = .matched ↔ confirmed check_5c11ad1a5271_3 e :=
  matched_iff check_5c11ad1a5271_3 e
example : tests check_5c11ad1a5271_3 =
    [.matched, .outside, .pending, .noRecord, .pending, .pending, .deviation, .pending,
     .matched, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis] := by rfl

/- 《长春高新技术产业开发区条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612814342154d1
原文节选
第十二条（节选）　高新区根据有关规定，从实际需要出发，
明列依据与办理记录核对
-/
def check_4604e8b75234_12 : Rule :=
  ⟨"高新区", .record, .rule, "根据有关规定", "从实际需要出发"⟩
theorem rule_4604e8b75234_12 (e : Evidence) :
    review check_4604e8b75234_12 e = .matched ↔ confirmed check_4604e8b75234_12 e :=
  matched_iff check_4604e8b75234_12 e
example : tests check_4604e8b75234_12 =
    [.matched, .outside, .pending, .noRecord, .pending, .pending, .deviation, .pending,
     .matched, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis] := by rfl

end LocalLaw.Supplement

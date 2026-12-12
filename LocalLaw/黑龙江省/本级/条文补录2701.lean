import LocalLaw.Benchmarks

/- 对照原文核对依据、途径、需结合的情形或两端的特定关系。所引对象及行为均保留其内部限定。
主体、条件、时点、例外和完整含义依赖全文及外部事实，其他分句另核。
关系型要求核对原文指明的衔接、协调等关系。其他类型还核对是否采取了相应行动。
依据版本、比较对象或判断标准不明确时保留待核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Benchmarks

/- 《中国（黑龙江）自由贸易试验区条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d70e018f6050efd54c5d
原文节选
第四十四条（节选）　自贸试验区发展规划应当与省和各片区所在地设区的市国土空间规划相衔接。
衔接关系核对
-/
def check_113d7b3ae463_44 : Rule := ⟨"自贸试验区发展规划", .relation, "与", "省和各片区所在地设区的市国土空间规划", "相衔接"⟩
theorem rule_113d7b3ae463_44 (e : Evidence) :
    review check_113d7b3ae463_44 e = .met ↔ fulfilled check_113d7b3ae463_44 e :=
  met_iff check_113d7b3ae463_44 e
example : tests check_113d7b3ae463_44 =
    [.pending, .pending, .pending, .met, .met, .met, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《黑龙江省五大连池世界地质公园保护条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebf89b036558c
原文节选
第十三条（节选）　管委会应当按照总体规划的规定，有计划地组织核心区内的现有居民逐步迁出。
遵照依据核对
-/
def check_c8471662bcb3_13 : Rule := ⟨"管委会", .source, "按照", "总体规划的规定", "有计划地组织核心区内的现有居民逐步迁出"⟩
theorem rule_c8471662bcb3_13 (e : Evidence) :
    review check_c8471662bcb3_13 e = .met ↔ fulfilled check_c8471662bcb3_13 e :=
  met_iff check_c8471662bcb3_13 e
example : tests check_c8471662bcb3_13 =
    [.met, .pending, .pending, .pending, .omitted, .pending, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《黑龙江省五大连池世界地质公园保护条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebf89b036558c
原文节选
第二十八条（节选）　管委会应当根据总体规划确定景区、景点的环境容量，
遵照依据核对
-/
def check_c8471662bcb3_28 : Rule := ⟨"管委会", .source, "根据", "总体规划", "确定景区、景点的环境容量"⟩
theorem rule_c8471662bcb3_28 (e : Evidence) :
    review check_c8471662bcb3_28 e = .met ↔ fulfilled check_c8471662bcb3_28 e :=
  met_iff check_c8471662bcb3_28 e
example : tests check_c8471662bcb3_28 =
    [.met, .pending, .pending, .pending, .omitted, .pending, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《黑龙江省五大连池世界地质公园保护条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebf89b036558c
原文节选
第三十条（节选）　管委会应当采取有效措施，做好地质公园内的环境卫生工作，
明示途径核对
-/
def check_c8471662bcb3_30 : Rule := ⟨"管委会", .means, "采取", "有效措施", "做好地质公园内的环境卫生工作"⟩
theorem rule_c8471662bcb3_30 (e : Evidence) :
    review check_c8471662bcb3_30 e = .met ↔ fulfilled check_c8471662bcb3_30 e :=
  met_iff check_c8471662bcb3_30 e
example : tests check_c8471662bcb3_30 =
    [.pending, .met, .pending, .pending, .omitted, .pending, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《黑龙江省人民代表大会代表建议、批评和意见办理工作条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161283b842b7af0
原文节选
第八条（节选）　联名提出的，领衔代表应当采取适当的方式，使其他联名代表了解建议、批评和意见的内容，
明示途径核对
-/
def check_9ec88050963a_8 : Rule := ⟨"联名提出的，领衔代表", .means, "采取", "适当的方式", "使其他联名代表了解建议、批评和意见的内容"⟩
theorem rule_9ec88050963a_8 (e : Evidence) :
    review check_9ec88050963a_8 e = .met ↔ fulfilled check_9ec88050963a_8 e :=
  met_iff check_9ec88050963a_8 e
example : tests check_9ec88050963a_8 =
    [.pending, .met, .pending, .pending, .omitted, .pending, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《黑龙江省人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff8081818d736e08018dc95363b940f6
原文节选
第二十六条（节选）　省人民代表大会专门委员会、常务委员会工作机构和省人民政府法制工作机构应当根据需要，对立法建议项目进行调研、评估、论证，
遵照依据核对
-/
def check_56ec4f7d4708_26 : Rule := ⟨"省人民代表大会专门委员会、常务委员会工作机构和省人民政府法制工作机构", .source, "根据", "需要", "对立法建议项目进行调研、评估、论证"⟩
theorem rule_56ec4f7d4708_26 (e : Evidence) :
    review check_56ec4f7d4708_26 e = .met ↔ fulfilled check_56ec4f7d4708_26 e :=
  met_iff check_56ec4f7d4708_26 e
example : tests check_56ec4f7d4708_26 =
    [.met, .pending, .pending, .pending, .omitted, .pending, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《黑龙江省人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff8081818d736e08018dc95363b940f6
原文节选
第一百零一条（节选）　省人民代表大会有关专门委员会和常务委员会工作机构应当按照规定要求，将审查情况向提出审查建议的国家机关、社会团体、企业事业组织以及公民反馈，
遵照依据核对
-/
def check_56ec4f7d4708_101 : Rule := ⟨"省人民代表大会有关专门委员会和常务委员会工作机构", .source, "按照", "规定要求", "将审查情况向提出审查建议的国家机关、社会团体、企业事业组织以及公民反馈"⟩
theorem rule_56ec4f7d4708_101 (e : Evidence) :
    review check_56ec4f7d4708_101 e = .met ↔ fulfilled check_56ec4f7d4708_101 e :=
  met_iff check_56ec4f7d4708_101 e
example : tests check_56ec4f7d4708_101 =
    [.met, .pending, .pending, .pending, .omitted, .pending, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《黑龙江省人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=ff80818185e7f939018601c9e51f43f8
原文节选
第八条（节选）　省人民代表大会会议举行前，省人民代表大会常务委员会、省人民政府、省高级人民法院、省人民检察院应当通过多种形式，征求省人民代表大会代表对有关工作报告的意见。
明示途径核对
-/
def check_812790524f39_8 : Rule := ⟨"省人民代表大会会议举行前，省人民代表大会常务委员会、省人民政府、省高级人民法院、省人民检察院", .means, "通过", "多种形式", "征求省人民代表大会代表对有关工作报告的意见"⟩
theorem rule_812790524f39_8 (e : Evidence) :
    review check_812790524f39_8 e = .met ↔ fulfilled check_812790524f39_8 e :=
  met_iff check_812790524f39_8 e
example : tests check_812790524f39_8 =
    [.pending, .met, .pending, .pending, .omitted, .pending, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《黑龙江省体育发展条例》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d01737a618b480b70
原文节选
第六条（节选）　各级体育总会、单项体育协会、体育科学学会等体育团体应当按照各自章程，组织开展体育活动和体育科学研究等工作，
遵照依据核对
-/
def check_bb38994544c2_6 : Rule := ⟨"各级体育总会、单项体育协会、体育科学学会等体育团体", .source, "按照", "各自章程", "组织开展体育活动和体育科学研究等工作"⟩
theorem rule_bb38994544c2_6 (e : Evidence) :
    review check_bb38994544c2_6 e = .met ↔ fulfilled check_bb38994544c2_6 e :=
  met_iff check_bb38994544c2_6 e
example : tests check_bb38994544c2_6 =
    [.met, .pending, .pending, .pending, .omitted, .pending, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《黑龙江省体育发展条例》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d01737a618b480b70
原文节选
第十九条（节选）　各级体育行政部门应当根据国家有关规定，对社会体育指导员进行培训、考核,颁发相应的技术等级证书，
遵照依据核对
-/
def check_bb38994544c2_19 : Rule := ⟨"各级体育行政部门", .source, "根据", "国家有关规定", "对社会体育指导员进行培训、考核,颁发相应的技术等级证书"⟩
theorem rule_bb38994544c2_19 (e : Evidence) :
    review check_bb38994544c2_19 e = .met ↔ fulfilled check_bb38994544c2_19 e :=
  met_iff check_bb38994544c2_19 e
example : tests check_bb38994544c2_19 =
    [.met, .pending, .pending, .pending, .omitted, .pending, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《黑龙江省促进散装水泥发展条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebb0edfa476be
原文节选
第二十八条（节选）　从事水泥、预拌混凝土、预拌砂浆生产、经营、运输的单位和个人，应当采取有效措施，确保生产、运输、储存等设施设备以及生产经营场所符合国家有关安全生产的要求。
明示途径核对
-/
def check_7511d632e827_28 : Rule := ⟨"从事水泥、预拌混凝土、预拌砂浆生产、经营、运输的单位和个人，", .means, "采取", "有效措施", "确保生产、运输、储存等设施设备以及生产经营场所符合国家有关安全生产的要求"⟩
theorem rule_7511d632e827_28 (e : Evidence) :
    review check_7511d632e827_28 e = .met ↔ fulfilled check_7511d632e827_28 e :=
  met_iff check_7511d632e827_28 e
example : tests check_7511d632e827_28 =
    [.pending, .met, .pending, .pending, .omitted, .pending, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《黑龙江省全民义务植树条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612889aeb04080
原文节选
第十三条（节选）　县级人民政府绿化委员会办公室每年应当根据义务植树年度实施计划和当地实际情况，将义务植树任务下达到乡（镇）人民政府、城市街道办事处，
遵照依据核对
-/
def check_b4b01a578af5_13 : Rule := ⟨"县级人民政府绿化委员会办公室每年", .source, "根据", "义务植树年度实施计划和当地实际情况", "将义务植树任务下达到乡（镇）人民政府、城市街道办事处"⟩
theorem rule_b4b01a578af5_13 (e : Evidence) :
    review check_b4b01a578af5_13 e = .met ↔ fulfilled check_b4b01a578af5_13 e :=
  met_iff check_b4b01a578af5_13 e
example : tests check_b4b01a578af5_13 =
    [.met, .pending, .pending, .pending, .omitted, .pending, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《黑龙江省农村公路条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebb2b00a47bd7
原文节选
第七条（节选）　编制农村公路规划应当根据国民经济和社会发展规划、土地利用总体规划，符合人民群众生产生活、生态环境以及国防建设的实际需要，
遵照依据核对
-/
def check_9f51e910a6a9_7 : Rule := ⟨"编制农村公路规划", .source, "根据", "国民经济和社会发展规划、土地利用总体规划", "符合人民群众生产生活、生态环境以及国防建设的实际需要"⟩
theorem rule_9f51e910a6a9_7 (e : Evidence) :
    review check_9f51e910a6a9_7 e = .met ↔ fulfilled check_9f51e910a6a9_7 e :=
  met_iff check_9f51e910a6a9_7 e
example : tests check_9f51e910a6a9_7 =
    [.met, .pending, .pending, .pending, .omitted, .pending, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《黑龙江省农村公路条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebb2b00a47bd7
原文节选
第十一条（节选）　农村公路应当按标准设置防护、排水以及交通标志等交通安全和其他附属设施，
遵照依据核对
-/
def check_9f51e910a6a9_11 : Rule := ⟨"农村公路", .source, "按", "标准", "设置防护、排水以及交通标志等交通安全和其他附属设施"⟩
theorem rule_9f51e910a6a9_11 (e : Evidence) :
    review check_9f51e910a6a9_11 e = .met ↔ fulfilled check_9f51e910a6a9_11 e :=
  met_iff check_9f51e910a6a9_11 e
example : tests check_9f51e910a6a9_11 =
    [.met, .pending, .pending, .pending, .omitted, .pending, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《黑龙江省农村公路条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebb2b00a47bd7
原文节选
第二十六条（节选）　农村公路养护需要挖砂、采石、取土、取水的，应当按照有关法律、法规的相关规定，恢复生态，
遵照依据核对
-/
def check_9f51e910a6a9_26 : Rule := ⟨"农村公路养护需要挖砂、采石、取土、取水的，", .source, "按照", "有关法律、法规的相关规定", "恢复生态"⟩
theorem rule_9f51e910a6a9_26 (e : Evidence) :
    review check_9f51e910a6a9_26 e = .met ↔ fulfilled check_9f51e910a6a9_26 e :=
  met_iff check_9f51e910a6a9_26 e
example : tests check_9f51e910a6a9_26 =
    [.met, .pending, .pending, .pending, .omitted, .pending, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《黑龙江省农村公路条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebb2b00a47bd7
原文节选
第四十条（节选）　县级以上人民政府财政、发展和改革、审计和交通运输主管部门应当按照各自的职权范围，履行监督职责，
遵照依据核对
-/
def check_9f51e910a6a9_40 : Rule := ⟨"县级以上人民政府财政、发展和改革、审计和交通运输主管部门", .source, "按照", "各自的职权范围", "履行监督职责"⟩
theorem rule_9f51e910a6a9_40 (e : Evidence) :
    review check_9f51e910a6a9_40 e = .met ↔ fulfilled check_9f51e910a6a9_40 e :=
  met_iff check_9f51e910a6a9_40 e
example : tests check_9f51e910a6a9_40 =
    [.met, .pending, .pending, .pending, .omitted, .pending, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《黑龙江省农民专业合作社条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebaac6f5c6977
原文节选
第十条（节选）　农民专业合作社应当按照农民专业合作社财务会计制度对其经营状况进行年度核算，
遵照依据核对
-/
def check_6d6745983cbc_10 : Rule := ⟨"农民专业合作社", .source, "按照", "农民专业合作社财务会计制度对其经营状况", "进行年度核算"⟩
theorem rule_6d6745983cbc_10 (e : Evidence) :
    review check_6d6745983cbc_10 e = .met ↔ fulfilled check_6d6745983cbc_10 e :=
  met_iff check_6d6745983cbc_10 e
example : tests check_6d6745983cbc_10 =
    [.met, .pending, .pending, .pending, .omitted, .pending, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《黑龙江省农田水利条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebaca2e5a6abb
原文节选
第九条（节选）　修改农田水利规划应当按照农田水利规划编制的程序，
遵照依据核对
-/
def check_342de8a767b8_9 : Rule := ⟨"修改农田水利规划", .source, "按照", "农田水利规划", "编制的程序"⟩
theorem rule_342de8a767b8_9 (e : Evidence) :
    review check_342de8a767b8_9 e = .met ↔ fulfilled check_342de8a767b8_9 e :=
  met_iff check_342de8a767b8_9 e
example : tests check_342de8a767b8_9 =
    [.met, .pending, .pending, .pending, .omitted, .pending, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《黑龙江省历史文化建筑保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280819484a05
原文节选
第二十三条（节选）　城市、县人民政府应当根据历史文化建筑保护需要，组织编制保护图则，
遵照依据核对
-/
def check_6a7768162515_23 : Rule := ⟨"城市、县人民政府", .source, "根据", "历史文化建筑保护需要", "组织编制保护图则"⟩
theorem rule_6a7768162515_23 (e : Evidence) :
    review check_6a7768162515_23 e = .met ↔ fulfilled check_6a7768162515_23 e :=
  met_iff check_6a7768162515_23 e
example : tests check_6a7768162515_23 =
    [.met, .pending, .pending, .pending, .omitted, .pending, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《黑龙江省哈尔滨新区条例》
https://flk.npc.gov.cn/detail?id=ff808081736ba74201736efcc5ee01c0
原文节选
第三十二条（节选）　新区管委会应当按照规划建设绿色廊道和公共绿地。
遵照依据核对
-/
def check_f25e31399f35_32 : Rule := ⟨"新区管委会", .source, "按照", "规划", "建设绿色廊道和公共绿地"⟩
theorem rule_f25e31399f35_32 (e : Evidence) :
    review check_f25e31399f35_32 e = .met ↔ fulfilled check_f25e31399f35_32 e :=
  met_iff check_f25e31399f35_32 e
example : tests check_f25e31399f35_32 =
    [.met, .pending, .pending, .pending, .omitted, .pending, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《黑龙江省地方各级人民代表大会代表工作条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b44c019e871e340c4403
原文节选
第五十五条（节选）　县级以上的地方各级人民代表大会常务委员会和乡、民族乡、镇的人民代表大会主席团应当通过多种方式宣传代表依法履职、发挥作用的典型事迹，
明示途径核对
-/
def check_84ad85b43a94_55 : Rule := ⟨"县级以上的地方各级人民代表大会常务委员会和乡、民族乡、镇的人民代表大会主席团", .means, "通过", "多种方式", "宣传代表依法履职、发挥作用的典型事迹"⟩
theorem rule_84ad85b43a94_55 (e : Evidence) :
    review check_84ad85b43a94_55 e = .met ↔ fulfilled check_84ad85b43a94_55 e :=
  met_iff check_84ad85b43a94_55 e
example : tests check_84ad85b43a94_55 =
    [.pending, .met, .pending, .pending, .omitted, .pending, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《黑龙江省城乡规划条例》
https://flk.npc.gov.cn/detail?id=ff8080816ecb2302016ed52a38d5546d
原文节选
第九条（节选）　编制城乡规划应当依据国民经济和社会发展规划，符合国家法律、法规和相关技术规范的规定，
遵照依据核对
-/
def check_2f5df1a2147b_9 : Rule := ⟨"编制城乡规划", .source, "依据", "国民经济和社会发展规划", "符合国家法律、法规和相关技术规范的规定"⟩
theorem rule_2f5df1a2147b_9 (e : Evidence) :
    review check_2f5df1a2147b_9 e = .met ↔ fulfilled check_2f5df1a2147b_9 e :=
  met_iff check_2f5df1a2147b_9 e
example : tests check_2f5df1a2147b_9 =
    [.met, .pending, .pending, .pending, .omitted, .pending, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《黑龙江省城市供热条例》
https://flk.npc.gov.cn/detail?id=ff8081817d0ea7a5017d11b2048103e7
原文节选
第五十条（节选）　热源单位、供热单位应当按照相关规范标准，每年在停热期内，
遵照依据核对
-/
def check_4e963ceef32e_50 : Rule := ⟨"热源单位、供热单位", .source, "按照", "相关规范标准", "每年在停热期内"⟩
theorem rule_4e963ceef32e_50 (e : Evidence) :
    review check_4e963ceef32e_50 e = .met ↔ fulfilled check_4e963ceef32e_50 e :=
  met_iff check_4e963ceef32e_50 e
example : tests check_4e963ceef32e_50 =
    [.met, .pending, .pending, .pending, .omitted, .pending, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《黑龙江省实施《中华人民共和国妇女权益保障法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e90a41285c
原文节选
第十三条（节选）　学校应当根据女性青少年的特点实施生理、心理教育，
遵照依据核对
-/
def check_2e9ac0e0265f_13 : Rule := ⟨"学校", .source, "根据", "女性青少年的特点", "实施生理、心理教育"⟩
theorem rule_2e9ac0e0265f_13 (e : Evidence) :
    review check_2e9ac0e0265f_13 e = .met ↔ fulfilled check_2e9ac0e0265f_13 e :=
  met_iff check_2e9ac0e0265f_13 e
example : tests check_2e9ac0e0265f_13 =
    [.met, .pending, .pending, .pending, .omitted, .pending, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《黑龙江省实施《中华人民共和国归侨侨眷权益保护法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161283ca5467c1a
原文节选
第二十三条（节选）　归侨、侨眷申请保护其在境外的正当权益，有关部门应当按照国家有关规定办理。
遵照依据核对
-/
def check_4a7fc570db0b_23 : Rule := ⟨"归侨、侨眷申请保护其在境外的正当权益，有关部门", .source, "按照", "国家有关规定", "办理"⟩
theorem rule_4a7fc570db0b_23 (e : Evidence) :
    review check_4a7fc570db0b_23 e = .met ↔ fulfilled check_4a7fc570db0b_23 e :=
  met_iff check_4a7fc570db0b_23 e
example : tests check_4a7fc570db0b_23 =
    [.met, .pending, .pending, .pending, .omitted, .pending, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《黑龙江省居家和社区养老服务条例》
https://flk.npc.gov.cn/detail?id=ff8081818fe2c823018fe6368b4b0a77
原文节选
第十一条（节选）　设区的市的人民政府（行政公署）、县级人民政府应当通过改建、购买、置换、租赁等方式，对已经建成的城镇住宅小区按照每百户（不足百户的按照百户计算）建筑面积十五至二十平方米的标准，
明示途径核对
-/
def check_fce799a30c2e_11 : Rule := ⟨"设区的市的人民政府（行政公署）、县级人民政府", .means, "通过", "改建、购买、置换、租赁等方式", "对已经建成的城镇住宅小区按照每百户（不足百户的按照百户计算）建筑面积十五至二十平方米的标准"⟩
theorem rule_fce799a30c2e_11 (e : Evidence) :
    review check_fce799a30c2e_11 e = .met ↔ fulfilled check_fce799a30c2e_11 e :=
  met_iff check_fce799a30c2e_11 e
example : tests check_fce799a30c2e_11 =
    [.pending, .met, .pending, .pending, .omitted, .pending, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《黑龙江省建筑市场管理条例》
https://flk.npc.gov.cn/detail?id=ff808181842c261c0184ac7ad15f7e8b
原文节选
第三十二条（节选）　政府投资项目所需资金应当按照国家有关规定确保落实到位，
遵照依据核对
-/
def check_ad3088d52116_32 : Rule := ⟨"政府投资项目所需资金", .source, "按照", "国家有关规定", "确保落实到位"⟩
theorem rule_ad3088d52116_32 (e : Evidence) :
    review check_ad3088d52116_32 e = .met ↔ fulfilled check_ad3088d52116_32 e :=
  met_iff check_ad3088d52116_32 e
example : tests check_ad3088d52116_32 =
    [.met, .pending, .pending, .pending, .omitted, .pending, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《黑龙江省投资促进和服务保障条例》
https://flk.npc.gov.cn/detail?id=ff808181968021090196a31cd58345c4
原文节选
第二十四条（节选）　设区的市级以上人民政府及其发展和改革、住房和城乡建设、自然资源、生态环境等有关部门应当按照国家有关规定，优化工程建设项目（不包括特殊工程和交通、水利、能源等领域的重大工程）审批流程，
遵照依据核对
-/
def check_bd7007b3b854_24 : Rule := ⟨"设区的市级以上人民政府及其发展和改革、住房和城乡建设、自然资源、生态环境等有关部门", .source, "按照", "国家有关规定", "优化工程建设项目（不包括特殊工程和交通、水利、能源等领域的重大工程）审批流程"⟩
theorem rule_bd7007b3b854_24 (e : Evidence) :
    review check_bd7007b3b854_24 e = .met ↔ fulfilled check_bd7007b3b854_24 e :=
  met_iff check_bd7007b3b854_24 e
example : tests check_bd7007b3b854_24 =
    [.met, .pending, .pending, .pending, .omitted, .pending, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《黑龙江省政府非税收入管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128296d376c43
原文节选
第九条（节选）　涉企行政事业性收费项目的设立应当依据法律、行政法规执行；
遵照依据核对
-/
def check_c6a58f4084db_9 : Rule := ⟨"涉企行政事业性收费项目的设立", .source, "依据", "法律、行政法规", "执行"⟩
theorem rule_c6a58f4084db_9 (e : Evidence) :
    review check_c6a58f4084db_9 e = .met ↔ fulfilled check_c6a58f4084db_9 e :=
  met_iff check_c6a58f4084db_9 e
example : tests check_c6a58f4084db_9 =
    [.met, .pending, .pending, .pending, .omitted, .pending, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《黑龙江省政府非税收入管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128296d376c43
原文节选
第十五条（节选）　政府非税收入应当按照收入归属和缴库要求，分别缴入相应级次国库。
遵照依据核对
-/
def check_c6a58f4084db_15 : Rule := ⟨"政府非税收入", .source, "按照", "收入归属和缴库要求", "分别缴入相应级次国库"⟩
theorem rule_c6a58f4084db_15 (e : Evidence) :
    review check_c6a58f4084db_15 e = .met ↔ fulfilled check_c6a58f4084db_15 e :=
  met_iff check_c6a58f4084db_15 e
example : tests check_c6a58f4084db_15 =
    [.met, .pending, .pending, .pending, .omitted, .pending, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《黑龙江省数字经济促进条例》
https://flk.npc.gov.cn/detail?id=ff808181927f1276019467856d4c6626
原文节选
第三十九条（节选）　县级以上人民政府及有关部门应当通过示范带动、技术指导、政策支持等方式，加强数字技术在农业生产、储存、加工、销售、服务、物流等各环节的创新应用，
明示途径核对
-/
def check_40d861e5aaf1_39 : Rule := ⟨"县级以上人民政府及有关部门", .means, "通过", "示范带动、技术指导、政策支持等方式", "加强数字技术在农业生产、储存、加工、销售、服务、物流等各环节的创新应用"⟩
theorem rule_40d861e5aaf1_39 (e : Evidence) :
    review check_40d861e5aaf1_39 e = .met ↔ fulfilled check_40d861e5aaf1_39 e :=
  met_iff check_40d861e5aaf1_39 e
example : tests check_40d861e5aaf1_39 =
    [.pending, .met, .pending, .pending, .omitted, .pending, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《黑龙江省数字经济促进条例》
https://flk.npc.gov.cn/detail?id=ff808181927f1276019467856d4c6626
原文节选
第四十条（节选）　省人民政府、相关设区的市级人民政府、县级人民政府及有关部门应当采取措施，支持国家农业高新技术产业示范区建设，
明示途径核对
-/
def check_40d861e5aaf1_40 : Rule := ⟨"省人民政府、相关设区的市级人民政府、县级人民政府及有关部门", .means, "采取", "措施", "支持国家农业高新技术产业示范区建设"⟩
theorem rule_40d861e5aaf1_40 (e : Evidence) :
    review check_40d861e5aaf1_40 e = .met ↔ fulfilled check_40d861e5aaf1_40 e :=
  met_iff check_40d861e5aaf1_40 e
example : tests check_40d861e5aaf1_40 =
    [.pending, .met, .pending, .pending, .omitted, .pending, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《黑龙江省文明单位建设条例》
https://flk.npc.gov.cn/detail?id=ff8080816e7327db016e7d668ee8101e
原文节选
第三十四条（节选）　已经评选为文明单位的学校，应当按程序认定为文明校园。
遵照依据核对
-/
def check_199f3cada03f_34 : Rule := ⟨"已经评选为文明单位的学校，", .source, "按", "程序", "认定为文明校园"⟩
theorem rule_199f3cada03f_34 (e : Evidence) :
    review check_199f3cada03f_34 e = .met ↔ fulfilled check_199f3cada03f_34 e :=
  met_iff check_199f3cada03f_34 e
example : tests check_199f3cada03f_34 =
    [.met, .pending, .pending, .pending, .omitted, .pending, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《黑龙江省未成年人保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612839912f7907
原文节选
第三十一条（节选）　学校、幼儿园、托儿所应当采取可行措施，防止未成年人遭受性侵犯。
明示途径核对
-/
def check_8e306630cda0_31 : Rule := ⟨"学校、幼儿园、托儿所", .means, "采取", "可行措施", "防止未成年人遭受性侵犯"⟩
theorem rule_8e306630cda0_31 (e : Evidence) :
    review check_8e306630cda0_31 e = .met ↔ fulfilled check_8e306630cda0_31 e :=
  met_iff check_8e306630cda0_31 e
example : tests check_8e306630cda0_31 =
    [.pending, .met, .pending, .pending, .omitted, .pending, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《黑龙江省档案条例》
https://flk.npc.gov.cn/detail?id=ff808181927f093101936690aca146e1
原文节选
第二十七条（节选）　确需出境的，应当按照管理权限，报省级以上档案主管部门审查批准，
遵照依据核对
-/
def check_ed81c7c294a7_27 : Rule := ⟨"确需出境的，", .source, "按照", "管理权限", "报省级以上档案主管部门审查批准"⟩
theorem rule_ed81c7c294a7_27 (e : Evidence) :
    review check_ed81c7c294a7_27 e = .met ↔ fulfilled check_ed81c7c294a7_27 e :=
  met_iff check_ed81c7c294a7_27 e
example : tests check_ed81c7c294a7_27 =
    [.met, .pending, .pending, .pending, .omitted, .pending, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《黑龙江省森林防火条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebb46c0010216
原文节选
第三十三条（节选）　毗邻交界地区发生森林火灾的，相关地区的森林防火指挥机构应当按照联防协议组织扑救，
遵照依据核对
-/
def check_ca5fde6b4452_33 : Rule := ⟨"毗邻交界地区发生森林火灾的，相关地区的森林防火指挥机构", .source, "按照", "联防协议", "组织扑救"⟩
theorem rule_ca5fde6b4452_33 (e : Evidence) :
    review check_ca5fde6b4452_33 e = .met ↔ fulfilled check_ca5fde6b4452_33 e :=
  met_iff check_ca5fde6b4452_33 e
example : tests check_ca5fde6b4452_33 =
    [.met, .pending, .pending, .pending, .omitted, .pending, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《黑龙江省母婴保健条例》
https://flk.npc.gov.cn/detail?id=ff8080816ecb2302016ed43105473bd0
原文节选
第十条（节选）　婚前医学检查项目和有关要求，应当按照国家及省卫生和计划生育行政部门规定执行，
遵照依据核对
-/
def check_2faecfb8e650_10 : Rule := ⟨"婚前医学检查项目和有关要求，", .source, "按照", "国家及省卫生和计划生育行政部门规定", "执行"⟩
theorem rule_2faecfb8e650_10 (e : Evidence) :
    review check_2faecfb8e650_10 e = .met ↔ fulfilled check_2faecfb8e650_10 e :=
  met_iff check_2faecfb8e650_10 e
example : tests check_2faecfb8e650_10 =
    [.met, .pending, .pending, .pending, .omitted, .pending, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《黑龙江省民营经济发展促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f6cf019d85a9cb0d785f
原文节选
第八条（节选）　行业协会、商会等社会组织应当依照法律、法规和章程，发挥协调和自律作用，
遵照依据核对
-/
def check_ed5cd00fb3b2_8 : Rule := ⟨"行业协会、商会等社会组织", .source, "依照", "法律、法规和章程", "发挥协调和自律作用"⟩
theorem rule_ed5cd00fb3b2_8 (e : Evidence) :
    review check_ed5cd00fb3b2_8 e = .met ↔ fulfilled check_ed5cd00fb3b2_8 e :=
  met_iff check_ed5cd00fb3b2_8 e
example : tests check_ed5cd00fb3b2_8 =
    [.met, .pending, .pending, .pending, .omitted, .pending, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《黑龙江省气候资源探测和保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128519ef41159
原文节选
第二十一条（节选）　气候资源的开发利用应当按照国家和省有关规定执行。
遵照依据核对
-/
def check_3fdf289c8f88_21 : Rule := ⟨"气候资源的开发利用", .source, "按照", "国家和省有关规定", "执行"⟩
theorem rule_3fdf289c8f88_21 (e : Evidence) :
    review check_3fdf289c8f88_21 e = .met ↔ fulfilled check_3fdf289c8f88_21 e :=
  met_iff check_3fdf289c8f88_21 e
example : tests check_3fdf289c8f88_21 =
    [.met, .pending, .pending, .pending, .omitted, .pending, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《黑龙江省水上搜寻救助条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e1268d200c
原文节选
第十九条（节选）　实施水上搜寻救助应当采取科学的救助措施，保障参加水上搜寻救助行动人员的自身安全，
明示途径核对
-/
def check_918676760e8d_19 : Rule := ⟨"实施水上搜寻救助", .means, "采取", "科学的救助措施", "保障参加水上搜寻救助行动人员的自身安全"⟩
theorem rule_918676760e8d_19 (e : Evidence) :
    review check_918676760e8d_19 e = .met ↔ fulfilled check_918676760e8d_19 e :=
  met_iff check_918676760e8d_19 e
example : tests check_918676760e8d_19 =
    [.pending, .met, .pending, .pending, .omitted, .pending, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《黑龙江省水土保持条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612828da4c6ba7
原文节选
第十五条（节选）　水土保持规划应当与土地利用总体规划、水资源规划、城乡规划、环境保护规划和地质灾害防治规划等相协调。
协调关系核对
-/
def check_6a7349b3b443_15 : Rule := ⟨"水土保持规划", .relation, "与", "土地利用总体规划、水资源规划、城乡规划、环境保护规划和地质灾害防治规划等", "相协调"⟩
theorem rule_6a7349b3b443_15 (e : Evidence) :
    review check_6a7349b3b443_15 e = .met ↔ fulfilled check_6a7349b3b443_15 e :=
  met_iff check_6a7349b3b443_15 e
example : tests check_6a7349b3b443_15 =
    [.pending, .pending, .pending, .met, .met, .met, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《黑龙江省河道管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0196a317ded32354
原文节选
第二十三条（节选）　设区的市级、县级人民政府及其有关部门应当按照有关规定，对河道管理范围内乱占、乱采、乱堆、乱建等行为进行常态化清理整治，
遵照依据核对
-/
def check_e30c4a30459d_23 : Rule := ⟨"设区的市级、县级人民政府及其有关部门", .source, "按照", "有关规定", "对河道管理范围内乱占、乱采、乱堆、乱建等行为进行常态化清理整治"⟩
theorem rule_e30c4a30459d_23 (e : Evidence) :
    review check_e30c4a30459d_23 e = .met ↔ fulfilled check_e30c4a30459d_23 e :=
  met_iff check_e30c4a30459d_23 e
example : tests check_e30c4a30459d_23 =
    [.met, .pending, .pending, .pending, .omitted, .pending, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《黑龙江省消防条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760196a31fbebe031b
原文节选
第三十六条（节选）　政府专职消防队的队员工资待遇应当与专业技术能力和职业风险等相适应。
适应关系核对
-/
def check_b3b514684164_36 : Rule := ⟨"政府专职消防队的队员工资待遇", .relation, "与", "专业技术能力和职业风险等", "相适应"⟩
theorem rule_b3b514684164_36 (e : Evidence) :
    review check_b3b514684164_36 e = .met ↔ fulfilled check_b3b514684164_36 e :=
  met_iff check_b3b514684164_36 e
example : tests check_b3b514684164_36 =
    [.pending, .pending, .pending, .met, .met, .met, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《黑龙江省消防条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760196a31fbebe031b
原文节选
第四十八条（节选）　县级以上人民政府消防救援机构应当根据火灾调查工作的需要，委托依法设立的鉴定机构进行技术鉴定；
遵照依据核对
-/
def check_b3b514684164_48 : Rule := ⟨"县级以上人民政府消防救援机构", .source, "根据", "火灾调查工作的需要", "委托依法设立的鉴定机构进行技术鉴定"⟩
theorem rule_b3b514684164_48 (e : Evidence) :
    review check_b3b514684164_48 e = .met ↔ fulfilled check_b3b514684164_48 e :=
  met_iff check_b3b514684164_48 e
example : tests check_b3b514684164_48 =
    [.met, .pending, .pending, .pending, .omitted, .pending, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《黑龙江省消防条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760196a31fbebe031b
原文节选
第五十条（节选）　火灾事故相关责任主体应当按照火灾事故调查报告的整改意见在规定期限内进行整改。
遵照依据核对
-/
def check_b3b514684164_50 : Rule := ⟨"火灾事故相关责任主体", .source, "按照", "火灾事故调查", "报告的整改意见在规定期限内进行整改"⟩
theorem rule_b3b514684164_50 (e : Evidence) :
    review check_b3b514684164_50 e = .met ↔ fulfilled check_b3b514684164_50 e :=
  met_iff check_b3b514684164_50 e
example : tests check_b3b514684164_50 =
    [.met, .pending, .pending, .pending, .omitted, .pending, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《黑龙江省爱国卫生条例》
https://flk.npc.gov.cn/detail?id=ff8080816ecb2302016ecfe9f81a167f
原文节选
第十三条（节选）　个人和单位都应当按照国家和省规定的标准，搞好室内卫生和规定范围内的室外环境卫生。
遵照依据核对
-/
def check_7ef417de5629_13 : Rule := ⟨"个人和单位都", .source, "按照", "国家和省规定的标准", "搞好室内卫生和规定范围内的室外环境卫生"⟩
theorem rule_7ef417de5629_13 (e : Evidence) :
    review check_7ef417de5629_13 e = .met ↔ fulfilled check_7ef417de5629_13 e :=
  met_iff check_7ef417de5629_13 e
example : tests check_7ef417de5629_13 =
    [.met, .pending, .pending, .pending, .omitted, .pending, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《黑龙江省电梯安全条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba65c68cf70167e997b2de4802
原文节选
第十一条（节选）　对需要安装电梯的建设工程，设计单位应当按照国家相关规定和标准对电梯的数量、参数以及电梯安装、运行所涉及的井道、底坑、机房等建筑结构进行合理设计，保证电梯的选型、配置与建筑结构、使用需求相适应，
遵照依据核对
-/
def check_d706d33accc0_11 : Rule := ⟨"对需要安装电梯的建设工程，设计单位", .source, "按照", "国家相关规定和标准对电梯的数量、参数以及电梯安装、运行所涉及的井道、底坑、机房等建筑结构进行合理设计", "保证电梯的选型、配置与建筑结构、使用需求相适应"⟩
theorem rule_d706d33accc0_11 (e : Evidence) :
    review check_d706d33accc0_11 e = .met ↔ fulfilled check_d706d33accc0_11 e :=
  met_iff check_d706d33accc0_11 e
example : tests check_d706d33accc0_11 =
    [.met, .pending, .pending, .pending, .omitted, .pending, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《黑龙江省石油天然气勘探开发环境保护条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ec04755a07600
原文节选
第十八条（节选）　油气勘探开发单位对井下作业和测试时产生的废液、废水应当采取有效措施进行回收利用，
明示途径核对
-/
def check_e1b3c5ba3ab0_18 : Rule := ⟨"油气勘探开发单位对井下作业和测试时产生的废液、废水", .means, "采取", "有效措施", "进行回收利用"⟩
theorem rule_e1b3c5ba3ab0_18 (e : Evidence) :
    review check_e1b3c5ba3ab0_18 e = .met ↔ fulfilled check_e1b3c5ba3ab0_18 e :=
  met_iff check_e1b3c5ba3ab0_18 e
example : tests check_e1b3c5ba3ab0_18 =
    [.pending, .met, .pending, .pending, .omitted, .pending, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《黑龙江省矿产资源管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ec0540767780a
原文节选
第二十一条（节选）　矿区范围、矿山建设规模和服务年限应当与矿产储量规模相适应。
适应关系核对
-/
def check_0ec45ceee83f_21 : Rule := ⟨"矿区范围、矿山建设规模和服务年限", .relation, "与", "矿产储量规模", "相适应"⟩
theorem rule_0ec45ceee83f_21 (e : Evidence) :
    review check_0ec45ceee83f_21 e = .met ↔ fulfilled check_0ec45ceee83f_21 e :=
  met_iff check_0ec45ceee83f_21 e
example : tests check_0ec45ceee83f_21 =
    [.pending, .pending, .pending, .met, .met, .met, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《黑龙江省矿产资源管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ec0540767780a
原文节选
第四十条（节选）　对暂时不能综合开采或已采出暂时不能综合利用的，应当采取有效保护措施，防止损失浪费。
明示途径核对
-/
def check_0ec45ceee83f_40 : Rule := ⟨"对暂时不能综合开采或已采出暂时不能综合利用的，", .means, "采取", "有效保护措施", "防止损失浪费"⟩
theorem rule_0ec45ceee83f_40 (e : Evidence) :
    review check_0ec45ceee83f_40 e = .met ↔ fulfilled check_0ec45ceee83f_40 e :=
  met_iff check_0ec45ceee83f_40 e
example : tests check_0ec45ceee83f_40 =
    [.pending, .met, .pending, .pending, .omitted, .pending, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《黑龙江省社会治安综合治理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612806143947c2
原文节选
第二十四条（节选）　工商行政管理等市场监管部门应当按照各自的职责，切实加强对市场经营者的服务和监督管理工作，
遵照依据核对
-/
def check_ee201675896d_24 : Rule := ⟨"工商行政管理等市场监管部门", .source, "按照", "各自的职责", "切实加强对市场经营者的服务和监督管理工作"⟩
theorem rule_ee201675896d_24 (e : Evidence) :
    review check_ee201675896d_24 e = .met ↔ fulfilled check_ee201675896d_24 e :=
  met_iff check_ee201675896d_24 e
example : tests check_ee201675896d_24 =
    [.met, .pending, .pending, .pending, .omitted, .pending, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《黑龙江省社会矛盾纠纷多元化解条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282d6107709f
原文节选
第十七条（节选）　法学研究会、律师协会等组织应当根据章程的规定，运用专业知识为各种纠纷化解组织提供法律帮助和支持。
遵照依据核对
-/
def check_982cf178c284_17 : Rule := ⟨"法学研究会、律师协会等组织", .source, "根据", "章程的规定", "运用专业知识为各种纠纷化解组织提供法律帮助和支持"⟩
theorem rule_982cf178c284_17 (e : Evidence) :
    review check_982cf178c284_17 e = .met ↔ fulfilled check_982cf178c284_17 e :=
  met_iff check_982cf178c284_17 e
example : tests check_982cf178c284_17 =
    [.met, .pending, .pending, .pending, .omitted, .pending, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《黑龙江省科学技术普及条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127dd67b41c2f
原文节选
第三十四条（节选）　科技馆、博物馆、图书馆、气象站、公园、医院、商场、车站、影剧院、体育场馆等公共场所的经营管理单位，应当结合自身的业务和特点，面向公众开展经常性的科普宣传。
结合情形核对
-/
def check_5fb3084b58f7_34 : Rule := ⟨"科技馆、博物馆、图书馆、气象站、公园、医院、商场、车站、影剧院、体育场馆等公共场所的经营管理单位，", .circumstance, "结合", "自身的业务和特点", "面向公众开展经常性的科普宣传"⟩
theorem rule_5fb3084b58f7_34 (e : Evidence) :
    review check_5fb3084b58f7_34 e = .met ↔ fulfilled check_5fb3084b58f7_34 e :=
  met_iff check_5fb3084b58f7_34 e
example : tests check_5fb3084b58f7_34 =
    [.pending, .pending, .met, .pending, .omitted, .pending, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《黑龙江省节约能源条例》
https://flk.npc.gov.cn/detail?id=ff8080816ecb2302016ed4c114bd41e0
原文节选
第三十条（节选）　施工单位应当按审查合格的设计文件和建筑节能标准的要求进行施工，
遵照依据核对
-/
def check_bfb2189f743e_30 : Rule := ⟨"施工单位", .source, "按", "审查合格的设计文件和建筑节能标准的要求", "进行施工"⟩
theorem rule_bfb2189f743e_30 (e : Evidence) :
    review check_bfb2189f743e_30 e = .met ↔ fulfilled check_bfb2189f743e_30 e :=
  met_iff check_bfb2189f743e_30 e
example : tests check_bfb2189f743e_30 =
    [.met, .pending, .pending, .pending, .omitted, .pending, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《黑龙江省规范行政许可条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127eb636e2b00
原文节选
第十七条（节选）　行政机关应当依照法定的权限、范围、条件和程序实施行政许可，
遵照依据核对
-/
def check_5c0b07f7e66c_17 : Rule := ⟨"行政机关", .source, "依照", "法定的权限、范围、条件和程序", "实施行政许可"⟩
theorem rule_5c0b07f7e66c_17 (e : Evidence) :
    review check_5c0b07f7e66c_17 e = .met ↔ fulfilled check_5c0b07f7e66c_17 e :=
  met_iff check_5c0b07f7e66c_17 e
example : tests check_5c0b07f7e66c_17 =
    [.met, .pending, .pending, .pending, .omitted, .pending, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《黑龙江省调解条例》
https://flk.npc.gov.cn/detail?id=ff8081818beaa195018bf082fa6b1a1a
原文节选
第四十条（节选）　县级以上司法行政部门和人民法院、调解组织设立单位、相关行业主管部门以及调解协会等，应当按照各自职责，对调解员开展业务培训。
遵照依据核对
-/
def check_018ffe94b876_40 : Rule := ⟨"县级以上司法行政部门和人民法院、调解组织设立单位、相关行业主管部门以及调解协会等，", .source, "按照", "各自职责", "对调解员开展业务培训"⟩
theorem rule_018ffe94b876_40 (e : Evidence) :
    review check_018ffe94b876_40 e = .met ↔ fulfilled check_018ffe94b876_40 e :=
  met_iff check_018ffe94b876_40 e
example : tests check_018ffe94b876_40 =
    [.met, .pending, .pending, .pending, .omitted, .pending, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《黑龙江省边境管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24e05b018d0ac1e01f38cd
原文节选
第十七条（节选）　省人民政府和边境所在地设区的市级、县级人民政府及有关主管部门应当采取措施保护边境生态环境和基础设施，
明示途径核对
-/
def check_745591c921d2_17 : Rule := ⟨"省人民政府和边境所在地设区的市级、县级人民政府及有关主管部门", .means, "采取", "措施", "保护边境生态环境和基础设施"⟩
theorem rule_745591c921d2_17 (e : Evidence) :
    review check_745591c921d2_17 e = .met ↔ fulfilled check_745591c921d2_17 e :=
  met_iff check_745591c921d2_17 e
example : tests check_745591c921d2_17 =
    [.pending, .met, .pending, .pending, .omitted, .pending, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《黑龙江省邮政条例》
https://flk.npc.gov.cn/detail?id=ff8081817bdd7f8c017be2ecdad33205
原文节选
第九条（节选）　邮政企业应当按照邮政普遍服务标准和国土空间规划要求设置邮政营业场所、邮政信筒（箱）、邮政报刊亭等邮政设施，
遵照依据核对
-/
def check_1189bf0ba1b8_9 : Rule := ⟨"邮政企业", .source, "按照", "邮政普遍服务标准和国土空间规划要求", "设置邮政营业场所、邮政信筒（箱）、邮政报刊亭等邮政设施"⟩
theorem rule_1189bf0ba1b8_9 (e : Evidence) :
    review check_1189bf0ba1b8_9 e = .met ↔ fulfilled check_1189bf0ba1b8_9 e :=
  met_iff check_1189bf0ba1b8_9 e
example : tests check_1189bf0ba1b8_9 =
    [.met, .pending, .pending, .pending, .omitted, .pending, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《黑龙江省非物质文化遗产条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612806dc9e4899
原文节选
第二十五条（节选）　新闻媒体应当通过专题、专栏和公益广告等形式，展示、展播代表性项目，
明示途径核对
-/
def check_6ca64c738f2d_25 : Rule := ⟨"新闻媒体", .means, "通过", "专题、专栏和公益广告等形式", "展示、展播代表性项目"⟩
theorem rule_6ca64c738f2d_25 (e : Evidence) :
    review check_6ca64c738f2d_25 e = .met ↔ fulfilled check_6ca64c738f2d_25 e :=
  met_iff check_6ca64c738f2d_25 e
example : tests check_6ca64c738f2d_25 =
    [.pending, .met, .pending, .pending, .omitted, .pending, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

end LocalLaw.Supplement

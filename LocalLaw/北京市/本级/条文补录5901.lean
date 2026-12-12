import LocalLaw.GuidingPrinciples

/- 仅核对本段按顿号列出的各项。单项内部的并列或修饰关系保留为完整短语。
适用条件、定义和各项判断标准由外部确定。未核明时保留待核，不作权重加总或法律责任判断。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.GuidingPrinciples

/- 《北京市乡、民族乡、镇人民代表大会工作条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a056e039c642af
原文节选
第五条（节选）　乡、民族乡、镇人民代表大会遵循在中央的统一领导下、充分发挥地方的主动性积极性的原则，
并列原则分项复核
-/
def check_e99c62bae113_5 : Rule :=
  ⟨"乡、民族乡、镇人民代表大会", "遵循", "在中央的统一领导下", "充分发挥地方的主动性积极性", []⟩
theorem rule_e99c62bae113_5 (e : Evidence) :
    review check_e99c62bae113_5 e = .met ↔ confirmed check_e99c62bae113_5 e :=
  met_iff check_e99c62bae113_5 e
example : tests check_e99c62bae113_5 =
    [.met, .unmet, .unmet, .pending, .pending, .unmet, .met, .met,
     .outside, .pending, .pending, .pending] := by rfl

/- 《北京市促进科技成果转化条例》
https://flk.npc.gov.cn/detail?id=ff8080816f135f46016f1854f1b30a4e
原文节选
第三条（节选）　科技成果转化活动应当尊重科技创新规律和市场经济规律，发挥企业、研发机构、高等院校、转化服务机构等创新主体作用，遵循自愿、互利、公平、诚实信用的原则，
多项原则分项复核
-/
def check_832c2986d018_3 : Rule :=
  ⟨"科技成果转化活动应当尊重科技创新规律和市场经济规律，发挥企业、研发机构、高等院校、转化服务机构等创新主体作用，", "遵循", "自愿", "互利", ["公平", "诚实信用"]⟩
theorem rule_832c2986d018_3 (e : Evidence) :
    review check_832c2986d018_3 e = .met ↔ confirmed check_832c2986d018_3 e :=
  met_iff check_832c2986d018_3 e
example : tests check_832c2986d018_3 =
    [.met, .unmet, .unmet, .pending, .pending, .unmet, .unmet, .pending,
     .outside, .pending, .pending, .pending] := by rfl

/- 《北京市全民健身条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128306abc73f1
原文节选
第九条（节选）　市、区、乡镇人民政府、街道办事处应当根据全民健身的特点，按照面向社会、重在基层、属地为主、财随事走的原则，
多项原则分项复核
-/
def check_a0ef8dd9b933_9 : Rule :=
  ⟨"市、区、乡镇人民政府、街道办事处应当根据全民健身的特点，", "按照", "面向社会", "重在基层", ["属地为主", "财随事走"]⟩
theorem rule_a0ef8dd9b933_9 (e : Evidence) :
    review check_a0ef8dd9b933_9 e = .met ↔ confirmed check_a0ef8dd9b933_9 e :=
  met_iff check_a0ef8dd9b933_9 e
example : tests check_a0ef8dd9b933_9 =
    [.met, .unmet, .unmet, .pending, .pending, .unmet, .unmet, .pending,
     .outside, .pending, .pending, .pending] := by rfl

/- 《北京市公路条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612875b92d339b
原文节选
第十条（节选）　新建公路时，地下管线应当与公路同步规划、同步设计，并按照先地下、后地上的施工原则，
并列原则分项复核
-/
def check_45c91a7b44e6_10 : Rule :=
  ⟨"新建公路时，地下管线应当与公路同步规划、同步设计，并", "按照", "先地下", "后地上的施工", []⟩
theorem rule_45c91a7b44e6_10 (e : Evidence) :
    review check_45c91a7b44e6_10 e = .met ↔ confirmed check_45c91a7b44e6_10 e :=
  met_iff check_45c91a7b44e6_10 e
example : tests check_45c91a7b44e6_10 =
    [.met, .unmet, .unmet, .pending, .pending, .unmet, .met, .met,
     .outside, .pending, .pending, .pending] := by rfl

/- 《北京市单用途预付卡管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817d9e2664017dbd099f3b530e
原文节选
第三条（节选）　预付卡管理坚持规范发展、行业监管、社会共治、防范风险的原则。
多项原则分项复核
-/
def check_490acade2619_3 : Rule :=
  ⟨"预付卡管理", "坚持", "规范发展", "行业监管", ["社会共治", "防范风险"]⟩
theorem rule_490acade2619_3 (e : Evidence) :
    review check_490acade2619_3 e = .met ↔ confirmed check_490acade2619_3 e :=
  met_iff check_490acade2619_3 e
example : tests check_490acade2619_3 =
    [.met, .unmet, .unmet, .pending, .pending, .unmet, .unmet, .pending,
     .outside, .pending, .pending, .pending] := by rfl

/- 《北京市可再生能源开发利用条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01965610cc093f7d
原文节选
第三条（节选）　本市可再生能源开发利用应当落实碳达峰碳中和目标，实施国家能源消耗总量和强度双控向碳排放总量和强度双控全面转型新机制，坚持统筹规划、科学开发、合理利用、创新驱动的原则，
多项原则分项复核
-/
def check_b70f2588d1a3_3 : Rule :=
  ⟨"本市可再生能源开发利用应当落实碳达峰碳中和目标，实施国家能源消耗总量和强度双控向碳排放总量和强度双控全面转型新机制，", "坚持", "统筹规划", "科学开发", ["合理利用", "创新驱动"]⟩
theorem rule_b70f2588d1a3_3 (e : Evidence) :
    review check_b70f2588d1a3_3 e = .met ↔ confirmed check_b70f2588d1a3_3 e :=
  met_iff check_b70f2588d1a3_3 e
example : tests check_b70f2588d1a3_3 =
    [.met, .unmet, .unmet, .pending, .pending, .unmet, .unmet, .pending,
     .outside, .pending, .pending, .pending] := by rfl

/- 《北京市司法鉴定管理条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f88017857988174748d
原文节选
第三条（节选）　司法鉴定遵循科学、独立、客观、公正的原则。
多项原则分项复核
-/
def check_366595abd7c7_3 : Rule :=
  ⟨"司法鉴定", "遵循", "科学", "独立", ["客观", "公正"]⟩
theorem rule_366595abd7c7_3 (e : Evidence) :
    review check_366595abd7c7_3 e = .met ↔ confirmed check_366595abd7c7_3 e :=
  met_iff check_366595abd7c7_3 e
example : tests check_366595abd7c7_3 =
    [.met, .unmet, .unmet, .pending, .pending, .unmet, .unmet, .pending,
     .outside, .pending, .pending, .pending] := by rfl

/- 《北京市国际交往语言环境建设条例》
https://flk.npc.gov.cn/detail?id=ff8081817d9e2664017db81482cd49eb
原文节选
第二十二条（节选）　公共场所外语标识的设置、使用遵循谁设置、谁负责的原则，
并列原则分项复核
-/
def check_e7e0c051a5c6_22 : Rule :=
  ⟨"公共场所外语标识的设置、使用", "遵循", "谁设置", "谁负责", []⟩
theorem rule_e7e0c051a5c6_22 (e : Evidence) :
    review check_e7e0c051a5c6_22 e = .met ↔ confirmed check_e7e0c051a5c6_22 e :=
  met_iff check_e7e0c051a5c6_22 e
example : tests check_e7e0c051a5c6_22 =
    [.met, .unmet, .unmet, .pending, .pending, .unmet, .met, .met,
     .outside, .pending, .pending, .pending] := by rfl

/- 《北京市城市更新条例》
https://flk.npc.gov.cn/detail?id=ff80818186024df3018624c3dad042bf
原文节选
第四十五条（节选）　确实无法执行现行消防技术标准的，按照尊重历史、因地制宜的原则，
并列原则分项复核
-/
def check_491eeed24ef3_45 : Rule :=
  ⟨"确实无法执行现行消防技术标准的，", "按照", "尊重历史", "因地制宜", []⟩
theorem rule_491eeed24ef3_45 (e : Evidence) :
    review check_491eeed24ef3_45 e = .met ↔ confirmed check_491eeed24ef3_45 e :=
  met_iff check_491eeed24ef3_45 e
example : tests check_491eeed24ef3_45 =
    [.met, .unmet, .unmet, .pending, .pending, .unmet, .met, .met,
     .outside, .pending, .pending, .pending] := by rfl

/- 《北京市宗教事务条例》
https://flk.npc.gov.cn/detail?id=ff8081817a9a35ae017a9ec0b3e21caf
原文节选
第五条（节选）　宗教事务管理坚持保护合法、制止非法、遏制极端、抵御渗透、打击犯罪的原则。
多项原则分项复核
-/
def check_30bb351ee42a_5 : Rule :=
  ⟨"宗教事务管理", "坚持", "保护合法", "制止非法", ["遏制极端", "抵御渗透", "打击犯罪"]⟩
theorem rule_30bb351ee42a_5 (e : Evidence) :
    review check_30bb351ee42a_5 e = .met ↔ confirmed check_30bb351ee42a_5 e :=
  met_iff check_30bb351ee42a_5 e
example : tests check_30bb351ee42a_5 =
    [.met, .unmet, .unmet, .pending, .pending, .unmet, .unmet, .pending,
     .outside, .pending, .pending, .pending] := by rfl

/- 《北京市实施《中华人民共和国档案法》办法》
https://flk.npc.gov.cn/detail?id=2c90e5b96214c50101648848ad866b96
原文节选
第六条（节选）　本市档案工作实行统一领导、分级管理的原则，
并列原则分项复核
-/
def check_0a6927abf77a_6 : Rule :=
  ⟨"本市档案工作", "实行", "统一领导", "分级管理", []⟩
theorem rule_0a6927abf77a_6 (e : Evidence) :
    review check_0a6927abf77a_6 e = .met ↔ confirmed check_0a6927abf77a_6 e :=
  met_iff check_0a6927abf77a_6 e
example : tests check_0a6927abf77a_6 =
    [.met, .unmet, .unmet, .pending, .pending, .unmet, .met, .met,
     .outside, .pending, .pending, .pending] := by rfl

/- 《北京市实施《中华人民共和国森林法》办法》
https://flk.npc.gov.cn/detail?id=ff80818199e72d6e019a0ab3bfe4291f
原文节选
第二条（节选）　本市森林资源保护、培育、利用工作应当立足首都城市战略定位，尊重自然、顺应自然，坚持生态优先、保护优先、保育结合、可持续发展的原则。
多项原则分项复核
-/
def check_663cc1b16af1_2 : Rule :=
  ⟨"本市森林资源保护、培育、利用工作应当立足首都城市战略定位，尊重自然、顺应自然，", "坚持", "生态优先", "保护优先", ["保育结合", "可持续发展"]⟩
theorem rule_663cc1b16af1_2 (e : Evidence) :
    review check_663cc1b16af1_2 e = .met ↔ confirmed check_663cc1b16af1_2 e :=
  met_iff check_663cc1b16af1_2 e
example : tests check_663cc1b16af1_2 =
    [.met, .unmet, .unmet, .pending, .pending, .unmet, .unmet, .pending,
     .outside, .pending, .pending, .pending] := by rfl

/- 《北京市实施《中华人民共和国消费者权益保护法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612855e0e6153e
原文节选
第十五条（节选）　经营者应当遵守公平、自愿原则，
并列原则分项复核
-/
def check_6a7f1ac0321c_15 : Rule :=
  ⟨"经营者应当", "遵守", "公平", "自愿", []⟩
theorem rule_6a7f1ac0321c_15 (e : Evidence) :
    review check_6a7f1ac0321c_15 e = .met ↔ confirmed check_6a7f1ac0321c_15 e :=
  met_iff check_6a7f1ac0321c_15 e
example : tests check_6a7f1ac0321c_15 =
    [.met, .unmet, .unmet, .pending, .pending, .unmet, .met, .met,
     .outside, .pending, .pending, .pending] := by rfl

/- 《北京市小规模食品生产经营管理规定》
https://flk.npc.gov.cn/detail?id=2c90e5bb692e8155016999e194926943
原文节选
第五条（节选）　市和区人民政府按照安全、有序、便民的原则，
多项原则分项复核
-/
def check_02061cc0a627_5 : Rule :=
  ⟨"市和区人民政府", "按照", "安全", "有序", ["便民"]⟩
theorem rule_02061cc0a627_5 (e : Evidence) :
    review check_02061cc0a627_5 e = .met ↔ confirmed check_02061cc0a627_5 e :=
  met_iff check_02061cc0a627_5 e
example : tests check_02061cc0a627_5 =
    [.met, .unmet, .unmet, .pending, .pending, .unmet, .unmet, .pending,
     .outside, .pending, .pending, .pending] := by rfl

/- 《北京市就业援助规定》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280871a14a6c
原文节选
第四条（节选）　本市就业援助工作坚持政府主导、市场调节、城乡统筹、属地管理的原则，
多项原则分项复核
-/
def check_41920b4784ac_4 : Rule :=
  ⟨"本市就业援助工作", "坚持", "政府主导", "市场调节", ["城乡统筹", "属地管理"]⟩
theorem rule_41920b4784ac_4 (e : Evidence) :
    review check_41920b4784ac_4 e = .met ↔ confirmed check_41920b4784ac_4 e :=
  met_iff check_41920b4784ac_4 e
example : tests check_41920b4784ac_4 =
    [.met, .unmet, .unmet, .pending, .pending, .unmet, .unmet, .pending,
     .outside, .pending, .pending, .pending] := by rfl

/- 《北京市招标投标条例》
https://flk.npc.gov.cn/detail?id=ff8081817c793497017c8313ebbb3884
原文节选
第三条（节选）　招标投标活动遵循公开、公平、公正和诚实信用的原则。
多项原则分项复核
-/
def check_2acedd4bc502_3 : Rule :=
  ⟨"招标投标活动", "遵循", "公开", "公平", ["公正和诚实信用"]⟩
theorem rule_2acedd4bc502_3 (e : Evidence) :
    review check_2acedd4bc502_3 e = .met ↔ confirmed check_2acedd4bc502_3 e :=
  met_iff check_2acedd4bc502_3 e
example : tests check_2acedd4bc502_3 =
    [.met, .unmet, .unmet, .pending, .pending, .unmet, .unmet, .pending,
     .outside, .pending, .pending, .pending] := by rfl

/- 《北京市接诉即办工作条例》
https://flk.npc.gov.cn/detail?id=ff8081817c79349c017c8323dd86381e
原文节选
第三条（节选）　接诉即办工作坚持以人民为中心的发展思想，遵循党建引领、改革创新、重心下移、条块联动的原则，
多项原则分项复核
-/
def check_d0b8878945dc_3 : Rule :=
  ⟨"接诉即办工作坚持以人民为中心的发展思想，", "遵循", "党建引领", "改革创新", ["重心下移", "条块联动"]⟩
theorem rule_d0b8878945dc_3 (e : Evidence) :
    review check_d0b8878945dc_3 e = .met ↔ confirmed check_d0b8878945dc_3 e :=
  met_iff check_d0b8878945dc_3 e
example : tests check_d0b8878945dc_3 =
    [.met, .unmet, .unmet, .pending, .pending, .unmet, .unmet, .pending,
     .outside, .pending, .pending, .pending] := by rfl

/- 《北京市推进京津冀社会保障卡一卡通规定》
https://flk.npc.gov.cn/detail?id=ff808181922891870192794e44700f05
原文节选
第三条（节选）　京津冀一卡通服务管理遵循统一组织、协作共享、便民利民、安全高效的基本原则。
多项原则分项复核
-/
def check_45d8995b8dcc_3 : Rule :=
  ⟨"京津冀一卡通服务管理", "遵循", "统一组织", "协作共享", ["便民利民", "安全高效的基本"]⟩
theorem rule_45d8995b8dcc_3 (e : Evidence) :
    review check_45d8995b8dcc_3 e = .met ↔ confirmed check_45d8995b8dcc_3 e :=
  met_iff check_45d8995b8dcc_3 e
example : tests check_45d8995b8dcc_3 =
    [.met, .unmet, .unmet, .pending, .pending, .unmet, .unmet, .pending,
     .outside, .pending, .pending, .pending] := by rfl

/- 《北京市永定河保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ae8b25b019aedbbd0a63cf5
原文节选
第二十九条（节选）　本市坚持以水定城、以水定地、以水定人、以水定产原则，
多项原则分项复核
-/
def check_a1d28a3cc3d7_29 : Rule :=
  ⟨"本市", "坚持", "以水定城", "以水定地", ["以水定人", "以水定产"]⟩
theorem rule_a1d28a3cc3d7_29 (e : Evidence) :
    review check_a1d28a3cc3d7_29 e = .met ↔ confirmed check_a1d28a3cc3d7_29 e :=
  met_iff check_a1d28a3cc3d7_29 e
example : tests check_a1d28a3cc3d7_29 =
    [.met, .unmet, .unmet, .pending, .pending, .unmet, .unmet, .pending,
     .outside, .pending, .pending, .pending] := by rfl

/- 《北京市永定河保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ae8b25b019aedbbd0a63cf5
原文节选
第三十七条（节选）　本市坚持永定河流域山水林田湖草沙一体化保护和系统治理，按照保护优先、自然恢复为主的原则，
并列原则分项复核
-/
def check_a1d28a3cc3d7_37 : Rule :=
  ⟨"本市坚持永定河流域山水林田湖草沙一体化保护和系统治理，", "按照", "保护优先", "自然恢复为主", []⟩
theorem rule_a1d28a3cc3d7_37 (e : Evidence) :
    review check_a1d28a3cc3d7_37 e = .met ↔ confirmed check_a1d28a3cc3d7_37 e :=
  met_iff check_a1d28a3cc3d7_37 e
example : tests check_a1d28a3cc3d7_37 =
    [.met, .unmet, .unmet, .pending, .pending, .unmet, .met, .met,
     .outside, .pending, .pending, .pending] := by rfl

/- 《北京市永定河保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ae8b25b019aedbbd0a63cf5
原文节选
第五十七条（节选）　本市在国家有关部门和海河流域管理机构的统筹指导下，遵循上蓄、中疏、下排、有效治洪的原则，
多项原则分项复核
-/
def check_a1d28a3cc3d7_57 : Rule :=
  ⟨"本市在国家有关部门和海河流域管理机构的统筹指导下，", "遵循", "上蓄", "中疏", ["下排", "有效治洪"]⟩
theorem rule_a1d28a3cc3d7_57 (e : Evidence) :
    review check_a1d28a3cc3d7_57 e = .met ↔ confirmed check_a1d28a3cc3d7_57 e :=
  met_iff check_a1d28a3cc3d7_57 e
example : tests check_a1d28a3cc3d7_57 =
    [.met, .unmet, .unmet, .pending, .pending, .unmet, .unmet, .pending,
     .outside, .pending, .pending, .pending] := by rfl

/- 《北京市河湖保护管理条例》
https://flk.npc.gov.cn/detail?id=ff808181971b83ab01978c3dd12d4363
原文节选
第三条（节选）　河湖保护管理坚持统一规划、综合治理、科学管理、保护优先、合理利用的原则。
多项原则分项复核
-/
def check_67ba9cb96090_3 : Rule :=
  ⟨"河湖保护管理", "坚持", "统一规划", "综合治理", ["科学管理", "保护优先", "合理利用"]⟩
theorem rule_67ba9cb96090_3 (e : Evidence) :
    review check_67ba9cb96090_3 e = .met ↔ confirmed check_67ba9cb96090_3 e :=
  met_iff check_67ba9cb96090_3 e
example : tests check_67ba9cb96090_3 =
    [.met, .unmet, .unmet, .pending, .pending, .unmet, .unmet, .pending,
     .outside, .pending, .pending, .pending] := by rfl

/- 《北京市生态涵养区生态保护和绿色发展条例》
https://flk.npc.gov.cn/detail?id=ff808181791bc99d017964b9440b255a
原文节选
第四条（节选）　生态涵养区生态保护和绿色发展工作，坚持生态优先、系统治理、绿色发展、强区富民的原则。
多项原则分项复核
-/
def check_3c0366df0d92_4 : Rule :=
  ⟨"生态涵养区生态保护和绿色发展工作，", "坚持", "生态优先", "系统治理", ["绿色发展", "强区富民"]⟩
theorem rule_3c0366df0d92_4 (e : Evidence) :
    review check_3c0366df0d92_4 e = .met ↔ confirmed check_3c0366df0d92_4 e :=
  met_iff check_3c0366df0d92_4 e
example : tests check_3c0366df0d92_4 =
    [.met, .unmet, .unmet, .pending, .pending, .unmet, .unmet, .pending,
     .outside, .pending, .pending, .pending] := by rfl

/- 《北京市生活垃圾管理条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f88017857d1e40c7657
原文节选
第三条（节选）　本市坚持党委领导、政府主导、社会协同、公众参与、法治保障、科技支撑，遵循减量化、资源化、无害化的方针和城乡统筹、科学规划、综合利用的原则，
多项原则分项复核
-/
def check_1cbc7a1b3f49_3 : Rule :=
  ⟨"本市坚持党委领导、政府主导、社会协同、公众参与、法治保障、科技支撑，", "遵循", "减量化", "资源化", ["无害化的方针和城乡统筹", "科学规划", "综合利用"]⟩
theorem rule_1cbc7a1b3f49_3 (e : Evidence) :
    review check_1cbc7a1b3f49_3 e = .met ↔ confirmed check_1cbc7a1b3f49_3 e :=
  met_iff check_1cbc7a1b3f49_3 e
example : tests check_1cbc7a1b3f49_3 =
    [.met, .unmet, .unmet, .pending, .pending, .unmet, .unmet, .pending,
     .outside, .pending, .pending, .pending] := by rfl

/- 《北京市生活饮用水卫生监督管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f009362fd5
原文节选
第三条（节选）　饮用水卫生工作应当贯彻预防为主的方针，实行防治结合、分类管理的原则。
并列原则分项复核
-/
def check_9760137ced04_3 : Rule :=
  ⟨"饮用水卫生工作应当贯彻预防为主的方针，", "实行", "防治结合", "分类管理", []⟩
theorem rule_9760137ced04_3 (e : Evidence) :
    review check_9760137ced04_3 e = .met ↔ confirmed check_9760137ced04_3 e :=
  met_iff check_9760137ced04_3 e
example : tests check_9760137ced04_3 =
    [.met, .unmet, .unmet, .pending, .pending, .unmet, .met, .met,
     .outside, .pending, .pending, .pending] := by rfl

/- 《北京市自动驾驶汽车条例》
https://flk.npc.gov.cn/detail?id=ff808181927f093101944eefd46737e1
原文节选
第三条（节选）　本市自动驾驶汽车产业发展，坚持创新驱动、市场主导、开放合作、公平竞争的原则，
多项原则分项复核
-/
def check_ef82b6b0f7fb_3 : Rule :=
  ⟨"本市自动驾驶汽车产业发展，", "坚持", "创新驱动", "市场主导", ["开放合作", "公平竞争"]⟩
theorem rule_ef82b6b0f7fb_3 (e : Evidence) :
    review check_ef82b6b0f7fb_3 e = .met ↔ confirmed check_ef82b6b0f7fb_3 e :=
  met_iff check_ef82b6b0f7fb_3 e
example : tests check_ef82b6b0f7fb_3 =
    [.met, .unmet, .unmet, .pending, .pending, .unmet, .unmet, .pending,
     .outside, .pending, .pending, .pending] := by rfl

/- 《北京市野生动物保护管理条例》
https://flk.npc.gov.cn/detail?id=ff808181971b897301978c3f2987380c
原文节选
第三条（节选）　本市野生动物保护管理坚持依法保护、禁止滥食、保障安全、全面监管的原则，
多项原则分项复核
-/
def check_57c160480a31_3 : Rule :=
  ⟨"本市野生动物保护管理", "坚持", "依法保护", "禁止滥食", ["保障安全", "全面监管"]⟩
theorem rule_57c160480a31_3 (e : Evidence) :
    review check_57c160480a31_3 e = .met ↔ confirmed check_57c160480a31_3 e :=
  met_iff check_57c160480a31_3 e
example : tests check_57c160480a31_3 =
    [.met, .unmet, .unmet, .pending, .pending, .unmet, .unmet, .pending,
     .outside, .pending, .pending, .pending] := by rfl

/- 《北京市长城保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ae8b564019aed9f612439f8
原文节选
第三条（节选）　本市长城保护坚持中国共产党的领导，贯彻保护第一、加强管理、挖掘价值、有效利用、让文物活起来的文物工作要求，遵循科学规划、原状保护的原则，
并列原则分项复核
-/
def check_d89de885c8e2_3 : Rule :=
  ⟨"本市长城保护坚持中国共产党的领导，贯彻保护第一、加强管理、挖掘价值、有效利用、让文物活起来的文物工作要求，", "遵循", "科学规划", "原状保护", []⟩
theorem rule_d89de885c8e2_3 (e : Evidence) :
    review check_d89de885c8e2_3 e = .met ↔ confirmed check_d89de885c8e2_3 e :=
  met_iff check_d89de885c8e2_3 e
example : tests check_d89de885c8e2_3 =
    [.met, .unmet, .unmet, .pending, .pending, .unmet, .met, .met,
     .outside, .pending, .pending, .pending] := by rfl

/- 《北京市长城保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ae8b564019aed9f612439f8
原文节选
第八条（节选）　本市以保护为前提，按照合理、科学、适度原则，
多项原则分项复核
-/
def check_d89de885c8e2_8 : Rule :=
  ⟨"本市以保护为前提，", "按照", "合理", "科学", ["适度"]⟩
theorem rule_d89de885c8e2_8 (e : Evidence) :
    review check_d89de885c8e2_8 e = .met ↔ confirmed check_d89de885c8e2_8 e :=
  met_iff check_d89de885c8e2_8 e
example : tests check_d89de885c8e2_8 =
    [.met, .unmet, .unmet, .pending, .pending, .unmet, .unmet, .pending,
     .outside, .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement

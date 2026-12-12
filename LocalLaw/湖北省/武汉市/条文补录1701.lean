import LocalLaw.Activities

/- 依次列出主体、动作和事项。只核对节选分句，具体范围、适用条件、期限和例外须依据全文确认。
对“加强”须另核加强程度。仅有活动记录不足以表明已经加强，依据不足时保留待核。
“组织开展”和“组织实施”分别核实组织与实际执行情况，执行可由被组织方完成。
“组织”后的事项整体核对，不据此推断组织者负有亲自实施的义务。后续分句另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Activities

/- 《武汉市专利管理条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f8801785e71ac6902cd
原文节选
第三条（节选）　市、区人民政府应当加强对专利事业的领导，
加强工作
-/
def check_fdfd0380d46d_3 : Rule := ⟨"市、区人民政府", .strengthen, "对专利事业的领导"⟩
theorem rule_fdfd0380d46d_3 (e : Evidence) :
    review check_fdfd0380d46d_3 e = .missing ↔ gap check_fdfd0380d46d_3 e :=
  gap_iff check_fdfd0380d46d_3 e
example : tests check_fdfd0380d46d_3 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《武汉市人力资源市场促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d3bc018f93eb3f147161
原文节选
第五条（节选）　市、区人民政府应当加强人力资源市场工作领导，
加强工作
-/
def check_c217686a9158_5 : Rule := ⟨"市、区人民政府", .strengthen, "人力资源市场工作领导"⟩
theorem rule_c217686a9158_5 (e : Evidence) :
    review check_c217686a9158_5 e = .missing ↔ gap check_c217686a9158_5 e :=
  gap_iff check_c217686a9158_5 e
example : tests check_c217686a9158_5 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《武汉市人力资源市场促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d3bc018f93eb3f147161
原文节选
第十五条（节选）　市、区人民政府应当加强人力资源服务业高层次人才培育引进，
加强工作
-/
def check_c217686a9158_15 : Rule := ⟨"市、区人民政府", .strengthen, "人力资源服务业高层次人才培育引进"⟩
theorem rule_c217686a9158_15 (e : Evidence) :
    review check_c217686a9158_15 e = .missing ↔ gap check_c217686a9158_15 e :=
  gap_iff check_c217686a9158_15 e
example : tests check_c217686a9158_15 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《武汉市人力资源市场促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d3bc018f93eb3f147161
原文节选
第三十四条（节选）　市、区人力资源主管部门应当加强人力资源市场诚信建设，
加强工作
-/
def check_c217686a9158_34 : Rule := ⟨"市、区人力资源主管部门", .strengthen, "人力资源市场诚信建设"⟩
theorem rule_c217686a9158_34 (e : Evidence) :
    review check_c217686a9158_34 e = .missing ↔ gap check_c217686a9158_34 e :=
  gap_iff check_c217686a9158_34 e
example : tests check_c217686a9158_34 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《武汉市人民调解条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612812425052d2
原文节选
第八条（节选）　市、区司法行政部门应当加强人民调解员教育培训工作。
加强工作
-/
def check_48547aa4c076_8 : Rule := ⟨"市、区司法行政部门", .strengthen, "人民调解员教育培训工作"⟩
theorem rule_48547aa4c076_8 (e : Evidence) :
    review check_48547aa4c076_8 e = .missing ↔ gap check_48547aa4c076_8 e :=
  gap_iff check_48547aa4c076_8 e
example : tests check_48547aa4c076_8 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《武汉市供水条例》
https://flk.npc.gov.cn/detail?id=ff8081817c26c8b2017c5ec67acc4e46
原文节选
第五十二条（节选）　区人民政府应当组织对已建未移交的居民住宅配套建设的二次供水设施进行排查登记，
组织活动
-/
def check_91bbf04d9f30_52 : Rule := ⟨"区人民政府", .organize, "对已建未移交的居民住宅配套建设的二次供水设施进行排查登记"⟩
theorem rule_91bbf04d9f30_52 (e : Evidence) :
    review check_91bbf04d9f30_52 e = .missing ↔ gap check_91bbf04d9f30_52 e :=
  gap_iff check_91bbf04d9f30_52 e
example : tests check_91bbf04d9f30_52 =
    [.met, .missing, .met, .missing, .missing, .met, .outside, .pending] := by rfl

/- 《武汉市促进革命老区发展办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128281ea36aee
原文节选
第八条（节选）　市人民政府、革命老区所在地的区人民政府应当加强革命老区基础设施建设。
加强工作
-/
def check_c3fad2fc045b_8 : Rule := ⟨"市人民政府、革命老区所在地的区人民政府", .strengthen, "革命老区基础设施建设"⟩
theorem rule_c3fad2fc045b_8 (e : Evidence) :
    review check_c3fad2fc045b_8 e = .missing ↔ gap check_c3fad2fc045b_8 e :=
  gap_iff check_c3fad2fc045b_8 e
example : tests check_c3fad2fc045b_8 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《武汉市促进革命老区发展办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128281ea36aee
原文节选
第十五条（节选）　市人民政府、革命老区所在地的区人民政府应当加强革命旧址、革命遗迹、革命史料的保护，
加强工作
-/
def check_c3fad2fc045b_15 : Rule := ⟨"市人民政府、革命老区所在地的区人民政府", .strengthen, "革命旧址、革命遗迹、革命史料的保护"⟩
theorem rule_c3fad2fc045b_15 (e : Evidence) :
    review check_c3fad2fc045b_15 e = .missing ↔ gap check_c3fad2fc045b_15 e :=
  gap_iff check_c3fad2fc045b_15 e
example : tests check_c3fad2fc045b_15 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《武汉市促进革命老区发展办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128281ea36aee
原文节选
第十九条（节选）　市人民政府、革命老区所在地的区人民政府应当加强革命老区建设用地保障，
加强工作
-/
def check_c3fad2fc045b_19 : Rule := ⟨"市人民政府、革命老区所在地的区人民政府", .strengthen, "革命老区建设用地保障"⟩
theorem rule_c3fad2fc045b_19 (e : Evidence) :
    review check_c3fad2fc045b_19 e = .missing ↔ gap check_c3fad2fc045b_19 e :=
  gap_iff check_c3fad2fc045b_19 e
example : tests check_c3fad2fc045b_19 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《武汉市养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819a7c996b019ab8fe1750623d
原文节选
第八条（节选）　市、区人民政府应当加强养犬管理工作领导，
加强工作
-/
def check_c6901a439bd2_8 : Rule := ⟨"市、区人民政府", .strengthen, "养犬管理工作领导"⟩
theorem rule_c6901a439bd2_8 (e : Evidence) :
    review check_c6901a439bd2_8 e = .missing ↔ gap check_c6901a439bd2_8 e :=
  gap_iff check_c6901a439bd2_8 e
example : tests check_c6901a439bd2_8 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《武汉市养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819a7c996b019ab8fe1750623d
原文节选
第三十二条（节选）　公安机关应当加强对犬只收容、留检场所的指导和监督管理。
加强工作
-/
def check_c6901a439bd2_32 : Rule := ⟨"公安机关", .strengthen, "对犬只收容、留检场所的指导和监督管理"⟩
theorem rule_c6901a439bd2_32 (e : Evidence) :
    review check_c6901a439bd2_32 e = .missing ↔ gap check_c6901a439bd2_32 e :=
  gap_iff check_c6901a439bd2_32 e
example : tests check_c6901a439bd2_32 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《武汉市养老服务条例》
https://flk.npc.gov.cn/detail?id=ff80818197f7595f0198166da34e5c9b
原文节选
第六十五条（节选）　人力资源、民政等部门应当加强老年人就业服务，
加强工作
-/
def check_44df46b30abd_65 : Rule := ⟨"人力资源、民政等部门", .strengthen, "老年人就业服务"⟩
theorem rule_44df46b30abd_65 (e : Evidence) :
    review check_44df46b30abd_65 e = .missing ↔ gap check_44df46b30abd_65 e :=
  gap_iff check_44df46b30abd_65 e
example : tests check_44df46b30abd_65 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《武汉市地质灾害防治和地质环境保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a0478dcd023883
原文节选
第八条（节选）　市、区人民政府及有关部门、单位应当组织开展地质灾害防治和地质环境保护法律法规和科学知识的宣传普及工作。
组织开展活动
-/
def check_e1a445aef35f_8 : Rule := ⟨"市、区人民政府及有关部门、单位", .organizeConduct, "地质灾害防治和地质环境保护法律法规和科学知识的宣传普及工作"⟩
theorem rule_e1a445aef35f_8 (e : Evidence) :
    review check_e1a445aef35f_8 e = .missing ↔ gap check_e1a445aef35f_8 e :=
  gap_iff check_e1a445aef35f_8 e
example : tests check_e1a445aef35f_8 =
    [.met, .missing, .missing, .missing, .missing, .met, .outside, .pending] := by rfl

/- 《武汉市城乡规划条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebbdf2c3b2cf3
原文节选
第二十四条（节选）　工矿企业、科研院所、高等院校等大型企事业单位应当组织编制本单位用地权属范围的总平面规划，
组织活动
-/
def check_052e8e0f0cf3_24 : Rule := ⟨"工矿企业、科研院所、高等院校等大型企事业单位", .organize, "编制本单位用地权属范围的总平面规划"⟩
theorem rule_052e8e0f0cf3_24 (e : Evidence) :
    review check_052e8e0f0cf3_24 e = .missing ↔ gap check_052e8e0f0cf3_24 e :=
  gap_iff check_052e8e0f0cf3_24 e
example : tests check_052e8e0f0cf3_24 =
    [.met, .missing, .met, .missing, .missing, .met, .outside, .pending] := by rfl

/- 《武汉市城市综合管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a0478c62817937
原文节选
第十二条（节选）　市、区人民政府及城市综合管理各部门应当加强宣传与教育，
加强工作
-/
def check_3af3303b7a9b_12 : Rule := ⟨"市、区人民政府及城市综合管理各部门", .strengthen, "宣传与教育"⟩
theorem rule_3af3303b7a9b_12 (e : Evidence) :
    review check_3af3303b7a9b_12 e = .missing ↔ gap check_3af3303b7a9b_12 e :=
  gap_iff check_3af3303b7a9b_12 e
example : tests check_3af3303b7a9b_12 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《武汉市城市节约用水条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a0478e0a2479a5
原文节选
第七条（节选）　市、区人民政府、各部门应当加强水法律、法规、水科学知识以及节约用水的宣传教育，
加强工作
-/
def check_6282b8a740fe_7 : Rule := ⟨"市、区人民政府、各部门", .strengthen, "水法律、法规、水科学知识以及节约用水的宣传教育"⟩
theorem rule_6282b8a740fe_7 (e : Evidence) :
    review check_6282b8a740fe_7 e = .missing ↔ gap check_6282b8a740fe_7 e :=
  gap_iff check_6282b8a740fe_7 e
example : tests check_6282b8a740fe_7 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《武汉市基本生态控制线管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280a5c6e4bb4
原文节选
第十条（节选）　市、区人民政府及有关部门应当加强基本生态控制线保护的宣传和教育，
加强工作
-/
def check_2d0221cc7fc0_10 : Rule := ⟨"市、区人民政府及有关部门", .strengthen, "基本生态控制线保护的宣传和教育"⟩
theorem rule_2d0221cc7fc0_10 (e : Evidence) :
    review check_2d0221cc7fc0_10 e = .missing ↔ gap check_2d0221cc7fc0_10 e :=
  gap_iff check_2d0221cc7fc0_10 e
example : tests check_2d0221cc7fc0_10 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《武汉市基本生态控制线管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280a5c6e4bb4
原文节选
第三十二条（节选）　区人民政府应当组织相关部门对上述项目进行实时监管，
组织活动
-/
def check_2d0221cc7fc0_32 : Rule := ⟨"区人民政府", .organize, "相关部门对上述项目进行实时监管"⟩
theorem rule_2d0221cc7fc0_32 (e : Evidence) :
    review check_2d0221cc7fc0_32 e = .missing ↔ gap check_2d0221cc7fc0_32 e :=
  gap_iff check_2d0221cc7fc0_32 e
example : tests check_2d0221cc7fc0_32 =
    [.met, .missing, .met, .missing, .missing, .met, .outside, .pending] := by rfl

/- 《武汉市基本生态控制线管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280a5c6e4bb4
原文节选
第三十八条（节选）　市、区人民政府应当组织发展改革、财政、环境保护、水务、农业、园林和林业等部门，
组织活动
-/
def check_2d0221cc7fc0_38 : Rule := ⟨"市、区人民政府", .organize, "发展改革、财政、环境保护、水务、农业、园林和林业等部门"⟩
theorem rule_2d0221cc7fc0_38 (e : Evidence) :
    review check_2d0221cc7fc0_38 e = .missing ↔ gap check_2d0221cc7fc0_38 e :=
  gap_iff check_2d0221cc7fc0_38 e
example : tests check_2d0221cc7fc0_38 =
    [.met, .missing, .met, .missing, .missing, .met, .outside, .pending] := by rfl

/- 《武汉市多元化解纠纷促进条例》
https://flk.npc.gov.cn/detail?id=ff808181981b4d9801982ffea7616561
原文节选
第四十二条（节选）　市、区人民政府及其有关部门、人民法院、人民检察院应当加强信息化建设，
加强工作
-/
def check_a15f76180be2_42 : Rule := ⟨"市、区人民政府及其有关部门、人民法院、人民检察院", .strengthen, "信息化建设"⟩
theorem rule_a15f76180be2_42 (e : Evidence) :
    review check_a15f76180be2_42 e = .missing ↔ gap check_a15f76180be2_42 e :=
  gap_iff check_a15f76180be2_42 e
example : tests check_a15f76180be2_42 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《武汉市实施《中华人民共和国循环经济促进法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a0478cd57a7948
原文节选
第十七条（节选）　市、区人民政府应当加强节能服务体系建设，
加强工作
-/
def check_f13be06f7fe1_17 : Rule := ⟨"市、区人民政府", .strengthen, "节能服务体系建设"⟩
theorem rule_f13be06f7fe1_17 (e : Evidence) :
    review check_f13be06f7fe1_17 e = .missing ↔ gap check_f13be06f7fe1_17 e :=
  gap_iff check_f13be06f7fe1_17 e
example : tests check_f13be06f7fe1_17 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《武汉市实施《中华人民共和国残疾人保障法》办法》
https://flk.npc.gov.cn/detail?id=ff808181981cf0ec019830004f12531d
原文节选
第四条（节选）　市、区人民政府应当加强对残疾人事业的领导，
加强工作
-/
def check_088f7da97324_4 : Rule := ⟨"市、区人民政府", .strengthen, "对残疾人事业的领导"⟩
theorem rule_088f7da97324_4 (e : Evidence) :
    review check_088f7da97324_4 e = .missing ↔ gap check_088f7da97324_4 e :=
  gap_iff check_088f7da97324_4 e
example : tests check_088f7da97324_4 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《武汉市府澴河流域保护条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601941bfd1dbb7ffa
原文节选
第十三条（节选）　市、区人民政府应当组织水行政、规划等部门，
组织活动
-/
def check_adeab8e113c9_13 : Rule := ⟨"市、区人民政府", .organize, "水行政、规划等部门"⟩
theorem rule_adeab8e113c9_13 (e : Evidence) :
    review check_adeab8e113c9_13 e = .missing ↔ gap check_adeab8e113c9_13 e :=
  gap_iff check_adeab8e113c9_13 e
example : tests check_adeab8e113c9_13 =
    [.met, .missing, .met, .missing, .missing, .met, .outside, .pending] := by rfl

/- 《武汉市府澴河流域保护条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601941bfd1dbb7ffa
原文节选
第三十三条（节选）　区人民政府及其有关部门应当组织开展水域岸线生态保护和修复；
组织开展活动
-/
def check_adeab8e113c9_33 : Rule := ⟨"区人民政府及其有关部门", .organizeConduct, "水域岸线生态保护和修复"⟩
theorem rule_adeab8e113c9_33 (e : Evidence) :
    review check_adeab8e113c9_33 e = .missing ↔ gap check_adeab8e113c9_33 e :=
  gap_iff check_adeab8e113c9_33 e
example : tests check_adeab8e113c9_33 =
    [.met, .missing, .missing, .missing, .missing, .met, .outside, .pending] := by rfl

/- 《武汉市托育服务促进条例》
https://flk.npc.gov.cn/detail?id=ff80818191d62db00191e96a31df4e95
原文节选
第三十九条（节选）　市、区人民政府有关部门应当加强对托育服务组织经营活动的监督管理和风险控制。
加强工作
-/
def check_a361da0f0272_39 : Rule := ⟨"市、区人民政府有关部门", .strengthen, "对托育服务组织经营活动的监督管理和风险控制"⟩
theorem rule_a361da0f0272_39 (e : Evidence) :
    review check_a361da0f0272_39 e = .missing ↔ gap check_a361da0f0272_39 e :=
  gap_iff check_a361da0f0272_39 e
example : tests check_a361da0f0272_39 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《武汉市控制吸烟条例》
https://flk.npc.gov.cn/detail?id=ff8080816f21a161016f2283f98a06e1
原文节选
第十八条（节选）　市、区人民政府及其有关部门、街道办事处、乡镇人民政府应当组织开展控制吸烟宣传教育工作，
组织开展活动
-/
def check_a55396d5dbd2_18 : Rule := ⟨"市、区人民政府及其有关部门、街道办事处、乡镇人民政府", .organizeConduct, "控制吸烟宣传教育工作"⟩
theorem rule_a55396d5dbd2_18 (e : Evidence) :
    review check_a55396d5dbd2_18 e = .missing ↔ gap check_a55396d5dbd2_18 e :=
  gap_iff check_a55396d5dbd2_18 e
example : tests check_a55396d5dbd2_18 =
    [.met, .missing, .missing, .missing, .missing, .met, .outside, .pending] := by rfl

/- 《武汉市推进科技创新中心建设条例》
https://flk.npc.gov.cn/detail?id=ff80818197f7595f0198162cc61a58d5
原文节选
第四十九条（节选）　市、区人民政府及其有关部门应当加强科学技术普及基础设施和能力建设，
加强工作
-/
def check_0a33ebb02b22_49 : Rule := ⟨"市、区人民政府及其有关部门", .strengthen, "科学技术普及基础设施和能力建设"⟩
theorem rule_0a33ebb02b22_49 (e : Evidence) :
    review check_0a33ebb02b22_49 e = .missing ↔ gap check_0a33ebb02b22_49 e :=
  gap_iff check_0a33ebb02b22_49 e
example : tests check_0a33ebb02b22_49 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《武汉市智能网联汽车发展促进条例》
https://flk.npc.gov.cn/detail?id=ff808181927f1276019487a8b5db616c
原文节选
第四十五条（节选）　司法机关、公安机关和市场监督管理、科技创新等部门应当加强智能网联汽车领域知识产权保护，
加强工作
-/
def check_b436d893e56e_45 : Rule := ⟨"司法机关、公安机关和市场监督管理、科技创新等部门", .strengthen, "智能网联汽车领域知识产权保护"⟩
theorem rule_b436d893e56e_45 (e : Evidence) :
    review check_b436d893e56e_45 e = .missing ↔ gap check_b436d893e56e_45 e :=
  gap_iff check_b436d893e56e_45 e
example : tests check_b436d893e56e_45 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《武汉市未成年人保护条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb61557842016156912bd4022e
原文节选
第十四条（节选）　学校应当实施素质教育，
实施事项
-/
def check_486b456528a5_14 : Rule := ⟨"学校", .implement, "素质教育"⟩
theorem rule_486b456528a5_14 (e : Evidence) :
    review check_486b456528a5_14 e = .missing ↔ gap check_486b456528a5_14 e :=
  gap_iff check_486b456528a5_14 e
example : tests check_486b456528a5_14 =
    [.met, .missing, .missing, .missing, .met, .met, .outside, .pending] := by rfl

/- 《武汉市未成年人保护条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb61557842016156912bd4022e
原文节选
第三十五条（节选）　公安、网信、文化、工商等部门应当加强对网络信息内容以及手机运营商、网络运营商、网络服务提供者的监督管理，
加强工作
-/
def check_486b456528a5_35 : Rule := ⟨"公安、网信、文化、工商等部门", .strengthen, "对网络信息内容以及手机运营商、网络运营商、网络服务提供者的监督管理"⟩
theorem rule_486b456528a5_35 (e : Evidence) :
    review check_486b456528a5_35 e = .missing ↔ gap check_486b456528a5_35 e :=
  gap_iff check_486b456528a5_35 e
example : tests check_486b456528a5_35 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《武汉市未成年人保护条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb61557842016156912bd4022e
原文节选
第五十七条（节选）　市、区人民政府应当加强特殊教育学校建设，
加强工作
-/
def check_486b456528a5_57 : Rule := ⟨"市、区人民政府", .strengthen, "特殊教育学校建设"⟩
theorem rule_486b456528a5_57 (e : Evidence) :
    review check_486b456528a5_57 e = .missing ↔ gap check_486b456528a5_57 e :=
  gap_iff check_486b456528a5_57 e
example : tests check_486b456528a5_57 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《武汉市机动车和非道路移动机械排气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a0478c26177929
原文节选
第六条（节选）　机关、团体、企业事业单位以及其他组织应当加强机动车和非道路移动机械排气污染防治法制宣传和文明交通、绿色出行的宣传。
加强工作
-/
def check_3e1c0df76e8c_6 : Rule := ⟨"机关、团体、企业事业单位以及其他组织", .strengthen, "机动车和非道路移动机械排气污染防治法制宣传和文明交通、绿色出行的宣传"⟩
theorem rule_3e1c0df76e8c_6 (e : Evidence) :
    review check_3e1c0df76e8c_6 e = .missing ↔ gap check_3e1c0df76e8c_6 e :=
  gap_iff check_3e1c0df76e8c_6 e
example : tests check_3e1c0df76e8c_6 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《武汉市水上治安管理条例》
https://flk.npc.gov.cn/detail?id=ff808181821b2629018223720ce823c5
原文节选
第二十一条（节选）　公安机关应当加强水上治安巡逻，
加强工作
-/
def check_8cc97f50a3f3_21 : Rule := ⟨"公安机关", .strengthen, "水上治安巡逻"⟩
theorem rule_8cc97f50a3f3_21 (e : Evidence) :
    review check_8cc97f50a3f3_21 e = .missing ↔ gap check_8cc97f50a3f3_21 e :=
  gap_iff check_8cc97f50a3f3_21 e
example : tests check_8cc97f50a3f3_21 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《武汉市水资源保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a0478d26080744
原文节选
第十四条（节选）　市、区人民政府应当加强洪水监测、预警体系建设，
加强工作
-/
def check_41e768e84e07_14 : Rule := ⟨"市、区人民政府", .strengthen, "洪水监测、预警体系建设"⟩
theorem rule_41e768e84e07_14 (e : Evidence) :
    review check_41e768e84e07_14 e = .missing ↔ gap check_41e768e84e07_14 e :=
  gap_iff check_41e768e84e07_14 e
example : tests check_41e768e84e07_14 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《武汉市水资源保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a0478d26080744
原文节选
第三十七条（节选）　市、区人民政府应当加强农村水源工程建设，
加强工作
-/
def check_41e768e84e07_37 : Rule := ⟨"市、区人民政府", .strengthen, "农村水源工程建设"⟩
theorem rule_41e768e84e07_37 (e : Evidence) :
    review check_41e768e84e07_37 e = .missing ↔ gap check_41e768e84e07_37 e :=
  gap_iff check_41e768e84e07_37 e
example : tests check_41e768e84e07_37 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《武汉市水资源保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a0478d26080744
原文节选
第四十一条（节选）　市、区人民政府应当加强港渠综合整治，
加强工作
-/
def check_41e768e84e07_41 : Rule := ⟨"市、区人民政府", .strengthen, "港渠综合整治"⟩
theorem rule_41e768e84e07_41 (e : Evidence) :
    review check_41e768e84e07_41 e = .missing ↔ gap check_41e768e84e07_41 e :=
  gap_iff check_41e768e84e07_41 e
example : tests check_41e768e84e07_41 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《武汉市水资源保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a0478d26080744
原文节选
第五十四条（节选）　水行政、生态环境等主管部门应当加强监督检查，
加强工作
-/
def check_41e768e84e07_54 : Rule := ⟨"水行政、生态环境等主管部门", .strengthen, "监督检查"⟩
theorem rule_41e768e84e07_54 (e : Evidence) :
    review check_41e768e84e07_54 e = .missing ↔ gap check_41e768e84e07_54 e :=
  gap_iff check_41e768e84e07_54 e
example : tests check_41e768e84e07_54 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《武汉市汉剧保护传承条例》
https://flk.npc.gov.cn/detail?id=ff8081819dfcb526019e1b116ff51bf0
原文节选
第三十条（节选）　人力资源、文化等部门应当加强职称评审管理，
加强工作
-/
def check_2113465f2545_30 : Rule := ⟨"人力资源、文化等部门", .strengthen, "职称评审管理"⟩
theorem rule_2113465f2545_30 (e : Evidence) :
    review check_2113465f2545_30 e = .missing ↔ gap check_2113465f2545_30 e :=
  gap_iff check_2113465f2545_30 e
example : tests check_2113465f2545_30 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《武汉市测绘管理条例》
https://flk.npc.gov.cn/detail?id=ff808181821b1afc018223679d972326
原文节选
第三条（节选）　市、区人民政府应当加强对测绘工作的领导，
加强工作
-/
def check_b34aa2023799_3 : Rule := ⟨"市、区人民政府", .strengthen, "对测绘工作的领导"⟩
theorem rule_b34aa2023799_3 (e : Evidence) :
    review check_b34aa2023799_3 e = .missing ↔ gap check_b34aa2023799_3 e :=
  gap_iff check_b34aa2023799_3 e
example : tests check_b34aa2023799_3 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《武汉市爱国卫生促进条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282e9af27201
原文节选
第二十三条（节选）　市、区人民政府应当组织开展控烟宣传教育，
组织开展活动
-/
def check_bdb807bda002_23 : Rule := ⟨"市、区人民政府", .organizeConduct, "控烟宣传教育"⟩
theorem rule_bdb807bda002_23 (e : Evidence) :
    review check_bdb807bda002_23 e = .missing ↔ gap check_bdb807bda002_23 e :=
  gap_iff check_bdb807bda002_23 e
example : tests check_bdb807bda002_23 =
    [.met, .missing, .missing, .missing, .missing, .met, .outside, .pending] := by rfl

/- 《武汉市爱国卫生促进条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282e9af27201
原文节选
第三十三条（节选）　市、区人民政府应当组织开展健康社区、健康村镇、健康单位、健康家庭等建设，
组织开展活动
-/
def check_bdb807bda002_33 : Rule := ⟨"市、区人民政府", .organizeConduct, "健康社区、健康村镇、健康单位、健康家庭等建设"⟩
theorem rule_bdb807bda002_33 (e : Evidence) :
    review check_bdb807bda002_33 e = .missing ↔ gap check_bdb807bda002_33 e :=
  gap_iff check_bdb807bda002_33 e
example : tests check_bdb807bda002_33 =
    [.met, .missing, .missing, .missing, .missing, .met, .outside, .pending] := by rfl

/- 《武汉市知识产权促进和保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819dfcb2df019e1b239cac21bb
原文节选
第九条（节选）　市、区人民政府及其有关部门应当加强知识产权宣传教育，
加强工作
-/
def check_be4e22bd5afe_9 : Rule := ⟨"市、区人民政府及其有关部门", .strengthen, "知识产权宣传教育"⟩
theorem rule_be4e22bd5afe_9 (e : Evidence) :
    review check_be4e22bd5afe_9 e = .missing ↔ gap check_be4e22bd5afe_9 e :=
  gap_iff check_be4e22bd5afe_9 e
example : tests check_be4e22bd5afe_9 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《武汉市知识产权促进和保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819dfcb2df019e1b239cac21bb
原文节选
第三十三条（节选）　行业协会、商会等组织应当加强行业自律自治，
加强工作
-/
def check_be4e22bd5afe_33 : Rule := ⟨"行业协会、商会等组织", .strengthen, "行业自律自治"⟩
theorem rule_be4e22bd5afe_33 (e : Evidence) :
    review check_be4e22bd5afe_33 e = .missing ↔ gap check_be4e22bd5afe_33 e :=
  gap_iff check_be4e22bd5afe_33 e
example : tests check_be4e22bd5afe_33 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《武汉市终身学习促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d3bc018f93f25794719c
原文节选
第十三条（节选）　市、区人民政府应当加强公共阅读设施建设，
加强工作
-/
def check_f4d256f462ea_13 : Rule := ⟨"市、区人民政府", .strengthen, "公共阅读设施建设"⟩
theorem rule_f4d256f462ea_13 (e : Evidence) :
    review check_f4d256f462ea_13 e = .missing ↔ gap check_f4d256f462ea_13 e :=
  gap_iff check_f4d256f462ea_13 e
example : tests check_f4d256f462ea_13 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《武汉市终身学习促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d3bc018f93f25794719c
原文节选
第十八条（节选）　教育、人力资源等部门应当组织失业人员、新就业形态劳动者开展学习培训。
组织活动
-/
def check_f4d256f462ea_18 : Rule := ⟨"教育、人力资源等部门", .organize, "失业人员、新就业形态劳动者开展学习培训"⟩
theorem rule_f4d256f462ea_18 (e : Evidence) :
    review check_f4d256f462ea_18 e = .missing ↔ gap check_f4d256f462ea_18 e :=
  gap_iff check_f4d256f462ea_18 e
example : tests check_f4d256f462ea_18 =
    [.met, .missing, .met, .missing, .missing, .met, .outside, .pending] := by rfl

/- 《武汉市院前医疗急救条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280ab3de4bed
原文节选
第二十六条（节选）　市、区卫生主管部门应当加强急救中心和急救站应急储备工作。
加强工作
-/
def check_be3d90d59304_26 : Rule := ⟨"市、区卫生主管部门", .strengthen, "急救中心和急救站应急储备工作"⟩
theorem rule_be3d90d59304_26 (e : Evidence) :
    review check_be3d90d59304_26 e = .missing ↔ gap check_be3d90d59304_26 e :=
  gap_iff check_be3d90d59304_26 e
example : tests check_be3d90d59304_26 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《武汉市院前医疗急救条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280ab3de4bed
原文节选
第三十一条（节选）　居民委员会、村民委员会和物业服务企业应当组织开展急救知识宣传教育，
组织开展活动
-/
def check_be3d90d59304_31 : Rule := ⟨"居民委员会、村民委员会和物业服务企业", .organizeConduct, "急救知识宣传教育"⟩
theorem rule_be3d90d59304_31 (e : Evidence) :
    review check_be3d90d59304_31 e = .missing ↔ gap check_be3d90d59304_31 e :=
  gap_iff check_be3d90d59304_31 e
example : tests check_be3d90d59304_31 =
    [.met, .missing, .missing, .missing, .missing, .met, .outside, .pending] := by rfl

/- 《武汉市预算审查监督条例》
https://flk.npc.gov.cn/detail?id=ff808181809e22720180a8118a4e5120
原文节选
第十三条（节选）　预算工作委员会应当组织召开预算编制工作情况通报会，
组织活动
-/
def check_335eeeeaddca_13 : Rule := ⟨"预算工作委员会", .organize, "召开预算编制工作情况通报会"⟩
theorem rule_335eeeeaddca_13 (e : Evidence) :
    review check_335eeeeaddca_13 e = .missing ↔ gap check_335eeeeaddca_13 e :=
  gap_iff check_335eeeeaddca_13 e
example : tests check_335eeeeaddca_13 =
    [.met, .missing, .met, .missing, .missing, .met, .outside, .pending] := by rfl

/- 《武汉市预防职务犯罪工作条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128057bb8471f
原文节选
第十八条（节选）　文化、教育、新闻出版、广播电视、司法行政等部门应当开展预防职务犯罪宣传活动。
开展活动
-/
def check_2017ff9a155f_18 : Rule := ⟨"文化、教育、新闻出版、广播电视、司法行政等部门", .conduct, "预防职务犯罪宣传活动"⟩
theorem rule_2017ff9a155f_18 (e : Evidence) :
    review check_2017ff9a155f_18 e = .missing ↔ gap check_2017ff9a155f_18 e :=
  gap_iff check_2017ff9a155f_18 e
example : tests check_2017ff9a155f_18 =
    [.met, .missing, .missing, .met, .missing, .met, .outside, .pending] := by rfl

end LocalLaw.Supplement

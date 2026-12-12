import LocalLaw.Activities

/- 依次列出主体、动作和事项。只核对节选分句，具体范围、适用条件、期限和例外须依据全文确认。
对“加强”须另核加强程度。仅有活动记录不足以表明已经加强，依据不足时保留待核。
“组织开展”和“组织实施”分别核实组织与实际执行情况，执行可由被组织方完成。
“组织”后的事项整体核对，不据此推断组织者负有亲自实施的义务。后续分句另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Activities

/- 《山南市农牧区人居环境治理条例》
https://flk.npc.gov.cn/detail?id=ff8081818d736ac1018dc9a5ecec47fd
原文节选
第七条（节选）　各级人民政府、有关部门、社会团体、企事业单位应当加强农牧区人居环境治理的宣传教育，
加强工作
-/
def check_f82f8e034892_7 : Rule := ⟨"各级人民政府、有关部门、社会团体、企事业单位", .strengthen, "农牧区人居环境治理的宣传教育"⟩
theorem rule_f82f8e034892_7 (e : Evidence) :
    review check_f82f8e034892_7 e = .missing ↔ gap check_f82f8e034892_7 e :=
  gap_iff check_f82f8e034892_7 e
example : tests check_f82f8e034892_7 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《山南市农牧区人居环境治理条例》
https://flk.npc.gov.cn/detail?id=ff8081818d736ac1018dc9a5ecec47fd
原文节选
第十三条（节选）　各级人民政府应当加强农牧区粪污处理工作，
加强工作
-/
def check_f82f8e034892_13 : Rule := ⟨"各级人民政府", .strengthen, "农牧区粪污处理工作"⟩
theorem rule_f82f8e034892_13 (e : Evidence) :
    review check_f82f8e034892_13 e = .missing ↔ gap check_f82f8e034892_13 e :=
  gap_iff check_f82f8e034892_13 e
example : tests check_f82f8e034892_13 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《山南市城乡绿化条例》
https://flk.npc.gov.cn/detail?id=ff80808172b5fee80172d9cff9d00f88
原文节选
第十一条（节选）　市、县（区）人民政府应当加强对荒山、荒沟、荒丘、荒滩造林绿化。
加强工作
-/
def check_97f37fe3d4c7_11 : Rule := ⟨"市、县（区）人民政府", .strengthen, "对荒山、荒沟、荒丘、荒滩造林绿化"⟩
theorem rule_97f37fe3d4c7_11 (e : Evidence) :
    review check_97f37fe3d4c7_11 e = .missing ↔ gap check_97f37fe3d4c7_11 e :=
  gap_iff check_97f37fe3d4c7_11 e
example : tests check_97f37fe3d4c7_11 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《山南市城乡绿化条例》
https://flk.npc.gov.cn/detail?id=ff80808172b5fee80172d9cff9d00f88
原文节选
第十八条（节选）　市、县（区）人民政府应当加强重点生态功能区、生态环境敏感脆弱区的天然林保护和防护林体系建设，
加强工作
-/
def check_97f37fe3d4c7_18 : Rule := ⟨"市、县（区）人民政府", .strengthen, "重点生态功能区、生态环境敏感脆弱区的天然林保护和防护林体系建设"⟩
theorem rule_97f37fe3d4c7_18 (e : Evidence) :
    review check_97f37fe3d4c7_18 e = .missing ↔ gap check_97f37fe3d4c7_18 e :=
  gap_iff check_97f37fe3d4c7_18 e
example : tests check_97f37fe3d4c7_18 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《山南市城乡绿化条例》
https://flk.npc.gov.cn/detail?id=ff80808172b5fee80172d9cff9d00f88
原文节选
第二十二条（节选）　市、县（区）人民政府应当加强草原的管理和建设，
加强工作
-/
def check_97f37fe3d4c7_22 : Rule := ⟨"市、县（区）人民政府", .strengthen, "草原的管理和建设"⟩
theorem rule_97f37fe3d4c7_22 (e : Evidence) :
    review check_97f37fe3d4c7_22 e = .missing ↔ gap check_97f37fe3d4c7_22 e :=
  gap_iff check_97f37fe3d4c7_22 e
example : tests check_97f37fe3d4c7_22 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《山南市城市建设管理条例》
https://flk.npc.gov.cn/detail?id=ff808181989c86500198a7b1175700bb
原文节选
第四十条（节选）　市、县（区、市）人民政府有关部门应当加强对燃气充装、运输等的安全检查和监管。
加强工作
-/
def check_45e070625b82_40 : Rule := ⟨"市、县（区、市）人民政府有关部门", .strengthen, "对燃气充装、运输等的安全检查和监管"⟩
theorem rule_45e070625b82_40 (e : Evidence) :
    review check_45e070625b82_40 e = .missing ↔ gap check_45e070625b82_40 e :=
  gap_iff check_45e070625b82_40 e
example : tests check_45e070625b82_40 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《山南市文化旅游融合发展促进条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72d6e019a0fff96fb4f9d
原文节选
第十四条（节选）　市、县（区、市）人民政府应当加强文化旅游交通基础设施规划建设，
加强工作
-/
def check_1e7beb315855_14 : Rule := ⟨"市、县（区、市）人民政府", .strengthen, "文化旅游交通基础设施规划建设"⟩
theorem rule_1e7beb315855_14 (e : Evidence) :
    review check_1e7beb315855_14 e = .missing ↔ gap check_1e7beb315855_14 e :=
  gap_iff check_1e7beb315855_14 e
example : tests check_1e7beb315855_14 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《山南市文化旅游融合发展促进条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72d6e019a0fff96fb4f9d
原文节选
第十六条（节选）　市、县（区、市）人民政府应当加强西藏和平解放、民主改革等重要遗址遗迹和烈士纪念设施的保护，
加强工作
-/
def check_1e7beb315855_16 : Rule := ⟨"市、县（区、市）人民政府", .strengthen, "西藏和平解放、民主改革等重要遗址遗迹和烈士纪念设施的保护"⟩
theorem rule_1e7beb315855_16 (e : Evidence) :
    review check_1e7beb315855_16 e = .missing ↔ gap check_1e7beb315855_16 e :=
  gap_iff check_1e7beb315855_16 e
example : tests check_1e7beb315855_16 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《山南市文化旅游融合发展促进条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72d6e019a0fff96fb4f9d
原文节选
第三十一条（节选）　市、县（区、市）人民政府应当加强文化旅游价格监测分析，
加强工作
-/
def check_1e7beb315855_31 : Rule := ⟨"市、县（区、市）人民政府", .strengthen, "文化旅游价格监测分析"⟩
theorem rule_1e7beb315855_31 (e : Evidence) :
    review check_1e7beb315855_31 e = .missing ↔ gap check_1e7beb315855_31 e :=
  gap_iff check_1e7beb315855_31 e
example : tests check_1e7beb315855_31 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《山南市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff80808174bf92f101751fb7f0203652
原文节选
第二十二条（节选）　市、县（区）人民政府应当组织开展文明城市、文明村镇（街道及社区）、文明单位、文明校园、文明家庭等精神文明创建活动。
组织开展活动
-/
def check_7e072be06668_22 : Rule := ⟨"市、县（区）人民政府", .organizeConduct, "文明城市、文明村镇（街道及社区）、文明单位、文明校园、文明家庭等精神文明创建活动"⟩
theorem rule_7e072be06668_22 (e : Evidence) :
    review check_7e072be06668_22 e = .missing ↔ gap check_7e072be06668_22 e :=
  gap_iff check_7e072be06668_22 e
example : tests check_7e072be06668_22 =
    [.met, .missing, .missing, .missing, .missing, .met, .outside, .pending] := by rfl

/- 《山南市红色文化资源保护利用条例》
https://flk.npc.gov.cn/detail?id=ff8081817b38ae12017b39a3bc6801ab
原文节选
第十条（节选）　市、县（区）人民政府应当加强红色文化资源保护利用的宣传教育，
加强工作
-/
def check_5b6f965d9a34_10 : Rule := ⟨"市、县（区）人民政府", .strengthen, "红色文化资源保护利用的宣传教育"⟩
theorem rule_5b6f965d9a34_10 (e : Evidence) :
    review check_5b6f965d9a34_10 e = .missing ↔ gap check_5b6f965d9a34_10 e :=
  gap_iff check_5b6f965d9a34_10 e
example : tests check_5b6f965d9a34_10 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《山南市羊卓雍错保护条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016cb84d0232432e
原文节选
第二十四条（节选）　市、县人民政府及其相关部门应当加强羊卓雍错保护的宣传和教育工作，
加强工作
-/
def check_0a781e34c219_24 : Rule := ⟨"市、县人民政府及其相关部门", .strengthen, "羊卓雍错保护的宣传和教育工作"⟩
theorem rule_0a781e34c219_24 (e : Evidence) :
    review check_0a781e34c219_24 e = .missing ↔ gap check_0a781e34c219_24 e :=
  gap_iff check_0a781e34c219_24 e
example : tests check_0a781e34c219_24 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《山南市雅鲁藏布江保护条例》
https://flk.npc.gov.cn/detail?id=ff8081818774f54101878833953903c3
原文节选
第四条（节选）　市、雅鲁藏布江流域县（区）人民政府应当加强对雅鲁藏布江生态保护工作的领导，
加强工作
-/
def check_c45053ce1cc2_4 : Rule := ⟨"市、雅鲁藏布江流域县（区）人民政府", .strengthen, "对雅鲁藏布江生态保护工作的领导"⟩
theorem rule_c45053ce1cc2_4 (e : Evidence) :
    review check_c45053ce1cc2_4 e = .missing ↔ gap check_c45053ce1cc2_4 e :=
  gap_iff check_c45053ce1cc2_4 e
example : tests check_c45053ce1cc2_4 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《山南市雅鲁藏布江保护条例》
https://flk.npc.gov.cn/detail?id=ff8081818774f54101878833953903c3
原文节选
第十四条（节选）　市、雅鲁藏布江流域县（区）人民政府及其有关部门应当加强地下水监测、开采管理和涵养，
加强工作
-/
def check_c45053ce1cc2_14 : Rule := ⟨"市、雅鲁藏布江流域县（区）人民政府及其有关部门", .strengthen, "地下水监测、开采管理和涵养"⟩
theorem rule_c45053ce1cc2_14 (e : Evidence) :
    review check_c45053ce1cc2_14 e = .missing ↔ gap check_c45053ce1cc2_14 e :=
  gap_iff check_c45053ce1cc2_14 e
example : tests check_c45053ce1cc2_14 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《山南市雅鲁藏布江保护条例》
https://flk.npc.gov.cn/detail?id=ff8081818774f54101878833953903c3
原文节选
第十六条（节选）　市、雅鲁藏布江流域县（区）人民政府应当组织生态环境等有关部门按照饮用水源地达标建设和保护要求，
组织活动
-/
def check_c45053ce1cc2_16 : Rule := ⟨"市、雅鲁藏布江流域县（区）人民政府", .organize, "生态环境等有关部门按照饮用水源地达标建设和保护要求"⟩
theorem rule_c45053ce1cc2_16 (e : Evidence) :
    review check_c45053ce1cc2_16 e = .missing ↔ gap check_c45053ce1cc2_16 e :=
  gap_iff check_c45053ce1cc2_16 e
example : tests check_c45053ce1cc2_16 =
    [.met, .missing, .met, .missing, .missing, .met, .outside, .pending] := by rfl

/- 《山南市雅鲁藏布江保护条例》
https://flk.npc.gov.cn/detail?id=ff8081818774f54101878833953903c3
原文节选
第二十二条（节选）　市、雅鲁藏布江流域县（区）人民政府及其有关部门应当加强水域岸线管理保护，
加强工作
-/
def check_c45053ce1cc2_22 : Rule := ⟨"市、雅鲁藏布江流域县（区）人民政府及其有关部门", .strengthen, "水域岸线管理保护"⟩
theorem rule_c45053ce1cc2_22 (e : Evidence) :
    review check_c45053ce1cc2_22 e = .missing ↔ gap check_c45053ce1cc2_22 e :=
  gap_iff check_c45053ce1cc2_22 e
example : tests check_c45053ce1cc2_22 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《山南市雅鲁藏布江保护条例》
https://flk.npc.gov.cn/detail?id=ff8081818774f54101878833953903c3
原文节选
第二十五条（节选）　市、雅鲁藏布江流域县（区）人民政府应当加强雅鲁藏布江流域湖泊、湿地、冰川、雪山等保护工作。
加强工作
-/
def check_c45053ce1cc2_25 : Rule := ⟨"市、雅鲁藏布江流域县（区）人民政府", .strengthen, "雅鲁藏布江流域湖泊、湿地、冰川、雪山等保护工作"⟩
theorem rule_c45053ce1cc2_25 (e : Evidence) :
    review check_c45053ce1cc2_25 e = .missing ↔ gap check_c45053ce1cc2_25 e :=
  gap_iff check_c45053ce1cc2_25 e
example : tests check_c45053ce1cc2_25 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《山南市饮用水水源地保护条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760193c8c5b2c31ddb
原文节选
第十九条（节选）　市、县（区、市）人民政府应当组织编制本行政区域饮用水水源地突发环境事件应急预案。
组织活动
-/
def check_aa2f5b14d9e3_19 : Rule := ⟨"市、县（区、市）人民政府", .organize, "编制本行政区域饮用水水源地突发环境事件应急预案"⟩
theorem rule_aa2f5b14d9e3_19 (e : Evidence) :
    review check_aa2f5b14d9e3_19 e = .missing ↔ gap check_aa2f5b14d9e3_19 e :=
  gap_iff check_aa2f5b14d9e3_19 e
example : tests check_aa2f5b14d9e3_19 =
    [.met, .missing, .met, .missing, .missing, .met, .outside, .pending] := by rfl

/- 《山南市饮用水水源地保护条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760193c8c5b2c31ddb
原文节选
第二十七条（节选）　住房城乡建设主管部门、城市管理主管部门应当组织对城乡饮用水水源保护区和保护范围内生活垃圾进行清扫、收集、运输和处理，
组织活动
-/
def check_aa2f5b14d9e3_27 : Rule := ⟨"住房城乡建设主管部门、城市管理主管部门", .organize, "对城乡饮用水水源保护区和保护范围内生活垃圾进行清扫、收集、运输和处理"⟩
theorem rule_aa2f5b14d9e3_27 (e : Evidence) :
    review check_aa2f5b14d9e3_27 e = .missing ↔ gap check_aa2f5b14d9e3_27 e :=
  gap_iff check_aa2f5b14d9e3_27 e
example : tests check_aa2f5b14d9e3_27 =
    [.met, .missing, .met, .missing, .missing, .met, .outside, .pending] := by rfl

end LocalLaw.Supplement

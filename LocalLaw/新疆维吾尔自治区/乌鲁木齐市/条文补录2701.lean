import LocalLaw.Benchmarks

/- 对照原文核对依据、途径、需结合的情形或两端的特定关系。所引对象及行为均保留其内部限定。
主体、条件、时点、例外和完整含义依赖全文及外部事实，其他分句另核。
关系型要求核对原文指明的衔接、协调等关系。其他类型还核对是否采取了相应行动。
依据版本、比较对象或判断标准不明确时保留待核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Benchmarks

/- 《乌鲁木齐市养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816f21a161016f22608e380564
原文节选
第六条（节选）　市、区（县）人民政府和相关部门应当通过多种形式开展依法养犬、文明养犬、防治狂犬病和人与动物和谐相处的宣传教育。
明示途径核对
-/
def check_9526c430861e_6 : Rule := ⟨"市、区（县）人民政府和相关部门", .means, "通过", "多种形式", "开展依法养犬、文明养犬、防治狂犬病和人与动物和谐相处的宣传教育"⟩
theorem rule_9526c430861e_6 (e : Evidence) :
    review check_9526c430861e_6 e = .met ↔ fulfilled check_9526c430861e_6 e :=
  met_iff check_9526c430861e_6 e
example : tests check_9526c430861e_6 =
    [.pending, .met, .pending, .pending, .omitted, .pending, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《乌鲁木齐市养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816f21a161016f22608e380564
原文节选
第二十一条（节选）　犬吠干扰他人正常生活的，养犬人应当采取措施予以制止。
明示途径核对
-/
def check_9526c430861e_21 : Rule := ⟨"犬吠干扰他人正常生活的，养犬人", .means, "采取", "措施", "予以制止"⟩
theorem rule_9526c430861e_21 (e : Evidence) :
    review check_9526c430861e_21 e = .met ↔ fulfilled check_9526c430861e_21 e :=
  met_iff check_9526c430861e_21 e
example : tests check_9526c430861e_21 =
    [.pending, .met, .pending, .pending, .omitted, .pending, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《乌鲁木齐市养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816f21a161016f22608e380564
原文节选
第三十二条（节选）　从事犬只寄养、美容等经营性活动的，经营者应当采取措施，防止犬只扰民、破坏环境卫生。
明示途径核对
-/
def check_9526c430861e_32 : Rule := ⟨"从事犬只寄养、美容等经营性活动的，经营者", .means, "采取", "措施", "防止犬只扰民、破坏环境卫生"⟩
theorem rule_9526c430861e_32 (e : Evidence) :
    review check_9526c430861e_32 e = .met ↔ fulfilled check_9526c430861e_32 e :=
  met_iff check_9526c430861e_32 e
example : tests check_9526c430861e_32 =
    [.pending, .met, .pending, .pending, .omitted, .pending, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《乌鲁木齐市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff808181971b89730197ce9bc3683f94
原文节选
第五十一条（节选）　立法建议项目应当采用书面形式，主要内容包括项目的名称，
明示途径核对
-/
def check_4fb05441b184_51 : Rule := ⟨"立法建议项目", .means, "采用", "书面形式", "主要内容包括项目的名称"⟩
theorem rule_4fb05441b184_51 (e : Evidence) :
    review check_4fb05441b184_51 e = .met ↔ fulfilled check_4fb05441b184_51 e :=
  met_iff check_4fb05441b184_51 e
example : tests check_4fb05441b184_51 =
    [.pending, .met, .pending, .pending, .omitted, .pending, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《乌鲁木齐市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff808181971b89730197ce9bc3683f94
原文节选
第六十三条（节选）　各专门委员会和常务委员会各工作机构，应当根据各自的职责范围，适时对有关地方性法规进行清理，
遵照依据核对
-/
def check_4fb05441b184_63 : Rule := ⟨"各专门委员会和常务委员会各工作机构，", .source, "根据", "各自的职责范围", "适时对有关地方性法规进行清理"⟩
theorem rule_4fb05441b184_63 (e : Evidence) :
    review check_4fb05441b184_63 e = .met ↔ fulfilled check_4fb05441b184_63 e :=
  met_iff check_4fb05441b184_63 e
example : tests check_4fb05441b184_63 =
    [.met, .pending, .pending, .pending, .omitted, .pending, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《乌鲁木齐市城乡规划管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818cfd7b15018d0c3894e734ea
原文节选
第十九条（节选）　市、县（区）人民政府应当根据当地经济社会发展水平，有计划、分步骤地组织实施城乡规划。
遵照依据核对
-/
def check_4c38efe96492_19 : Rule := ⟨"市、县（区）人民政府", .source, "根据", "当地经济社会发展水平", "有计划、分步骤地组织实施城乡规划"⟩
theorem rule_4c38efe96492_19 (e : Evidence) :
    review check_4c38efe96492_19 e = .met ↔ fulfilled check_4c38efe96492_19 e :=
  met_iff check_4c38efe96492_19 e
example : tests check_4c38efe96492_19 =
    [.met, .pending, .pending, .pending, .omitted, .pending, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《乌鲁木齐市户外广告设施设置管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612864262d231a
原文节选
第五条（节选）　户外广告设施应当根据城市风貌、格局、城市规划确定的区域功能、道路特点等统一规划，整体设计，
遵照依据核对
-/
def check_b8a3b682fcd5_5 : Rule := ⟨"户外广告设施", .source, "根据", "城市风貌、格局、城市规划确定的区域功能、道路特点等统一规划", "整体设计"⟩
theorem rule_b8a3b682fcd5_5 (e : Evidence) :
    review check_b8a3b682fcd5_5 e = .met ↔ fulfilled check_b8a3b682fcd5_5 e :=
  met_iff check_b8a3b682fcd5_5 e
example : tests check_b8a3b682fcd5_5 =
    [.met, .pending, .pending, .pending, .omitted, .pending, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《乌鲁木齐市消防条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760194023407661fed
原文节选
第二十五条（节选）　市、区（县）人民政府应当根据火灾情况，启动应急救援预案；
遵照依据核对
-/
def check_1750f1c76530_25 : Rule := ⟨"市、区（县）人民政府", .source, "根据", "火灾情况", "启动应急救援预案"⟩
theorem rule_1750f1c76530_25 (e : Evidence) :
    review check_1750f1c76530_25 e = .met ↔ fulfilled check_1750f1c76530_25 e :=
  met_iff check_1750f1c76530_25 e
example : tests check_1750f1c76530_25 =
    [.met, .pending, .pending, .pending, .omitted, .pending, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《乌鲁木齐市物业管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612861e0e020f4
原文节选
第二十三条（节选）　开发建设单位对新建物业，应当通过招投标方式选聘具有相应资质的物业服务企业进行物业管理。
明示途径核对
-/
def check_5a700e25ed78_23 : Rule := ⟨"开发建设单位对新建物业，", .means, "通过", "招投标方式", "选聘具有相应资质的物业服务企业进行物业管理"⟩
theorem rule_5a700e25ed78_23 (e : Evidence) :
    review check_5a700e25ed78_23 e = .met ↔ fulfilled check_5a700e25ed78_23 e :=
  met_iff check_5a700e25ed78_23 e
example : tests check_5a700e25ed78_23 =
    [.pending, .met, .pending, .pending, .omitted, .pending, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《乌鲁木齐市突发公共卫生事件应急条例》
https://flk.npc.gov.cn/detail?id=ff8081817cbadfae017cda35a9a56297
原文节选
第十一条（节选）　市、区（县）人民政府应当按照有关规定，对在突发公共卫生事件应急工作中做出突出贡献的单位和个人，
遵照依据核对
-/
def check_69ddfbab9c65_11 : Rule := ⟨"市、区（县）人民政府", .source, "按照", "有关规定", "对在突发公共卫生事件应急工作中做出突出贡献的单位和个人"⟩
theorem rule_69ddfbab9c65_11 (e : Evidence) :
    review check_69ddfbab9c65_11 e = .met ↔ fulfilled check_69ddfbab9c65_11 e :=
  met_iff check_69ddfbab9c65_11 e
example : tests check_69ddfbab9c65_11 =
    [.met, .pending, .pending, .pending, .omitted, .pending, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《乌鲁木齐市突发公共卫生事件应急条例》
https://flk.npc.gov.cn/detail?id=ff8081817cbadfae017cda35a9a56297
原文节选
第二十五条（节选）　市、区（县）卫生健康部门应当根据突发公共卫生事件监测结果和疾病预防控制机构的报告，开展发展趋势分析和风险评估，
遵照依据核对
-/
def check_69ddfbab9c65_25 : Rule := ⟨"市、区（县）卫生健康部门", .source, "根据", "突发公共卫生事件监测结果和疾病预防控制机构的报告", "开展发展趋势分析和风险评估"⟩
theorem rule_69ddfbab9c65_25 (e : Evidence) :
    review check_69ddfbab9c65_25 e = .met ↔ fulfilled check_69ddfbab9c65_25 e :=
  met_iff check_69ddfbab9c65_25 e
example : tests check_69ddfbab9c65_25 =
    [.met, .pending, .pending, .pending, .omitted, .pending, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《乌鲁木齐市突发公共卫生事件应急条例》
https://flk.npc.gov.cn/detail?id=ff8081817cbadfae017cda35a9a56297
原文节选
第二十八条（节选）　市、区（县）人民政府应当根据国家和自治区有关规定，启动应急预案，
遵照依据核对
-/
def check_69ddfbab9c65_28 : Rule := ⟨"市、区（县）人民政府", .source, "根据", "国家和自治区有关规定", "启动应急预案"⟩
theorem rule_69ddfbab9c65_28 (e : Evidence) :
    review check_69ddfbab9c65_28 e = .met ↔ fulfilled check_69ddfbab9c65_28 e :=
  met_iff check_69ddfbab9c65_28 e
example : tests check_69ddfbab9c65_28 =
    [.met, .pending, .pending, .pending, .omitted, .pending, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《乌鲁木齐甘泉堡经济技术开发区（工业区）条例》
https://flk.npc.gov.cn/detail?id=ff8081818180a22501818abeb43a5d3b
原文节选
第九条（节选）　开发区内的土地开发、基础设施和公共设施的建设应当根据法律法规规定的程序和方式进行。
遵照依据核对
-/
def check_e5b16929f94c_9 : Rule := ⟨"开发区内的土地开发、基础设施和公共设施的建设", .source, "根据", "法律法规规定的程序和方式", "进行"⟩
theorem rule_e5b16929f94c_9 (e : Evidence) :
    review check_e5b16929f94c_9 e = .met ↔ fulfilled check_e5b16929f94c_9 e :=
  met_iff check_e5b16929f94c_9 e
example : tests check_e5b16929f94c_9 =
    [.met, .pending, .pending, .pending, .omitted, .pending, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《乌鲁木齐甘泉堡经济技术开发区（工业区）条例》
https://flk.npc.gov.cn/detail?id=ff8081818180a22501818abeb43a5d3b
原文节选
第二十二条（节选）　开发区管委会实行政务公开，应当通过网站等方式，公布行政许可事项、收费事项、办事程序、办理时限和服务信息等，
明示途径核对
-/
def check_e5b16929f94c_22 : Rule := ⟨"开发区管委会实行政务公开，", .means, "通过", "网站等方式", "公布行政许可事项、收费事项、办事程序、办理时限和服务信息等"⟩
theorem rule_e5b16929f94c_22 (e : Evidence) :
    review check_e5b16929f94c_22 e = .met ↔ fulfilled check_e5b16929f94c_22 e :=
  met_iff check_e5b16929f94c_22 e
example : tests check_e5b16929f94c_22 =
    [.pending, .met, .pending, .pending, .omitted, .pending, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

end LocalLaw.Supplement

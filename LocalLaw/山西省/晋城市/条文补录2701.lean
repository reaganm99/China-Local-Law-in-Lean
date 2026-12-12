import LocalLaw.Benchmarks

/- 对照原文核对依据、途径、需结合的情形或两端的特定关系。所引对象及行为均保留其内部限定。
主体、条件、时点、例外和完整含义依赖全文及外部事实，其他分句另核。
关系型要求核对原文指明的衔接、协调等关系。其他类型还核对是否采取了相应行动。
依据版本、比较对象或判断标准不明确时保留待核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Benchmarks

/- 《晋城市全域旅游促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d70e018f6030b7dd4ae0
原文节选
第十二条（节选）　利用自然资源、人文资源进行旅游开发，应当采取有效措施保护自然景观和生态环境，
明示途径核对
-/
def check_97b272618250_12 : Rule := ⟨"利用自然资源、人文资源进行旅游开发，", .means, "采取", "有效措施", "保护自然景观和生态环境"⟩
theorem rule_97b272618250_12 (e : Evidence) :
    review check_97b272618250_12 e = .met ↔ fulfilled check_97b272618250_12 e :=
  met_iff check_97b272618250_12 e
example : tests check_97b272618250_12 =
    [.pending, .met, .pending, .pending, .omitted, .pending, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《晋城市公共交通条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282ad6086dc7
原文节选
第十六条（节选）　分期开发、分期交付使用的建设项目，在公共交通设施建成前，应当根据需要设置过渡设施。
遵照依据核对
-/
def check_efc1c5e5ae5d_16 : Rule := ⟨"分期开发、分期交付使用的建设项目，在公共交通设施建成前，", .source, "根据", "需要", "设置过渡设施"⟩
theorem rule_efc1c5e5ae5d_16 (e : Evidence) :
    review check_efc1c5e5ae5d_16 e = .met ↔ fulfilled check_efc1c5e5ae5d_16 e :=
  met_iff check_efc1c5e5ae5d_16 e
example : tests check_efc1c5e5ae5d_16 =
    [.met, .pending, .pending, .pending, .omitted, .pending, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《晋城市养老服务条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f880177fc6c205c1727
原文节选
第三条（节选）　养老服务应当与经济社会发展水平相适应，
适应关系核对
-/
def check_63739f6a5d7f_3 : Rule := ⟨"养老服务", .relation, "与", "经济社会发展水平", "相适应"⟩
theorem rule_63739f6a5d7f_3 (e : Evidence) :
    review check_63739f6a5d7f_3 e = .met ↔ fulfilled check_63739f6a5d7f_3 e :=
  met_iff check_63739f6a5d7f_3 e
example : tests check_63739f6a5d7f_3 =
    [.pending, .pending, .pending, .met, .met, .met, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《晋城市养老服务条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f880177fc6c205c1727
原文节选
第八条（节选）　市、县（市、区）人民政府应当按照有关规定，对在养老服务工作中做出显著成绩的单位、家庭和个人给予表彰和奖励。
遵照依据核对
-/
def check_63739f6a5d7f_8 : Rule := ⟨"市、县（市、区）人民政府", .source, "按照", "有关规定", "对在养老服务工作中做出显著成绩的单位、家庭和个人给予表彰和奖励"⟩
theorem rule_63739f6a5d7f_8 (e : Evidence) :
    review check_63739f6a5d7f_8 e = .met ↔ fulfilled check_63739f6a5d7f_8 e :=
  met_iff check_63739f6a5d7f_8 e
example : tests check_63739f6a5d7f_8 =
    [.met, .pending, .pending, .pending, .omitted, .pending, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《晋城市农村自建房管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817fc0f0f0017fd39125e55385
原文节选
第十条（节选）　村庄规划应当根据农村人口数量和变化趋势、土地现状和使用标准等情况，为农村自建房建设用地预留空间，
遵照依据核对
-/
def check_f22978287496_10 : Rule := ⟨"村庄规划", .source, "根据", "农村人口数量和变化趋势、土地现状和使用标准等情况", "为农村自建房建设用地预留空间"⟩
theorem rule_f22978287496_10 (e : Evidence) :
    review check_f22978287496_10 e = .met ↔ fulfilled check_f22978287496_10 e :=
  met_iff check_f22978287496_10 e
example : tests check_f22978287496_10 =
    [.met, .pending, .pending, .pending, .omitted, .pending, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《晋城市基层医疗卫生服务促进条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760196a510063219eb
原文节选
第六条（节选）　市、县（市、区）人民政府应当根据实际情况和群众需求设置基层医疗卫生机构，
遵照依据核对
-/
def check_e566fd6e885a_6 : Rule := ⟨"市、县（市、区）人民政府", .source, "根据", "实际情况和群众需求", "设置基层医疗卫生机构"⟩
theorem rule_e566fd6e885a_6 (e : Evidence) :
    review check_e566fd6e885a_6 e = .met ↔ fulfilled check_e566fd6e885a_6 e :=
  met_iff check_e566fd6e885a_6 e
example : tests check_e566fd6e885a_6 =
    [.met, .pending, .pending, .pending, .omitted, .pending, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《晋城市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba692e7f820169465f94401a8f
原文节选
第十九条（节选）　公共场所、公共交通工具、构筑物应当按照规定标准设置公益广告。
遵照依据核对
-/
def check_e810d1c5a589_19 : Rule := ⟨"公共场所、公共交通工具、构筑物", .source, "按照", "规定标准", "设置公益广告"⟩
theorem rule_e810d1c5a589_19 (e : Evidence) :
    review check_e810d1c5a589_19 e = .met ↔ fulfilled check_e810d1c5a589_19 e :=
  met_iff check_e810d1c5a589_19 e
example : tests check_e810d1c5a589_19 =
    [.met, .pending, .pending, .pending, .omitted, .pending, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《晋城市村庄规划建设条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c1017106674e6377f9
原文节选
第十一条（节选）　居民点建设规划应当依据村庄规划，对农村建房进行指引，
遵照依据核对
-/
def check_f1fafba5e8d3_11 : Rule := ⟨"居民点建设规划", .source, "依据", "村庄规划", "对农村建房进行指引"⟩
theorem rule_f1fafba5e8d3_11 (e : Evidence) :
    review check_f1fafba5e8d3_11 e = .met ↔ fulfilled check_f1fafba5e8d3_11 e :=
  met_iff check_f1fafba5e8d3_11 e
example : tests check_f1fafba5e8d3_11 =
    [.met, .pending, .pending, .pending, .omitted, .pending, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《晋城市沁河流域生态保护与修复条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0931019305955d3c7780
原文节选
第十九条（节选）　沁河流域产业结构和布局应当与流域生态系统和资源环境承载能力相适应。
适应关系核对
-/
def check_597826c4111f_19 : Rule := ⟨"沁河流域产业结构和布局", .relation, "与", "流域生态系统和资源环境承载能力", "相适应"⟩
theorem rule_597826c4111f_19 (e : Evidence) :
    review check_597826c4111f_19 e = .met ↔ fulfilled check_597826c4111f_19 e :=
  met_iff check_597826c4111f_19 e
example : tests check_597826c4111f_19 =
    [.pending, .pending, .pending, .met, .met, .met, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《晋城市沁河流域生态保护与修复条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0931019305955d3c7780
原文节选
第二十九条（节选）　市、县（市、区）人民政府应当按照流域生态保护与修复规划和流域城镇发展实际，规划建设城镇污水收集和处理设施，
遵照依据核对
-/
def check_597826c4111f_29 : Rule := ⟨"市、县（市、区）人民政府", .source, "按照", "流域生态保护与修复规划和流域城镇发展实际", "规划建设城镇污水收集和处理设施"⟩
theorem rule_597826c4111f_29 (e : Evidence) :
    review check_597826c4111f_29 e = .met ↔ fulfilled check_597826c4111f_29 e :=
  met_iff check_597826c4111f_29 e
example : tests check_597826c4111f_29 =
    [.met, .pending, .pending, .pending, .omitted, .pending, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《晋城市沁河流域生态保护与修复条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0931019305955d3c7780
原文节选
第三十四条（节选）　市、县（市、区）人民政府应当根据黄河流域管理机构和省人民政府水行政主管部门组织编制的生态流量和生态水位保障实施方案，做好相关工作。
遵照依据核对
-/
def check_597826c4111f_34 : Rule := ⟨"市、县（市、区）人民政府", .source, "根据", "黄河流域管理机构和省人民政府水行政主管部门组织编制的生态流量和生态水位保障实施方案", "做好相关工作"⟩
theorem rule_597826c4111f_34 (e : Evidence) :
    review check_597826c4111f_34 e = .met ↔ fulfilled check_597826c4111f_34 e :=
  met_iff check_597826c4111f_34 e
example : tests check_597826c4111f_34 =
    [.met, .pending, .pending, .pending, .omitted, .pending, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《晋城市湿地公园保护条例》
https://flk.npc.gov.cn/detail?id=ff8081818a22132f018a83b1a6917275
原文节选
第十六条（节选）　在湿地公园内开展防洪、抗旱、水系治理等活动时，应当采取措施维护湿地生态功能，
明示途径核对
-/
def check_2b42f313ba9f_16 : Rule := ⟨"在湿地公园内开展防洪、抗旱、水系治理等活动时，", .means, "采取", "措施", "维护湿地生态功能"⟩
theorem rule_2b42f313ba9f_16 (e : Evidence) :
    review check_2b42f313ba9f_16 e = .met ↔ fulfilled check_2b42f313ba9f_16 e :=
  met_iff check_2b42f313ba9f_16 e
example : tests check_2b42f313ba9f_16 =
    [.pending, .met, .pending, .pending, .omitted, .pending, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《晋城市生活垃圾分类管理条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f880177f733dcad0f08
原文节选
第十二条（节选）　市、县（市、区）人民政府应当按照有关规定，对在生活垃圾分类管理工作中做出显著成绩的单位和个人给予表彰、奖励。
遵照依据核对
-/
def check_f9da8cd4ec11_12 : Rule := ⟨"市、县（市、区）人民政府", .source, "按照", "有关规定", "对在生活垃圾分类管理工作中做出显著成绩的单位和个人给予表彰、奖励"⟩
theorem rule_f9da8cd4ec11_12 (e : Evidence) :
    review check_f9da8cd4ec11_12 e = .met ↔ fulfilled check_f9da8cd4ec11_12 e :=
  met_iff check_f9da8cd4ec11_12 e
example : tests check_f9da8cd4ec11_12 =
    [.met, .pending, .pending, .pending, .omitted, .pending, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《晋城市电动汽车充电基础设施管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819e20afae019e3f2d2fe272bb
原文节选
第十九条（节选）　物业服务人应当按照物业服务合同约定和相关法律法规规定，履行相应安全管理责任。
遵照依据核对
-/
def check_9fda3f706ca9_19 : Rule := ⟨"物业服务人", .source, "按照", "物业服务合同约定和相关法律法规规定", "履行相应安全管理责任"⟩
theorem rule_9fda3f706ca9_19 (e : Evidence) :
    review check_9fda3f706ca9_19 e = .met ↔ fulfilled check_9fda3f706ca9_19 e :=
  met_iff check_9fda3f706ca9_19 e
example : tests check_9fda3f706ca9_19 =
    [.met, .pending, .pending, .pending, .omitted, .pending, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

end LocalLaw.Supplement

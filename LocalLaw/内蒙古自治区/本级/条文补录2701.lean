import LocalLaw.Benchmarks

/- 对照原文核对依据、途径、需结合的情形或两端的特定关系。所引对象及行为均保留其内部限定。
主体、条件、时点、例外和完整含义依赖全文及外部事实，其他分句另核。
关系型要求核对原文指明的衔接、协调等关系。其他类型还核对是否采取了相应行动。
依据版本、比较对象或判断标准不明确时保留待核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Benchmarks

/- 《内蒙古自治区中医药条例》
https://flk.npc.gov.cn/detail?id=ff80818181669aeb01816b75248a1d6d
原文节选
第八条（节选）　卫生健康、教育、文化和旅游、科技、广播电视等部门以及中医药机构、行业协会、学会等组织应当通过多种途径宣传中医药，
明示途径核对
-/
def check_ee63266b09b3_8 : Rule := ⟨"卫生健康、教育、文化和旅游、科技、广播电视等部门以及中医药机构、行业协会、学会等组织", .means, "通过", "多种途径", "宣传中医药"⟩
theorem rule_ee63266b09b3_8 (e : Evidence) :
    review check_ee63266b09b3_8 e = .met ↔ fulfilled check_ee63266b09b3_8 e :=
  met_iff check_ee63266b09b3_8 e
example : tests check_ee63266b09b3_8 =
    [.pending, .met, .pending, .pending, .omitted, .pending, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《内蒙古自治区乌海市及周边地区大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a056b2e3513225
原文节选
第十八条（节选）　边坡治理应当采取工程、生态等措施，防止滑坡等地质灾害发生。
明示途径核对
-/
def check_53686dbd0bf8_18 : Rule := ⟨"边坡治理", .means, "采取", "工程、生态等措施", "防止滑坡等地质灾害发生"⟩
theorem rule_53686dbd0bf8_18 (e : Evidence) :
    review check_53686dbd0bf8_18 e = .met ↔ fulfilled check_53686dbd0bf8_18 e :=
  met_iff check_53686dbd0bf8_18 e
example : tests check_53686dbd0bf8_18 =
    [.pending, .met, .pending, .pending, .omitted, .pending, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《内蒙古自治区企业国有资产监督管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6200715a01641c6bb8da7357
原文节选
第三十一条（节选）　国有独资企业、国有独资公司和国有资本控股公司应当通过职工代表大会等形式，实行民主管理和企业事务公开，
明示途径核对
-/
def check_f2e590ff8ada_31 : Rule := ⟨"国有独资企业、国有独资公司和国有资本控股公司", .means, "通过", "职工代表大会等形式", "实行民主管理和企业事务公开"⟩
theorem rule_f2e590ff8ada_31 (e : Evidence) :
    review check_f2e590ff8ada_31 e = .met ↔ fulfilled check_f2e590ff8ada_31 e :=
  met_iff check_f2e590ff8ada_31 e
example : tests check_f2e590ff8ada_31 =
    [.pending, .met, .pending, .pending, .omitted, .pending, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《内蒙古自治区公共信用信息管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817b63b935017b76fc4fed1e28
原文节选
第二十二条（节选）　国家机关、法律法规授权的具有管理公共事务职能的组织应当根据履行职责需要，将信息主体的信用状况作为实施管理活动的重要依据。
遵照依据核对
-/
def check_d3c87271b1e8_22 : Rule := ⟨"国家机关、法律法规授权的具有管理公共事务职能的组织", .source, "根据", "履行职责需要", "将信息主体的信用状况作为实施管理活动的重要依据"⟩
theorem rule_d3c87271b1e8_22 (e : Evidence) :
    review check_d3c87271b1e8_22 e = .met ↔ fulfilled check_d3c87271b1e8_22 e :=
  met_iff check_d3c87271b1e8_22 e
example : tests check_d3c87271b1e8_22 =
    [.met, .pending, .pending, .pending, .omitted, .pending, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《内蒙古自治区公共图书馆条例》
https://flk.npc.gov.cn/detail?id=ff80818182d3f5810182d7dbbbb608e5
原文节选
第九条（节选）　公共图书馆应当根据办馆宗旨和服务对象的需求，广泛收集文献信息；
遵照依据核对
-/
def check_f58708f0fc6f_9 : Rule := ⟨"公共图书馆", .source, "根据", "办馆宗旨和服务对象的需求", "广泛收集文献信息"⟩
theorem rule_f58708f0fc6f_9 (e : Evidence) :
    review check_f58708f0fc6f_9 e = .met ↔ fulfilled check_f58708f0fc6f_9 e :=
  met_iff check_f58708f0fc6f_9 e
example : tests check_f58708f0fc6f_9 =
    [.met, .pending, .pending, .pending, .omitted, .pending, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《内蒙古自治区公共图书馆条例》
https://flk.npc.gov.cn/detail?id=ff80818182d3f5810182d7dbbbb608e5
原文节选
第十六条（节选）　政府设立的公共图书馆的专业人员配置比例，应当按照国家和自治区有关规定执行。
遵照依据核对
-/
def check_f58708f0fc6f_16 : Rule := ⟨"政府设立的公共图书馆的专业人员配置比例，", .source, "按照", "国家和自治区有关规定", "执行"⟩
theorem rule_f58708f0fc6f_16 (e : Evidence) :
    review check_f58708f0fc6f_16 e = .met ↔ fulfilled check_f58708f0fc6f_16 e :=
  met_iff check_f58708f0fc6f_16 e
example : tests check_f58708f0fc6f_16 =
    [.met, .pending, .pending, .pending, .omitted, .pending, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《内蒙古自治区公路工程质量监督条例》
https://flk.npc.gov.cn/detail?id=ff808181989c86500198a1c998412f89
原文节选
第二十条（节选）　设计单位应当按照勘察成果文件进行设计，
遵照依据核对
-/
def check_a1c634755d37_20 : Rule := ⟨"设计单位", .source, "按照", "勘察成果文件", "进行设计"⟩
theorem rule_a1c634755d37_20 (e : Evidence) :
    review check_a1c634755d37_20 e = .met ↔ fulfilled check_a1c634755d37_20 e :=
  met_iff check_a1c634755d37_20 e
example : tests check_a1c634755d37_20 =
    [.met, .pending, .pending, .pending, .omitted, .pending, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《内蒙古自治区公路工程质量监督条例》
https://flk.npc.gov.cn/detail?id=ff808181989c86500198a1c998412f89
原文节选
第三十七条（节选）　检验检测单位应当按照合同约定进行检验检测活动，
遵照依据核对
-/
def check_a1c634755d37_37 : Rule := ⟨"检验检测单位", .source, "按照", "合同约定", "进行检验检测活动"⟩
theorem rule_a1c634755d37_37 (e : Evidence) :
    review check_a1c634755d37_37 e = .met ↔ fulfilled check_a1c634755d37_37 e :=
  met_iff check_a1c634755d37_37 e
example : tests check_a1c634755d37_37 =
    [.met, .pending, .pending, .pending, .omitted, .pending, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《内蒙古自治区养老服务条例》
https://flk.npc.gov.cn/detail?id=ff8081817d7e729d017d9433ccb53223
原文节选
第三条（节选）　养老服务发展应当与经济社会发展水平相适应，
适应关系核对
-/
def check_91f81fe3da07_3 : Rule := ⟨"养老服务发展", .relation, "与", "经济社会发展水平", "相适应"⟩
theorem rule_91f81fe3da07_3 (e : Evidence) :
    review check_91f81fe3da07_3 e = .met ↔ fulfilled check_91f81fe3da07_3 e :=
  met_iff check_91f81fe3da07_3 e
example : tests check_91f81fe3da07_3 =
    [.pending, .pending, .pending, .met, .met, .met, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《内蒙古自治区养老服务条例》
https://flk.npc.gov.cn/detail?id=ff8081817d7e729d017d9433ccb53223
原文节选
第五十二条（节选）　旗县级以上人民政府民政、人力资源和社会保障等部门应当采取措施，稳定养老服务从业人员队伍，
明示途径核对
-/
def check_91f81fe3da07_52 : Rule := ⟨"旗县级以上人民政府民政、人力资源和社会保障等部门", .means, "采取", "措施", "稳定养老服务从业人员队伍"⟩
theorem rule_91f81fe3da07_52 (e : Evidence) :
    review check_91f81fe3da07_52 e = .met ↔ fulfilled check_91f81fe3da07_52 e :=
  met_iff check_91f81fe3da07_52 e
example : tests check_91f81fe3da07_52 =
    [.pending, .met, .pending, .pending, .omitted, .pending, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《内蒙古自治区养老服务条例》
https://flk.npc.gov.cn/detail?id=ff8081817d7e729d017d9433ccb53223
原文节选
第六十八条（节选）　旗县级以上人民政府财政、审计等部门应当按照各自职责和有关规定，对政府投资举办的养老机构的财务状况、财政性资金使用情况进行监督。
遵照依据核对
-/
def check_91f81fe3da07_68 : Rule := ⟨"旗县级以上人民政府财政、审计等部门", .source, "按照", "各自职责和有关规定", "对政府投资举办的养老机构的财务状况、财政性资金使用情况进行监督"⟩
theorem rule_91f81fe3da07_68 (e : Evidence) :
    review check_91f81fe3da07_68 e = .met ↔ fulfilled check_91f81fe3da07_68 e :=
  met_iff check_91f81fe3da07_68 e
example : tests check_91f81fe3da07_68 =
    [.met, .pending, .pending, .pending, .omitted, .pending, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《内蒙古自治区农村牧区公路条例》
https://flk.npc.gov.cn/detail?id=ff808181989c86500198a1c8a9732f73
原文节选
第十条（节选）　农村牧区公路规划应当与区域经济发展、农村牧区居民生产生活需要相适应，
适应关系核对
-/
def check_96b796410faf_10 : Rule := ⟨"农村牧区公路规划", .relation, "与", "区域经济发展、农村牧区居民生产生活需要", "相适应"⟩
theorem rule_96b796410faf_10 (e : Evidence) :
    review check_96b796410faf_10 e = .met ↔ fulfilled check_96b796410faf_10 e :=
  met_iff check_96b796410faf_10 e
example : tests check_96b796410faf_10 =
    [.pending, .pending, .pending, .met, .met, .met, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《内蒙古自治区农村牧区公路条例》
https://flk.npc.gov.cn/detail?id=ff808181989c86500198a1c8a9732f73
原文节选
第十二条（节选）　编制农村牧区公路规划应当与优化村镇布局、建立现代农牧业产业园、便捷群众安全出行相适应，
适应关系核对
-/
def check_96b796410faf_12 : Rule := ⟨"编制农村牧区公路规划", .relation, "与", "优化村镇布局、建立现代农牧业产业园、便捷群众安全出行", "相适应"⟩
theorem rule_96b796410faf_12 (e : Evidence) :
    review check_96b796410faf_12 e = .met ↔ fulfilled check_96b796410faf_12 e :=
  met_iff check_96b796410faf_12 e
example : tests check_96b796410faf_12 =
    [.pending, .pending, .pending, .met, .met, .met, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《内蒙古自治区各级人民代表大会常务委员会执法检查的规定》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d1919e112e
原文节选
第十四条（节选）　法律、法规实施主管机关及其工作人员应当按照执法检查的要求，主动配合执法检查，
遵照依据核对
-/
def check_1c0ce60d7837_14 : Rule := ⟨"法律、法规实施主管机关及其工作人员", .source, "按照", "执法检查的要求", "主动配合执法检查"⟩
theorem rule_1c0ce60d7837_14 (e : Evidence) :
    review check_1c0ce60d7837_14 e = .met ↔ fulfilled check_1c0ce60d7837_14 e :=
  met_iff check_1c0ce60d7837_14 e
example : tests check_1c0ce60d7837_14 =
    [.met, .pending, .pending, .pending, .omitted, .pending, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《内蒙古自治区各级人民代表大会常务委员会执法检查的规定》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d1919e112e
原文节选
第二十二条（节选）　法律、法规实施主管机关应当按照常务委员会的决议、决定，执法检查报告和常务委员会组成人员的审议意见，
遵照依据核对
-/
def check_1c0ce60d7837_22 : Rule := ⟨"法律、法规实施主管机关", .source, "按照", "常务委员会的决议、决定", "执法检查报告和常务委员会组成人员的审议意见"⟩
theorem rule_1c0ce60d7837_22 (e : Evidence) :
    review check_1c0ce60d7837_22 e = .met ↔ fulfilled check_1c0ce60d7837_22 e :=
  met_iff check_1c0ce60d7837_22 e
example : tests check_1c0ce60d7837_22 =
    [.met, .pending, .pending, .pending, .omitted, .pending, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《内蒙古自治区噪声污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a056b349af3f65
原文节选
第二十四条（节选）　文化娱乐、体育、餐饮等场所的经营管理者应当采取有效措施，防止、减轻噪声污染。
明示途径核对
-/
def check_66d365ca3cf3_24 : Rule := ⟨"文化娱乐、体育、餐饮等场所的经营管理者", .means, "采取", "有效措施", "防止、减轻噪声污染"⟩
theorem rule_66d365ca3cf3_24 (e : Evidence) :
    review check_66d365ca3cf3_24 e = .met ↔ fulfilled check_66d365ca3cf3_24 e :=
  met_iff check_66d365ca3cf3_24 e
example : tests check_66d365ca3cf3_24 =
    [.pending, .met, .pending, .pending, .omitted, .pending, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《内蒙古自治区土壤污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a056b3cdf77418
原文节选
第四条（节选）　土地使用权人从事土地开发利用活动，企业事业单位和其他生产经营者从事生产经营活动，应当采取有效措施，防止、减少土壤污染，
明示途径核对
-/
def check_9e57b1f6a8cd_4 : Rule := ⟨"土地使用权人从事土地开发利用活动，企业事业单位和其他生产经营者从事生产经营活动，", .means, "采取", "有效措施", "防止、减少土壤污染"⟩
theorem rule_9e57b1f6a8cd_4 (e : Evidence) :
    review check_9e57b1f6a8cd_4 e = .met ↔ fulfilled check_9e57b1f6a8cd_4 e :=
  met_iff check_9e57b1f6a8cd_4 e
example : tests check_9e57b1f6a8cd_4 =
    [.pending, .met, .pending, .pending, .omitted, .pending, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《内蒙古自治区地下水保护和管理条例》
https://flk.npc.gov.cn/detail?id=ff808181a1cf000801a21046772b33aa
原文节选
第八条（节选）　地下水取用水总量控制指标应当根据各管理单元的地下水可开采量、生态水位管控要求确定。
遵照依据核对
-/
def check_68fb8c479f28_8 : Rule := ⟨"地下水取用水总量控制指标", .source, "根据", "各管理单元的地下水可开采量、生态水位管控要求", "确定"⟩
theorem rule_68fb8c479f28_8 (e : Evidence) :
    review check_68fb8c479f28_8 e = .met ↔ fulfilled check_68fb8c479f28_8 e :=
  met_iff check_68fb8c479f28_8 e
example : tests check_68fb8c479f28_8 =
    [.met, .pending, .pending, .pending, .omitted, .pending, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《内蒙古自治区地方病防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd759019b495ebbd6187b
原文节选
第十二条（节选）　旗县级以上人民政府市场监督管理部门应当根据自治区食用盐碘含量标准，对市场销售的加碘食盐加强监督检查。
遵照依据核对
-/
def check_d67b3554f5c8_12 : Rule := ⟨"旗县级以上人民政府市场监督管理部门", .source, "根据", "自治区食用盐碘含量标准", "对市场销售的加碘食盐加强监督检查"⟩
theorem rule_d67b3554f5c8_12 (e : Evidence) :
    review check_d67b3554f5c8_12 e = .met ↔ fulfilled check_d67b3554f5c8_12 e :=
  met_iff check_d67b3554f5c8_12 e
example : tests check_d67b3554f5c8_12 =
    [.met, .pending, .pending, .pending, .omitted, .pending, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《内蒙古自治区城乡生活垃圾管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817d7e729d017d9438a354323e
原文节选
第七条（节选）　旗县级以上人民政府及其有关部门，苏木乡镇人民政府、街道办事处，居民委员会、嘎查村民委员会应当采用多种方式，加强生活垃圾源头减量、全程分类管理、资源化利用、无害化处理的宣传教育，
明示途径核对
-/
def check_e14b1fca1121_7 : Rule := ⟨"旗县级以上人民政府及其有关部门，苏木乡镇人民政府、街道办事处，居民委员会、嘎查村民委员会", .means, "采用", "多种方式", "加强生活垃圾源头减量、全程分类管理、资源化利用、无害化处理的宣传教育"⟩
theorem rule_e14b1fca1121_7 (e : Evidence) :
    review check_e14b1fca1121_7 e = .met ↔ fulfilled check_e14b1fca1121_7 e :=
  met_iff check_e14b1fca1121_7 e
example : tests check_e14b1fca1121_7 =
    [.pending, .met, .pending, .pending, .omitted, .pending, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《内蒙古自治区城乡生活垃圾管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817d7e729d017d9438a354323e
原文节选
第三十一条（节选）　生活垃圾应当按照国家和自治区有关标准分类处理。
遵照依据核对
-/
def check_e14b1fca1121_31 : Rule := ⟨"生活垃圾", .source, "按照", "国家和自治区有关标准分类", "处理"⟩
theorem rule_e14b1fca1121_31 (e : Evidence) :
    review check_e14b1fca1121_31 e = .met ↔ fulfilled check_e14b1fca1121_31 e :=
  met_iff check_e14b1fca1121_31 e
example : tests check_e14b1fca1121_31 =
    [.met, .pending, .pending, .pending, .omitted, .pending, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《内蒙古自治区城乡规划条例》
https://flk.npc.gov.cn/detail?id=ff8080816eea6bee016eed9d99dc02c6
原文节选
第五条（节选）　城市总体规划、镇总体规划、苏木乡规划和嘎查村庄规划，应当依据国民经济和社会发展规划编制，
遵照依据核对
-/
def check_cb61adabdd67_5 : Rule := ⟨"城市总体规划、镇总体规划、苏木乡规划和嘎查村庄规划，", .source, "依据", "国民经济和社会发展规划", "编制"⟩
theorem rule_cb61adabdd67_5 (e : Evidence) :
    review check_cb61adabdd67_5 e = .met ↔ fulfilled check_cb61adabdd67_5 e :=
  met_iff check_cb61adabdd67_5 e
example : tests check_cb61adabdd67_5 =
    [.met, .pending, .pending, .pending, .omitted, .pending, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《内蒙古自治区城镇基本医疗保险条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e3f2eb22f8
原文节选
第十七条（节选）　城镇基本医疗保险基金筹资标准应当与当地经济社会发展水平、医疗消费水平、参保人员的基本医疗需求等相适应。
适应关系核对
-/
def check_0900a18a86fb_17 : Rule := ⟨"城镇基本医疗保险基金筹资标准", .relation, "与", "当地经济社会发展水平、医疗消费水平、参保人员的基本医疗需求等", "相适应"⟩
theorem rule_0900a18a86fb_17 (e : Evidence) :
    review check_0900a18a86fb_17 e = .met ↔ fulfilled check_0900a18a86fb_17 e :=
  met_iff check_0900a18a86fb_17 e
example : tests check_0900a18a86fb_17 =
    [.pending, .pending, .pending, .met, .met, .met, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《内蒙古自治区实施《中华人民共和国人民防空法》办法》
https://flk.npc.gov.cn/detail?id=ff8081818b2884d0018b50d745121d92
原文节选
第十八条（节选）　有关部门应当按照国家有关规定界定用地范围，核发土地使用权证书。
遵照依据核对
-/
def check_1ea174deb3c7_18 : Rule := ⟨"有关部门", .source, "按照", "国家有关规定界定用地范围", "核发土地使用权证书"⟩
theorem rule_1ea174deb3c7_18 (e : Evidence) :
    review check_1ea174deb3c7_18 e = .met ↔ fulfilled check_1ea174deb3c7_18 e :=
  met_iff check_1ea174deb3c7_18 e
example : tests check_1ea174deb3c7_18 =
    [.met, .pending, .pending, .pending, .omitted, .pending, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《内蒙古自治区实施《中华人民共和国体育法》办法》
https://flk.npc.gov.cn/detail?id=ff80818199e72aa4019a28144a0e01e8
原文节选
第十四条（节选）　国家机关、企业事业单位和工会、共产主义青年团、妇女联合会、残疾人联合会等群团组织应当根据各自特点组织开展日常体育锻炼和各类体育运动会等全民健身活动。
遵照依据核对
-/
def check_35eaa63dfc74_14 : Rule := ⟨"国家机关、企业事业单位和工会、共产主义青年团、妇女联合会、残疾人联合会等群团组织", .source, "根据", "各自特点", "组织开展日常体育锻炼和各类体育运动会等全民健身活动"⟩
theorem rule_35eaa63dfc74_14 (e : Evidence) :
    review check_35eaa63dfc74_14 e = .met ↔ fulfilled check_35eaa63dfc74_14 e :=
  met_iff check_35eaa63dfc74_14 e
example : tests check_35eaa63dfc74_14 =
    [.met, .pending, .pending, .pending, .omitted, .pending, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《内蒙古自治区实施《中华人民共和国全国人民代表大会和地方各级人民代表大会代表法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819aedd494019b35b1dc051082
原文节选
第六十条（节选）　旗县级以上的各级人民代表大会常务委员会和苏木、乡、民族乡、镇的人民代表大会主席团应当通过多种方式宣传代表依法履职、发挥作用的典型事迹，
明示途径核对
-/
def check_527de15b9cc5_60 : Rule := ⟨"旗县级以上的各级人民代表大会常务委员会和苏木、乡、民族乡、镇的人民代表大会主席团", .means, "通过", "多种方式", "宣传代表依法履职、发挥作用的典型事迹"⟩
theorem rule_527de15b9cc5_60 (e : Evidence) :
    review check_527de15b9cc5_60 e = .met ↔ fulfilled check_527de15b9cc5_60 e :=
  met_iff check_527de15b9cc5_60 e
example : tests check_527de15b9cc5_60 =
    [.pending, .met, .pending, .pending, .omitted, .pending, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《内蒙古自治区实施《中华人民共和国土地管理法》办法》
https://flk.npc.gov.cn/detail?id=ff80818185e7f9390186009256412e09
原文节选
第二十二条（节选）　旗县级以上人民政府应当根据国土空间规划，对已开垦的十五度以上坡地和破坏生态环境开垦、围垦的土地，
遵照依据核对
-/
def check_6e04ed47fe64_22 : Rule := ⟨"旗县级以上人民政府", .source, "根据", "国土空间规划", "对已开垦的十五度以上坡地和破坏生态环境开垦、围垦的土地"⟩
theorem rule_6e04ed47fe64_22 (e : Evidence) :
    review check_6e04ed47fe64_22 e = .met ↔ fulfilled check_6e04ed47fe64_22 e :=
  met_iff check_6e04ed47fe64_22 e
example : tests check_6e04ed47fe64_22 =
    [.met, .pending, .pending, .pending, .omitted, .pending, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《内蒙古自治区实施《中华人民共和国土地管理法》办法》
https://flk.npc.gov.cn/detail?id=ff80818185e7f9390186009256412e09
原文节选
第四十三条（节选）　各级人民政府应当按照国民经济和社会发展规划及年度计划、国土空间规划、国家产业政策以及建设用地和土地利用的实际状况编制土地利用年度计划，对集体经营性建设用地作出合理安排，
遵照依据核对
-/
def check_6e04ed47fe64_43 : Rule := ⟨"各级人民政府", .source, "按照", "国民经济和社会发展规划及年度计划、国土空间规划、国家产业政策以及建设用地和土地利用的实际状况编制土地利用年度计划", "对集体经营性建设用地作出合理安排"⟩
theorem rule_6e04ed47fe64_43 (e : Evidence) :
    review check_6e04ed47fe64_43 e = .met ↔ fulfilled check_6e04ed47fe64_43 e :=
  met_iff check_6e04ed47fe64_43 e
example : tests check_6e04ed47fe64_43 =
    [.met, .pending, .pending, .pending, .omitted, .pending, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《内蒙古自治区实施《中华人民共和国妇女权益保障法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819073506301913606664b5e98
原文节选
第三十三条（节选）　政府及有关部门、学校应当采取有效措施，为生活困难、残疾、留守的女性未成年人和流动人口中的女性未成年人接受教育提供帮助。
明示途径核对
-/
def check_f4b089e6a679_33 : Rule := ⟨"政府及有关部门、学校", .means, "采取", "有效措施", "为生活困难、残疾、留守的女性未成年人和流动人口中的女性未成年人接受教育提供帮助"⟩
theorem rule_f4b089e6a679_33 (e : Evidence) :
    review check_f4b089e6a679_33 e = .met ↔ fulfilled check_f4b089e6a679_33 e :=
  met_iff check_f4b089e6a679_33 e
example : tests check_f4b089e6a679_33 =
    [.pending, .met, .pending, .pending, .omitted, .pending, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《内蒙古自治区实施《中华人民共和国工会法》办法》
https://flk.npc.gov.cn/detail?id=ff808181907351a5019136090fa97733
原文节选
第四十四条（节选）　工会应当根据经费独立原则，开立银行账户，
遵照依据核对
-/
def check_f543a1a9dfc6_44 : Rule := ⟨"工会", .source, "根据", "经费独立原则", "开立银行账户"⟩
theorem rule_f543a1a9dfc6_44 (e : Evidence) :
    review check_f543a1a9dfc6_44 e = .met ↔ fulfilled check_f543a1a9dfc6_44 e :=
  met_iff check_f543a1a9dfc6_44 e
example : tests check_f543a1a9dfc6_44 =
    [.met, .pending, .pending, .pending, .omitted, .pending, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《内蒙古自治区实施《中华人民共和国教师法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819e48b44c019ed8c99de34b5d
原文节选
第八条（节选）　教师资格的取得，应当按照教师法和有关行政法规的规定执行。
遵照依据核对
-/
def check_ffca3d5b83f3_8 : Rule := ⟨"教师资格的取得，", .source, "按照", "教师法和有关行政法规的规定", "执行"⟩
theorem rule_ffca3d5b83f3_8 (e : Evidence) :
    review check_ffca3d5b83f3_8 e = .met ↔ fulfilled check_ffca3d5b83f3_8 e :=
  met_iff check_ffca3d5b83f3_8 e
example : tests check_ffca3d5b83f3_8 =
    [.met, .pending, .pending, .pending, .omitted, .pending, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《内蒙古自治区实施《中华人民共和国教师法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819e48b44c019ed8c99de34b5d
原文节选
第十六条（节选）　旗县级以上人民政府及其有关部门、学校和其他教育机构应当采取措施落实教师正常晋级增薪制度。
明示途径核对
-/
def check_ffca3d5b83f3_16 : Rule := ⟨"旗县级以上人民政府及其有关部门、学校和其他教育机构", .means, "采取", "措施", "落实教师正常晋级增薪制度"⟩
theorem rule_ffca3d5b83f3_16 (e : Evidence) :
    review check_ffca3d5b83f3_16 e = .met ↔ fulfilled check_ffca3d5b83f3_16 e :=
  met_iff check_ffca3d5b83f3_16 e
example : tests check_ffca3d5b83f3_16 =
    [.pending, .met, .pending, .pending, .omitted, .pending, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《内蒙古自治区实施《中华人民共和国消费者权益保护法》办法》
https://flk.npc.gov.cn/detail?id=ff80818181668bed01816b85ef202050
原文节选
第二十五条（节选）　从事洗染、熨烫业的经营者，应当按照约定提供服务。
遵照依据核对
-/
def check_ea70e8b522a3_25 : Rule := ⟨"从事洗染、熨烫业的经营者，", .source, "按照", "约定", "提供服务"⟩
theorem rule_ea70e8b522a3_25 (e : Evidence) :
    review check_ea70e8b522a3_25 e = .met ↔ fulfilled check_ea70e8b522a3_25 e :=
  met_iff check_ea70e8b522a3_25 e
example : tests check_ea70e8b522a3_25 =
    [.met, .pending, .pending, .pending, .omitted, .pending, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《内蒙古自治区建设国家重要农畜产品生产基地促进条例》
https://flk.npc.gov.cn/detail?id=ff80818189b5beeb0189fcdedb634478
原文节选
第六十条（节选）　旗县级以上人民政府农牧、生态环境行政主管部门应当采取耕地轮作、保护性耕作、测土配方施肥、统防统治和绿色防控措施，推进控肥增效、控药减害，
明示途径核对
-/
def check_27724aaca072_60 : Rule := ⟨"旗县级以上人民政府农牧、生态环境行政主管部门", .means, "采取", "耕地轮作、保护性耕作、测土配方施肥、统防统治和绿色防控措施", "推进控肥增效、控药减害"⟩
theorem rule_27724aaca072_60 (e : Evidence) :
    review check_27724aaca072_60 e = .met ↔ fulfilled check_27724aaca072_60 e :=
  met_iff check_27724aaca072_60 e
example : tests check_27724aaca072_60 =
    [.pending, .met, .pending, .pending, .omitted, .pending, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《内蒙古自治区建设我国北方重要生态安全屏障促进条例》
https://flk.npc.gov.cn/detail?id=ff80818189b5c3300189fc68a706269a
原文节选
第十九条（节选）　旗县级以上人民政府应当采取有效措施，落实林地总量控制制度，
明示途径核对
-/
def check_32c322bcd58d_19 : Rule := ⟨"旗县级以上人民政府", .means, "采取", "有效措施", "落实林地总量控制制度"⟩
theorem rule_32c322bcd58d_19 (e : Evidence) :
    review check_32c322bcd58d_19 e = .met ↔ fulfilled check_32c322bcd58d_19 e :=
  met_iff check_32c322bcd58d_19 e
example : tests check_32c322bcd58d_19 =
    [.pending, .met, .pending, .pending, .omitted, .pending, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《内蒙古自治区数字经济促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819073506301909118e9de724d
原文节选
第十条（节选）　旗县级以上人民政府发展改革、教育、科技、工业和信息化、人力资源和社会保障、自然资源、生态环境、水行政、农牧、商务、文化和旅游、卫生健康、应急管理、能源、林业和草原等其他有关部门应当按照各自职责，做好促进数字经济发展相关工作。
遵照依据核对
-/
def check_dcd531c30732_10 : Rule := ⟨"旗县级以上人民政府发展改革、教育、科技、工业和信息化、人力资源和社会保障、自然资源、生态环境、水行政、农牧、商务、文化和旅游、卫生健康、应急管理、能源、林业和草原等其他有关部门", .source, "按照", "各自职责", "做好促进数字经济发展相关工作"⟩
theorem rule_dcd531c30732_10 (e : Evidence) :
    review check_dcd531c30732_10 e = .met ↔ fulfilled check_dcd531c30732_10 e :=
  met_iff check_dcd531c30732_10 e
example : tests check_dcd531c30732_10 =
    [.met, .pending, .pending, .pending, .omitted, .pending, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《内蒙古自治区旅游条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612892076548a6
原文节选
第五十一条（节选）　旅行社申请经营边境旅游业务，应当按照国家规定的条件和程序申报，
遵照依据核对
-/
def check_0a3696357db0_51 : Rule := ⟨"旅行社申请经营边境旅游业务，", .source, "按照", "国家规定的条件和程序", "申报"⟩
theorem rule_0a3696357db0_51 (e : Evidence) :
    review check_0a3696357db0_51 e = .met ↔ fulfilled check_0a3696357db0_51 e :=
  met_iff check_0a3696357db0_51 e
example : tests check_0a3696357db0_51 =
    [.met, .pending, .pending, .pending, .omitted, .pending, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《内蒙古自治区无线电管理条例》
https://flk.npc.gov.cn/detail?id=ff80818182d3c73b0182d7dc7e6909e5
原文节选
第六条（节选）　无线电管理机构应当依照国家规定的权限和程序实施无线电频率使用许可。
遵照依据核对
-/
def check_d214ececace4_6 : Rule := ⟨"无线电管理机构", .source, "依照", "国家规定的权限和程序", "实施无线电频率使用许可"⟩
theorem rule_d214ececace4_6 (e : Evidence) :
    review check_d214ececace4_6 e = .met ↔ fulfilled check_d214ececace4_6 e :=
  met_iff check_d214ececace4_6 e
example : tests check_d214ececace4_6 =
    [.met, .pending, .pending, .pending, .omitted, .pending, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《内蒙古自治区无线电管理条例》
https://flk.npc.gov.cn/detail?id=ff80818182d3c73b0182d7dc7e6909e5
原文节选
第二十五条（节选）　辐射无线电波的非无线电设备对合法无线电台(站)产生有害干扰的，使用者应当采取措施予以消除。
明示途径核对
-/
def check_d214ececace4_25 : Rule := ⟨"辐射无线电波的非无线电设备对合法无线电台(站)产生有害干扰的，使用者", .means, "采取", "措施", "予以消除"⟩
theorem rule_d214ececace4_25 (e : Evidence) :
    review check_d214ececace4_25 e = .met ↔ fulfilled check_d214ececace4_25 e :=
  met_iff check_d214ececace4_25 e
example : tests check_d214ececace4_25 =
    [.pending, .met, .pending, .pending, .omitted, .pending, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《内蒙古自治区无障碍环境建设条例》
https://flk.npc.gov.cn/detail?id=ff808181927f1276019660b1bce33b1f
原文节选
第四条（节选）　无障碍环境建设应当与适老化改造相结合，
结合关系核对
-/
def check_98fb0441b9e6_4 : Rule := ⟨"无障碍环境建设", .relation, "与", "适老化改造", "相结合"⟩
theorem rule_98fb0441b9e6_4 (e : Evidence) :
    review check_98fb0441b9e6_4 e = .met ↔ fulfilled check_98fb0441b9e6_4 e :=
  met_iff check_98fb0441b9e6_4 e
example : tests check_98fb0441b9e6_4 =
    [.pending, .pending, .pending, .met, .met, .met, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《内蒙古自治区无障碍环境建设条例》
https://flk.npc.gov.cn/detail?id=ff808181927f1276019660b1bce33b1f
原文节选
第五条（节选）　无障碍环境建设应当与经济社会发展水平相适应，
适应关系核对
-/
def check_98fb0441b9e6_5 : Rule := ⟨"无障碍环境建设", .relation, "与", "经济社会发展水平", "相适应"⟩
theorem rule_98fb0441b9e6_5 (e : Evidence) :
    review check_98fb0441b9e6_5 e = .met ↔ fulfilled check_98fb0441b9e6_5 e :=
  met_iff check_98fb0441b9e6_5 e
example : tests check_98fb0441b9e6_5 =
    [.pending, .pending, .pending, .met, .met, .met, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《内蒙古自治区机关运行保障条例》
https://flk.npc.gov.cn/detail?id=ff808181927f09310193fd55ff1d72f8
原文节选
第九条（节选）　旗县级以上负责机关事务管理的机构应当按照规定核定本级机关办公用房使用面积，
遵照依据核对
-/
def check_aee5d3896f66_9 : Rule := ⟨"旗县级以上负责机关事务管理的机构", .source, "按照", "规定", "核定本级机关办公用房使用面积"⟩
theorem rule_aee5d3896f66_9 (e : Evidence) :
    review check_aee5d3896f66_9 e = .met ↔ fulfilled check_aee5d3896f66_9 e :=
  met_iff check_aee5d3896f66_9 e
example : tests check_aee5d3896f66_9 =
    [.met, .pending, .pending, .pending, .omitted, .pending, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《内蒙古自治区机关运行保障条例》
https://flk.npc.gov.cn/detail?id=ff808181927f09310193fd55ff1d72f8
原文节选
第十七条（节选）　闲置资产出租、拍卖等处置收入，应当按照政府非税收入和国库集中收缴制度的有关规定管理。
遵照依据核对
-/
def check_aee5d3896f66_17 : Rule := ⟨"闲置资产出租、拍卖等处置收入，", .source, "按照", "政府非税收入和国库集中收缴制度的有关规定", "管理"⟩
theorem rule_aee5d3896f66_17 (e : Evidence) :
    review check_aee5d3896f66_17 e = .met ↔ fulfilled check_aee5d3896f66_17 e :=
  met_iff check_aee5d3896f66_17 e
example : tests check_aee5d3896f66_17 =
    [.met, .pending, .pending, .pending, .omitted, .pending, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《内蒙古自治区机关运行保障条例》
https://flk.npc.gov.cn/detail?id=ff808181927f09310193fd55ff1d72f8
原文节选
第二十条（节选）　旗县级以上人民政府财政部门应当根据实物定额和服务标准，参考有关货物和服务的市场价格，
遵照依据核对
-/
def check_aee5d3896f66_20 : Rule := ⟨"旗县级以上人民政府财政部门", .source, "根据", "实物定额和服务标准", "参考有关货物和服务的市场价格"⟩
theorem rule_aee5d3896f66_20 (e : Evidence) :
    review check_aee5d3896f66_20 e = .met ↔ fulfilled check_aee5d3896f66_20 e :=
  met_iff check_aee5d3896f66_20 e
example : tests check_aee5d3896f66_20 =
    [.met, .pending, .pending, .pending, .omitted, .pending, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《内蒙古自治区民用建筑节能和绿色建筑发展条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016cbd47529d442c
原文节选
第十二条（节选）　编制城市、镇详细规划，应当按照城市设计、能源利用和生态环境保护的要求，综合考虑地下空间利用、绿色建筑和装配式建筑发展、建筑物布局及密度、高度、形状、朝向、采光、通风和绿化等节能要素。
遵照依据核对
-/
def check_10b765ff0dd5_12 : Rule := ⟨"编制城市、镇详细规划，", .source, "按照", "城市设计、能源利用和生态环境保护的要求", "综合考虑地下空间利用、绿色建筑和装配式建筑发展、建筑物布局及密度、高度、形状、朝向、采光、通风和绿化等节能要素"⟩
theorem rule_10b765ff0dd5_12 (e : Evidence) :
    review check_10b765ff0dd5_12 e = .met ↔ fulfilled check_10b765ff0dd5_12 e :=
  met_iff check_10b765ff0dd5_12 e
example : tests check_10b765ff0dd5_12 =
    [.met, .pending, .pending, .pending, .omitted, .pending, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《内蒙古自治区气象条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d70e018f22bd989f0eb7
原文节选
第九条（节选）　气象设施因不可抗力遭受破坏时，当地人民政府应当采取紧急措施，组织力量修复，
明示途径核对
-/
def check_eb56db333575_9 : Rule := ⟨"气象设施因不可抗力遭受破坏时，当地人民政府", .means, "采取", "紧急措施", "组织力量修复"⟩
theorem rule_eb56db333575_9 (e : Evidence) :
    review check_eb56db333575_9 e = .met ↔ fulfilled check_eb56db333575_9 e :=
  met_iff check_eb56db333575_9 e
example : tests check_eb56db333575_9 =
    [.pending, .met, .pending, .pending, .omitted, .pending, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《内蒙古自治区法治宣传教育条例》
https://flk.npc.gov.cn/detail?id=ff80818182d3c73b0182d7d91cbb09cb
原文节选
第十九条（节选）　工会、共产主义青年团、妇女联合会、残疾人联合会等组织应当根据各自工作范围和工作特点，普及相关法律知识，
遵照依据核对
-/
def check_b811b8fb2bad_19 : Rule := ⟨"工会、共产主义青年团、妇女联合会、残疾人联合会等组织", .source, "根据", "各自工作范围和工作特点", "普及相关法律知识"⟩
theorem rule_b811b8fb2bad_19 (e : Evidence) :
    review check_b811b8fb2bad_19 e = .met ↔ fulfilled check_b811b8fb2bad_19 e :=
  met_iff check_b811b8fb2bad_19 e
example : tests check_b811b8fb2bad_19 =
    [.met, .pending, .pending, .pending, .omitted, .pending, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《内蒙古自治区物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818fe2c823018ff0af8b9a38be
原文节选
第四十二条（节选）　物业服务项目应当通过招投标的方式选聘物业服务人，
明示途径核对
-/
def check_3a4804a65aff_42 : Rule := ⟨"物业服务项目", .means, "通过", "招投标的方式", "选聘物业服务人"⟩
theorem rule_3a4804a65aff_42 (e : Evidence) :
    review check_3a4804a65aff_42 e = .met ↔ fulfilled check_3a4804a65aff_42 e :=
  met_iff check_3a4804a65aff_42 e
example : tests check_3a4804a65aff_42 =
    [.pending, .met, .pending, .pending, .omitted, .pending, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《内蒙古自治区生态环境保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a056b0c83631f8
原文节选
第十一条（节选）　生态环境分区管控方案应当与国土空间规划相衔接。
衔接关系核对
-/
def check_9dc84a2dd00b_11 : Rule := ⟨"生态环境分区管控方案", .relation, "与", "国土空间规划", "相衔接"⟩
theorem rule_9dc84a2dd00b_11 (e : Evidence) :
    review check_9dc84a2dd00b_11 e = .met ↔ fulfilled check_9dc84a2dd00b_11 e :=
  met_iff check_9dc84a2dd00b_11 e
example : tests check_9dc84a2dd00b_11 =
    [.pending, .pending, .pending, .met, .met, .met, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《内蒙古自治区生态环境保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a056b0c83631f8
原文节选
第三十一条（节选）　实行排污许可重点管理的企业事业单位和其他生产经营者，应当按照国家规定安装、使用、维护污染物排放自动监测设备，
遵照依据核对
-/
def check_9dc84a2dd00b_31 : Rule := ⟨"实行排污许可重点管理的企业事业单位和其他生产经营者，", .source, "按照", "国家规定", "安装、使用、维护污染物排放自动监测设备"⟩
theorem rule_9dc84a2dd00b_31 (e : Evidence) :
    review check_9dc84a2dd00b_31 e = .met ↔ fulfilled check_9dc84a2dd00b_31 e :=
  met_iff check_9dc84a2dd00b_31 e
example : tests check_9dc84a2dd00b_31 =
    [.met, .pending, .pending, .pending, .omitted, .pending, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《内蒙古自治区电信设施建设和保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282c42ef6f5c
原文节选
第十一条（节选）　电信设施的建设应当与当地城乡建设风貌相协调。
协调关系核对
-/
def check_4ec95f7c3ceb_11 : Rule := ⟨"电信设施的建设", .relation, "与", "当地城乡建设风貌", "相协调"⟩
theorem rule_4ec95f7c3ceb_11 (e : Evidence) :
    review check_4ec95f7c3ceb_11 e = .met ↔ fulfilled check_4ec95f7c3ceb_11 e :=
  met_iff check_4ec95f7c3ceb_11 e
example : tests check_4ec95f7c3ceb_11 =
    [.pending, .pending, .pending, .met, .met, .met, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《内蒙古自治区社会科学普及条例》
https://flk.npc.gov.cn/detail?id=ff80808174bf97d20174dd1536681781
原文节选
第十四条（节选）　工会、共产主义青年团、妇女联合会等人民团体应当根据工作对象特点开展社会科学普及活动。
遵照依据核对
-/
def check_2b2d1807d4ea_14 : Rule := ⟨"工会、共产主义青年团、妇女联合会等人民团体", .source, "根据", "工作对象特点", "开展社会科学普及活动"⟩
theorem rule_2b2d1807d4ea_14 (e : Evidence) :
    review check_2b2d1807d4ea_14 e = .met ↔ fulfilled check_2b2d1807d4ea_14 e :=
  met_iff check_2b2d1807d4ea_14 e
example : tests check_2b2d1807d4ea_14 =
    [.met, .pending, .pending, .pending, .omitted, .pending, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《内蒙古自治区社会科学普及条例》
https://flk.npc.gov.cn/detail?id=ff80808174bf97d20174dd1536681781
原文节选
第十七条（节选）　社会科学研究机构、高等院校等教学科研单位应当结合学科优势特色，积极参与社会科学研究和普及活动。
结合情形核对
-/
def check_2b2d1807d4ea_17 : Rule := ⟨"社会科学研究机构、高等院校等教学科研单位", .circumstance, "结合", "学科优势特色", "积极参与社会科学研究和普及活动"⟩
theorem rule_2b2d1807d4ea_17 (e : Evidence) :
    review check_2b2d1807d4ea_17 e = .met ↔ fulfilled check_2b2d1807d4ea_17 e :=
  met_iff check_2b2d1807d4ea_17 e
example : tests check_2b2d1807d4ea_17 =
    [.pending, .pending, .met, .pending, .omitted, .pending, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《内蒙古自治区粮食安全保障条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd63e019b35a6d5850e24
原文节选
第三十七条（节选）　自治区应当按照国家有关规定，健全完善以自治区级储备为主，
遵照依据核对
-/
def check_feef28811da8_37 : Rule := ⟨"自治区", .source, "按照", "国家有关规定", "健全完善以自治区级储备为主"⟩
theorem rule_feef28811da8_37 (e : Evidence) :
    review check_feef28811da8_37 e = .met ↔ fulfilled check_feef28811da8_37 e :=
  met_iff check_feef28811da8_37 e
example : tests check_feef28811da8_37 =
    [.met, .pending, .pending, .pending, .omitted, .pending, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《内蒙古自治区精神卫生条例》
https://flk.npc.gov.cn/detail?id=ff8081817b63b679017b70ef63d1077a
原文节选
第四十五条（节选）　旗县级以上人民政府及其有关部门应当采取措施，创造就业条件，
明示途径核对
-/
def check_b498fa8ea938_45 : Rule := ⟨"旗县级以上人民政府及其有关部门", .means, "采取", "措施", "创造就业条件"⟩
theorem rule_b498fa8ea938_45 (e : Evidence) :
    review check_b498fa8ea938_45 e = .met ↔ fulfilled check_b498fa8ea938_45 e :=
  met_iff check_b498fa8ea938_45 e
example : tests check_b498fa8ea938_45 =
    [.pending, .met, .pending, .pending, .omitted, .pending, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《内蒙古自治区老年人权益保障条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb65c68cfd0167e98e8b9746ef
原文节选
第二十一条（节选）　养老机构的用水、用电、用气、用热费用，有关部门应当按照居民生活类价格标准收取。
遵照依据核对
-/
def check_bbafc62abd6b_21 : Rule := ⟨"养老机构的用水、用电、用气、用热费用，有关部门", .source, "按照", "居民生活类价格标准", "收取"⟩
theorem rule_bbafc62abd6b_21 (e : Evidence) :
    review check_bbafc62abd6b_21 e = .met ↔ fulfilled check_bbafc62abd6b_21 e :=
  met_iff check_bbafc62abd6b_21 e
example : tests check_bbafc62abd6b_21 =
    [.met, .pending, .pending, .pending, .omitted, .pending, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《内蒙古自治区草原保护和管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a0569f83213d86
原文节选
第三十八条（节选）　在草原上采集、收购、加工和销售国家和自治区重点保护野生植物，应当按照国家和自治区有关规定执行。
遵照依据核对
-/
def check_0a9b6a3c3d84_38 : Rule := ⟨"在草原上采集、收购、加工和销售国家和自治区重点保护野生植物，", .source, "按照", "国家和自治区有关规定", "执行"⟩
theorem rule_0a9b6a3c3d84_38 (e : Evidence) :
    review check_0a9b6a3c3d84_38 e = .met ↔ fulfilled check_0a9b6a3c3d84_38 e :=
  met_iff check_0a9b6a3c3d84_38 e
example : tests check_0a9b6a3c3d84_38 =
    [.met, .pending, .pending, .pending, .omitted, .pending, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《内蒙古自治区草畜平衡和禁牧休牧条例》
https://flk.npc.gov.cn/detail?id=ff808181971b897301978cc2bbc63df4
原文节选
第四条（节选）　落实草畜平衡和禁牧休牧工作应当与草原生态保护修复治理工程项目相结合，
结合关系核对
-/
def check_f8399a4da9b8_4 : Rule := ⟨"落实草畜平衡和禁牧休牧工作", .relation, "与", "草原生态保护修复治理工程项目", "相结合"⟩
theorem rule_f8399a4da9b8_4 (e : Evidence) :
    review check_f8399a4da9b8_4 e = .met ↔ fulfilled check_f8399a4da9b8_4 e :=
  met_iff check_f8399a4da9b8_4 e
example : tests check_f8399a4da9b8_4 =
    [.pending, .pending, .pending, .met, .met, .met, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《内蒙古自治区草畜平衡和禁牧休牧条例》
https://flk.npc.gov.cn/detail?id=ff808181971b897301978cc2bbc63df4
原文节选
第八条（节选）　草畜平衡区应当根据草原承载能力核定适宜载畜量，
遵照依据核对
-/
def check_f8399a4da9b8_8 : Rule := ⟨"草畜平衡区", .source, "根据", "草原承载能力", "核定适宜载畜量"⟩
theorem rule_f8399a4da9b8_8 (e : Evidence) :
    review check_f8399a4da9b8_8 e = .met ↔ fulfilled check_f8399a4da9b8_8 e :=
  met_iff check_f8399a4da9b8_8 e
example : tests check_f8399a4da9b8_8 =
    [.met, .pending, .pending, .pending, .omitted, .pending, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《内蒙古自治区重要经济目标防护管理条例》
https://flk.npc.gov.cn/detail?id=ff80818182d3c73b0182d7d064d5097f
原文节选
第十五条（节选）　已建成的重要经济目标改建、扩建、维修的，应当按照先核心、后重点、再外围的原则，区分轻重缓急，
遵照依据核对
-/
def check_460ee8a1af61_15 : Rule := ⟨"已建成的重要经济目标改建、扩建、维修的，", .source, "按照", "先核心、后重点、再外围的原则", "区分轻重缓急"⟩
theorem rule_460ee8a1af61_15 (e : Evidence) :
    review check_460ee8a1af61_15 e = .met ↔ fulfilled check_460ee8a1af61_15 e :=
  met_iff check_460ee8a1af61_15 e
example : tests check_460ee8a1af61_15 =
    [.met, .pending, .pending, .pending, .omitted, .pending, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《内蒙古自治区防震减灾条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612892362148d6
原文节选
第七条（节选）　防震减灾规划应当与本行政区域城乡总体规划相衔接；
衔接关系核对
-/
def check_92768b507d8b_7 : Rule := ⟨"防震减灾规划", .relation, "与", "本行政区域城乡总体规划", "相衔接"⟩
theorem rule_92768b507d8b_7 (e : Evidence) :
    review check_92768b507d8b_7 e = .met ↔ fulfilled check_92768b507d8b_7 e :=
  met_iff check_92768b507d8b_7 e
example : tests check_92768b507d8b_7 =
    [.pending, .pending, .pending, .met, .met, .met, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《内蒙古自治区革命文物保护利用条例》
https://flk.npc.gov.cn/detail?id=ff808181844232f701853f4894d00c65
原文节选
第四十四条（节选）　宣传、文物、党史和地方志等部门和单位应当按照各自职责，对革命文物陈列展览内容和讲解词进行审查和管理，
遵照依据核对
-/
def check_2076cf565ee9_44 : Rule := ⟨"宣传、文物、党史和地方志等部门和单位", .source, "按照", "各自职责", "对革命文物陈列展览内容和讲解词进行审查和管理"⟩
theorem rule_2076cf565ee9_44 (e : Evidence) :
    review check_2076cf565ee9_44 e = .met ↔ fulfilled check_2076cf565ee9_44 e :=
  met_iff check_2076cf565ee9_44 e
example : tests check_2076cf565ee9_44 =
    [.met, .pending, .pending, .pending, .omitted, .pending, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《内蒙古自治区预算绩效管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601928f14aee22764
原文节选
第十一条（节选）　各部门、各单位申请新出台重大政策、项目应当按照有关规定结合预算评审、项目审批、财政承受能力评估等开展事前绩效评估，
遵照依据核对
-/
def check_dab818efd14d_11 : Rule := ⟨"各部门、各单位申请新出台重大政策、项目", .source, "按照", "有关规定结合预算评审、项目审批、财政承受能力", "评估等开展事前绩效评估"⟩
theorem rule_dab818efd14d_11 (e : Evidence) :
    review check_dab818efd14d_11 e = .met ↔ fulfilled check_dab818efd14d_11 e :=
  met_iff check_dab818efd14d_11 e
example : tests check_dab818efd14d_11 =
    [.met, .pending, .pending, .pending, .omitted, .pending, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《内蒙古自治区预算绩效管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601928f14aee22764
原文节选
第二十四条（节选）　各部门、各单位应当依据经批复的绩效目标，对预算执行情况以及政策、项目实施效果开展绩效自评，
遵照依据核对
-/
def check_dab818efd14d_24 : Rule := ⟨"各部门、各单位", .source, "依据", "经批复的绩效目标", "对预算执行情况以及政策、项目实施效果开展绩效自评"⟩
theorem rule_dab818efd14d_24 (e : Evidence) :
    review check_dab818efd14d_24 e = .met ↔ fulfilled check_dab818efd14d_24 e :=
  met_iff check_dab818efd14d_24 e
example : tests check_dab818efd14d_24 =
    [.met, .pending, .pending, .pending, .omitted, .pending, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

end LocalLaw.Supplement

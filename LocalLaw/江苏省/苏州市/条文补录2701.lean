import LocalLaw.Benchmarks

/- 对照原文核对依据、途径、需结合的情形或两端的特定关系。所引对象及行为均保留其内部限定。
主体、条件、时点、例外和完整含义依赖全文及外部事实，其他分句另核。
关系型要求核对原文指明的衔接、协调等关系。其他类型还核对是否采取了相应行动。
依据版本、比较对象或判断标准不明确时保留待核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Benchmarks

/- 《苏州市公共汽车客运管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818b6b5560018b6f020bb10f6b
原文节选
第十一条（节选）　市、县级市自然资源和规划部门以及镇人民政府组织编制控制性详细规划时，应当结合公共交通规划，明确公共汽车客运服务设施用地范围和相关控制要求，
结合情形核对
-/
def check_b348a4d7de94_11 : Rule := ⟨"市、县级市自然资源和规划部门以及镇人民政府组织编制控制性详细规划时，", .circumstance, "结合", "公共交通规划", "明确公共汽车客运服务设施用地范围和相关控制要求"⟩
theorem rule_b348a4d7de94_11 (e : Evidence) :
    review check_b348a4d7de94_11 e = .met ↔ fulfilled check_b348a4d7de94_11 e :=
  met_iff check_b348a4d7de94_11 e
example : tests check_b348a4d7de94_11 =
    [.pending, .pending, .met, .pending, .omitted, .pending, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《苏州市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d612018f61c176012cb5
原文节选
第十五条（节选）　立法规划和立法计划应当与省人民代表大会常务委员会立法规划、立法计划相协调。
协调关系核对
-/
def check_7b2fa61a8f39_15 : Rule := ⟨"立法规划和立法计划", .relation, "与", "省人民代表大会常务委员会立法规划、立法计划", "相协调"⟩
theorem rule_7b2fa61a8f39_15 (e : Evidence) :
    review check_7b2fa61a8f39_15 e = .met ↔ fulfilled check_7b2fa61a8f39_15 e :=
  met_iff check_7b2fa61a8f39_15 e
example : tests check_7b2fa61a8f39_15 =
    [.pending, .pending, .pending, .met, .met, .met, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《苏州市城市更新条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601967bbd20661b9c
原文节选
第十二条（节选）　单元层次详细规划、街区层次详细规划应当按照有关规定编制，
遵照依据核对
-/
def check_58fa8103b34b_12 : Rule := ⟨"单元层次详细规划、街区层次详细规划", .source, "按照", "有关规定", "编制"⟩
theorem rule_58fa8103b34b_12 (e : Evidence) :
    review check_58fa8103b34b_12 e = .met ↔ fulfilled check_58fa8103b34b_12 e :=
  met_iff check_58fa8103b34b_12 e
example : tests check_58fa8103b34b_12 =
    [.met, .pending, .pending, .pending, .omitted, .pending, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《苏州市基层法治建设条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01967bc331e64b75
原文节选
第四十条（节选）　县级市、区人民代表大会常务委员会应当通过听取和审议专项工作报告、执法检查、规范性文件备案审查、询问、专题询问、质询等方式，加强对基层法治建设工作的监督。
明示途径核对
-/
def check_e1b40d7d1d8a_40 : Rule := ⟨"县级市、区人民代表大会常务委员会", .means, "通过", "听取和审议专项工作报告、执法检查、规范性文件备案审查、询问、专题询问、质询等方式", "加强对基层法治建设工作的监督"⟩
theorem rule_e1b40d7d1d8a_40 (e : Evidence) :
    review check_e1b40d7d1d8a_40 e = .met ↔ fulfilled check_e1b40d7d1d8a_40 e :=
  met_iff check_e1b40d7d1d8a_40 e
example : tests check_e1b40d7d1d8a_40 =
    [.pending, .met, .pending, .pending, .omitted, .pending, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《苏州市太湖生态岛条例》
https://flk.npc.gov.cn/detail?id=ff8081817a332fe2017a37c1e73c05e6
原文节选
第十八条（节选）　市、吴中区人民政府应当结合太湖生态岛的功能定位、自然禀赋和资源环境承载能力，发展生态经济、循环经济和智慧经济，
结合情形核对
-/
def check_a43f45a88a07_18 : Rule := ⟨"市、吴中区人民政府", .circumstance, "结合", "太湖生态岛的功能定位、自然禀赋和资源环境承载能力", "发展生态经济、循环经济和智慧经济"⟩
theorem rule_a43f45a88a07_18 (e : Evidence) :
    review check_a43f45a88a07_18 e = .met ↔ fulfilled check_a43f45a88a07_18 e :=
  met_iff check_a43f45a88a07_18 e
example : tests check_a43f45a88a07_18 =
    [.pending, .pending, .met, .pending, .omitted, .pending, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《苏州市妇女权益保障条例》
https://flk.npc.gov.cn/detail?id=ff80808174a08f0e0174a0ca8d500150
原文节选
第五条（节选）　妇女联合会应当按照法律、法规和中华全国妇女联合会章程的规定，代表妇女利益和维护妇女权益，
遵照依据核对
-/
def check_d1d6580b7926_5 : Rule := ⟨"妇女联合会", .source, "按照", "法律、法规和中华全国妇女联合会章程的规定", "代表妇女利益和维护妇女权益"⟩
theorem rule_d1d6580b7926_5 (e : Evidence) :
    review check_d1d6580b7926_5 e = .met ↔ fulfilled check_d1d6580b7926_5 e :=
  met_iff check_d1d6580b7926_5 e
example : tests check_d1d6580b7926_5 =
    [.met, .pending, .pending, .pending, .omitted, .pending, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《苏州市妇女权益保障条例》
https://flk.npc.gov.cn/detail?id=ff80808174a08f0e0174a0ca8d500150
原文节选
第十三条（节选）　职工代表大会中女职工代表的比例应当与本单位职工中女职工的比例相适应。
适应关系核对
-/
def check_d1d6580b7926_13 : Rule := ⟨"职工代表大会中女职工代表的比例", .relation, "与", "本单位职工中女职工的比例", "相适应"⟩
theorem rule_d1d6580b7926_13 (e : Evidence) :
    review check_d1d6580b7926_13 e = .met ↔ fulfilled check_d1d6580b7926_13 e :=
  met_iff check_d1d6580b7926_13 e
example : tests check_d1d6580b7926_13 =
    [.pending, .pending, .pending, .met, .met, .met, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《苏州市妇女权益保障条例》
https://flk.npc.gov.cn/detail?id=ff80808174a08f0e0174a0ca8d500150
原文节选
第二十条（节选）　本市各级人民政府、教育部门、学校应当通过发放助学金、给予生活补助、减免相关费用、安排勤工助学等方式，对家庭经济困难的适龄女性接受义务教育、高中阶段教育、高等教育给予帮助。
明示途径核对
-/
def check_d1d6580b7926_20 : Rule := ⟨"本市各级人民政府、教育部门、学校", .means, "通过", "发放助学金、给予生活补助、减免相关费用、安排勤工助学等方式", "对家庭经济困难的适龄女性接受义务教育、高中阶段教育、高等教育给予帮助"⟩
theorem rule_d1d6580b7926_20 (e : Evidence) :
    review check_d1d6580b7926_20 e = .met ↔ fulfilled check_d1d6580b7926_20 e :=
  met_iff check_d1d6580b7926_20 e
example : tests check_d1d6580b7926_20 =
    [.pending, .met, .pending, .pending, .omitted, .pending, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《苏州市妇女权益保障条例》
https://flk.npc.gov.cn/detail?id=ff80808174a08f0e0174a0ca8d500150
原文节选
第三十一条（节选）　国家机关、企业、学校等单位应当采取合理的预防、受理投诉、调查处置等措施，防止和制止利用职权、从属关系等实施性骚扰。
明示途径核对
-/
def check_d1d6580b7926_31 : Rule := ⟨"国家机关、企业、学校等单位", .means, "采取", "合理的预防、受理投诉、调查处置等措施", "防止和制止利用职权、从属关系等实施性骚扰"⟩
theorem rule_d1d6580b7926_31 (e : Evidence) :
    review check_d1d6580b7926_31 e = .met ↔ fulfilled check_d1d6580b7926_31 e :=
  met_iff check_d1d6580b7926_31 e
example : tests check_d1d6580b7926_31 =
    [.pending, .met, .pending, .pending, .omitted, .pending, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《苏州市妇女权益保障条例》
https://flk.npc.gov.cn/detail?id=ff80808174a08f0e0174a0ca8d500150
原文节选
第三十二条（节选）　公共汽车、轨道交通等公共场所管理单位应当采取措施加强对女性的保护，
明示途径核对
-/
def check_d1d6580b7926_32 : Rule := ⟨"公共汽车、轨道交通等公共场所管理单位", .means, "采取", "措施", "加强对女性的保护"⟩
theorem rule_d1d6580b7926_32 (e : Evidence) :
    review check_d1d6580b7926_32 e = .met ↔ fulfilled check_d1d6580b7926_32 e :=
  met_iff check_d1d6580b7926_32 e
example : tests check_d1d6580b7926_32 =
    [.pending, .met, .pending, .pending, .omitted, .pending, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《苏州市市政设施管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161283def357d6d
原文节选
第十二条（节选）　公交场站、供水、排水、燃气、热力、电力、通信、交通安全、消防、广告等依附于城市道路的各种设施的建设计划，应当与城市道路发展规划和年度建设计划相协调，
协调关系核对
-/
def check_8cac99031325_12 : Rule := ⟨"公交场站、供水、排水、燃气、热力、电力、通信、交通安全、消防、广告等依附于城市道路的各种设施的建设计划，", .relation, "与", "城市道路发展规划和年度建设计划", "相协调"⟩
theorem rule_8cac99031325_12 (e : Evidence) :
    review check_8cac99031325_12 e = .met ↔ fulfilled check_8cac99031325_12 e :=
  met_iff check_8cac99031325_12 e
example : tests check_8cac99031325_12 =
    [.pending, .pending, .pending, .met, .met, .met, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《苏州市旅游条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb65c68cfd0167dfc281ab433b
原文节选
第十条（节选）　市、县级市（区）人民政府应当根据旅游业发展需要安排财政资金，
遵照依据核对
-/
def check_9154d71e5356_10 : Rule := ⟨"市、县级市（区）人民政府", .source, "根据", "旅游业发展需要", "安排财政资金"⟩
theorem rule_9154d71e5356_10 (e : Evidence) :
    review check_9154d71e5356_10 e = .met ↔ fulfilled check_9154d71e5356_10 e :=
  met_iff check_9154d71e5356_10 e
example : tests check_9154d71e5356_10 =
    [.met, .pending, .pending, .pending, .omitted, .pending, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《苏州市生活垃圾分类管理条例》
https://flk.npc.gov.cn/detail?id=ff80818182ee3ce70182f186651205b6
原文节选
第四十条（节选）　市、县级市（区）人民政府及其有关部门应当通过投资补助、特许经营、购买服务等方式，鼓励和支持各类市场主体参与生活垃圾源头减量和分类投放、收集、运输、处置以及资源化利用等工作。
明示途径核对
-/
def check_bf401be61809_40 : Rule := ⟨"市、县级市（区）人民政府及其有关部门", .means, "通过", "投资补助、特许经营、购买服务等方式", "鼓励和支持各类市场主体参与生活垃圾源头减量和分类投放、收集、运输、处置以及资源化利用等工作"⟩
theorem rule_bf401be61809_40 (e : Evidence) :
    review check_bf401be61809_40 e = .met ↔ fulfilled check_bf401be61809_40 e :=
  met_iff check_bf401be61809_40 e
example : tests check_bf401be61809_40 =
    [.pending, .met, .pending, .pending, .omitted, .pending, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《苏州市电梯安全条例》
https://flk.npc.gov.cn/detail?id=ff8081817cbae136017cc618642139e0
原文节选
第七条（节选）　电梯生产、使用、维护保养等单位和检验、检测机构应当采用大数据、物联网等信息技术和科学管理手段，提高电梯安全性能和管理水平，
明示途径核对
-/
def check_e4260a4354b5_7 : Rule := ⟨"电梯生产、使用、维护保养等单位和检验、检测机构", .means, "采用", "大数据、物联网等信息技术和科学管理手段", "提高电梯安全性能和管理水平"⟩
theorem rule_e4260a4354b5_7 (e : Evidence) :
    review check_e4260a4354b5_7 e = .met ↔ fulfilled check_e4260a4354b5_7 e :=
  met_iff check_e4260a4354b5_7 e
example : tests check_e4260a4354b5_7 =
    [.pending, .met, .pending, .pending, .omitted, .pending, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《苏州市科技创新促进条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601967bd5cdcd1ca7
原文节选
第三十条（节选）　市、县级市（区）人民政府应当通过财政性资金资助、依法落实税收优惠政策等多种方式，支持企业加强原始创新，
明示途径核对
-/
def check_89dce6e46fe9_30 : Rule := ⟨"市、县级市（区）人民政府", .means, "通过", "财政性资金资助、依法落实税收优惠政策等多种方式", "支持企业加强原始创新"⟩
theorem rule_89dce6e46fe9_30 (e : Evidence) :
    review check_89dce6e46fe9_30 e = .met ↔ fulfilled check_89dce6e46fe9_30 e :=
  met_iff check_89dce6e46fe9_30 e
example : tests check_89dce6e46fe9_30 =
    [.pending, .met, .pending, .pending, .omitted, .pending, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《苏州市科技创新促进条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601967bd5cdcd1ca7
原文节选
第三十六条（节选）　高等学校、科研机构应当根据本市发展战略需要和人才需求，培养具有社会责任感、创新精神和实践能力的高水平科技人才。
遵照依据核对
-/
def check_89dce6e46fe9_36 : Rule := ⟨"高等学校、科研机构", .source, "根据", "本市发展战略需要和人才需求", "培养具有社会责任感、创新精神和实践能力的高水平科技人才"⟩
theorem rule_89dce6e46fe9_36 (e : Evidence) :
    review check_89dce6e46fe9_36 e = .met ↔ fulfilled check_89dce6e46fe9_36 e :=
  met_iff check_89dce6e46fe9_36 e
example : tests check_89dce6e46fe9_36 =
    [.met, .pending, .pending, .pending, .omitted, .pending, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

end LocalLaw.Supplement

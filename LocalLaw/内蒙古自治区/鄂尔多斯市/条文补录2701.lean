import LocalLaw.Benchmarks

/- 对照原文核对依据、途径、需结合的情形或两端的特定关系。所引对象及行为均保留其内部限定。
主体、条件、时点、例外和完整含义依赖全文及外部事实，其他分句另核。
关系型要求核对原文指明的衔接、协调等关系。其他类型还核对是否采取了相应行动。
依据版本、比较对象或判断标准不明确时保留待核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Benchmarks

/- 《鄂尔多斯市中小学校幼儿园规划建设条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72d6e019a289f1d816be3
原文节选
第五条（节选）　中小学校、幼儿园布局专项规划应当根据国民经济和社会发展规划、城镇国土空间总体规划、教育事业发展规划，综合考虑城市功能区分布、人口居住状况、学龄人口变化趋势、交通状况、现有教育资源和城镇化进程等因素科学编制。
遵照依据核对
-/
def check_b76a7efce8a9_5 : Rule := ⟨"中小学校、幼儿园布局专项规划", .source, "根据", "国民经济和社会发展规划、城镇国土空间总体规划、教育事业发展规划", "综合考虑城市功能区分布、人口居住状况、学龄人口变化趋势、交通状况、现有教育资源和城镇化进程等因素科学编制"⟩
theorem rule_b76a7efce8a9_5 (e : Evidence) :
    review check_b76a7efce8a9_5 e = .met ↔ fulfilled check_b76a7efce8a9_5 e :=
  met_iff check_b76a7efce8a9_5 e
example : tests check_b76a7efce8a9_5 =
    [.met, .pending, .pending, .pending, .omitted, .pending, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《鄂尔多斯市中小学校幼儿园规划建设条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72d6e019a289f1d816be3
原文节选
第十条（节选）　旧城区改造、新城区开发、居住区建设、易地搬迁应当按照标准规划建设中小学校、幼儿园。
遵照依据核对
-/
def check_b76a7efce8a9_10 : Rule := ⟨"旧城区改造、新城区开发、居住区建设、易地搬迁", .source, "按照", "标准规划", "建设中小学校、幼儿园"⟩
theorem rule_b76a7efce8a9_10 (e : Evidence) :
    review check_b76a7efce8a9_10 e = .met ↔ fulfilled check_b76a7efce8a9_10 e :=
  met_iff check_b76a7efce8a9_10 e
example : tests check_b76a7efce8a9_10 =
    [.met, .pending, .pending, .pending, .omitted, .pending, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《鄂尔多斯市中小学校幼儿园规划建设条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72d6e019a289f1d816be3
原文节选
第十五条（节选）　市、旗区人民政府应当根据城镇国土空间详细规划和中小学校、幼儿园布局专项规划，有计划地建设中小学校、幼儿园，
遵照依据核对
-/
def check_b76a7efce8a9_15 : Rule := ⟨"市、旗区人民政府", .source, "根据", "城镇国土空间详细规划和中小学校、幼儿园布局专项规划", "有计划地建设中小学校、幼儿园"⟩
theorem rule_b76a7efce8a9_15 (e : Evidence) :
    review check_b76a7efce8a9_15 e = .met ↔ fulfilled check_b76a7efce8a9_15 e :=
  met_iff check_b76a7efce8a9_15 e
example : tests check_b76a7efce8a9_15 =
    [.met, .pending, .pending, .pending, .omitted, .pending, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《鄂尔多斯市停车场建设管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0194009522040333
原文节选
第十四条（节选）　市、旗区人民政府自然资源、住房和城乡建设等有关部门应当按照鼓励建设的原则，简化审批程序，
遵照依据核对
-/
def check_445459cded0a_14 : Rule := ⟨"市、旗区人民政府自然资源、住房和城乡建设等有关部门", .source, "按照", "鼓励建设的原则", "简化审批程序"⟩
theorem rule_445459cded0a_14 (e : Evidence) :
    review check_445459cded0a_14 e = .met ↔ fulfilled check_445459cded0a_14 e :=
  met_iff check_445459cded0a_14 e
example : tests check_445459cded0a_14 =
    [.met, .pending, .pending, .pending, .omitted, .pending, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《鄂尔多斯市养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff80818188c8adb8018923c6d9c927df
原文节选
第六条（节选）　市、旗区人民政府及其相关部门应当通过多种形式开展依法养犬、文明养犬宣传教育活动。
明示途径核对
-/
def check_aa6199ec458d_6 : Rule := ⟨"市、旗区人民政府及其相关部门", .means, "通过", "多种形式", "开展依法养犬、文明养犬宣传教育活动"⟩
theorem rule_aa6199ec458d_6 (e : Evidence) :
    review check_aa6199ec458d_6 e = .met ↔ fulfilled check_aa6199ec458d_6 e :=
  met_iff check_aa6199ec458d_6 e
example : tests check_aa6199ec458d_6 =
    [.pending, .met, .pending, .pending, .omitted, .pending, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《鄂尔多斯市农村牧区人居环境治理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a05722454f47b3
原文节选
第九条（节选）　编制规划、制定计划应当与农村牧区经济社会发展相协调，
协调关系核对
-/
def check_1a31f5ffe9b1_9 : Rule := ⟨"编制规划、制定计划", .relation, "与", "农村牧区经济社会发展", "相协调"⟩
theorem rule_1a31f5ffe9b1_9 (e : Evidence) :
    review check_1a31f5ffe9b1_9 e = .met ↔ fulfilled check_1a31f5ffe9b1_9 e :=
  met_iff check_1a31f5ffe9b1_9 e
example : tests check_1a31f5ffe9b1_9 =
    [.pending, .pending, .pending, .met, .met, .met, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《鄂尔多斯市大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a05722a4b93a4f
原文节选
第十八条（节选）　实行排污许可重点管理的企业事业单位和其他生产经营者，应当按照国家有关规定安装、使用、维护大气污染物排放自动监测设备，
遵照依据核对
-/
def check_b092dfed780c_18 : Rule := ⟨"实行排污许可重点管理的企业事业单位和其他生产经营者，", .source, "按照", "国家有关规定", "安装、使用、维护大气污染物排放自动监测设备"⟩
theorem rule_b092dfed780c_18 (e : Evidence) :
    review check_b092dfed780c_18 e = .met ↔ fulfilled check_b092dfed780c_18 e :=
  met_iff check_b092dfed780c_18 e
example : tests check_b092dfed780c_18 =
    [.met, .pending, .pending, .pending, .omitted, .pending, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《鄂尔多斯市大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a05722a4b93a4f
原文节选
第二十六条（节选）　进矿道路、厂区道路和工业广场应当采取清扫、洒水等措施，有效防止扬尘污染。
明示途径核对
-/
def check_b092dfed780c_26 : Rule := ⟨"进矿道路、厂区道路和工业广场", .means, "采取", "清扫、洒水等措施", "有效防止扬尘污染"⟩
theorem rule_b092dfed780c_26 (e : Evidence) :
    review check_b092dfed780c_26 e = .met ↔ fulfilled check_b092dfed780c_26 e :=
  met_iff check_b092dfed780c_26 e
example : tests check_b092dfed780c_26 =
    [.pending, .met, .pending, .pending, .omitted, .pending, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《鄂尔多斯市大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a05722a4b93a4f
原文节选
第三十七条（节选）　加油加气站、储油储气库、油罐车和气罐车等，应当按照国家和自治区有关规定安装油气回收装置并保持正常使用。
遵照依据核对
-/
def check_b092dfed780c_37 : Rule := ⟨"加油加气站、储油储气库、油罐车和气罐车等，", .source, "按照", "国家和自治区有关规定", "安装油气回收装置并保持正常使用"⟩
theorem rule_b092dfed780c_37 (e : Evidence) :
    review check_b092dfed780c_37 e = .met ↔ fulfilled check_b092dfed780c_37 e :=
  met_iff check_b092dfed780c_37 e
example : tests check_b092dfed780c_37 =
    [.met, .pending, .pending, .pending, .omitted, .pending, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《鄂尔多斯市库布其沙漠毛乌素沙地治理条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b44c019ed98f10ac4f26
原文节选
第十二条（节选）　市、旗区人民政府应当按照国家有关规定，科学布局库布其沙漠光伏治沙产业，
遵照依据核对
-/
def check_d1405020d9d6_12 : Rule := ⟨"市、旗区人民政府", .source, "按照", "国家有关规定", "科学布局库布其沙漠光伏治沙产业"⟩
theorem rule_d1405020d9d6_12 (e : Evidence) :
    review check_d1405020d9d6_12 e = .met ↔ fulfilled check_d1405020d9d6_12 e :=
  met_iff check_d1405020d9d6_12 e
example : tests check_d1405020d9d6_12 =
    [.met, .pending, .pending, .pending, .omitted, .pending, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《鄂尔多斯市库布其沙漠毛乌素沙地治理条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b44c019ed98f10ac4f26
原文节选
第十四条（节选）　市、旗区人民政府应当按照国家和自治区有关规定，充分利用分凌水、疏干水等水源进行治沙活动，
遵照依据核对
-/
def check_d1405020d9d6_14 : Rule := ⟨"市、旗区人民政府", .source, "按照", "国家和自治区有关规定", "充分利用分凌水、疏干水等水源进行治沙活动"⟩
theorem rule_d1405020d9d6_14 (e : Evidence) :
    review check_d1405020d9d6_14 e = .met ↔ fulfilled check_d1405020d9d6_14 e :=
  met_iff check_d1405020d9d6_14 e
example : tests check_d1405020d9d6_14 =
    [.met, .pending, .pending, .pending, .omitted, .pending, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《鄂尔多斯市库布其沙漠毛乌素沙地治理条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b44c019ed98f10ac4f26
原文节选
第二十五条（节选）　市、旗区人民政府应当根据库布其沙漠毛乌素沙地生态环境承载能力和旅游资源特点，合理开发集沙漠治理、教育科研、休闲旅游、体育赛事于一体的生态旅游项目，
遵照依据核对
-/
def check_d1405020d9d6_25 : Rule := ⟨"市、旗区人民政府", .source, "根据", "库布其沙漠毛乌素沙地生态环境承载能力和旅游资源特点", "合理开发集沙漠治理、教育科研、休闲旅游、体育赛事于一体的生态旅游项目"⟩
theorem rule_d1405020d9d6_25 (e : Evidence) :
    review check_d1405020d9d6_25 e = .met ↔ fulfilled check_d1405020d9d6_25 e :=
  met_iff check_d1405020d9d6_25 e
example : tests check_d1405020d9d6_25 =
    [.met, .pending, .pending, .pending, .omitted, .pending, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《鄂尔多斯市智能网联汽车发展促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd63e019b495526357047
原文节选
第六条（节选）　市、旗区人民政府及其有关部门应当按照鼓励创新发展、确保质量安全的原则，对智能网联汽车领域的新技术、新产品、新业态、新模式实行包容审慎监管。
遵照依据核对
-/
def check_f34818534d4b_6 : Rule := ⟨"市、旗区人民政府及其有关部门", .source, "按照", "鼓励创新发展、确保质量安全的原则", "对智能网联汽车领域的新技术、新产品、新业态、新模式实行包容审慎监管"⟩
theorem rule_f34818534d4b_6 (e : Evidence) :
    review check_f34818534d4b_6 e = .met ↔ fulfilled check_f34818534d4b_6 e :=
  met_iff check_f34818534d4b_6 e
example : tests check_f34818534d4b_6 =
    [.met, .pending, .pending, .pending, .omitted, .pending, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《鄂尔多斯市智能网联汽车发展促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd63e019b495526357047
原文节选
第四十五条（节选）　智能网联汽车以及功能型无人车的应用主体，应当按照国家和自治区有关规定将交通事故情况报告至工业和信息化等有关主管部门。
遵照依据核对
-/
def check_f34818534d4b_45 : Rule := ⟨"智能网联汽车以及功能型无人车的应用主体，", .source, "按照", "国家和自治区有关规定将交通事故情况", "报告至工业和信息化等有关主管部门"⟩
theorem rule_f34818534d4b_45 (e : Evidence) :
    review check_f34818534d4b_45 e = .met ↔ fulfilled check_f34818534d4b_45 e :=
  met_iff check_f34818534d4b_45 e
example : tests check_f34818534d4b_45 =
    [.met, .pending, .pending, .pending, .omitted, .pending, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《鄂尔多斯市民营经济促进条例》
https://flk.npc.gov.cn/detail?id=ff8081817c92df1f017ca1cdc2737bea
原文节选
第二十四条（节选）　市、旗区人民政府及其有关部门应当采取多种方式，促进民营经济组织健康发展和民营企业家健康成长，
明示途径核对
-/
def check_031a5ec38e46_24 : Rule := ⟨"市、旗区人民政府及其有关部门", .means, "采取", "多种方式", "促进民营经济组织健康发展和民营企业家健康成长"⟩
theorem rule_031a5ec38e46_24 (e : Evidence) :
    review check_031a5ec38e46_24 e = .met ↔ fulfilled check_031a5ec38e46_24 e :=
  met_iff check_031a5ec38e46_24 e
example : tests check_031a5ec38e46_24 =
    [.pending, .met, .pending, .pending, .omitted, .pending, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《鄂尔多斯市生态环境保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a05721d74947aa
原文节选
第十四条（节选）　生态环境分区管控方案应当与国土空间规划相衔接。
衔接关系核对
-/
def check_acf0f3999ed2_14 : Rule := ⟨"生态环境分区管控方案", .relation, "与", "国土空间规划", "相衔接"⟩
theorem rule_acf0f3999ed2_14 (e : Evidence) :
    review check_acf0f3999ed2_14 e = .met ↔ fulfilled check_acf0f3999ed2_14 e :=
  met_iff check_acf0f3999ed2_14 e
example : tests check_acf0f3999ed2_14 =
    [.pending, .pending, .pending, .met, .met, .met, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《鄂尔多斯市生态环境保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a05721d74947aa
原文节选
第十五条（节选）　实行排污许可重点管理的企业事业单位和其他生产经营者，应当按照国家规定安装、使用、维护污染物排放自动监测设备，
遵照依据核对
-/
def check_acf0f3999ed2_15 : Rule := ⟨"实行排污许可重点管理的企业事业单位和其他生产经营者，", .source, "按照", "国家规定", "安装、使用、维护污染物排放自动监测设备"⟩
theorem rule_acf0f3999ed2_15 (e : Evidence) :
    review check_acf0f3999ed2_15 e = .met ↔ fulfilled check_acf0f3999ed2_15 e :=
  met_iff check_acf0f3999ed2_15 e
example : tests check_acf0f3999ed2_15 =
    [.met, .pending, .pending, .pending, .omitted, .pending, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《鄂尔多斯市生态环境保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a05721d74947aa
原文节选
第二十五条（节选）　石油、天然气开发单位应当采取隔音、减震、除味等措施，防止环境污染。
明示途径核对
-/
def check_acf0f3999ed2_25 : Rule := ⟨"石油、天然气开发单位", .means, "采取", "隔音、减震、除味等措施", "防止环境污染"⟩
theorem rule_acf0f3999ed2_25 (e : Evidence) :
    review check_acf0f3999ed2_25 e = .met ↔ fulfilled check_acf0f3999ed2_25 e :=
  met_iff check_acf0f3999ed2_25 e
example : tests check_acf0f3999ed2_25 =
    [.pending, .met, .pending, .pending, .omitted, .pending, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《鄂尔多斯市生态环境保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a05721d74947aa
原文节选
第三十二条（节选）　市、旗区人民政府应当根据上级人民政府批准的水污染物排放总量控制指标，制定实施本行政区域内的水污染物排放总量控制实施方案。
遵照依据核对
-/
def check_acf0f3999ed2_32 : Rule := ⟨"市、旗区人民政府", .source, "根据", "上级人民政府批准的水污染物排放总量控制指标", "制定实施本行政区域内的水污染物排放总量控制实施方案"⟩
theorem rule_acf0f3999ed2_32 (e : Evidence) :
    review check_acf0f3999ed2_32 e = .met ↔ fulfilled check_acf0f3999ed2_32 e :=
  met_iff check_acf0f3999ed2_32 e
example : tests check_acf0f3999ed2_32 =
    [.met, .pending, .pending, .pending, .omitted, .pending, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《鄂尔多斯市绿色矿山建设管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a05723a07347cc
原文节选
第八条（节选）　矿产资源开发应当与生态环境保护、资源保护、城乡建设相协调，
协调关系核对
-/
def check_4a2dd4f781f3_8 : Rule := ⟨"矿产资源开发", .relation, "与", "生态环境保护、资源保护、城乡建设", "相协调"⟩
theorem rule_4a2dd4f781f3_8 (e : Evidence) :
    review check_4a2dd4f781f3_8 e = .met ↔ fulfilled check_4a2dd4f781f3_8 e :=
  met_iff check_4a2dd4f781f3_8 e
example : tests check_4a2dd4f781f3_8 =
    [.pending, .pending, .pending, .met, .met, .met, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《鄂尔多斯市绿色矿山建设管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a05723a07347cc
原文节选
第二十三条（节选）　开采矿产资源前，采矿权人应当依照法律、法规和国务院自然资源主管部门的规定以及矿业权出让合同编制矿区生态修复方案，随开采方案报原矿业权出让部门批准。
遵照依据核对
-/
def check_4a2dd4f781f3_23 : Rule := ⟨"开采矿产资源前，采矿权人", .source, "依照", "法律、法规和国务院自然资源主管部门的规定以及矿业权出让合同编制矿区生态修复方案", "随开采方案报原矿业权出让部门批准"⟩
theorem rule_4a2dd4f781f3_23 (e : Evidence) :
    review check_4a2dd4f781f3_23 e = .met ↔ fulfilled check_4a2dd4f781f3_23 e :=
  met_iff check_4a2dd4f781f3_23 e
example : tests check_4a2dd4f781f3_23 =
    [.met, .pending, .pending, .pending, .omitted, .pending, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《鄂尔多斯市绿色矿山建设管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a05723a07347cc
原文节选
第三十五条（节选）　市、旗区人民政府应当根据国家和自治区绿色矿山建设规划的要求，编制市、旗区绿色矿山建设规划。
遵照依据核对
-/
def check_4a2dd4f781f3_35 : Rule := ⟨"市、旗区人民政府", .source, "根据", "国家和自治区绿色矿山建设规划的要求", "编制市、旗区绿色矿山建设规划"⟩
theorem rule_4a2dd4f781f3_35 (e : Evidence) :
    review check_4a2dd4f781f3_35 e = .met ↔ fulfilled check_4a2dd4f781f3_35 e :=
  met_iff check_4a2dd4f781f3_35 e
example : tests check_4a2dd4f781f3_35 =
    [.met, .pending, .pending, .pending, .omitted, .pending, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《鄂尔多斯市集中式饮用水水源保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a057231cbf7cfb
原文节选
第二十一条（节选）　煤炭、石油、天然气等矿产资源勘查、开采应当采取有效预防措施，防止地下水污染；
明示途径核对
-/
def check_97982fe04933_21 : Rule := ⟨"煤炭、石油、天然气等矿产资源勘查、开采", .means, "采取", "有效预防措施", "防止地下水污染"⟩
theorem rule_97982fe04933_21 (e : Evidence) :
    review check_97982fe04933_21 e = .met ↔ fulfilled check_97982fe04933_21 e :=
  met_iff check_97982fe04933_21 e
example : tests check_97982fe04933_21 =
    [.pending, .met, .pending, .pending, .omitted, .pending, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

end LocalLaw.Supplement

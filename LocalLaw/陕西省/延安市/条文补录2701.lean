import LocalLaw.Benchmarks

/- 对照原文核对依据、途径、需结合的情形或两端的特定关系。所引对象及行为均保留其内部限定。
主体、条件、时点、例外和完整含义依赖全文及外部事实，其他分句另核。
关系型要求核对原文指明的衔接、协调等关系。其他类型还核对是否采取了相应行动。
依据版本、比较对象或判断标准不明确时保留待核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Benchmarks

/- 《延安市地方立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0931019348b2f7c77c10
原文节选
第六十六条（节选）　市人民政府年度立法计划中的地方性法规项目应当与市人民代表大会常务委员会的立法规划、年度立法计划相衔接。
衔接关系核对
-/
def check_eda75d09a9c1_66 : Rule := ⟨"市人民政府年度立法计划中的地方性法规项目", .relation, "与", "市人民代表大会常务委员会的立法规划、年度立法计划", "相衔接"⟩
theorem rule_eda75d09a9c1_66 (e : Evidence) :
    review check_eda75d09a9c1_66 e = .met ↔ fulfilled check_eda75d09a9c1_66 e :=
  met_iff check_eda75d09a9c1_66 e
example : tests check_eda75d09a9c1_66 =
    [.pending, .pending, .pending, .met, .met, .met, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《延安市地方立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0931019348b2f7c77c10
原文节选
第七十六条（节选）　法制委员会、有关的委员会、常务委员会法制工作委员会应当按照规定要求，将审查情况向提出审查建议的国家机关、社会团体、企事业组织以及公民反馈，
遵照依据核对
-/
def check_eda75d09a9c1_76 : Rule := ⟨"法制委员会、有关的委员会、常务委员会法制工作委员会", .source, "按照", "规定要求", "将审查情况向提出审查建议的国家机关、社会团体、企事业组织以及公民反馈"⟩
theorem rule_eda75d09a9c1_76 (e : Evidence) :
    review check_eda75d09a9c1_76 e = .met ↔ fulfilled check_eda75d09a9c1_76 e :=
  met_iff check_eda75d09a9c1_76 e
example : tests check_eda75d09a9c1_76 =
    [.met, .pending, .pending, .pending, .omitted, .pending, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《延安市城市市容市貌管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819fad31e2019fd67114ea38de
原文节选
第十三条（节选）　在建（构）筑物上设置建（构）筑物名称、单位名称以及其他文字、图案、色彩、风格应当与建筑主体相协调。
协调关系核对
-/
def check_acb4bdf41d93_13 : Rule := ⟨"在建（构）筑物上设置建（构）筑物名称、单位名称以及其他文字、图案、色彩、风格", .relation, "与", "建筑主体", "相协调"⟩
theorem rule_acb4bdf41d93_13 (e : Evidence) :
    review check_acb4bdf41d93_13 e = .met ↔ fulfilled check_acb4bdf41d93_13 e :=
  met_iff check_acb4bdf41d93_13 e
example : tests check_acb4bdf41d93_13 =
    [.pending, .pending, .pending, .met, .met, .met, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《延安市城市市容市貌管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819fad31e2019fd67114ea38de
原文节选
第二十九条（节选）　城市景观照明专项规划，应当按照城市总体规划确定的城市功能分区，
遵照依据核对
-/
def check_acb4bdf41d93_29 : Rule := ⟨"城市景观照明专项规划，", .source, "按照", "城市总体规划", "确定的城市功能分区"⟩
theorem rule_acb4bdf41d93_29 (e : Evidence) :
    review check_acb4bdf41d93_29 e = .met ↔ fulfilled check_acb4bdf41d93_29 e :=
  met_iff check_acb4bdf41d93_29 e
example : tests check_acb4bdf41d93_29 =
    [.met, .pending, .pending, .pending, .omitted, .pending, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《延安市城市市容市貌管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819fad31e2019fd67114ea38de
原文节选
第六十二条（节选）　已经分类投放的生活垃圾，应当按照规定分类收集、分类运输、分类处理。
遵照依据核对
-/
def check_acb4bdf41d93_62 : Rule := ⟨"已经分类投放的生活垃圾，", .source, "按照", "规定分类", "收集、分类运输、分类处理"⟩
theorem rule_acb4bdf41d93_62 (e : Evidence) :
    review check_acb4bdf41d93_62 e = .met ↔ fulfilled check_acb4bdf41d93_62 e :=
  met_iff check_acb4bdf41d93_62 e
example : tests check_acb4bdf41d93_62 =
    [.met, .pending, .pending, .pending, .omitted, .pending, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《延安市大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819fad31e2019fd670eb9138db
原文节选
第二十六条（节选）　市、县（市、区）人民政府应当按照国土空间规划和环境保护要求，合理规划工业园区布局，
遵照依据核对
-/
def check_9baf11b4df71_26 : Rule := ⟨"市、县（市、区）人民政府", .source, "按照", "国土空间规划和环境保护要求", "合理规划工业园区布局"⟩
theorem rule_9baf11b4df71_26 (e : Evidence) :
    review check_9baf11b4df71_26 e = .met ↔ fulfilled check_9baf11b4df71_26 e :=
  met_iff check_9baf11b4df71_26 e
example : tests check_9baf11b4df71_26 =
    [.met, .pending, .pending, .pending, .omitted, .pending, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《延安市大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819fad31e2019fd670eb9138db
原文节选
第二十七条（节选）　燃煤锅炉、钢铁、火电、有色金属、建材、石油和化工等行业执行大气污染物特别排放限值，现有企业未达到要求的，应当根据超标情况制定限期治理措施，
遵照依据核对
-/
def check_9baf11b4df71_27 : Rule := ⟨"燃煤锅炉、钢铁、火电、有色金属、建材、石油和化工等行业执行大气污染物特别排放限值，现有企业未达到要求的，", .source, "根据", "超标情况", "制定限期治理措施"⟩
theorem rule_9baf11b4df71_27 (e : Evidence) :
    review check_9baf11b4df71_27 e = .met ↔ fulfilled check_9baf11b4df71_27 e :=
  met_iff check_9baf11b4df71_27 e
example : tests check_9baf11b4df71_27 =
    [.met, .pending, .pending, .pending, .omitted, .pending, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《延安市大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819fad31e2019fd670eb9138db
原文节选
第三十二条（节选）　储油库、加油站、油罐车、铁路罐车等，应当按照国家有关规定安装油气回收装置并保持正常使用。
遵照依据核对
-/
def check_9baf11b4df71_32 : Rule := ⟨"储油库、加油站、油罐车、铁路罐车等，", .source, "按照", "国家有关规定", "安装油气回收装置并保持正常使用"⟩
theorem rule_9baf11b4df71_32 (e : Evidence) :
    review check_9baf11b4df71_32 e = .met ↔ fulfilled check_9baf11b4df71_32 e :=
  met_iff check_9baf11b4df71_32 e
example : tests check_9baf11b4df71_32 =
    [.met, .pending, .pending, .pending, .omitted, .pending, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《延安市实施《陕西省延安革命旧址保护条例》办法》
https://flk.npc.gov.cn/detail?id=ff808081752b7d4301760984b8263b7b
原文节选
第十一条（节选）　新闻媒体应当采取多种形式，开展革命旧址保护法律法规、政策和知识的宣传，
明示途径核对
-/
def check_424ec1f04578_11 : Rule := ⟨"新闻媒体", .means, "采取", "多种形式", "开展革命旧址保护法律法规、政策和知识的宣传"⟩
theorem rule_424ec1f04578_11 (e : Evidence) :
    review check_424ec1f04578_11 e = .met ↔ fulfilled check_424ec1f04578_11 e :=
  met_iff check_424ec1f04578_11 e
example : tests check_424ec1f04578_11 =
    [.pending, .met, .pending, .pending, .omitted, .pending, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《延安市实施《陕西省延安革命旧址保护条例》办法》
https://flk.npc.gov.cn/detail?id=ff808081752b7d4301760984b8263b7b
原文节选
第四十条（节选）　教育培训、旅游、文物等主管部门应当按照国家有关规定，将有关违法信息记入社会诚信档案，
遵照依据核对
-/
def check_424ec1f04578_40 : Rule := ⟨"教育培训、旅游、文物等主管部门", .source, "按照", "国家有关规定", "将有关违法信息记入社会诚信档案"⟩
theorem rule_424ec1f04578_40 (e : Evidence) :
    review check_424ec1f04578_40 e = .met ↔ fulfilled check_424ec1f04578_40 e :=
  met_iff check_424ec1f04578_40 e
example : tests check_424ec1f04578_40 =
    [.met, .pending, .pending, .pending, .omitted, .pending, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《延安市延河流域水污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819fad3f6e019fd6714bc5357d
原文节选
第十六条（节选）　市、县（区）人民政府应当根据生态环境功能需要，因地制宜建设人工湿地、水源涵养林、护岸林、沿河植被缓冲带和隔离带等生态环境治理与保护工程，
遵照依据核对
-/
def check_58458c5574c3_16 : Rule := ⟨"市、县（区）人民政府", .source, "根据", "生态环境功能需要", "因地制宜建设人工湿地、水源涵养林、护岸林、沿河植被缓冲带和隔离带等生态环境治理与保护工程"⟩
theorem rule_58458c5574c3_16 (e : Evidence) :
    review check_58458c5574c3_16 e = .met ↔ fulfilled check_58458c5574c3_16 e :=
  met_iff check_58458c5574c3_16 e
example : tests check_58458c5574c3_16 =
    [.met, .pending, .pending, .pending, .omitted, .pending, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《延安市延河流域水污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819fad3f6e019fd6714bc5357d
原文节选
第二十条（节选）　实行排污许可重点管理的企业事业单位和其他生产经营者，应当按照国家规定安装、使用、维护污染物排放自动监测设备，
遵照依据核对
-/
def check_58458c5574c3_20 : Rule := ⟨"实行排污许可重点管理的企业事业单位和其他生产经营者，", .source, "按照", "国家规定", "安装、使用、维护污染物排放自动监测设备"⟩
theorem rule_58458c5574c3_20 (e : Evidence) :
    review check_58458c5574c3_20 e = .met ↔ fulfilled check_58458c5574c3_20 e :=
  met_iff check_58458c5574c3_20 e
example : tests check_58458c5574c3_20 =
    [.met, .pending, .pending, .pending, .omitted, .pending, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《延安市非物质文化遗产条例》
https://flk.npc.gov.cn/detail?id=ff8081817fa7f2c0017faa0837be05be
原文节选
第三十七条（节选）　市、县（市、区）人民代表大会及其常务委员会应当采取听取工作报告、调查研究、代表视察、执法检查、专题询问、质询和特定问题调查等形式，对非物质文化遗产保护工作进行监督。
明示途径核对
-/
def check_1a8d9de1585a_37 : Rule := ⟨"市、县（市、区）人民代表大会及其常务委员会", .means, "采取", "听取工作报告、调查研究、代表视察、执法检查、专题询问、质询和特定问题调查等形式", "对非物质文化遗产保护工作进行监督"⟩
theorem rule_1a8d9de1585a_37 (e : Evidence) :
    review check_1a8d9de1585a_37 e = .met ↔ fulfilled check_1a8d9de1585a_37 e :=
  met_iff check_1a8d9de1585a_37 e
example : tests check_1a8d9de1585a_37 =
    [.pending, .met, .pending, .pending, .omitted, .pending, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

end LocalLaw.Supplement

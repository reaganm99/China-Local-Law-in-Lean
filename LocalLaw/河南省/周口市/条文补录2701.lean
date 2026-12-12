import LocalLaw.Benchmarks

/- 对照原文核对依据、途径、需结合的情形或两端的特定关系。所引对象及行为均保留其内部限定。
主体、条件、时点、例外和完整含义依赖全文及外部事实，其他分句另核。
关系型要求核对原文指明的衔接、协调等关系。其他类型还核对是否采取了相应行动。
依据版本、比较对象或判断标准不明确时保留待核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Benchmarks

/- 《周口市城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a06f7964c347d7
原文节选
第三十八条（节选）　从事生活垃圾经营性清扫、收集、运输、处置的环境卫生专业服务单位，应当按照国家有关规定，取得生活垃圾经营性清扫、收集、运输、处置服务许可证。
遵照依据核对
-/
def check_36b59f62c8a6_38 : Rule := ⟨"从事生活垃圾经营性清扫、收集、运输、处置的环境卫生专业服务单位，", .source, "按照", "国家有关规定", "取得生活垃圾经营性清扫、收集、运输、处置服务许可证"⟩
theorem rule_36b59f62c8a6_38 (e : Evidence) :
    review check_36b59f62c8a6_38 e = .met ↔ fulfilled check_36b59f62c8a6_38 e :=
  met_iff check_36b59f62c8a6_38 e
example : tests check_36b59f62c8a6_38 =
    [.met, .pending, .pending, .pending, .omitted, .pending, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《周口市大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a06f721bad47a0
原文节选
第十七条（节选）　市、县（市、区）人民政府应当按照集约、集聚、环保的要求，科学合理规划工业布局，
遵照依据核对
-/
def check_d287388a737c_17 : Rule := ⟨"市、县（市、区）人民政府", .source, "按照", "集约、集聚、环保的要求", "科学合理规划工业布局"⟩
theorem rule_d287388a737c_17 (e : Evidence) :
    review check_d287388a737c_17 e = .met ↔ fulfilled check_d287388a737c_17 e :=
  met_iff check_d287388a737c_17 e
example : tests check_d287388a737c_17 =
    [.met, .pending, .pending, .pending, .omitted, .pending, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《周口市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a06f7b5bc22520
原文节选
第二十七条（节选）　市、县（市、区）人民政府和精神文明建设指导委员会及其工作机构应当通过新时代文明实践中心等公共文化建设平台，开展中华优秀传统文化、地方特色文化、社会公德、职业道德、家庭美德、个人品德以及法律法规、职业技能等宣传教育，
明示途径核对
-/
def check_eb4b1286092b_27 : Rule := ⟨"市、县（市、区）人民政府和精神文明建设指导委员会及其工作机构", .means, "通过", "新时代文明实践中心等公共文化建设平台", "开展中华优秀传统文化、地方特色文化、社会公德、职业道德、家庭美德、个人品德以及法律法规、职业技能等宣传教育"⟩
theorem rule_eb4b1286092b_27 (e : Evidence) :
    review check_eb4b1286092b_27 e = .met ↔ fulfilled check_eb4b1286092b_27 e :=
  met_iff check_eb4b1286092b_27 e
example : tests check_eb4b1286092b_27 =
    [.pending, .met, .pending, .pending, .omitted, .pending, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《周口市港口和航道条例》
https://flk.npc.gov.cn/detail?id=ff8081817e9b236f017ed929cb64047c
原文节选
第十七条（节选）　建设航道以及桥梁、水上水下管线、取水口、排水口、闸坝等与通航有关的设施，建设单位应当按照国家标准和技术要求设置航标，
遵照依据核对
-/
def check_d8893af754f2_17 : Rule := ⟨"建设航道以及桥梁、水上水下管线、取水口、排水口、闸坝等与通航有关的设施，建设单位", .source, "按照", "国家标准和技术要求", "设置航标"⟩
theorem rule_d8893af754f2_17 (e : Evidence) :
    review check_d8893af754f2_17 e = .met ↔ fulfilled check_d8893af754f2_17 e :=
  met_iff check_d8893af754f2_17 e
example : tests check_d8893af754f2_17 =
    [.met, .pending, .pending, .pending, .omitted, .pending, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《周口市港口和航道条例》
https://flk.npc.gov.cn/detail?id=ff8081817e9b236f017ed929cb64047c
原文节选
第三十四条（节选）　妨碍通航、危及通航安全的桥梁，权属单位应当按照国家规定的通航标准和技术要求进行修复、改建。
遵照依据核对
-/
def check_d8893af754f2_34 : Rule := ⟨"妨碍通航、危及通航安全的桥梁，权属单位", .source, "按照", "国家规定的通航标准和技术要求", "进行修复、改建"⟩
theorem rule_d8893af754f2_34 (e : Evidence) :
    review check_d8893af754f2_34 e = .met ↔ fulfilled check_d8893af754f2_34 e :=
  met_iff check_d8893af754f2_34 e
example : tests check_d8893af754f2_34 =
    [.met, .pending, .pending, .pending, .omitted, .pending, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《周口市贾鲁河保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a06f7656eb47cb
原文节选
第三十八条（节选）　市、贾鲁河流域县、区人民政府应当采取措施，加快贾鲁河流域病险水利工程除险加固，
明示途径核对
-/
def check_d6b620e80e3c_38 : Rule := ⟨"市、贾鲁河流域县、区人民政府", .means, "采取", "措施", "加快贾鲁河流域病险水利工程除险加固"⟩
theorem rule_d6b620e80e3c_38 (e : Evidence) :
    review check_d6b620e80e3c_38 e = .met ↔ fulfilled check_d6b620e80e3c_38 e :=
  met_iff check_d6b620e80e3c_38 e
example : tests check_d6b620e80e3c_38 =
    [.pending, .met, .pending, .pending, .omitted, .pending, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《周口市贾鲁河保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a06f7656eb47cb
原文节选
第四十二条（节选）　市、贾鲁河流域县、区人民政府应当按照贾鲁河保护和相关规划要求，节约集约利用水资源，
遵照依据核对
-/
def check_d6b620e80e3c_42 : Rule := ⟨"市、贾鲁河流域县、区人民政府", .source, "按照", "贾鲁河保护和相关规划要求", "节约集约利用水资源"⟩
theorem rule_d6b620e80e3c_42 (e : Evidence) :
    review check_d6b620e80e3c_42 e = .met ↔ fulfilled check_d6b620e80e3c_42 e :=
  met_iff check_d6b620e80e3c_42 e
example : tests check_d6b620e80e3c_42 =
    [.met, .pending, .pending, .pending, .omitted, .pending, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《周口市高标准农田建设保护条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72d6e019a771c88e722e8
原文节选
第二十五条（节选）　市、县（市）、区人民政府应当根据粮食和重要农产品保供目标任务，落实耕地利用优先序，
遵照依据核对
-/
def check_04415d1bb956_25 : Rule := ⟨"市、县（市）、区人民政府", .source, "根据", "粮食和重要农产品保供目标任务", "落实耕地利用优先序"⟩
theorem rule_04415d1bb956_25 (e : Evidence) :
    review check_04415d1bb956_25 e = .met ↔ fulfilled check_04415d1bb956_25 e :=
  met_iff check_04415d1bb956_25 e
example : tests check_04415d1bb956_25 =
    [.met, .pending, .pending, .pending, .omitted, .pending, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

end LocalLaw.Supplement

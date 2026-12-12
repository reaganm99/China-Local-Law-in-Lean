import LocalLaw.Benchmarks

/- 对照原文核对依据、途径、需结合的情形或两端的特定关系。所引对象及行为均保留其内部限定。
主体、条件、时点、例外和完整含义依赖全文及外部事实，其他分句另核。
关系型要求核对原文指明的衔接、协调等关系。其他类型还核对是否采取了相应行动。
依据版本、比较对象或判断标准不明确时保留待核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Benchmarks

/- 《武威市人民代表大会及其常务委员会立法程序规则》
https://flk.npc.gov.cn/detail?id=ff808181907351a501909a4cf2cb2295
原文节选
第七十一条（节选）　市人民代表大会有关的专门委员会和常务委员会法制工作机构应当按照规定要求，将审查、研究情况向提出审查建议的国家机关、社会团体、企业事业组织以及公民反馈，
遵照依据核对
-/
def check_2655412843ea_71 : Rule := ⟨"市人民代表大会有关的专门委员会和常务委员会法制工作机构", .source, "按照", "规定要求", "将审查、研究情况向提出审查建议的国家机关、社会团体、企业事业组织以及公民反馈"⟩
theorem rule_2655412843ea_71 (e : Evidence) :
    review check_2655412843ea_71 e = .met ↔ fulfilled check_2655412843ea_71 e :=
  met_iff check_2655412843ea_71 e
example : tests check_2655412843ea_71 =
    [.met, .pending, .pending, .pending, .omitted, .pending, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《武威市城市社会生活噪声污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a05bffe9d4689f
原文节选
第十四条（节选）　在已竣工交付使用的住宅楼、商铺、办公楼等建筑物进行室内装饰装修作业的，应当采取有效措施，防止、减轻噪声污染。
明示途径核对
-/
def check_f9203c805ef7_14 : Rule := ⟨"在已竣工交付使用的住宅楼、商铺、办公楼等建筑物进行室内装饰装修作业的，", .means, "采取", "有效措施", "防止、减轻噪声污染"⟩
theorem rule_f9203c805ef7_14 (e : Evidence) :
    review check_f9203c805ef7_14 e = .met ↔ fulfilled check_f9203c805ef7_14 e :=
  met_iff check_f9203c805ef7_14 e
example : tests check_f9203c805ef7_14 =
    [.pending, .met, .pending, .pending, .omitted, .pending, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《武威市城市绿化条例》
https://flk.npc.gov.cn/detail?id=ff8081818a1cb546018a685096474400
原文节选
第二十四条（节选）　市城市绿化行政主管部门应当根据国家和省有关标准规范，
遵照依据核对
-/
def check_4ab6886f219c_24 : Rule := ⟨"市城市绿化行政主管部门", .source, "根据", "国家和省有关标准", "规范"⟩
theorem rule_4ab6886f219c_24 (e : Evidence) :
    review check_4ab6886f219c_24 e = .met ↔ fulfilled check_4ab6886f219c_24 e :=
  met_iff check_4ab6886f219c_24 e
example : tests check_4ab6886f219c_24 =
    [.met, .pending, .pending, .pending, .omitted, .pending, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《武威市大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a066992d3f2947
原文节选
第二十二条（节选）　市、县（区）人民政府应当采取措施，调整能源结构，
明示途径核对
-/
def check_ded606e038a1_22 : Rule := ⟨"市、县（区）人民政府", .means, "采取", "措施", "调整能源结构"⟩
theorem rule_ded606e038a1_22 (e : Evidence) :
    review check_ded606e038a1_22 e = .met ↔ fulfilled check_ded606e038a1_22 e :=
  met_iff check_ded606e038a1_22 e
example : tests check_ded606e038a1_22 =
    [.pending, .met, .pending, .pending, .omitted, .pending, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《武威市大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a066992d3f2947
原文节选
第三十一条（节选）　石油、化工、有机医药和其他生产、使用有机溶剂的企业，应当根据国家和本省标准、技术规范，采用先进清洁生产技术，
遵照依据核对
-/
def check_ded606e038a1_31 : Rule := ⟨"石油、化工、有机医药和其他生产、使用有机溶剂的企业，", .source, "根据", "国家和本省标准、技术规范", "采用先进清洁生产技术"⟩
theorem rule_ded606e038a1_31 (e : Evidence) :
    review check_ded606e038a1_31 e = .met ↔ fulfilled check_ded606e038a1_31 e :=
  met_iff check_ded606e038a1_31 e
example : tests check_ded606e038a1_31 =
    [.met, .pending, .pending, .pending, .omitted, .pending, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《武威市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a06699da4d294a
原文节选
第七条（节选）　市、县（区）精神文明建设指导委员会及有关部门应当按照有关规定，对在文明行为促进工作中表现突出的单位和个人给予表彰奖励。
遵照依据核对
-/
def check_1b3c8297760d_7 : Rule := ⟨"市、县（区）精神文明建设指导委员会及有关部门", .source, "按照", "有关规定", "对在文明行为促进工作中表现突出的单位和个人给予表彰奖励"⟩
theorem rule_1b3c8297760d_7 (e : Evidence) :
    review check_1b3c8297760d_7 e = .met ↔ fulfilled check_1b3c8297760d_7 e :=
  met_iff check_1b3c8297760d_7 e
example : tests check_1b3c8297760d_7 =
    [.met, .pending, .pending, .pending, .omitted, .pending, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《武威市节约用水条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a066984f8119cc
原文节选
第二十二条（节选）　各类取用水户应当按照国家有关规定安装和使用检定合格的计量设施、填报取水统计报表，
遵照依据核对
-/
def check_4e54edfe860c_22 : Rule := ⟨"各类取用水户", .source, "按照", "国家有关规定", "安装和使用检定合格的计量设施、填报取水统计报表"⟩
theorem rule_4e54edfe860c_22 (e : Evidence) :
    review check_4e54edfe860c_22 e = .met ↔ fulfilled check_4e54edfe860c_22 e :=
  met_iff check_4e54edfe860c_22 e
example : tests check_4e54edfe860c_22 =
    [.met, .pending, .pending, .pending, .omitted, .pending, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《武威市防沙治沙条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a06696b6d419c5
原文节选
第八条（节选）　市、县（区）人民政府应当采取多种形式，积极开展防沙治沙知识宣传教育，
明示途径核对
-/
def check_39c0eee88c4c_8 : Rule := ⟨"市、县（区）人民政府", .means, "采取", "多种形式", "积极开展防沙治沙知识宣传教育"⟩
theorem rule_39c0eee88c4c_8 (e : Evidence) :
    review check_39c0eee88c4c_8 e = .met ↔ fulfilled check_39c0eee88c4c_8 e :=
  met_iff check_39c0eee88c4c_8 e
example : tests check_39c0eee88c4c_8 =
    [.pending, .met, .pending, .pending, .omitted, .pending, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《武威市防沙治沙条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a06696b6d419c5
原文节选
第十条（节选）　防沙治沙规划应当与国民经济和社会发展规划、国土空间规划、水利发展改革规划和生态环境保护规划等相衔接。
衔接关系核对
-/
def check_39c0eee88c4c_10 : Rule := ⟨"防沙治沙规划", .relation, "与", "国民经济和社会发展规划、国土空间规划、水利发展改革规划和生态环境保护规划等", "相衔接"⟩
theorem rule_39c0eee88c4c_10 (e : Evidence) :
    review check_39c0eee88c4c_10 e = .met ↔ fulfilled check_39c0eee88c4c_10 e :=
  met_iff check_39c0eee88c4c_10 e
example : tests check_39c0eee88c4c_10 =
    [.pending, .pending, .pending, .met, .met, .met, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

end LocalLaw.Supplement

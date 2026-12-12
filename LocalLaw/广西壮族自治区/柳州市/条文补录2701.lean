import LocalLaw.Benchmarks

/- 对照原文核对依据、途径、需结合的情形或两端的特定关系。所引对象及行为均保留其内部限定。
主体、条件、时点、例外和完整含义依赖全文及外部事实，其他分句另核。
关系型要求核对原文指明的衔接、协调等关系。其他类型还核对是否采取了相应行动。
依据版本、比较对象或判断标准不明确时保留待核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Benchmarks

/- 《柳州市公园广场条例》
https://flk.npc.gov.cn/detail?id=ff808181813ca9990181482a3d4d3c94
原文节选
第十条（节选）　建设与管理规划还应当与城市道路、交通等基础设施相协调，
协调关系核对
-/
def check_fdcc39418e9d_10 : Rule := ⟨"建设与管理规划还", .relation, "与", "城市道路、交通等基础设施", "相协调"⟩
theorem rule_fdcc39418e9d_10 (e : Evidence) :
    review check_fdcc39418e9d_10 e = .met ↔ fulfilled check_fdcc39418e9d_10 e :=
  met_iff check_fdcc39418e9d_10 e
example : tests check_fdcc39418e9d_10 =
    [.pending, .pending, .pending, .met, .met, .met, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《柳州市历史文化名城保护条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f8801784358689c5e69
原文节选
第二十一条（节选）　历史建筑保护规划应当根据历史、文化、科学、艺术等不同价值和保护完好程度及建筑质量情况等因素，实行分类控制保护。
遵照依据核对
-/
def check_9134ee6f3886_21 : Rule := ⟨"历史建筑保护规划", .source, "根据", "历史、文化、科学、艺术等不同价值和保护完好程度及建筑质量情况等因素", "实行分类控制保护"⟩
theorem rule_9134ee6f3886_21 (e : Evidence) :
    review check_9134ee6f3886_21 e = .met ↔ fulfilled check_9134ee6f3886_21 e :=
  met_iff check_9134ee6f3886_21 e
example : tests check_9134ee6f3886_21 =
    [.met, .pending, .pending, .pending, .omitted, .pending, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《柳州市历史文化名城保护条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f8801784358689c5e69
原文节选
第四十八条（节选）　对本市非物质文化遗产的代表性传承人，市、区人民政府应当通过提供必要的场所、资金等方式，鼓励、支持代表性传承人开展传承活动。
明示途径核对
-/
def check_9134ee6f3886_48 : Rule := ⟨"对本市非物质文化遗产的代表性传承人，市、区人民政府", .means, "通过", "提供必要的场所、资金等方式", "鼓励、支持代表性传承人开展传承活动"⟩
theorem rule_9134ee6f3886_48 (e : Evidence) :
    review check_9134ee6f3886_48 e = .met ↔ fulfilled check_9134ee6f3886_48 e :=
  met_iff check_9134ee6f3886_48 e
example : tests check_9134ee6f3886_48 =
    [.pending, .met, .pending, .pending, .omitted, .pending, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《柳州市柳州螺蛳粉产业发展条例》
https://flk.npc.gov.cn/detail?id=ff808181842c261c018552cdd993669f
原文节选
第三十一条（节选）　市、县（区）人民政府及其相关部门应当根据柳州的自然生态环境和历史人文因素，培育具有鲜明柳州特质、品质优良的柳州螺蛳粉原材料品牌，
遵照依据核对
-/
def check_5515cb2c5de3_31 : Rule := ⟨"市、县（区）人民政府及其相关部门", .source, "根据", "柳州的自然生态环境和历史人文因素", "培育具有鲜明柳州特质、品质优良的柳州螺蛳粉原材料品牌"⟩
theorem rule_5515cb2c5de3_31 (e : Evidence) :
    review check_5515cb2c5de3_31 e = .met ↔ fulfilled check_5515cb2c5de3_31 e :=
  met_iff check_5515cb2c5de3_31 e
example : tests check_5515cb2c5de3_31 =
    [.met, .pending, .pending, .pending, .omitted, .pending, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《柳州市柳江流域生态环境保护条例》
https://flk.npc.gov.cn/detail?id=ff8081817b9fa3e0017bab57eab4307e
原文节选
第十二条（节选）　柳江流域生态环境保护规划应当与本行政区域内的国土空间规划、水资源流域规划和区域规划等相衔接。
衔接关系核对
-/
def check_ced97e37df00_12 : Rule := ⟨"柳江流域生态环境保护规划", .relation, "与", "本行政区域内的国土空间规划、水资源流域规划和区域规划等", "相衔接"⟩
theorem rule_ced97e37df00_12 (e : Evidence) :
    review check_ced97e37df00_12 e = .met ↔ fulfilled check_ced97e37df00_12 e :=
  met_iff check_ced97e37df00_12 e
example : tests check_ced97e37df00_12 =
    [.pending, .pending, .pending, .met, .met, .met, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《柳州市立法条例》
https://flk.npc.gov.cn/detail?id=ff808181971b89730197bff6ab767c11
原文节选
第五十八条（节选）　对地方性法规、规章和其他规范性文件，制定机关应当根据维护法制统一的原则和改革发展的需要进行清理。
遵照依据核对
-/
def check_625dff11d637_58 : Rule := ⟨"对地方性法规、规章和其他规范性文件，制定机关", .source, "根据", "维护法制统一的原则和改革发展的需要", "进行清理"⟩
theorem rule_625dff11d637_58 (e : Evidence) :
    review check_625dff11d637_58 e = .met ↔ fulfilled check_625dff11d637_58 e :=
  met_iff check_625dff11d637_58 e
example : tests check_625dff11d637_58 =
    [.met, .pending, .pending, .pending, .omitted, .pending, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《柳州市莲花山保护条例》
https://flk.npc.gov.cn/detail?id=ff8080816facb59c016fad373e91014c
原文节选
第十一条（节选）　莲花山总体规划应当与市国民经济与社会发展规划、城市总体规划、土地利用总体规划、环境保护规划、林地保护利用规划相衔接。
衔接关系核对
-/
def check_eea38aadb2d2_11 : Rule := ⟨"莲花山总体规划", .relation, "与", "市国民经济与社会发展规划、城市总体规划、土地利用总体规划、环境保护规划、林地保护利用规划", "相衔接"⟩
theorem rule_eea38aadb2d2_11 (e : Evidence) :
    review check_eea38aadb2d2_11 e = .met ↔ fulfilled check_eea38aadb2d2_11 e :=
  met_iff check_eea38aadb2d2_11 e
example : tests check_eea38aadb2d2_11 =
    [.pending, .pending, .pending, .met, .met, .met, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《柳州市莲花山保护条例》
https://flk.npc.gov.cn/detail?id=ff8080816facb59c016fad373e91014c
原文节选
第十二条（节选）　因公共利益需要，确需修改的，应当按照原编制和批准程序办理。
遵照依据核对
-/
def check_eea38aadb2d2_12 : Rule := ⟨"因公共利益需要，确需修改的，", .source, "按照", "原编制和批准程序", "办理"⟩
theorem rule_eea38aadb2d2_12 (e : Evidence) :
    review check_eea38aadb2d2_12 e = .met ↔ fulfilled check_eea38aadb2d2_12 e :=
  met_iff check_eea38aadb2d2_12 e
example : tests check_eea38aadb2d2_12 =
    [.met, .pending, .pending, .pending, .omitted, .pending, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《柳州市莲花山保护条例》
https://flk.npc.gov.cn/detail?id=ff8080816facb59c016fad373e91014c
原文节选
第二十五条（节选）　莲花山保护范围内依法从事餐饮、娱乐、宾馆等服务性活动的经营者应当采取有效的污染防治措施，确保垃圾处置、污水和油烟排放符合国家和地方规定的标准。
明示途径核对
-/
def check_eea38aadb2d2_25 : Rule := ⟨"莲花山保护范围内依法从事餐饮、娱乐、宾馆等服务性活动的经营者", .means, "采取", "有效的污染防治措施", "确保垃圾处置、污水和油烟排放符合国家和地方规定的标准"⟩
theorem rule_eea38aadb2d2_25 (e : Evidence) :
    review check_eea38aadb2d2_25 e = .met ↔ fulfilled check_eea38aadb2d2_25 e :=
  met_iff check_eea38aadb2d2_25 e
example : tests check_eea38aadb2d2_25 =
    [.pending, .met, .pending, .pending, .omitted, .pending, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

end LocalLaw.Supplement

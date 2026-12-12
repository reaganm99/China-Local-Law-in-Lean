import LocalLaw.Benchmarks

/- 对照原文核对依据、途径、需结合的情形或两端的特定关系。所引对象及行为均保留其内部限定。
主体、条件、时点、例外和完整含义依赖全文及外部事实，其他分句另核。
关系型要求核对原文指明的衔接、协调等关系。其他类型还核对是否采取了相应行动。
依据版本、比较对象或判断标准不明确时保留待核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Benchmarks

/- 《潍坊市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff808181971b86bf019787382eb17ed7
原文节选
第四条（节选）　应当依照法定的权限和程序，从国家整体利益出发，
遵照依据核对
-/
def check_644c50a64345_4 : Rule := ⟨"", .source, "依照", "法定的权限和程序", "从国家整体利益出发"⟩
theorem rule_644c50a64345_4 (e : Evidence) :
    review check_644c50a64345_4 e = .met ↔ fulfilled check_644c50a64345_4 e :=
  met_iff check_644c50a64345_4 e
example : tests check_644c50a64345_4 =
    [.met, .pending, .pending, .pending, .omitted, .pending, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《潍坊市历史文化名城保护条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0192c2660d293c24
原文节选
第十七条（节选）　涉及历史城区、历史文化街区、历史文化名镇、历史文化名村、传统村落、历史地段以及历史建筑保护范围的道路与交通设施、市政公用设施、绿化、环卫、消防、人防、地下空间开发等专项规划，应当与保护规划相协调。
协调关系核对
-/
def check_25ca18dd5896_17 : Rule := ⟨"涉及历史城区、历史文化街区、历史文化名镇、历史文化名村、传统村落、历史地段以及历史建筑保护范围的道路与交通设施、市政公用设施、绿化、环卫、消防、人防、地下空间开发等专项规划，", .relation, "与", "保护规划", "相协调"⟩
theorem rule_25ca18dd5896_17 (e : Evidence) :
    review check_25ca18dd5896_17 e = .met ↔ fulfilled check_25ca18dd5896_17 e :=
  met_iff check_25ca18dd5896_17 e
example : tests check_25ca18dd5896_17 =
    [.pending, .pending, .pending, .met, .met, .met, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《潍坊市海洋牧场管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a023dfc8f36839
原文节选
第十七条（节选）　海洋牧场平台应当按照规定的用途使用，
遵照依据核对
-/
def check_ffb29b320ede_17 : Rule := ⟨"海洋牧场平台", .source, "按照", "规定的用途", "使用"⟩
theorem rule_ffb29b320ede_17 (e : Evidence) :
    review check_ffb29b320ede_17 e = .met ↔ fulfilled check_ffb29b320ede_17 e :=
  met_iff check_ffb29b320ede_17 e
example : tests check_ffb29b320ede_17 =
    [.met, .pending, .pending, .pending, .omitted, .pending, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《潍坊市海绵城市建设条例》
https://flk.npc.gov.cn/detail?id=ff8081818b6b5560018b6f6a848711c5
原文节选
第十四条（节选）　建设项目的方案设计、施工图设计应当按照规划条件、建设条件，落实海绵城市建设要求。
遵照依据核对
-/
def check_4d56495935c9_14 : Rule := ⟨"建设项目的方案设计、施工图设计", .source, "按照", "规划条件、建设条件", "落实海绵城市建设要求"⟩
theorem rule_4d56495935c9_14 (e : Evidence) :
    review check_4d56495935c9_14 e = .met ↔ fulfilled check_4d56495935c9_14 e :=
  met_iff check_4d56495935c9_14 e
example : tests check_4d56495935c9_14 =
    [.met, .pending, .pending, .pending, .omitted, .pending, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《潍坊市海绵城市建设条例》
https://flk.npc.gov.cn/detail?id=ff8081818b6b5560018b6f6a848711c5
原文节选
第十九条（节选）　市、县（市、区）人民政府住房城乡建设、城市管理、水行政、生态环境等部门应当根据海绵城市监测需要建设海绵城市监测设施。
遵照依据核对
-/
def check_4d56495935c9_19 : Rule := ⟨"市、县（市、区）人民政府住房城乡建设、城市管理、水行政、生态环境等部门", .source, "根据", "海绵城市监测需要", "建设海绵城市监测设施"⟩
theorem rule_4d56495935c9_19 (e : Evidence) :
    review check_4d56495935c9_19 e = .met ↔ fulfilled check_4d56495935c9_19 e :=
  met_iff check_4d56495935c9_19 e
example : tests check_4d56495935c9_19 =
    [.met, .pending, .pending, .pending, .omitted, .pending, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《潍坊市消防条例》
https://flk.npc.gov.cn/detail?id=ff8081819c46fcc5019c547d4b5053d1
原文节选
第九条（节选）　机关、团体、企业事业单位、民办非企业单位、个体经济组织等单位应当采取多种形式，组织开展经常性的消防法律法规和消防安全常识宣传教育，
明示途径核对
-/
def check_7e65bc0b89c6_9 : Rule := ⟨"机关、团体、企业事业单位、民办非企业单位、个体经济组织等单位", .means, "采取", "多种形式", "组织开展经常性的消防法律法规和消防安全常识宣传教育"⟩
theorem rule_7e65bc0b89c6_9 (e : Evidence) :
    review check_7e65bc0b89c6_9 e = .met ↔ fulfilled check_7e65bc0b89c6_9 e :=
  met_iff check_7e65bc0b89c6_9 e
example : tests check_7e65bc0b89c6_9 =
    [.pending, .met, .pending, .pending, .omitted, .pending, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《潍坊市消防条例》
https://flk.npc.gov.cn/detail?id=ff8081819c46fcc5019c547d4b5053d1
原文节选
第四十六条（节选）　火灾事故责任主体应当按照火灾事故调查报告的整改措施意见在规定期限内进行整改。
遵照依据核对
-/
def check_7e65bc0b89c6_46 : Rule := ⟨"火灾事故责任主体", .source, "按照", "火灾事故调查", "报告的整改措施意见在规定期限内进行整改"⟩
theorem rule_7e65bc0b89c6_46 (e : Evidence) :
    review check_7e65bc0b89c6_46 e = .met ↔ fulfilled check_7e65bc0b89c6_46 e :=
  met_iff check_7e65bc0b89c6_46 e
example : tests check_7e65bc0b89c6_46 =
    [.met, .pending, .pending, .pending, .omitted, .pending, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《潍坊市青州古城保护条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c101707622e0630140
原文节选
第十五条（节选）　青州古城其他区域内建（构）筑物的建筑风格、尺度、色彩和形式应当与古城风貌相协调，
协调关系核对
-/
def check_b4d17d614b45_15 : Rule := ⟨"青州古城其他区域内建（构）筑物的建筑风格、尺度、色彩和形式", .relation, "与", "古城风貌", "相协调"⟩
theorem rule_b4d17d614b45_15 (e : Evidence) :
    review check_b4d17d614b45_15 e = .met ↔ fulfilled check_b4d17d614b45_15 e :=
  met_iff check_b4d17d614b45_15 e
example : tests check_b4d17d614b45_15 =
    [.pending, .pending, .pending, .met, .met, .met, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

end LocalLaw.Supplement

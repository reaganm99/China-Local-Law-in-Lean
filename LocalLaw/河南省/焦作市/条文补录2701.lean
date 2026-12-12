import LocalLaw.Benchmarks

/- 对照原文核对依据、途径、需结合的情形或两端的特定关系。所引对象及行为均保留其内部限定。
主体、条件、时点、例外和完整含义依赖全文及外部事实，其他分句另核。
关系型要求核对原文指明的衔接、协调等关系。其他类型还核对是否采取了相应行动。
依据版本、比较对象或判断标准不明确时保留待核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Benchmarks

/- 《焦作市公园管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817bf35874017c178d804a3cfa
原文节选
第十二条（节选）　编制公园建设与保护专项规划，应当与城市道路、交通等基础设施相协调，
协调关系核对
-/
def check_d5c8356ed507_12 : Rule := ⟨"编制公园建设与保护专项规划，", .relation, "与", "城市道路、交通等基础设施", "相协调"⟩
theorem rule_d5c8356ed507_12 (e : Evidence) :
    review check_d5c8356ed507_12 e = .met ↔ fulfilled check_d5c8356ed507_12 e :=
  met_iff check_d5c8356ed507_12 e
example : tests check_d5c8356ed507_12 =
    [.pending, .pending, .pending, .met, .met, .met, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《焦作市养老服务促进条例》
https://flk.npc.gov.cn/detail?id=ff808181842c261c0184ec34c66e59fa
原文节选
第十四条（节选）　市、县（市）、区人民政府应当按照有关规定，对养老服务机构给予相应的建设补贴、床位运营补贴、养老护理员岗位补贴和奖励补贴，
遵照依据核对
-/
def check_fcbba564cc12_14 : Rule := ⟨"市、县（市）、区人民政府", .source, "按照", "有关规定", "对养老服务机构给予相应的建设补贴、床位运营补贴、养老护理员岗位补贴和奖励补贴"⟩
theorem rule_fcbba564cc12_14 (e : Evidence) :
    review check_fcbba564cc12_14 e = .met ↔ fulfilled check_fcbba564cc12_14 e :=
  met_iff check_fcbba564cc12_14 e
example : tests check_fcbba564cc12_14 =
    [.met, .pending, .pending, .pending, .omitted, .pending, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《焦作市养老服务促进条例》
https://flk.npc.gov.cn/detail?id=ff808181842c261c0184ec34c66e59fa
原文节选
第三十条（节选）　市人民政府民政部门应当根据国家养老机构等级划分与评定标准，定期对养老机构的环境、设施设备、运营管理、服务等进行等级评定，
遵照依据核对
-/
def check_fcbba564cc12_30 : Rule := ⟨"市人民政府民政部门", .source, "根据", "国家养老机构等级划分与评定标准", "定期对养老机构的环境、设施设备、运营管理、服务等进行等级评定"⟩
theorem rule_fcbba564cc12_30 (e : Evidence) :
    review check_fcbba564cc12_30 e = .met ↔ fulfilled check_fcbba564cc12_30 e :=
  met_iff check_fcbba564cc12_30 e
example : tests check_fcbba564cc12_30 =
    [.met, .pending, .pending, .pending, .omitted, .pending, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《焦作市北山生态环境保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a06f31ab9d54d7
原文节选
第八条（节选）　北山范围内涉及公共利益的重大决策，应当通过组织开展听证、论证、专家咨询等方式，听取社会公众意见，
明示途径核对
-/
def check_1083206f7556_8 : Rule := ⟨"北山范围内涉及公共利益的重大决策，", .means, "通过", "组织开展听证、论证、专家咨询等方式", "听取社会公众意见"⟩
theorem rule_1083206f7556_8 (e : Evidence) :
    review check_1083206f7556_8 e = .met ↔ fulfilled check_1083206f7556_8 e :=
  met_iff check_1083206f7556_8 e
example : tests check_1083206f7556_8 =
    [.pending, .met, .pending, .pending, .omitted, .pending, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《焦作市北山生态环境保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a06f31ab9d54d7
原文节选
第十三条（节选）　涉及北山的各类区域规划和专项规划，应当与北山生态环境保护和利用规划相衔接。
衔接关系核对
-/
def check_1083206f7556_13 : Rule := ⟨"涉及北山的各类区域规划和专项规划，", .relation, "与", "北山生态环境保护和利用规划", "相衔接"⟩
theorem rule_1083206f7556_13 (e : Evidence) :
    review check_1083206f7556_13 e = .met ↔ fulfilled check_1083206f7556_13 e :=
  met_iff check_1083206f7556_13 e
example : tests check_1083206f7556_13 =
    [.pending, .pending, .pending, .met, .met, .met, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《焦作市地方立法条例》
https://flk.npc.gov.cn/detail?id=ff80818196d397540196e7c4f14f547b
原文节选
第十三条（节选）　提出立法建议项目应当采用书面形式，主要内容包括立法的必要性、可行性，
明示途径核对
-/
def check_2171a2ca3155_13 : Rule := ⟨"提出立法建议项目", .means, "采用", "书面形式", "主要内容包括立法的必要性、可行性"⟩
theorem rule_2171a2ca3155_13 (e : Evidence) :
    review check_2171a2ca3155_13 e = .met ↔ fulfilled check_2171a2ca3155_13 e :=
  met_iff check_2171a2ca3155_13 e
example : tests check_2171a2ca3155_13 =
    [.pending, .met, .pending, .pending, .omitted, .pending, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《焦作市城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a06f346edf2361
原文节选
第三十五条（节选）　从事车辆清洗、维护、装饰的经营者应当采取措施防止废水、废油、废液损害环境卫生，
明示途径核对
-/
def check_207f9aafe634_35 : Rule := ⟨"从事车辆清洗、维护、装饰的经营者", .means, "采取", "措施", "防止废水、废油、废液损害环境卫生"⟩
theorem rule_207f9aafe634_35 (e : Evidence) :
    review check_207f9aafe634_35 e = .met ↔ fulfilled check_207f9aafe634_35 e :=
  met_iff check_207f9aafe634_35 e
example : tests check_207f9aafe634_35 =
    [.pending, .met, .pending, .pending, .omitted, .pending, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《焦作市大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a06f2d986d45f1
原文节选
第十三条（节选）　市、县（市、区）人民政府应当按照循环经济和清洁生产的要求，合理规划工业布局，
遵照依据核对
-/
def check_0abe56a7124d_13 : Rule := ⟨"市、县（市、区）人民政府", .source, "按照", "循环经济和清洁生产的要求", "合理规划工业布局"⟩
theorem rule_0abe56a7124d_13 (e : Evidence) :
    review check_0abe56a7124d_13 e = .met ↔ fulfilled check_0abe56a7124d_13 e :=
  met_iff check_0abe56a7124d_13 e
example : tests check_0abe56a7124d_13 =
    [.met, .pending, .pending, .pending, .omitted, .pending, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《焦作市大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a06f2d986d45f1
原文节选
第十七条（节选）　市、县（市、区）人民政府应当采取措施，改善能源结构，
明示途径核对
-/
def check_0abe56a7124d_17 : Rule := ⟨"市、县（市、区）人民政府", .means, "采取", "措施", "改善能源结构"⟩
theorem rule_0abe56a7124d_17 (e : Evidence) :
    review check_0abe56a7124d_17 e = .met ↔ fulfilled check_0abe56a7124d_17 e :=
  met_iff check_0abe56a7124d_17 e
example : tests check_0abe56a7124d_17 =
    [.pending, .met, .pending, .pending, .omitted, .pending, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《焦作市大沙河保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a06f394ec95522
原文节选
第十七条（节选）　经依法批准的建设工程项目，建设单位应当采取有效措施，防止对大沙河保护区内的林木、植被、水体、地貌造成污染和破坏。
明示途径核对
-/
def check_dbc64dfbe1ad_17 : Rule := ⟨"经依法批准的建设工程项目，建设单位", .means, "采取", "有效措施", "防止对大沙河保护区内的林木、植被、水体、地貌造成污染和破坏"⟩
theorem rule_dbc64dfbe1ad_17 (e : Evidence) :
    review check_dbc64dfbe1ad_17 e = .met ↔ fulfilled check_dbc64dfbe1ad_17 e :=
  met_iff check_dbc64dfbe1ad_17 e
example : tests check_dbc64dfbe1ad_17 =
    [.pending, .met, .pending, .pending, .omitted, .pending, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

end LocalLaw.Supplement

import LocalLaw.Benchmarks

/- 对照原文核对依据、途径、需结合的情形或两端的特定关系。所引对象及行为均保留其内部限定。
主体、条件、时点、例外和完整含义依赖全文及外部事实，其他分句另核。
关系型要求核对原文指明的衔接、协调等关系。其他类型还核对是否采取了相应行动。
依据版本、比较对象或判断标准不明确时保留待核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Benchmarks

/- 《曲靖市会泽历史文化名城保护条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb692e8155016a0ba5898371ce
原文节选
第十六条（节选）　建设控制区内新建、改建的建筑物的建筑类型、高度、体量、色彩及形式应当与核心保护区的整体风貌相协调。
协调关系核对
-/
def check_0fee583408cd_16 : Rule := ⟨"建设控制区内新建、改建的建筑物的建筑类型、高度、体量、色彩及形式", .relation, "与", "核心保护区的整体风貌", "相协调"⟩
theorem rule_0fee583408cd_16 (e : Evidence) :
    review check_0fee583408cd_16 e = .met ↔ fulfilled check_0fee583408cd_16 e :=
  met_iff check_0fee583408cd_16 e
example : tests check_0fee583408cd_16 =
    [.pending, .pending, .pending, .met, .met, .met, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《曲靖市城市管理综合行政执法条例》
https://flk.npc.gov.cn/detail?id=ff808181799def980179ad35154e1505
原文节选
第三十四条（节选）　市、县（市、区）人民政府应当根据区域面积、人口数量、执法事项等因素，合理配置城市管理综合行政执法力量。
遵照依据核对
-/
def check_41f9608dc501_34 : Rule := ⟨"市、县（市、区）人民政府", .source, "根据", "区域面积、人口数量、执法事项等因素", "合理配置城市管理综合行政执法力量"⟩
theorem rule_41f9608dc501_34 (e : Evidence) :
    review check_41f9608dc501_34 e = .met ↔ fulfilled check_41f9608dc501_34 e :=
  met_iff check_41f9608dc501_34 e
example : tests check_41f9608dc501_34 =
    [.met, .pending, .pending, .pending, .omitted, .pending, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《曲靖市多元化解纠纷促进条例》
https://flk.npc.gov.cn/detail?id=ff8081817e9b2546017ea52cb4f77e96
原文节选
第四十一条（节选）　人民法院应当通过推进在线司法确认等方式，提高司法确认效率。
明示途径核对
-/
def check_4a84919ae7a7_41 : Rule := ⟨"人民法院", .means, "通过", "推进在线司法确认等方式", "提高司法确认效率"⟩
theorem rule_4a84919ae7a7_41 (e : Evidence) :
    review check_4a84919ae7a7_41 e = .met ↔ fulfilled check_4a84919ae7a7_41 e :=
  met_iff check_4a84919ae7a7_41 e
example : tests check_4a84919ae7a7_41 =
    [.pending, .met, .pending, .pending, .omitted, .pending, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《曲靖市河湖岸线保护管理条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72d6e0199f113196329e2
原文节选
第十条（节选）　新闻媒体应当采取多种形式开展河湖岸线保护管理的宣传和监督。
明示途径核对
-/
def check_619024c77c1d_10 : Rule := ⟨"新闻媒体", .means, "采取", "多种形式", "开展河湖岸线保护管理的宣传和监督"⟩
theorem rule_619024c77c1d_10 (e : Evidence) :
    review check_619024c77c1d_10 e = .met ↔ fulfilled check_619024c77c1d_10 e :=
  met_iff check_619024c77c1d_10 e
example : tests check_619024c77c1d_10 =
    [.pending, .met, .pending, .pending, .omitted, .pending, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

end LocalLaw.Supplement

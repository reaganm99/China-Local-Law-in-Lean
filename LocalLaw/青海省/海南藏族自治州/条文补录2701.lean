import LocalLaw.Benchmarks

/- 对照原文核对依据、途径、需结合的情形或两端的特定关系。所引对象及行为均保留其内部限定。
主体、条件、时点、例外和完整含义依赖全文及外部事实，其他分句另核。
关系型要求核对原文指明的衔接、协调等关系。其他类型还核对是否采取了相应行动。
依据版本、比较对象或判断标准不明确时保留待核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Benchmarks

/- 《海南藏族自治州不可降解塑料制品管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818ba41cb4018bae57d75f3c0c
原文节选
第十五条（节选）　自治州、县人民政府应当按照国家有关规定，对引进和推广使用不可降解塑料制品替代品及回收利用不可降解塑料制品的单位和个人，
遵照依据核对
-/
def check_91f41f89ee51_15 : Rule := ⟨"自治州、县人民政府", .source, "按照", "国家有关规定", "对引进和推广使用不可降解塑料制品替代品及回收利用不可降解塑料制品的单位和个人"⟩
theorem rule_91f41f89ee51_15 (e : Evidence) :
    review check_91f41f89ee51_15 e = .met ↔ fulfilled check_91f41f89ee51_15 e :=
  met_iff check_91f41f89ee51_15 e
example : tests check_91f41f89ee51_15 =
    [.met, .pending, .pending, .pending, .omitted, .pending, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《海南藏族自治州人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff808181907350630190e9b849ce1fe9
原文节选
第十六条（节选）　立法建议应当采用书面形式，主要内容包括项目名称，
明示途径核对
-/
def check_ce90999cf0a1_16 : Rule := ⟨"立法建议", .means, "采用", "书面形式", "主要内容包括项目名称"⟩
theorem rule_ce90999cf0a1_16 (e : Evidence) :
    review check_ce90999cf0a1_16 e = .met ↔ fulfilled check_ce90999cf0a1_16 e :=
  met_iff check_ce90999cf0a1_16 e
example : tests check_ce90999cf0a1_16 =
    [.pending, .met, .pending, .pending, .omitted, .pending, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《海南藏族自治州促进清洁能源产业发展条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b3aa019f0759d85d0323
原文节选
第十二条（节选）　电网企业应当按照相关规划和规定要求，强化自治州内配套电网设施建设，
遵照依据核对
-/
def check_aa407425dced_12 : Rule := ⟨"电网企业", .source, "按照", "相关规划和规定要求", "强化自治州内配套电网设施建设"⟩
theorem rule_aa407425dced_12 (e : Evidence) :
    review check_aa407425dced_12 e = .met ↔ fulfilled check_aa407425dced_12 e :=
  met_iff check_aa407425dced_12 e
example : tests check_aa407425dced_12 =
    [.met, .pending, .pending, .pending, .omitted, .pending, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

end LocalLaw.Supplement

import LocalLaw.Benchmarks

/- 对照原文核对依据、途径、需结合的情形或两端的特定关系。所引对象及行为均保留其内部限定。
主体、条件、时点、例外和完整含义依赖全文及外部事实，其他分句另核。
关系型要求核对原文指明的衔接、协调等关系。其他类型还核对是否采取了相应行动。
依据版本、比较对象或判断标准不明确时保留待核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Benchmarks

/- 《内江市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01965d0be4ef001c
原文节选
第十七条（节选）　市人民政府年度立法计划应当与市人民代表大会常务委员会立法规划和年度立法计划相衔接。
衔接关系核对
-/
def check_0ce8f41ab7e1_17 : Rule := ⟨"市人民政府年度立法计划", .relation, "与", "市人民代表大会常务委员会立法规划和年度立法计划", "相衔接"⟩
theorem rule_0ce8f41ab7e1_17 (e : Evidence) :
    review check_0ce8f41ab7e1_17 e = .met ↔ fulfilled check_0ce8f41ab7e1_17 e :=
  met_iff check_0ce8f41ab7e1_17 e
example : tests check_0ce8f41ab7e1_17 =
    [.pending, .pending, .pending, .met, .met, .met, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《内江市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01965d0be4ef001c
原文节选
第七十三条（节选）　对本市地方性法规、规章和其他规范性文件，制定机关应当根据维护法制统一的原则和改革发展的需要进行清理。
遵照依据核对
-/
def check_0ce8f41ab7e1_73 : Rule := ⟨"对本市地方性法规、规章和其他规范性文件，制定机关", .source, "根据", "维护法制统一的原则和改革发展的需要", "进行清理"⟩
theorem rule_0ce8f41ab7e1_73 (e : Evidence) :
    review check_0ce8f41ab7e1_73 e = .met ↔ fulfilled check_0ce8f41ab7e1_73 e :=
  met_iff check_0ce8f41ab7e1_73 e
example : tests check_0ce8f41ab7e1_73 =
    [.met, .pending, .pending, .pending, .omitted, .pending, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《内江市城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96c128b4c016e01e4053153a1
原文节选
第二十一条（节选）　临街各类场所在进行装修、装饰作业时，应当采用围挡等措施，保持周围环境卫生整洁，
明示途径核对
-/
def check_3a2a65458642_21 : Rule := ⟨"临街各类场所在进行装修、装饰作业时，", .means, "采用", "围挡等措施", "保持周围环境卫生整洁"⟩
theorem rule_3a2a65458642_21 (e : Evidence) :
    review check_3a2a65458642_21 e = .met ↔ fulfilled check_3a2a65458642_21 e :=
  met_iff check_3a2a65458642_21 e
example : tests check_3a2a65458642_21 =
    [.pending, .met, .pending, .pending, .omitted, .pending, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《内江市甜城湖保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a0429757a4551d
原文节选
第十四条（节选）　甜城湖保护范围内新建、扩建、改建建（构）筑物应当与甜城湖保护范围内环境相协调，
协调关系核对
-/
def check_5df02355e17d_14 : Rule := ⟨"甜城湖保护范围内新建、扩建、改建建（构）筑物", .relation, "与", "甜城湖保护范围内环境", "相协调"⟩
theorem rule_5df02355e17d_14 (e : Evidence) :
    review check_5df02355e17d_14 e = .met ↔ fulfilled check_5df02355e17d_14 e :=
  met_iff check_5df02355e17d_14 e
example : tests check_5df02355e17d_14 =
    [.pending, .pending, .pending, .met, .met, .met, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《内江市石窟石刻保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a0428e4d130f47
原文节选
第十七条（节选）　经依法批准在石窟石刻建设控制地带内修建的建筑物、构筑物，其形式、风格、高度、体量、色调等应当与石窟石刻的历史风貌相协调。
协调关系核对
-/
def check_6023f0a55c06_17 : Rule := ⟨"经依法批准在石窟石刻建设控制地带内修建的建筑物、构筑物，其形式、风格、高度、体量、色调等", .relation, "与", "石窟石刻的历史风貌", "相协调"⟩
theorem rule_6023f0a55c06_17 (e : Evidence) :
    review check_6023f0a55c06_17 e = .met ↔ fulfilled check_6023f0a55c06_17 e :=
  met_iff check_6023f0a55c06_17 e
example : tests check_6023f0a55c06_17 =
    [.pending, .pending, .pending, .met, .met, .met, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

end LocalLaw.Supplement

import LocalLaw.Benchmarks

/- 对照原文核对依据、途径、需结合的情形或两端的特定关系。所引对象及行为均保留其内部限定。
主体、条件、时点、例外和完整含义依赖全文及外部事实，其他分句另核。
关系型要求核对原文指明的衔接、协调等关系。其他类型还核对是否采取了相应行动。
依据版本、比较对象或判断标准不明确时保留待核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Benchmarks

/- 《昌都市地方立法条例》
https://flk.npc.gov.cn/detail?id=ff808181971b86bf01977d01baa852e1
原文节选
第十三条（节选）　立法规划和年度立法计划应当与全国人民代表大会常务委员会、自治区人民代表大会常务委员会的立法规划、立法计划以及国务院的立法计划相协调。
协调关系核对
-/
def check_b1817d99a17d_13 : Rule := ⟨"立法规划和年度立法计划", .relation, "与", "全国人民代表大会常务委员会、自治区人民代表大会常务委员会的立法规划、立法计划以及国务院的立法计划", "相协调"⟩
theorem rule_b1817d99a17d_13 (e : Evidence) :
    review check_b1817d99a17d_13 e = .met ↔ fulfilled check_b1817d99a17d_13 e :=
  met_iff check_b1817d99a17d_13 e
example : tests check_b1817d99a17d_13 =
    [.pending, .pending, .pending, .met, .met, .met, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《昌都市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24da9e018c84f56b4741d3
原文节选
第八条（节选）　报刊、广播、电视、网络等传播媒介应当通过刊播公益广告等多种方式，宣传文明行为规范，
明示途径核对
-/
def check_e4ea37d0610d_8 : Rule := ⟨"报刊、广播、电视、网络等传播媒介", .means, "通过", "刊播公益广告等多种方式", "宣传文明行为规范"⟩
theorem rule_e4ea37d0610d_8 (e : Evidence) :
    review check_e4ea37d0610d_8 e = .met ↔ fulfilled check_e4ea37d0610d_8 e :=
  met_iff check_e4ea37d0610d_8 e
example : tests check_e4ea37d0610d_8 =
    [.pending, .met, .pending, .pending, .omitted, .pending, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《昌都市芒康盐井古盐田保护条例》
https://flk.npc.gov.cn/detail?id=ff8081818774f541018788486e760477
原文节选
第十六条（节选）　开发利用芒康盐井古盐田资源，应当与其历史价值、文化内涵、原有功能、内部结构相适应，
适应关系核对
-/
def check_32a775fc5d39_16 : Rule := ⟨"开发利用芒康盐井古盐田资源，", .relation, "与", "其历史价值、文化内涵、原有功能、内部结构", "相适应"⟩
theorem rule_32a775fc5d39_16 (e : Evidence) :
    review check_32a775fc5d39_16 e = .met ↔ fulfilled check_32a775fc5d39_16 e :=
  met_iff check_32a775fc5d39_16 e
example : tests check_32a775fc5d39_16 =
    [.pending, .pending, .pending, .met, .met, .met, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《昌都市芒康盐井古盐田保护条例》
https://flk.npc.gov.cn/detail?id=ff8081818774f541018788486e760477
原文节选
第十七条（节选）　市、芒康县人民政府旅游行政部门应当根据旅游发展规划，挖掘整合芒康盐井古盐田历史文化旅游资源，
遵照依据核对
-/
def check_32a775fc5d39_17 : Rule := ⟨"市、芒康县人民政府旅游行政部门", .source, "根据", "旅游发展规划", "挖掘整合芒康盐井古盐田历史文化旅游资源"⟩
theorem rule_32a775fc5d39_17 (e : Evidence) :
    review check_32a775fc5d39_17 e = .met ↔ fulfilled check_32a775fc5d39_17 e :=
  met_iff check_32a775fc5d39_17 e
example : tests check_32a775fc5d39_17 =
    [.met, .pending, .pending, .pending, .omitted, .pending, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

end LocalLaw.Supplement

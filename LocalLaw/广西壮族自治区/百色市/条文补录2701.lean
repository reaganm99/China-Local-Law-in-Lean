import LocalLaw.Benchmarks

/- 对照原文核对依据、途径、需结合的情形或两端的特定关系。所引对象及行为均保留其内部限定。
主体、条件、时点、例外和完整含义依赖全文及外部事实，其他分句另核。
关系型要求核对原文指明的衔接、协调等关系。其他类型还核对是否采取了相应行动。
依据版本、比较对象或判断标准不明确时保留待核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Benchmarks

/- 《百色市城市绿化条例》
https://flk.npc.gov.cn/detail?id=ff808181844230ec018552d5dbc3525a
原文节选
第十五条（节选）　城市其他江河、湖泊沿岸应当按照城市绿地系统专项规划进行绿化建设。
遵照依据核对
-/
def check_b254d3e25eaa_15 : Rule := ⟨"城市其他江河、湖泊沿岸", .source, "按照", "城市绿地系统专项规划", "进行绿化建设"⟩
theorem rule_b254d3e25eaa_15 (e : Evidence) :
    review check_b254d3e25eaa_15 e = .met ↔ fulfilled check_b254d3e25eaa_15 e :=
  met_iff check_b254d3e25eaa_15 e
example : tests check_b254d3e25eaa_15 =
    [.met, .pending, .pending, .pending, .omitted, .pending, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《百色市旧石器时代遗址保护条例》
https://flk.npc.gov.cn/detail?id=ff8081817a8ab2c4017a8e4fb0180419
原文节选
第十八条（节选）　在核定公布为各级文物保护单位的旧石器时代遗址建设控制地带内进行建设工程，应当与遗址周围的环境风貌相协调，
协调关系核对
-/
def check_751e73347d25_18 : Rule := ⟨"在核定公布为各级文物保护单位的旧石器时代遗址建设控制地带内进行建设工程，", .relation, "与", "遗址周围的环境风貌", "相协调"⟩
theorem rule_751e73347d25_18 (e : Evidence) :
    review check_751e73347d25_18 e = .met ↔ fulfilled check_751e73347d25_18 e :=
  met_iff check_751e73347d25_18 e
example : tests check_751e73347d25_18 =
    [.pending, .pending, .pending, .met, .met, .met, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

end LocalLaw.Supplement

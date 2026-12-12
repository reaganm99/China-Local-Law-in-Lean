import LocalLaw.Benchmarks

/- 对照原文核对依据、途径、需结合的情形或两端的特定关系。所引对象及行为均保留其内部限定。
主体、条件、时点、例外和完整含义依赖全文及外部事实，其他分句另核。
关系型要求核对原文指明的衔接、协调等关系。其他类型还核对是否采取了相应行动。
依据版本、比较对象或判断标准不明确时保留待核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Benchmarks

/- 《资阳市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760196616e57b444f6
原文节选
第十七条（节选）　向市人民代表大会常务委员会提出立法项目建议应当采用书面形式，一般包括地方性法规项目的名称、立法的必要性和可行性论证以及拟规范的主要事项、解决的主要问题。
明示途径核对
-/
def check_463c8cd5aa99_17 : Rule := ⟨"向市人民代表大会常务委员会提出立法项目建议", .means, "采用", "书面形式", "一般包括地方性法规项目的名称、立法的必要性和可行性论证以及拟规范的主要事项、解决的主要问题"⟩
theorem rule_463c8cd5aa99_17 (e : Evidence) :
    review check_463c8cd5aa99_17 e = .met ↔ fulfilled check_463c8cd5aa99_17 e :=
  met_iff check_463c8cd5aa99_17 e
example : tests check_463c8cd5aa99_17 =
    [.pending, .met, .pending, .pending, .omitted, .pending, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《资阳市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760196616e57b444f6
原文节选
第二十八条（节选）　市人民政府年度立法计划应当与市人民代表大会常务委员会的立法计划相衔接。
衔接关系核对
-/
def check_463c8cd5aa99_28 : Rule := ⟨"市人民政府年度立法计划", .relation, "与", "市人民代表大会常务委员会的立法计划", "相衔接"⟩
theorem rule_463c8cd5aa99_28 (e : Evidence) :
    review check_463c8cd5aa99_28 e = .met ↔ fulfilled check_463c8cd5aa99_28 e :=
  met_iff check_463c8cd5aa99_28 e
example : tests check_463c8cd5aa99_28 =
    [.pending, .pending, .pending, .met, .met, .met, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《资阳市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a0478d6ce77976
原文节选
第十九条（节选）　公园、广场、文化场馆等公共场所，应当根据需要设置文明建设宣传阵地。
遵照依据核对
-/
def check_8467c397cbfe_19 : Rule := ⟨"公园、广场、文化场馆等公共场所，", .source, "根据", "需要", "设置文明建设宣传阵地"⟩
theorem rule_8467c397cbfe_19 (e : Evidence) :
    review check_8467c397cbfe_19 e = .met ↔ fulfilled check_8467c397cbfe_19 e :=
  met_iff check_8467c397cbfe_19 e
example : tests check_8467c397cbfe_19 =
    [.met, .pending, .pending, .pending, .omitted, .pending, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

end LocalLaw.Supplement

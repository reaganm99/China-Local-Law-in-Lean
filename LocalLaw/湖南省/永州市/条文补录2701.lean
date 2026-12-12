import LocalLaw.Benchmarks

/- 对照原文核对依据、途径、需结合的情形或两端的特定关系。所引对象及行为均保留其内部限定。
主体、条件、时点、例外和完整含义依赖全文及外部事实，其他分句另核。
关系型要求核对原文指明的衔接、协调等关系。其他类型还核对是否采取了相应行动。
依据版本、比较对象或判断标准不明确时保留待核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Benchmarks

/- 《永州市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff8081819bdff3f7019be34661450e20
原文节选
第七条（节选）　市人民代表大会常务委员会应当根据实际需要设立基层立法联系点、立法研究基地，
遵照依据核对
-/
def check_bb2df585d2b3_7 : Rule := ⟨"市人民代表大会常务委员会", .source, "根据", "实际需要", "设立基层立法联系点、立法研究基地"⟩
theorem rule_bb2df585d2b3_7 (e : Evidence) :
    review check_bb2df585d2b3_7 e = .met ↔ fulfilled check_bb2df585d2b3_7 e :=
  met_iff check_bb2df585d2b3_7 e
example : tests check_bb2df585d2b3_7 =
    [.met, .pending, .pending, .pending, .omitted, .pending, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《永州市历史文化名城名镇名村保护条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb692801f2016928f18183024d
原文节选
第二十九条（节选）　历史文化名城、名镇、名村保护利用应当与其历史价值、艺术价值、科学价值、社会价值和文化价值相适应，
适应关系核对
-/
def check_a45f5beba1f6_29 : Rule := ⟨"历史文化名城、名镇、名村保护利用", .relation, "与", "其历史价值、艺术价值、科学价值、社会价值和文化价值", "相适应"⟩
theorem rule_a45f5beba1f6_29 (e : Evidence) :
    review check_a45f5beba1f6_29 e = .met ↔ fulfilled check_a45f5beba1f6_29 e :=
  met_iff check_a45f5beba1f6_29 e
example : tests check_a45f5beba1f6_29 =
    [.pending, .pending, .pending, .met, .met, .met, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

end LocalLaw.Supplement

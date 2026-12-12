import LocalLaw.Benchmarks

/- 对照原文核对依据、途径、需结合的情形或两端的特定关系。所引对象及行为均保留其内部限定。
主体、条件、时点、例外和完整含义依赖全文及外部事实，其他分句另核。
关系型要求核对原文指明的衔接、协调等关系。其他类型还核对是否采取了相应行动。
依据版本、比较对象或判断标准不明确时保留待核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Benchmarks

/- 《巴中市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601965cc4e9402124
原文节选
第五十八条（节选）　市人民代表大会及其常务委员会制定、修改、废止地方性法规，应当按照有关规定，将地方性法规草案报送省人民代表大会法制委员会和常务委员会法制工作机构征询意见。
遵照依据核对
-/
def check_a86a5b2b49ea_58 : Rule := ⟨"市人民代表大会及其常务委员会制定、修改、废止地方性法规，", .source, "按照", "有关规定", "将地方性法规草案报送省人民代表大会法制委员会和常务委员会法制工作机构征询意见"⟩
theorem rule_a86a5b2b49ea_58 (e : Evidence) :
    review check_a86a5b2b49ea_58 e = .met ↔ fulfilled check_a86a5b2b49ea_58 e :=
  met_iff check_a86a5b2b49ea_58 e
example : tests check_a86a5b2b49ea_58 =
    [.met, .pending, .pending, .pending, .omitted, .pending, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《巴中市石窟保护条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebf5e79aa4e0f
原文节选
第十五条（节选）　在石窟保护建设控制地带内新建建筑物、构筑物，其形式、风格、高度、体量、色调等应当与石窟历史风貌相协调。
协调关系核对
-/
def check_8a715ae5fc2c_15 : Rule := ⟨"在石窟保护建设控制地带内新建建筑物、构筑物，其形式、风格、高度、体量、色调等", .relation, "与", "石窟历史风貌", "相协调"⟩
theorem rule_8a715ae5fc2c_15 (e : Evidence) :
    review check_8a715ae5fc2c_15 e = .met ↔ fulfilled check_8a715ae5fc2c_15 e :=
  met_iff check_8a715ae5fc2c_15 e
example : tests check_8a715ae5fc2c_15 =
    [.pending, .pending, .pending, .met, .met, .met, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

end LocalLaw.Supplement

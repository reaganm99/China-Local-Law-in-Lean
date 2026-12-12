import LocalLaw.Benchmarks

/- 对照原文核对依据、途径、需结合的情形或两端的特定关系。所引对象及行为均保留其内部限定。
主体、条件、时点、例外和完整含义依赖全文及外部事实，其他分句另核。
关系型要求核对原文指明的衔接、协调等关系。其他类型还核对是否采取了相应行动。
依据版本、比较对象或判断标准不明确时保留待核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Benchmarks

/- 《马鞍山市文物保护条例》
https://flk.npc.gov.cn/detail?id=ff808181813cac0801814c3fec3a540f
原文节选
第十六条（节选）　在文物保护单位的建设控制地带内新建、改建建筑物、构筑物，其风格、高度、体量、色调等应当与该文物保护单位的周围环境风貌相协调，
协调关系核对
-/
def check_ca0e308ea003_16 : Rule := ⟨"在文物保护单位的建设控制地带内新建、改建建筑物、构筑物，其风格、高度、体量、色调等", .relation, "与", "该文物保护单位的周围环境风貌", "相协调"⟩
theorem rule_ca0e308ea003_16 (e : Evidence) :
    review check_ca0e308ea003_16 e = .met ↔ fulfilled check_ca0e308ea003_16 e :=
  met_iff check_ca0e308ea003_16 e
example : tests check_ca0e308ea003_16 =
    [.pending, .pending, .pending, .met, .met, .met, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

end LocalLaw.Supplement

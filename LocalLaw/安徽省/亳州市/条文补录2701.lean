import LocalLaw.Benchmarks

/- 对照原文核对依据、途径、需结合的情形或两端的特定关系。所引对象及行为均保留其内部限定。
主体、条件、时点、例外和完整含义依赖全文及外部事实，其他分句另核。
关系型要求核对原文指明的衔接、协调等关系。其他类型还核对是否采取了相应行动。
依据版本、比较对象或判断标准不明确时保留待核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Benchmarks

/- 《亳州国家历史文化名城保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282221016402
原文节选
第二十二条（节选）　根据保护规划需要建设文化旅游设施和管理用房的,其建筑物的体量、造型、风格和色彩,应当与文物古迹相协调。
协调关系核对
-/
def check_58af7047817d_22 : Rule := ⟨"根据保护规划需要建设文化旅游设施和管理用房的,其建筑物的体量、造型、风格和色彩,", .relation, "与", "文物古迹", "相协调"⟩
theorem rule_58af7047817d_22 (e : Evidence) :
    review check_58af7047817d_22 e = .met ↔ fulfilled check_58af7047817d_22 e :=
  met_iff check_58af7047817d_22 e
example : tests check_58af7047817d_22 =
    [.pending, .pending, .pending, .met, .met, .met, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

end LocalLaw.Supplement

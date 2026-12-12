import LocalLaw.Benchmarks

/- 对照原文核对依据、途径、需结合的情形或两端的特定关系。所引对象及行为均保留其内部限定。
主体、条件、时点、例外和完整含义依赖全文及外部事实，其他分句另核。
关系型要求核对原文指明的衔接、协调等关系。其他类型还核对是否采取了相应行动。
依据版本、比较对象或判断标准不明确时保留待核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Benchmarks

/- 《鄂州市长港河保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a08df582a45fed
原文节选
第十一条（节选）　市、区人民政府水行政主管部门应当依据长港河保护规划，对长港河进行勘界立桩、设立保护标志，
遵照依据核对
-/
def check_749cfb72197b_11 : Rule := ⟨"市、区人民政府水行政主管部门", .source, "依据", "长港河保护规划", "对长港河进行勘界立桩、设立保护标志"⟩
theorem rule_749cfb72197b_11 (e : Evidence) :
    review check_749cfb72197b_11 e = .met ↔ fulfilled check_749cfb72197b_11 e :=
  met_iff check_749cfb72197b_11 e
example : tests check_749cfb72197b_11 =
    [.met, .pending, .pending, .pending, .omitted, .pending, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《鄂州市餐饮服务业油烟污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a08df547be6ae0
原文节选
第十五条（节选）　排放油烟污染物的餐饮服务业经营者，应当按照规定安装与其经营规模、烹制工艺相匹配的油烟净化等污染防治设施，
遵照依据核对
-/
def check_641d34ee6e63_15 : Rule := ⟨"排放油烟污染物的餐饮服务业经营者，", .source, "按照", "规定", "安装与其经营规模、烹制工艺相匹配的油烟净化等污染防治设施"⟩
theorem rule_641d34ee6e63_15 (e : Evidence) :
    review check_641d34ee6e63_15 e = .met ↔ fulfilled check_641d34ee6e63_15 e :=
  met_iff check_641d34ee6e63_15 e
example : tests check_641d34ee6e63_15 =
    [.met, .pending, .pending, .pending, .omitted, .pending, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

end LocalLaw.Supplement

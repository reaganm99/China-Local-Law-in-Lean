import LocalLaw.Benchmarks

/- 对照原文核对依据、途径、需结合的情形或两端的特定关系。所引对象及行为均保留其内部限定。
主体、条件、时点、例外和完整含义依赖全文及外部事实，其他分句另核。
关系型要求核对原文指明的衔接、协调等关系。其他类型还核对是否采取了相应行动。
依据版本、比较对象或判断标准不明确时保留待核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Benchmarks

/- 《绥化市城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff808081736ba74201736ffd072a03ff
原文节选
第三十七条（节选）　活动期间应当按照国家噪声排放标准执行，
遵照依据核对
-/
def check_210b5451dcb0_37 : Rule := ⟨"活动期间", .source, "按照", "国家噪声排放标准", "执行"⟩
theorem rule_210b5451dcb0_37 (e : Evidence) :
    review check_210b5451dcb0_37 e = .met ↔ fulfilled check_210b5451dcb0_37 e :=
  met_iff check_210b5451dcb0_37 e
example : tests check_210b5451dcb0_37 =
    [.met, .pending, .pending, .pending, .omitted, .pending, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

end LocalLaw.Supplement

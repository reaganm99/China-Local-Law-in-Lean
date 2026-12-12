import LocalLaw.Benchmarks

/- 对照原文核对依据、途径、需结合的情形或两端的特定关系。所引对象及行为均保留其内部限定。
主体、条件、时点、例外和完整含义依赖全文及外部事实，其他分句另核。
关系型要求核对原文指明的衔接、协调等关系。其他类型还核对是否采取了相应行动。
依据版本、比较对象或判断标准不明确时保留待核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Benchmarks

/- 《甘肃省临夏回族自治州物业管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01967f044ee5582c
原文节选
第二十三条（节选）　物业管理区域划分应当按照国家和本省有关规定执行，
遵照依据核对
-/
def check_964f80f2700f_23 : Rule := ⟨"物业管理区域划分", .source, "按照", "国家和本省有关规定", "执行"⟩
theorem rule_964f80f2700f_23 (e : Evidence) :
    review check_964f80f2700f_23 e = .met ↔ fulfilled check_964f80f2700f_23 e :=
  met_iff check_964f80f2700f_23 e
example : tests check_964f80f2700f_23 =
    [.met, .pending, .pending, .pending, .omitted, .pending, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

end LocalLaw.Supplement

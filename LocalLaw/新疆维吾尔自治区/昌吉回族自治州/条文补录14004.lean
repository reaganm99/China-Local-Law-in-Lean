import LocalLaw.Benchmarks

/- 对照原文核对依据、途径、需结合的情形或两端的特定关系。所引对象及行为均保留其内部限定。
主体、条件、时点、例外和完整含义依赖全文及外部事实，其他分句另核。
关系型要求核对原文指明的衔接、协调等关系。其他类型还核对是否采取了相应行动。
依据版本、比较对象或判断标准不明确时保留待核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Benchmarks

/- 《昌吉回族自治州优质农产品生产条例》
https://flk.npc.gov.cn/detail?id=ff8081817a9a3557017a9f81fc601ebd
原文节选
第十条（节选）　县（市）人民政府应当按照国家绿色食品（原料）标准化生产基地标准，推进绿色食品（原料）标准化生产基地建设，
遵照依据核对
-/
def check_bc943311556c_10 : Rule := ⟨"县（市）人民政府", .source, "按照", "国家绿色食品（原料）标准化生产基地标准", "推进绿色食品（原料）标准化生产基地建设"⟩
theorem rule_bc943311556c_10 (e : Evidence) :
    review check_bc943311556c_10 e = .met ↔ fulfilled check_bc943311556c_10 e :=
  met_iff check_bc943311556c_10 e
example : tests check_bc943311556c_10 =
    [.met, .pending, .pending, .pending, .omitted, .pending, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

end LocalLaw.Supplement

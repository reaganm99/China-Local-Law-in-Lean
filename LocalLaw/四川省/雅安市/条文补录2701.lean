import LocalLaw.Benchmarks

/- 对照原文核对依据、途径、需结合的情形或两端的特定关系。所引对象及行为均保留其内部限定。
主体、条件、时点、例外和完整含义依赖全文及外部事实，其他分句另核。
关系型要求核对原文指明的衔接、协调等关系。其他类型还核对是否采取了相应行动。
依据版本、比较对象或判断标准不明确时保留待核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Benchmarks

/- 《雅安市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0194070974ed266b
原文节选
第二十条（节选）　市人民政府年度立法计划应当与市人民代表大会常务委员会的立法规划和年度立法计划相衔接。
衔接关系核对
-/
def check_6a796ffe9ec2_20 : Rule := ⟨"市人民政府年度立法计划", .relation, "与", "市人民代表大会常务委员会的立法规划和年度立法计划", "相衔接"⟩
theorem rule_6a796ffe9ec2_20 (e : Evidence) :
    review check_6a796ffe9ec2_20 e = .met ↔ fulfilled check_6a796ffe9ec2_20 e :=
  met_iff check_6a796ffe9ec2_20 e
example : tests check_6a796ffe9ec2_20 =
    [.pending, .pending, .pending, .met, .met, .met, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《雅安市城区公共停车场管理若干规定》
https://flk.npc.gov.cn/detail?id=ff8081818c24e05b018ca56c3102049a
原文节选
第九条（节选）　新建、改建、扩建的公共建筑、商业街区等建设项目，应当按照建筑物配建停车位标准和规划设计，配建、增（扩）建公共停车场。
遵照依据核对
-/
def check_27469e382ad1_9 : Rule := ⟨"新建、改建、扩建的公共建筑、商业街区等建设项目，", .source, "按照", "建筑物配建停车位标准和规划设计", "配建、增（扩）建公共停车场"⟩
theorem rule_27469e382ad1_9 (e : Evidence) :
    review check_27469e382ad1_9 e = .met ↔ fulfilled check_27469e382ad1_9 e :=
  met_iff check_27469e382ad1_9 e
example : tests check_27469e382ad1_9 =
    [.met, .pending, .pending, .pending, .omitted, .pending, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《雅安市新村聚居点管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282e90f271f8
原文节选
第二十条（节选）　具备集镇功能的新村聚居点公共场地应当按照城乡规划用途使用。
遵照依据核对
-/
def check_4242d7f52e37_20 : Rule := ⟨"具备集镇功能的新村聚居点公共场地", .source, "按照", "城乡规划用途", "使用"⟩
theorem rule_4242d7f52e37_20 (e : Evidence) :
    review check_4242d7f52e37_20 e = .met ↔ fulfilled check_4242d7f52e37_20 e :=
  met_iff check_4242d7f52e37_20 e
example : tests check_4242d7f52e37_20 =
    [.met, .pending, .pending, .pending, .omitted, .pending, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

end LocalLaw.Supplement

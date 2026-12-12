import LocalLaw.Benchmarks

/- 对照原文核对依据、途径、需结合的情形或两端的特定关系。所引对象及行为均保留其内部限定。
主体、条件、时点、例外和完整含义依赖全文及外部事实，其他分句另核。
关系型要求核对原文指明的衔接、协调等关系。其他类型还核对是否采取了相应行动。
依据版本、比较对象或判断标准不明确时保留待核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Benchmarks

/- 《新乡市卫河保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a06f504be655a0
原文节选
第二十七条（节选）　市、卫河流域县级人民政府应当按照流域城镇发展实际，统筹规划建设城镇污水收集和处理设施。
遵照依据核对
-/
def check_83843349cb10_27 : Rule := ⟨"市、卫河流域县级人民政府", .source, "按照", "流域城镇发展实际", "统筹规划建设城镇污水收集和处理设施"⟩
theorem rule_83843349cb10_27 (e : Evidence) :
    review check_83843349cb10_27 e = .met ↔ fulfilled check_83843349cb10_27 e :=
  met_iff check_83843349cb10_27 e
example : tests check_83843349cb10_27 =
    [.met, .pending, .pending, .pending, .omitted, .pending, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《新乡市大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a06f49d1c623c0
原文节选
第十八条（节选）　市、县（市、区）人民政府应当采取措施，推进产业结构调整，
明示途径核对
-/
def check_91996095d3f3_18 : Rule := ⟨"市、县（市、区）人民政府", .means, "采取", "措施", "推进产业结构调整"⟩
theorem rule_91996095d3f3_18 (e : Evidence) :
    review check_91996095d3f3_18 e = .met ↔ fulfilled check_91996095d3f3_18 e :=
  met_iff check_91996095d3f3_18 e
example : tests check_91996095d3f3_18 =
    [.pending, .met, .pending, .pending, .omitted, .pending, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《新乡市集中供热条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0192acce80fc5a87
原文节选
第十条（节选）　建设项目工程设计方案应当按照供热分项设计技术要求，同步满足供热设施所需的用地、用房、用水、用电以及信息网络等条件。
遵照依据核对
-/
def check_31d9dd2d0ee7_10 : Rule := ⟨"建设项目工程设计方案", .source, "按照", "供热分项设计技术要求", "同步满足供热设施所需的用地、用房、用水、用电以及信息网络等条件"⟩
theorem rule_31d9dd2d0ee7_10 (e : Evidence) :
    review check_31d9dd2d0ee7_10 e = .met ↔ fulfilled check_31d9dd2d0ee7_10 e :=
  met_iff check_31d9dd2d0ee7_10 e
example : tests check_31d9dd2d0ee7_10 =
    [.met, .pending, .pending, .pending, .omitted, .pending, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

end LocalLaw.Supplement

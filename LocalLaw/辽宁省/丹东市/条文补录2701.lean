import LocalLaw.Benchmarks

/- 对照原文核对依据、途径、需结合的情形或两端的特定关系。所引对象及行为均保留其内部限定。
主体、条件、时点、例外和完整含义依赖全文及外部事实，其他分句另核。
关系型要求核对原文指明的衔接、协调等关系。其他类型还核对是否采取了相应行动。
依据版本、比较对象或判断标准不明确时保留待核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Benchmarks

/- 《丹东市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff80818192289516019269dd99a44c16
原文节选
第十三条（节选）　年度立法计划应当与立法规划相衔接。
衔接关系核对
-/
def check_ceb1fe453721_13 : Rule := ⟨"年度立法计划", .relation, "与", "立法规划", "相衔接"⟩
theorem rule_ceb1fe453721_13 (e : Evidence) :
    review check_ceb1fe453721_13 e = .met ↔ fulfilled check_ceb1fe453721_13 e :=
  met_iff check_ceb1fe453721_13 e
example : tests check_ceb1fe453721_13 =
    [.pending, .pending, .pending, .met, .met, .met, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《丹东市养老服务条例》
https://flk.npc.gov.cn/detail?id=ff808181968021090196b49348cf322c
原文节选
第六十五条（节选）　市、县（市、区）人民政府及其有关部门应当按照各自职责和有关规定，对公办养老机构和接受财政补贴的养老服务机构的财务状况，
遵照依据核对
-/
def check_76b65bc62918_65 : Rule := ⟨"市、县（市、区）人民政府及其有关部门", .source, "按照", "各自职责和有关规定", "对公办养老机构和接受财政补贴的养老服务机构的财务状况"⟩
theorem rule_76b65bc62918_65 (e : Evidence) :
    review check_76b65bc62918_65 e = .met ↔ fulfilled check_76b65bc62918_65 e :=
  met_iff check_76b65bc62918_65 e
example : tests check_76b65bc62918_65 =
    [.met, .pending, .pending, .pending, .omitted, .pending, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《丹东市城乡规划条例》
https://flk.npc.gov.cn/detail?id=ff80818182257d32018261f775a92e79
原文节选
第十九条（节选）　建设项目应当按照规划许可内容实施。
遵照依据核对
-/
def check_afed4ad3c930_19 : Rule := ⟨"建设项目", .source, "按照", "规划许可内容", "实施"⟩
theorem rule_afed4ad3c930_19 (e : Evidence) :
    review check_afed4ad3c930_19 e = .met ↔ fulfilled check_afed4ad3c930_19 e :=
  met_iff check_afed4ad3c930_19 e
example : tests check_afed4ad3c930_19 =
    [.met, .pending, .pending, .pending, .omitted, .pending, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

end LocalLaw.Supplement

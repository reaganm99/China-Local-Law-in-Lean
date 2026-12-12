import LocalLaw.Benchmarks

/- 对照原文核对依据、途径、需结合的情形或两端的特定关系。所引对象及行为均保留其内部限定。
主体、条件、时点、例外和完整含义依赖全文及外部事实，其他分句另核。
关系型要求核对原文指明的衔接、协调等关系。其他类型还核对是否采取了相应行动。
依据版本、比较对象或判断标准不明确时保留待核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Benchmarks

/- 《辽阳市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff8081819a7c98d2019ac81e3645080c
原文节选
第五十八条（节选）　年度立法计划应当与立法规划相衔接。
衔接关系核对
-/
def check_4aa6790e2e10_58 : Rule := ⟨"年度立法计划", .relation, "与", "立法规划", "相衔接"⟩
theorem rule_4aa6790e2e10_58 (e : Evidence) :
    review check_4aa6790e2e10_58 e = .met ↔ fulfilled check_4aa6790e2e10_58 e :=
  met_iff check_4aa6790e2e10_58 e
example : tests check_4aa6790e2e10_58 =
    [.pending, .pending, .pending, .met, .met, .met, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《辽阳市城乡规划条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612813c47b545c
原文节选
第二十三条（节选）　以出让方式提供国有土地使用权的，在出让前，城乡规划主管部门应当依据控制性详细规划出具规划条件，作为国有土地使用权出让合同的组成部分。
遵照依据核对
-/
def check_bfe44ea86808_23 : Rule := ⟨"以出让方式提供国有土地使用权的，在出让前，城乡规划主管部门", .source, "依据", "控制性详细规划出具规划条件", "作为国有土地使用权出让合同的组成部分"⟩
theorem rule_bfe44ea86808_23 (e : Evidence) :
    review check_bfe44ea86808_23 e = .met ↔ fulfilled check_bfe44ea86808_23 e :=
  met_iff check_bfe44ea86808_23 e
example : tests check_bfe44ea86808_23 =
    [.met, .pending, .pending, .pending, .omitted, .pending, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《辽阳市生活垃圾分类管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817e008c43017e2ee579a778fc
原文节选
第十九条（节选）　市、县（市）区人民政府应当按照国家的相关规定，统一规范生活垃圾分类收集容器的规格、标识和颜色等。
遵照依据核对
-/
def check_83e6d764a761_19 : Rule := ⟨"市、县（市）区人民政府", .source, "按照", "国家的相关规定", "统一规范生活垃圾分类收集容器的规格、标识和颜色等"⟩
theorem rule_83e6d764a761_19 (e : Evidence) :
    review check_83e6d764a761_19 e = .met ↔ fulfilled check_83e6d764a761_19 e :=
  met_iff check_83e6d764a761_19 e
example : tests check_83e6d764a761_19 =
    [.met, .pending, .pending, .pending, .omitted, .pending, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

end LocalLaw.Supplement

import LocalLaw.Benchmarks

/- 对照原文核对依据、途径、需结合的情形或两端的特定关系。所引对象及行为均保留其内部限定。
主体、条件、时点、例外和完整含义依赖全文及外部事实，其他分句另核。
关系型要求核对原文指明的衔接、协调等关系。其他类型还核对是否采取了相应行动。
依据版本、比较对象或判断标准不明确时保留待核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Benchmarks

/- 《许昌市政务服务条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72c4f019a6b56a67a4f42
原文节选
第十二条（节选）　政务服务管理部门、政务服务部门应当按照安全可控、成熟可靠、适度超前的原则，探索运用大数据、人工智能、区块链等数字技术，
遵照依据核对
-/
def check_c8ebe208d210_12 : Rule := ⟨"政务服务管理部门、政务服务部门", .source, "按照", "安全可控、成熟可靠、适度超前的原则", "探索运用大数据、人工智能、区块链等数字技术"⟩
theorem rule_c8ebe208d210_12 (e : Evidence) :
    review check_c8ebe208d210_12 e = .met ↔ fulfilled check_c8ebe208d210_12 e :=
  met_iff check_c8ebe208d210_12 e
example : tests check_c8ebe208d210_12 =
    [.met, .pending, .pending, .pending, .omitted, .pending, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《许昌市餐厨垃圾管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a06f6afb044768
原文节选
第十二条（节选）　城市管理部门应当通过公开招标等公平竞争方式确定餐厨垃圾收集、运输、处理企业，
明示途径核对
-/
def check_00fb21695229_12 : Rule := ⟨"城市管理部门", .means, "通过", "公开招标等公平竞争方式", "确定餐厨垃圾收集、运输、处理企业"⟩
theorem rule_00fb21695229_12 (e : Evidence) :
    review check_00fb21695229_12 e = .met ↔ fulfilled check_00fb21695229_12 e :=
  met_iff check_00fb21695229_12 e
example : tests check_00fb21695229_12 =
    [.pending, .met, .pending, .pending, .omitted, .pending, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

end LocalLaw.Supplement

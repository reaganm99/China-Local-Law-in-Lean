import LocalLaw.Benchmarks

/- 对照原文核对依据、途径、需结合的情形或两端的特定关系。所引对象及行为均保留其内部限定。
主体、条件、时点、例外和完整含义依赖全文及外部事实，其他分句另核。
关系型要求核对原文指明的衔接、协调等关系。其他类型还核对是否采取了相应行动。
依据版本、比较对象或判断标准不明确时保留待核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Benchmarks

/- 《池州市古建筑保护条例》
https://flk.npc.gov.cn/detail?id=ff8081817d283644017d2b649a9f0459
原文节选
第十一条（节选）　市、县、区人民政府和九华山风景区管委会及其相关部门应当按照古建筑传承弘扬和保护利用的实际需要，加强专业人员培养和队伍建设，
遵照依据核对
-/
def check_d8df5b731ae0_11 : Rule := ⟨"市、县、区人民政府和九华山风景区管委会及其相关部门", .source, "按照", "古建筑传承弘扬和保护利用的实际需要", "加强专业人员培养和队伍建设"⟩
theorem rule_d8df5b731ae0_11 (e : Evidence) :
    review check_d8df5b731ae0_11 e = .met ↔ fulfilled check_d8df5b731ae0_11 e :=
  met_iff check_d8df5b731ae0_11 e
example : tests check_d8df5b731ae0_11 =
    [.met, .pending, .pending, .pending, .omitted, .pending, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

end LocalLaw.Supplement

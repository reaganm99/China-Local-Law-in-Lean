import LocalLaw.Benchmarks

/- 对照原文核对依据、途径、需结合的情形或两端的特定关系。所引对象及行为均保留其内部限定。
主体、条件、时点、例外和完整含义依赖全文及外部事实，其他分句另核。
关系型要求核对原文指明的衔接、协调等关系。其他类型还核对是否采取了相应行动。
依据版本、比较对象或判断标准不明确时保留待核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Benchmarks

/- 《荆州古城保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a0475832b7033d
原文节选
第十三条（节选）　古城保护规划、专项规划应当与土地利用、环境保护、交通运输、水利、林业等其他专项规划相协调。
协调关系核对
-/
def check_be6abbd573cf_13 : Rule := ⟨"古城保护规划、专项规划", .relation, "与", "土地利用、环境保护、交通运输、水利、林业等其他专项规划", "相协调"⟩
theorem rule_be6abbd573cf_13 (e : Evidence) :
    review check_be6abbd573cf_13 e = .met ↔ fulfilled check_be6abbd573cf_13 e :=
  met_iff check_be6abbd573cf_13 e
example : tests check_be6abbd573cf_13 =
    [.pending, .pending, .pending, .met, .met, .met, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《荆州市沮漳河流域保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a04758c2610350
原文节选
第九条（节选）　市、区人民政府编制本行政区域的水生态环境保护规划，应当与沮漳河流域水生态环境保护规划相衔接。
衔接关系核对
-/
def check_eec162da5149_9 : Rule := ⟨"市、区人民政府编制本行政区域的水生态环境保护规划，", .relation, "与", "沮漳河流域水生态环境保护规划", "相衔接"⟩
theorem rule_eec162da5149_9 (e : Evidence) :
    review check_eec162da5149_9 e = .met ↔ fulfilled check_eec162da5149_9 e :=
  met_iff check_eec162da5149_9 e
example : tests check_eec162da5149_9 =
    [.pending, .pending, .pending, .met, .met, .met, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《荆州市沮漳河流域保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a04758c2610350
原文节选
第十二条（节选）　市、区人民政府应当根据沮漳河岸线保护和利用规划，严格控制岸线开发建设，
遵照依据核对
-/
def check_eec162da5149_12 : Rule := ⟨"市、区人民政府", .source, "根据", "沮漳河岸线保护和利用规划", "严格控制岸线开发建设"⟩
theorem rule_eec162da5149_12 (e : Evidence) :
    review check_eec162da5149_12 e = .met ↔ fulfilled check_eec162da5149_12 e :=
  met_iff check_eec162da5149_12 e
example : tests check_eec162da5149_12 =
    [.met, .pending, .pending, .pending, .omitted, .pending, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《荆州市长湖保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a04759ad6b7557
原文节选
第三十一条（节选）　市、区人民政府和纪南生态文化旅游区管理委员会应当采取清淤疏浚、调水引流、河湖连通等措施，综合治理长湖流域水生态系统。
明示途径核对
-/
def check_da85bf6c716e_31 : Rule := ⟨"市、区人民政府和纪南生态文化旅游区管理委员会", .means, "采取", "清淤疏浚、调水引流、河湖连通等措施", "综合治理长湖流域水生态系统"⟩
theorem rule_da85bf6c716e_31 (e : Evidence) :
    review check_da85bf6c716e_31 e = .met ↔ fulfilled check_da85bf6c716e_31 e :=
  met_iff check_da85bf6c716e_31 e
example : tests check_da85bf6c716e_31 =
    [.pending, .met, .pending, .pending, .omitted, .pending, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

end LocalLaw.Supplement

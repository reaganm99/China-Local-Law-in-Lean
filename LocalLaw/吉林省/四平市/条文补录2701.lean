import LocalLaw.Benchmarks

/- 对照原文核对依据、途径、需结合的情形或两端的特定关系。所引对象及行为均保留其内部限定。
主体、条件、时点、例外和完整含义依赖全文及外部事实，其他分句另核。
关系型要求核对原文指明的衔接、协调等关系。其他类型还核对是否采取了相应行动。
依据版本、比较对象或判断标准不明确时保留待核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Benchmarks

/- 《四平市人民代表大会常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e241e62131
原文节选
第六条（节选）　编制立法规划和拟订年度立法计划，应当根据经济社会发展和民主法治建设的需要，广泛征求意见，
遵照依据核对
-/
def check_3315e9bdf69c_6 : Rule := ⟨"编制立法规划和拟订年度立法计划，", .source, "根据", "经济社会发展和民主法治建设的需要", "广泛征求意见"⟩
theorem rule_3315e9bdf69c_6 (e : Evidence) :
    review check_3315e9bdf69c_6 e = .met ↔ fulfilled check_3315e9bdf69c_6 e :=
  met_iff check_3315e9bdf69c_6 e
example : tests check_3315e9bdf69c_6 =
    [.met, .pending, .pending, .pending, .omitted, .pending, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《四平市市区饮用水水源地保护条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440cda01a1853f48ad2e97
原文节选
第十一条（节选）　水源地上游河流的入库口应当采取建设水源涵养林、植被缓冲带和隔离带等治理措施，净化入库河流水质。
明示途径核对
-/
def check_5058bfab234b_11 : Rule := ⟨"水源地上游河流的入库口", .means, "采取", "建设水源涵养林、植被缓冲带和隔离带等治理措施", "净化入库河流水质"⟩
theorem rule_5058bfab234b_11 (e : Evidence) :
    review check_5058bfab234b_11 e = .met ↔ fulfilled check_5058bfab234b_11 e :=
  met_iff check_5058bfab234b_11 e
example : tests check_5058bfab234b_11 =
    [.pending, .met, .pending, .pending, .omitted, .pending, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《四平市机动车停车条例》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d017452809cf0105d
原文节选
第十二条（节选）　具体收费范围、标准等应当按照市、县（市）政府有关规定执行。
遵照依据核对
-/
def check_c5f4d9d4e108_12 : Rule := ⟨"具体收费范围、标准等", .source, "按照", "市、县（市）政府有关规定", "执行"⟩
theorem rule_c5f4d9d4e108_12 (e : Evidence) :
    review check_c5f4d9d4e108_12 e = .met ↔ fulfilled check_c5f4d9d4e108_12 e :=
  met_iff check_c5f4d9d4e108_12 e
example : tests check_c5f4d9d4e108_12 =
    [.met, .pending, .pending, .pending, .omitted, .pending, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《四平市物质文化遗产保护条例》
https://flk.npc.gov.cn/detail?id=ff8081817e581772017e7b712ead29a1
原文节选
第七条（节选）　物质文化遗产保护主管部门应当按照管理权限和有关规定，对物质文化遗产进行分类建档，
遵照依据核对
-/
def check_acbcc32b65b7_7 : Rule := ⟨"物质文化遗产保护主管部门", .source, "按照", "管理权限和有关规定", "对物质文化遗产进行分类建档"⟩
theorem rule_acbcc32b65b7_7 (e : Evidence) :
    review check_acbcc32b65b7_7 e = .met ↔ fulfilled check_acbcc32b65b7_7 e :=
  met_iff check_acbcc32b65b7_7 e
example : tests check_acbcc32b65b7_7 =
    [.met, .pending, .pending, .pending, .omitted, .pending, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

end LocalLaw.Supplement

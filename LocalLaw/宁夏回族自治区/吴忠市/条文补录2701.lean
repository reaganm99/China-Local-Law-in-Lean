import LocalLaw.Benchmarks

/- 对照原文核对依据、途径、需结合的情形或两端的特定关系。所引对象及行为均保留其内部限定。
主体、条件、时点、例外和完整含义依赖全文及外部事实，其他分句另核。
关系型要求核对原文指明的衔接、协调等关系。其他类型还核对是否采取了相应行动。
依据版本、比较对象或判断标准不明确时保留待核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Benchmarks

/- 《吴忠市停车场条例》
https://flk.npc.gov.cn/detail?id=ff8081818b288414018b41f101967e3b
原文节选
第十条（节选）　政府储备土地中应当根据控制性详细规划确保公共停车场建设用地。
遵照依据核对
-/
def check_566527715ce2_10 : Rule := ⟨"政府储备土地中", .source, "根据", "控制性详细规划", "确保公共停车场建设用地"⟩
theorem rule_566527715ce2_10 (e : Evidence) :
    review check_566527715ce2_10 e = .met ↔ fulfilled check_566527715ce2_10 e :=
  met_iff check_566527715ce2_10 e
example : tests check_566527715ce2_10 =
    [.met, .pending, .pending, .pending, .omitted, .pending, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《吴忠市红色文化遗址保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282c93516fb1
原文节选
第二十九条（节选）　市、县级人民政府应当按照红色文化遗址保护规划，合理利用红色文化遗址资源，
遵照依据核对
-/
def check_7dbe70dc532a_29 : Rule := ⟨"市、县级人民政府", .source, "按照", "红色文化遗址保护规划", "合理利用红色文化遗址资源"⟩
theorem rule_7dbe70dc532a_29 (e : Evidence) :
    review check_7dbe70dc532a_29 e = .met ↔ fulfilled check_7dbe70dc532a_29 e :=
  met_iff check_7dbe70dc532a_29 e
example : tests check_7dbe70dc532a_29 =
    [.met, .pending, .pending, .pending, .omitted, .pending, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

end LocalLaw.Supplement

import LocalLaw.Benchmarks

/- 对照原文核对依据、途径、需结合的情形或两端的特定关系。所引对象及行为均保留其内部限定。
主体、条件、时点、例外和完整含义依赖全文及外部事实，其他分句另核。
关系型要求核对原文指明的衔接、协调等关系。其他类型还核对是否采取了相应行动。
依据版本、比较对象或判断标准不明确时保留待核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Benchmarks

/- 《湖州市客运出租汽车管理条例》
https://flk.npc.gov.cn/detail?id=ff80818189b5beeb018a026acd11619f
原文节选
第九条（节选）　巡游车营运权的授予应当依照《浙江省道路运输条例》相关规定执行。
遵照依据核对
-/
def check_7a0e1e066337_9 : Rule := ⟨"巡游车营运权的授予", .source, "依照", "《浙江省道路运输条例》相关规定", "执行"⟩
theorem rule_7a0e1e066337_9 (e : Evidence) :
    review check_7a0e1e066337_9 e = .met ↔ fulfilled check_7a0e1e066337_9 e :=
  met_iff check_7a0e1e066337_9 e
example : tests check_7a0e1e066337_9 =
    [.met, .pending, .pending, .pending, .omitted, .pending, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《湖州市电梯使用安全条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6200715a0163fc5986ce713e
原文节选
第十七条（节选）　市、县（区）人民政府应当根据本行政区域内电梯使用安全工作的实际需要，建立电梯重大修理、改造、更新经费筹集机制。
遵照依据核对
-/
def check_f53673ae11d6_17 : Rule := ⟨"市、县（区）人民政府", .source, "根据", "本行政区域内电梯使用安全工作的实际需要", "建立电梯重大修理、改造、更新经费筹集机制"⟩
theorem rule_f53673ae11d6_17 (e : Evidence) :
    review check_f53673ae11d6_17 e = .met ↔ fulfilled check_f53673ae11d6_17 e :=
  met_iff check_f53673ae11d6_17 e
example : tests check_f53673ae11d6_17 =
    [.met, .pending, .pending, .pending, .omitted, .pending, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

end LocalLaw.Supplement

import LocalLaw.Benchmarks

/- 对照原文核对依据、途径、需结合的情形或两端的特定关系。所引对象及行为均保留其内部限定。
主体、条件、时点、例外和完整含义依赖全文及外部事实，其他分句另核。
关系型要求核对原文指明的衔接、协调等关系。其他类型还核对是否采取了相应行动。
依据版本、比较对象或判断标准不明确时保留待核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Benchmarks

/- 《固原市北朝隋唐墓地保护条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb65c68cfd0167975f005e1ddb
原文节选
第十七条（节选）　建筑风格、高度、体量、色调等应当与固原北朝隋唐墓地的历史风貌和自然环境相协调。
协调关系核对
-/
def check_0562b9d3673a_17 : Rule := ⟨"建筑风格、高度、体量、色调等", .relation, "与", "固原北朝隋唐墓地的历史风貌和自然环境", "相协调"⟩
theorem rule_0562b9d3673a_17 (e : Evidence) :
    review check_0562b9d3673a_17 e = .met ↔ fulfilled check_0562b9d3673a_17 e :=
  met_iff check_0562b9d3673a_17 e
example : tests check_0562b9d3673a_17 =
    [.pending, .pending, .pending, .met, .met, .met, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《固原市清水河流域协同保护条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72c4f019a2a239c2c1150
原文节选
第十六条（节选）　排放工业废水的企业应当采用清洁生产工艺和技术等有效措施，加强污染治理设施建设和运行管理，
明示途径核对
-/
def check_d2570a9d85b9_16 : Rule := ⟨"排放工业废水的企业", .means, "采用", "清洁生产工艺和技术等有效措施", "加强污染治理设施建设和运行管理"⟩
theorem rule_d2570a9d85b9_16 (e : Evidence) :
    review check_d2570a9d85b9_16 e = .met ↔ fulfilled check_d2570a9d85b9_16 e :=
  met_iff check_d2570a9d85b9_16 e
example : tests check_d2570a9d85b9_16 =
    [.pending, .met, .pending, .pending, .omitted, .pending, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《固原市红色文化遗址保护条例》
https://flk.npc.gov.cn/detail?id=ff8080816f21a161016f36d6f28a64f3
原文节选
第三十一条（节选）　市、县（区）人民政府应当按照红色文化遗址保护专项规划，合理利用红色文化遗址资源，
遵照依据核对
-/
def check_131dc940e8c6_31 : Rule := ⟨"市、县（区）人民政府", .source, "按照", "红色文化遗址保护专项规划", "合理利用红色文化遗址资源"⟩
theorem rule_131dc940e8c6_31 (e : Evidence) :
    review check_131dc940e8c6_31 e = .met ↔ fulfilled check_131dc940e8c6_31 e :=
  met_iff check_131dc940e8c6_31 e
example : tests check_131dc940e8c6_31 =
    [.met, .pending, .pending, .pending, .omitted, .pending, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

end LocalLaw.Supplement

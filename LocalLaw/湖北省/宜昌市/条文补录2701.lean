import LocalLaw.Benchmarks

/- 对照原文核对依据、途径、需结合的情形或两端的特定关系。所引对象及行为均保留其内部限定。
主体、条件、时点、例外和完整含义依赖全文及外部事实，其他分句另核。
关系型要求核对原文指明的衔接、协调等关系。其他类型还核对是否采取了相应行动。
依据版本、比较对象或判断标准不明确时保留待核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Benchmarks

/- 《宜昌市城区滨江风貌管理条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72aa4019a5324058827f8
原文节选
第三十四条（节选）　市、市辖区人民政府应当采取措施，调查和传承宜昌特色历史文化资源，
明示途径核对
-/
def check_6fdaed2cfb66_34 : Rule := ⟨"市、市辖区人民政府", .means, "采取", "措施", "调查和传承宜昌特色历史文化资源"⟩
theorem rule_6fdaed2cfb66_34 (e : Evidence) :
    review check_6fdaed2cfb66_34 e = .met ↔ fulfilled check_6fdaed2cfb66_34 e :=
  met_iff check_6fdaed2cfb66_34 e
example : tests check_6fdaed2cfb66_34 =
    [.pending, .met, .pending, .pending, .omitted, .pending, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《宜昌市沮漳河流域保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a032c950582a3f
原文节选
第九条（节选）　县级以上地方人民政府编制本行政区域的水生态环境保护规划应当与沮漳河流域水生态环境保护规划相衔接。
衔接关系核对
-/
def check_5322ac292f95_9 : Rule := ⟨"县级以上地方人民政府编制本行政区域的水生态环境保护规划", .relation, "与", "沮漳河流域水生态环境保护规划", "相衔接"⟩
theorem rule_5322ac292f95_9 (e : Evidence) :
    review check_5322ac292f95_9 e = .met ↔ fulfilled check_5322ac292f95_9 e :=
  met_iff check_5322ac292f95_9 e
example : tests check_5322ac292f95_9 =
    [.pending, .pending, .pending, .met, .met, .met, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《宜昌市黄柏河流域保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a032c903c81527
原文节选
第二十八条（节选）　流域内突发水污染事件时，各级人民政府应当按照本市突发环境事件应急预案的要求，立即启动水污染事故应急预案，
遵照依据核对
-/
def check_97c124674c42_28 : Rule := ⟨"流域内突发水污染事件时，各级人民政府", .source, "按照", "本市突发环境事件应急预案的要求", "立即启动水污染事故应急预案"⟩
theorem rule_97c124674c42_28 (e : Evidence) :
    review check_97c124674c42_28 e = .met ↔ fulfilled check_97c124674c42_28 e :=
  met_iff check_97c124674c42_28 e
example : tests check_97c124674c42_28 =
    [.met, .pending, .pending, .pending, .omitted, .pending, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

end LocalLaw.Supplement

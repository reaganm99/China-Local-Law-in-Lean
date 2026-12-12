import LocalLaw.Benchmarks

/- 对照原文核对依据、途径、需结合的情形或两端的特定关系。所引对象及行为均保留其内部限定。
主体、条件、时点、例外和完整含义依赖全文及外部事实，其他分句另核。
关系型要求核对原文指明的衔接、协调等关系。其他类型还核对是否采取了相应行动。
依据版本、比较对象或判断标准不明确时保留待核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Benchmarks

/- 《大庆市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff808181968021090196a34f25aa49c6
原文节选
第二十四条（节选）　市人民代表大会有关的专门委员会、常务委员会工作机构和市人民政府法制工作机构应当根据需要，对立法建议项目进行调研、评估和论证，
遵照依据核对
-/
def check_11d725c005da_24 : Rule := ⟨"市人民代表大会有关的专门委员会、常务委员会工作机构和市人民政府法制工作机构", .source, "根据", "需要", "对立法建议项目进行调研、评估和论证"⟩
theorem rule_11d725c005da_24 (e : Evidence) :
    review check_11d725c005da_24 e = .met ↔ fulfilled check_11d725c005da_24 e :=
  met_iff check_11d725c005da_24 e
example : tests check_11d725c005da_24 =
    [.met, .pending, .pending, .pending, .omitted, .pending, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《大庆市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff808181968021090196a34f25aa49c6
原文节选
第九十三条（节选）　市人民代表大会有关的专门委员会、常务委员会法制工作机构应当按照规定要求，将审查情况向提出审查建议的国家机关和社会团体、企业事业组织以及公民反馈，
遵照依据核对
-/
def check_11d725c005da_93 : Rule := ⟨"市人民代表大会有关的专门委员会、常务委员会法制工作机构", .source, "按照", "规定要求", "将审查情况向提出审查建议的国家机关和社会团体、企业事业组织以及公民反馈"⟩
theorem rule_11d725c005da_93 (e : Evidence) :
    review check_11d725c005da_93 e = .met ↔ fulfilled check_11d725c005da_93 e :=
  met_iff check_11d725c005da_93 e
example : tests check_11d725c005da_93 =
    [.met, .pending, .pending, .pending, .omitted, .pending, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《大庆市物业服务和管理条例》
https://flk.npc.gov.cn/detail?id=ff80818198a7eafa0198dfe8468c0477
原文节选
第二十一条（节选）　表决应当采用记名投票方式进行。
明示途径核对
-/
def check_cbae8a51b995_21 : Rule := ⟨"表决", .means, "采用", "记名投票方式", "进行"⟩
theorem rule_cbae8a51b995_21 (e : Evidence) :
    review check_cbae8a51b995_21 e = .met ↔ fulfilled check_cbae8a51b995_21 e :=
  met_iff check_cbae8a51b995_21 e
example : tests check_cbae8a51b995_21 =
    [.pending, .met, .pending, .pending, .omitted, .pending, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

end LocalLaw.Supplement

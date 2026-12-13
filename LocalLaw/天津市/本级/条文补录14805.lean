import LocalLaw.Benchmarks

/- 对照原文核对依据、途径、需结合的情形或两端的特定关系。所引对象及行为均保留其内部限定。
主体、条件、时点、例外和完整含义依赖全文及外部事实，其他分句另核。
关系型要求核对原文指明的衔接、协调等关系。其他类型还核对是否采取了相应行动。
依据版本、比较对象或判断标准不明确时保留待核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Benchmarks

/- 《天津市地方金融监督管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96a292396016b7e829db52567
原文节选
第十七条（节选）　典当行应当按照平等、自愿、诚信、互利原则开展业务活动，
遵照依据核对
-/
def check_c6df7d35eabf_17 : Rule := ⟨"典当行", .source, "按照", "平等、自愿、诚信、互利原则", "开展业务活动"⟩
theorem rule_c6df7d35eabf_17 (e : Evidence) :
    review check_c6df7d35eabf_17 e = .met ↔ fulfilled check_c6df7d35eabf_17 e :=
  met_iff check_c6df7d35eabf_17 e
example : tests check_c6df7d35eabf_17 =
    [.met, .pending, .pending, .pending, .omitted, .pending, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《天津市预防未成年人犯罪条例》
https://flk.npc.gov.cn/detail?id=ff8081818364d9f60183cb30145059a0
原文节选
第四十二条（节选）　办案人员在办理案件的过程中应当根据未成年人的生理、心理特点和犯罪的情况，对未成年人进行法治教育和心理疏导；
遵照依据核对
-/
def check_7748fcb17c58_42 : Rule := ⟨"办案人员在办理案件的过程中", .source, "根据", "未成年人的生理、心理特点和犯罪的情况", "对未成年人进行法治教育和心理疏导"⟩
theorem rule_7748fcb17c58_42 (e : Evidence) :
    review check_7748fcb17c58_42 e = .met ↔ fulfilled check_7748fcb17c58_42 e :=
  met_iff check_7748fcb17c58_42 e
example : tests check_7748fcb17c58_42 =
    [.met, .pending, .pending, .pending, .omitted, .pending, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

end LocalLaw.Supplement

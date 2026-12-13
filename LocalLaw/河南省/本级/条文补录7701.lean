import LocalLaw.PairedPrinciples

/- 分开核对同一项工作中的两个方面以及原文明示的关系。
多个并列原则中仅选一组。各方面如何落实、关系如何认定以及其余原则均需结合原文另核。
不从原则的文字直接推断具体措施或责任。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.PairedPrinciples

/- 《河南省信阳南湾水库饮用水水源保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a040e2250046dd
原文节选
第十一条（节选）　南湾水库汇水区域内的产业开发、景观建设等，应当坚持经济发展和水源保护相协调的原则，
协同原则与两端核对
-/
def check_396681e8ad0c_11 : Rule :=
  ⟨"南湾水库汇水区域内的产业开发、景观建设等，应当坚持", "经济发展", "水源保护", .coordinate⟩
theorem rule_396681e8ad0c_11 (e : Evidence) :
    review check_396681e8ad0c_11 e = .matched ↔ confirmed check_396681e8ad0c_11 e :=
  matched_iff check_396681e8ad0c_11 e
example : tests check_396681e8ad0c_11 =
    [.matched, .outside, .pending, .leftMissing, .rightMissing, .bothMissing,
     .pending, .pending, .pending, .mismatch, .mismatch, .matched, .mismatch, .mismatch, .mismatch, .mismatch, .mismatch, .mismatch, .mismatch, .mismatch, .mismatch, .mismatch, .mismatch] := by rfl

/- 《河南省发展老年助餐服务规定》
https://flk.npc.gov.cn/detail?id=ff8081819b5e239c019b67e31eb624f9
原文节选
第六条（节选）　老年助餐服务场所选址应当坚持统筹利用现有资源和适度新建相结合，
协同原则与两端核对
-/
def check_29f7a5152ef7_6 : Rule :=
  ⟨"老年助餐服务场所选址应当坚持", "统筹利用现有资源", "适度新建", .combine⟩
theorem rule_29f7a5152ef7_6 (e : Evidence) :
    review check_29f7a5152ef7_6 e = .matched ↔ confirmed check_29f7a5152ef7_6 e :=
  matched_iff check_29f7a5152ef7_6 e
example : tests check_29f7a5152ef7_6 =
    [.matched, .outside, .pending, .leftMissing, .rightMissing, .bothMissing,
     .pending, .pending, .pending, .mismatch, .matched, .mismatch, .mismatch, .mismatch, .mismatch, .mismatch, .mismatch, .mismatch, .mismatch, .mismatch, .mismatch, .mismatch, .mismatch] := by rfl

/- 《河南省城市房地产开发经营管理条例》
https://flk.npc.gov.cn/detail?id=ff808181971b86bf01975dd71cf06c9e
原文节选
第十三条（节选）　确定房地产开发项目，应当坚持旧区改造和新区建设相结合的原则，
协同原则与两端核对
-/
def check_05959a896a9e_13 : Rule :=
  ⟨"确定房地产开发项目，应当坚持", "旧区改造", "新区建设", .combine⟩
theorem rule_05959a896a9e_13 (e : Evidence) :
    review check_05959a896a9e_13 e = .matched ↔ confirmed check_05959a896a9e_13 e :=
  matched_iff check_05959a896a9e_13 e
example : tests check_05959a896a9e_13 =
    [.matched, .outside, .pending, .leftMissing, .rightMissing, .bothMissing,
     .pending, .pending, .pending, .mismatch, .matched, .mismatch, .mismatch, .mismatch, .mismatch, .mismatch, .mismatch, .mismatch, .mismatch, .mismatch, .mismatch, .mismatch, .mismatch] := by rfl

/- 《河南省消费者权益保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d360fc1293
原文节选
第三条（节选）　消费者合法权益保护实行国家保护、社会监督和经营者自律相结合的原则。
协同原则与两端核对
-/
def check_c45a9b0f604d_3 : Rule :=
  ⟨"消费者合法权益保护实行", "社会监督", "经营者自律", .combine⟩
theorem rule_c45a9b0f604d_3 (e : Evidence) :
    review check_c45a9b0f604d_3 e = .matched ↔ confirmed check_c45a9b0f604d_3 e :=
  matched_iff check_c45a9b0f604d_3 e
example : tests check_c45a9b0f604d_3 =
    [.matched, .outside, .pending, .leftMissing, .rightMissing, .bothMissing,
     .pending, .pending, .pending, .mismatch, .matched, .mismatch, .mismatch, .mismatch, .mismatch, .mismatch, .mismatch, .mismatch, .mismatch, .mismatch, .mismatch, .mismatch, .mismatch] := by rfl

/- 《河南省防震减灾条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d87dfc1773
原文节选
第三条（节选）　防震减灾工作，实行预防为主、防御与救助相结合的方针。
协同原则与两端核对
-/
def check_8ce0bf711ffe_3 : Rule :=
  ⟨"防震减灾工作，实行", "防御", "救助", .combine⟩
theorem rule_8ce0bf711ffe_3 (e : Evidence) :
    review check_8ce0bf711ffe_3 e = .matched ↔ confirmed check_8ce0bf711ffe_3 e :=
  matched_iff check_8ce0bf711ffe_3 e
example : tests check_8ce0bf711ffe_3 =
    [.matched, .outside, .pending, .leftMissing, .rightMissing, .bothMissing,
     .pending, .pending, .pending, .mismatch, .matched, .mismatch, .mismatch, .mismatch, .mismatch, .mismatch, .mismatch, .mismatch, .mismatch, .mismatch, .mismatch, .mismatch, .mismatch] := by rfl

/- 《河南省防震减灾条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d87dfc1773
原文节选
第二十五条（节选）　地震灾害预防，坚持工程性预防措施和非工程性预防措施相结合的原则。
协同原则与两端核对
-/
def check_8ce0bf711ffe_25 : Rule :=
  ⟨"地震灾害预防，坚持", "工程性预防措施", "非工程性预防措施", .combine⟩
theorem rule_8ce0bf711ffe_25 (e : Evidence) :
    review check_8ce0bf711ffe_25 e = .matched ↔ confirmed check_8ce0bf711ffe_25 e :=
  matched_iff check_8ce0bf711ffe_25 e
example : tests check_8ce0bf711ffe_25 =
    [.matched, .outside, .pending, .leftMissing, .rightMissing, .bothMissing,
     .pending, .pending, .pending, .mismatch, .matched, .mismatch, .mismatch, .mismatch, .mismatch, .mismatch, .mismatch, .mismatch, .mismatch, .mismatch, .mismatch, .mismatch, .mismatch] := by rfl

end LocalLaw.Supplement

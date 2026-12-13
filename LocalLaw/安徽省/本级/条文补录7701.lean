import LocalLaw.PairedPrinciples

/- 分开核对同一项工作中的两个方面以及原文明示的关系。
多个并列原则中仅选一组。各方面如何落实、关系如何认定以及其余原则均需结合原文另核。
不从原则的文字直接推断具体措施或责任。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.PairedPrinciples

/- 《安徽省劳动保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161283d6d9c7ce9
原文节选
第五条（节选）　建立工伤保险制度，实行工伤保险与事故预防相结合。
协同原则与两端核对
-/
def check_4c8391f57392_5 : Rule :=
  ⟨"建立工伤保险制度，实行", "工伤保险", "事故预防", .combine⟩
theorem rule_4c8391f57392_5 (e : Evidence) :
    review check_4c8391f57392_5 e = .matched ↔ confirmed check_4c8391f57392_5 e :=
  matched_iff check_4c8391f57392_5 e
example : tests check_4c8391f57392_5 =
    [.matched, .outside, .pending, .leftMissing, .rightMissing, .bothMissing,
     .pending, .pending, .pending, .mismatch, .matched, .mismatch, .mismatch, .mismatch, .mismatch, .mismatch, .mismatch, .mismatch, .mismatch, .mismatch, .mismatch, .mismatch, .mismatch] := by rfl

/- 《安徽省城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817a388fca017a50308b5d1269
原文节选
第三条（节选）　城市市容和环境卫生工作，实行统一领导、分区负责、专业管理和群众管理相结合、教育与处罚相结合的原则。
协同原则与两端核对
-/
def check_1c86b9f9bc44_3 : Rule :=
  ⟨"城市市容和环境卫生工作，实行", "专业管理", "群众管理", .combine⟩
theorem rule_1c86b9f9bc44_3 (e : Evidence) :
    review check_1c86b9f9bc44_3 e = .matched ↔ confirmed check_1c86b9f9bc44_3 e :=
  matched_iff check_1c86b9f9bc44_3 e
example : tests check_1c86b9f9bc44_3 =
    [.matched, .outside, .pending, .leftMissing, .rightMissing, .bothMissing,
     .pending, .pending, .pending, .mismatch, .matched, .mismatch, .mismatch, .mismatch, .mismatch, .mismatch, .mismatch, .mismatch, .mismatch, .mismatch, .mismatch, .mismatch, .mismatch] := by rfl

/- 《安徽省红色资源保护和传承条例》
https://flk.npc.gov.cn/detail?id=ff8081817dc2ae9c017dc60e3c270720
原文节选
第十四条（节选）　县级以上人民政府应当加强红色资源保护，坚持抢救性保护和预防性保护、本体保护和周边保护、单点保护和集群保护相结合，
协同原则与两端核对
-/
def check_e62c607305a7_14 : Rule :=
  ⟨"县级以上人民政府应当加强红色资源保护，坚持", "单点保护", "集群保护", .combine⟩
theorem rule_e62c607305a7_14 (e : Evidence) :
    review check_e62c607305a7_14 e = .matched ↔ confirmed check_e62c607305a7_14 e :=
  matched_iff check_e62c607305a7_14 e
example : tests check_e62c607305a7_14 =
    [.matched, .outside, .pending, .leftMissing, .rightMissing, .bothMissing,
     .pending, .pending, .pending, .mismatch, .matched, .mismatch, .mismatch, .mismatch, .mismatch, .mismatch, .mismatch, .mismatch, .mismatch, .mismatch, .mismatch, .mismatch, .mismatch] := by rfl

/- 《安徽省食品安全条例》
https://flk.npc.gov.cn/detail?id=ff8080817208270701724fe9651426bb
原文节选
第五十七条（节选）　食品安全监督管理、卫生行政、农业行政、城市管理等部门，应当坚持服务与管理相结合，
协同原则与两端核对
-/
def check_fc44524b33ec_57 : Rule :=
  ⟨"食品安全监督管理、卫生行政、农业行政、城市管理等部门，应当坚持", "服务", "管理", .combine⟩
theorem rule_fc44524b33ec_57 (e : Evidence) :
    review check_fc44524b33ec_57 e = .matched ↔ confirmed check_fc44524b33ec_57 e :=
  matched_iff check_fc44524b33ec_57 e
example : tests check_fc44524b33ec_57 =
    [.matched, .outside, .pending, .leftMissing, .rightMissing, .bothMissing,
     .pending, .pending, .pending, .mismatch, .matched, .mismatch, .mismatch, .mismatch, .mismatch, .mismatch, .mismatch, .mismatch, .mismatch, .mismatch, .mismatch, .mismatch, .mismatch] := by rfl

end LocalLaw.Supplement

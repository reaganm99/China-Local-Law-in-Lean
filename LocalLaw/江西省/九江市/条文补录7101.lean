import LocalLaw.StatedAims

/- 第一条的立法目的按并列短语分项建模，不给目的排序或赋权。
制定依据和地方实际另列为背景。给定同一方案对各目的的影响，区分支持、冲突和证据不足。
这只是目的对照，不由此认定具体义务、效力或方案合法性。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.StatedAims

/- 《九江市历史建筑保护条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016d4df830de5dc3
原文节选
第一条（节选）　为了加强历史建筑保护，传承与弘扬优秀历史文化，促进城乡建设与社会文化协调发展，根据《中华人民共和国城乡规划法》、国务院《历史文化名城名镇名村保护条例》和《江西省传统村落保护条例》等有关法律、法规的规定，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_7f35c026810a_1 : Rule :=
  ⟨"加强历史建筑保护", "传承与弘扬优秀历史文化", ["促进城乡建设与社会文化协调发展"], (some "根据《中华人民共和国城乡规划法》、国务院《历史文化名城名镇名村保护条例》和《江西省传统村落保护条例》等有关法律、法规的规定"), (some "结合本市实际")⟩
theorem rule_7f35c026810a_1 (e : Evidence) :
    review check_7f35c026810a_1 e = .allSupported ↔ aligned check_7f35c026810a_1 e :=
  allSupported_iff check_7f35c026810a_1 e
example : tests check_7f35c026810a_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《九江市固体废物污染环境防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd759019b588bf2e31309
原文节选
第一条（节选）　为了加强固体废物污染环境防治，合理利用资源，保障公众健康，维护生态安全，推进生态文明建设，根据相关法律、法规，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_d6def982a399_1 : Rule :=
  ⟨"加强固体废物污染环境防治", "合理利用资源", ["保障公众健康", "维护生态安全", "推进生态文明建设"], (some "根据相关法律、法规"), (some "结合本市实际")⟩
theorem rule_d6def982a399_1 (e : Evidence) :
    review check_d6def982a399_1 e = .allSupported ↔ aligned check_d6def982a399_1 e :=
  allSupported_iff check_d6def982a399_1 e
example : tests check_d6def982a399_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《九江市城市居住区配套设施管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818d170a71018d207b1ff12118
原文节选
第一条（节选）　为了规范城市居住区配套设施的配置和管理，完善城市功能，营造良好居住环境，根据《中华人民共和国城乡规划法》《建设工程质量管理条例》《江西省城乡规划条例》等法律、法规，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_dc5044daa8a9_1 : Rule :=
  ⟨"规范城市居住区配套设施的配置和管理", "完善城市功能", ["营造良好居住环境"], (some "根据《中华人民共和国城乡规划法》《建设工程质量管理条例》《江西省城乡规划条例》等法律、法规"), (some "结合本市实际")⟩
theorem rule_dc5044daa8a9_1 (e : Evidence) :
    review check_dc5044daa8a9_1 e = .allSupported ↔ aligned check_dc5044daa8a9_1 e :=
  allSupported_iff check_dc5044daa8a9_1 e
example : tests check_dc5044daa8a9_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《九江市城市湖泊保护条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba688825240168a79f375608b4
原文节选
第一条（节选）　为了加强城市湖泊保护，防止侵占、污染城市湖泊，维护和改善城市生态环境，根据《中华人民共和国水污染防治法》《江西省湖泊保护条例》等有关法律、法规的规定，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_a29c84314523_1 : Rule :=
  ⟨"加强城市湖泊保护", "防止侵占、污染城市湖泊", ["维护和改善城市生态环境"], (some "根据《中华人民共和国水污染防治法》《江西省湖泊保护条例》等有关法律、法规的规定"), (some "结合本市实际")⟩
theorem rule_a29c84314523_1 (e : Evidence) :
    review check_a29c84314523_1 e = .allSupported ↔ aligned check_a29c84314523_1 e :=
  allSupported_iff check_a29c84314523_1 e
example : tests check_a29c84314523_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《九江市水利工程管理条例》
https://flk.npc.gov.cn/detail?id=ff80818190734f1d01909b7113bd3db3
原文节选
第一条（节选）　为了加强水利工程管理，保障水利工程安全与正常运行，发挥水利工程的功能和效益，根据《中华人民共和国水法》《中华人民共和国长江保护法》《江西省水利工程条例》等有关法律、法规的规定，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_100dfc0d8cc8_1 : Rule :=
  ⟨"加强水利工程管理", "保障水利工程安全与正常运行", ["发挥水利工程的功能和效益"], (some "根据《中华人民共和国水法》《中华人民共和国长江保护法》《江西省水利工程条例》等有关法律、法规的规定"), (some "结合本市实际")⟩
theorem rule_100dfc0d8cc8_1 (e : Evidence) :
    review check_100dfc0d8cc8_1 e = .allSupported ↔ aligned check_100dfc0d8cc8_1 e :=
  allSupported_iff check_100dfc0d8cc8_1 e
example : tests check_100dfc0d8cc8_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《九江市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a08a903d265f94
原文节选
第一条（节选）　为了规范物业管理活动，维护物业管理各方的合法权益，营造良好的生活和工作环境，根据《中华人民共和国民法典》、国务院《物业管理条例》和《江西省物业管理条例》等有关法律、法规的规定，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_5bcb7bb5ae93_1 : Rule :=
  ⟨"规范物业管理活动", "维护物业管理各方的合法权益", ["营造良好的生活和工作环境"], (some "根据《中华人民共和国民法典》、国务院《物业管理条例》和《江西省物业管理条例》等有关法律、法规的规定"), (some "结合本市实际")⟩
theorem rule_5bcb7bb5ae93_1 (e : Evidence) :
    review check_5bcb7bb5ae93_1 e = .allSupported ↔ aligned check_5bcb7bb5ae93_1 e :=
  allSupported_iff check_5bcb7bb5ae93_1 e
example : tests check_5bcb7bb5ae93_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

end LocalLaw.Supplement

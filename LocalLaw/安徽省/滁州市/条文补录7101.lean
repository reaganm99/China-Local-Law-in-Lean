import LocalLaw.StatedAims

/- 第一条的立法目的按并列短语分项建模，不给目的排序或赋权。
制定依据和地方实际另列为背景。给定同一方案对各目的的影响，区分支持、冲突和证据不足。
这只是目的对照，不由此认定具体义务、效力或方案合法性。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.StatedAims

/- 《凤阳明中都城和明皇陵遗址保护条例》
https://flk.npc.gov.cn/detail?id=ff8081817b5e8676017b60f91d730101
原文节选
第一条（节选）　为加强对凤阳明中都城和明皇陵遗址的保护，促进科学研究和合理利用，传承优秀历史文化遗产，根据《中华人民共和国文物保护法》和有关法律、行政法规，结合本地实际，制定本条例。
并列立法目的与制定依据
-/
def check_71b5291fa827_1 : Rule :=
  ⟨"加强对凤阳明中都城和明皇陵遗址的保护", "促进科学研究和合理利用", ["传承优秀历史文化遗产"], (some "根据《中华人民共和国文物保护法》和有关法律、行政法规"), (some "结合本地实际")⟩
theorem rule_71b5291fa827_1 (e : Evidence) :
    review check_71b5291fa827_1 e = .allSupported ↔ aligned check_71b5291fa827_1 e :=
  allSupported_iff check_71b5291fa827_1 e
example : tests check_71b5291fa827_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《滁州市住宅小区物业管理条例》
https://flk.npc.gov.cn/detail?id=ff808181907351a5019081b6508934ff
原文节选
第一条（节选）　为了规范住宅小区物业管理，维护物业管理相关主体的合法权益，营造美好宜居环境，推进社区治理现代化，根据《中华人民共和国民法典》、国务院《物业管理条例》和有关法律、行政法规，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_a25b383dc692_1 : Rule :=
  ⟨"规范住宅小区物业管理", "维护物业管理相关主体的合法权益", ["营造美好宜居环境", "推进社区治理现代化"], (some "根据《中华人民共和国民法典》、国务院《物业管理条例》和有关法律、行政法规"), (some "结合本市实际")⟩
theorem rule_a25b383dc692_1 (e : Evidence) :
    review check_a25b383dc692_1 e = .allSupported ↔ aligned check_a25b383dc692_1 e :=
  allSupported_iff check_a25b383dc692_1 e
example : tests check_a25b383dc692_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《滁州市历史文化名城保护条例》
https://flk.npc.gov.cn/detail?id=ff8081818b81a500018b82d166a20a62
原文节选
第一条（节选）　为了加强历史文化名城的保护，继承和弘扬中华优秀传统文化，根据《中华人民共和国文物保护法》、国务院《历史文化名城名镇名村保护条例》和有关法律、行政法规，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_1ee4ce11d046_1 : Rule :=
  ⟨"加强历史文化名城的保护", "继承和弘扬中华优秀传统文化", [], (some "根据《中华人民共和国文物保护法》、国务院《历史文化名城名镇名村保护条例》和有关法律、行政法规"), (some "结合本市实际")⟩
theorem rule_1ee4ce11d046_1 (e : Evidence) :
    review check_1ee4ce11d046_1 e = .allSupported ↔ aligned check_1ee4ce11d046_1 e :=
  allSupported_iff check_1ee4ce11d046_1 e
example : tests check_1ee4ce11d046_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《滁州市城市绿化条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016cdb00ddba4eda
原文节选
第一条（节选）　为了促进城市绿化事业发展，保护和改善生态环境，建设绿色生态宜居城市，根据国务院《城市绿化条例》和有关法律、行政法规，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_49cd2bc0ffd3_1 : Rule :=
  ⟨"促进城市绿化事业发展", "保护和改善生态环境", ["建设绿色生态宜居城市"], (some "根据国务院《城市绿化条例》和有关法律、行政法规"), (some "结合本市实际")⟩
theorem rule_49cd2bc0ffd3_1 (e : Evidence) :
    review check_49cd2bc0ffd3_1 e = .allSupported ↔ aligned check_49cd2bc0ffd3_1 e :=
  allSupported_iff check_49cd2bc0ffd3_1 e
example : tests check_49cd2bc0ffd3_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《滁州市市区饮用水水源保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127eaf7552a81
原文节选
第一条（节选）　为了加强饮用水水源保护，保障饮用水安全，根据《中华人民共和国环境保护法》、《中华人民共和国水污染防治法》、《中华人民共和国水法》等法律、行政法规，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_ce9b5e1b2b82_1 : Rule :=
  ⟨"加强饮用水水源保护", "保障饮用水安全", [], (some "根据《中华人民共和国环境保护法》、《中华人民共和国水污染防治法》、《中华人民共和国水法》等法律、行政法规"), (some "结合本市实际")⟩
theorem rule_ce9b5e1b2b82_1 (e : Evidence) :
    review check_ce9b5e1b2b82_1 e = .allSupported ↔ aligned check_ce9b5e1b2b82_1 e :=
  allSupported_iff check_ce9b5e1b2b82_1 e
example : tests check_ce9b5e1b2b82_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《滁州市扬尘污染防治条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba65c68cf70167e316ae3c4590
原文节选
第一条（节选）　为了有效防治扬尘污染，保护和改善大气环境质量，保障公众健康，推进生态文明建设，根据《中华人民共和国环境保护法》《中华人民共和国大气污染防治法》和有关法律、行政法规，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_ad7f44e6dc70_1 : Rule :=
  ⟨"有效防治扬尘污染", "保护和改善大气环境质量", ["保障公众健康", "推进生态文明建设"], (some "根据《中华人民共和国环境保护法》《中华人民共和国大气污染防治法》和有关法律、行政法规"), (some "结合本市实际")⟩
theorem rule_ad7f44e6dc70_1 (e : Evidence) :
    review check_ad7f44e6dc70_1 e = .allSupported ↔ aligned check_ad7f44e6dc70_1 e :=
  allSupported_iff check_ad7f44e6dc70_1 e
example : tests check_ad7f44e6dc70_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《滁州市琅琊山风景名胜区条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96214c5010164cf25506c6f65
原文节选
第一条（节选）　为了加强对琅琊山风景名胜区的管理，有效保护和合理利用风景名胜资源，根据国务院《风景名胜区条例》和有关法律、行政法规，结合琅琊山风景名胜区实际，制定本条例。
并列立法目的与制定依据
-/
def check_a247c38206bb_1 : Rule :=
  ⟨"加强对琅琊山风景名胜区的管理", "有效保护和合理利用风景名胜资源", [], (some "根据国务院《风景名胜区条例》和有关法律、行政法规"), (some "结合琅琊山风景名胜区实际")⟩
theorem rule_a247c38206bb_1 (e : Evidence) :
    review check_a247c38206bb_1 e = .allSupported ↔ aligned check_a247c38206bb_1 e :=
  allSupported_iff check_a247c38206bb_1 e
example : tests check_a247c38206bb_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《滁州市非物质文化遗产保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281f435060b2
原文节选
第一条（节选）　为了保护非物质文化遗产，继承和弘扬优秀传统文化，根据《中华人民共和国非物质文化遗产法》等法律、行政法规，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_a13211c19c37_1 : Rule :=
  ⟨"保护非物质文化遗产", "继承和弘扬优秀传统文化", [], (some "根据《中华人民共和国非物质文化遗产法》等法律、行政法规"), (some "结合本市实际")⟩
theorem rule_a13211c19c37_1 (e : Evidence) :
    review check_a13211c19c37_1 e = .allSupported ↔ aligned check_a13211c19c37_1 e :=
  allSupported_iff check_a13211c19c37_1 e
example : tests check_a13211c19c37_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《滁州市餐厨垃圾管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a08a169b8f58f4
原文节选
第一条（节选）　为了加强餐厨垃圾管理，促进餐厨垃圾的减量化产生、资源化利用和无害化处理，维护城市市容和环境卫生，保障食品安全和公众身体健康，根据《中华人民共和国生态环境法典》和有关法律、行政法规，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_c34574dd3030_1 : Rule :=
  ⟨"加强餐厨垃圾管理", "促进餐厨垃圾的减量化产生、资源化利用和无害化处理", ["维护城市市容和环境卫生", "保障食品安全和公众身体健康"], (some "根据《中华人民共和国生态环境法典》和有关法律、行政法规"), (some "结合本市实际")⟩
theorem rule_c34574dd3030_1 (e : Evidence) :
    review check_c34574dd3030_1 e = .allSupported ↔ aligned check_c34574dd3030_1 e :=
  allSupported_iff check_c34574dd3030_1 e
example : tests check_c34574dd3030_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《滁州市高标准农田建设和保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819c230ff2019c4552fa917ddc
原文节选
第一条（节选）　为了加强高标准农田建设和保护，提升耕地质量，保障粮食安全，根据《中华人民共和国土地管理法》《中华人民共和国粮食安全保障法》和有关法律、行政法规，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_3e5cfa2a25a7_1 : Rule :=
  ⟨"加强高标准农田建设和保护", "提升耕地质量", ["保障粮食安全"], (some "根据《中华人民共和国土地管理法》《中华人民共和国粮食安全保障法》和有关法律、行政法规"), (some "结合本市实际")⟩
theorem rule_3e5cfa2a25a7_1 (e : Evidence) :
    review check_3e5cfa2a25a7_1 e = .allSupported ↔ aligned check_3e5cfa2a25a7_1 e :=
  allSupported_iff check_3e5cfa2a25a7_1 e
example : tests check_3e5cfa2a25a7_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

end LocalLaw.Supplement

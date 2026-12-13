import LocalLaw.StatedAims

/- 第一条的立法目的按并列短语分项建模，不给目的排序或赋权。
制定依据和地方实际另列为背景。给定同一方案对各目的的影响，区分支持、冲突和证据不足。
这只是目的对照，不由此认定具体义务、效力或方案合法性。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.StatedAims

/- 《池州市住宅小区物业管理条例》
https://flk.npc.gov.cn/detail?id=ff80818187c296200187efe61fe474ff
原文节选
第一条（节选）　为了规范住宅小区物业管理活动，维护业主、物业使用人和物业服务企业的合法权益，营造良好的生活环境，根据《中华人民共和国民法典》、国务院《物业管理条例》和有关法律、行政法规，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_d5f2004d02a6_1 : Rule :=
  ⟨"规范住宅小区物业管理活动", "维护业主、物业使用人和物业服务企业的合法权益", ["营造良好的生活环境"], (some "根据《中华人民共和国民法典》、国务院《物业管理条例》和有关法律、行政法规"), (some "结合本市实际")⟩
theorem rule_d5f2004d02a6_1 (e : Evidence) :
    review check_d5f2004d02a6_1 e = .allSupported ↔ aligned check_d5f2004d02a6_1 e :=
  allSupported_iff check_d5f2004d02a6_1 e
example : tests check_d5f2004d02a6_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《池州市住宅电梯安全管理条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72d6e0199f0f6f2832823
原文节选
第一条（节选）　为了加强住宅电梯安全管理，预防和减少事故，保障人身和财产安全，根据《中华人民共和国特种设备安全法》、国务院《特种设备安全监察条例》和有关法律、行政法规，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_2f5904455293_1 : Rule :=
  ⟨"加强住宅电梯安全管理", "预防和减少事故", ["保障人身和财产安全"], (some "根据《中华人民共和国特种设备安全法》、国务院《特种设备安全监察条例》和有关法律、行政法规"), (some "结合本市实际")⟩
theorem rule_2f5904455293_1 (e : Evidence) :
    review check_2f5904455293_1 e = .allSupported ↔ aligned check_2f5904455293_1 e :=
  allSupported_iff check_2f5904455293_1 e
example : tests check_2f5904455293_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《池州市农村供水条例》
https://flk.npc.gov.cn/detail?id=ff808181927f093101941b28f80e6957
原文节选
第一条（节选）　为了加强农村供水管理，规范农村供水用水活动，保障农村供水安全，根据《中华人民共和国水法》《中华人民共和国水污染防治法》和有关法律、行政法规的规定，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_6ff258f3d1be_1 : Rule :=
  ⟨"加强农村供水管理", "规范农村供水用水活动", ["保障农村供水安全"], (some "根据《中华人民共和国水法》《中华人民共和国水污染防治法》和有关法律、行政法规的规定"), (some "结合本市实际")⟩
theorem rule_6ff258f3d1be_1 (e : Evidence) :
    review check_6ff258f3d1be_1 e = .allSupported ↔ aligned check_6ff258f3d1be_1 e :=
  allSupported_iff check_6ff258f3d1be_1 e
example : tests check_6ff258f3d1be_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《池州市农村村民住房建设管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818073c85f01807489439e12cf
原文节选
第一条（节选）　为了规范农村村民住房建设管理，节约集约利用土地，建设生态宜居美丽乡村，促进乡村振兴，根据《中华人民共和国土地管理法》和有关法律、行政法规，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_ae117bee136b_1 : Rule :=
  ⟨"规范农村村民住房建设管理", "节约集约利用土地", ["建设生态宜居美丽乡村", "促进乡村振兴"], (some "根据《中华人民共和国土地管理法》和有关法律、行政法规"), (some "结合本市实际")⟩
theorem rule_ae117bee136b_1 (e : Evidence) :
    review check_ae117bee136b_1 e = .allSupported ↔ aligned check_ae117bee136b_1 e :=
  allSupported_iff check_ae117bee136b_1 e
example : tests check_ae117bee136b_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《池州市古建筑保护条例》
https://flk.npc.gov.cn/detail?id=ff8081817d283644017d2b649a9f0459
原文节选
第一条（节选）　为了加强古建筑保护，传承和弘扬优秀历史文化，根据有关法律、行政法规，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_d8df5b731ae0_1 : Rule :=
  ⟨"加强古建筑保护", "传承和弘扬优秀历史文化", [], (some "根据有关法律、行政法规"), (some "结合本市实际")⟩
theorem rule_d8df5b731ae0_1 (e : Evidence) :
    review check_d8df5b731ae0_1 e = .allSupported ↔ aligned check_d8df5b731ae0_1 e :=
  allSupported_iff check_d8df5b731ae0_1 e
example : tests check_d8df5b731ae0_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《池州市城市管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a08a4807b04f19
原文节选
第一条（节选）　为了规范城市管理，提高城市管理和服务水平，建设文明、和谐、生态、宜居城市，根据有关法律、行政法规，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_9ddf1a8e5ec8_1 : Rule :=
  ⟨"规范城市管理", "提高城市管理和服务水平", ["建设文明、和谐、生态、宜居城市"], (some "根据有关法律、行政法规"), (some "结合本市实际")⟩
theorem rule_9ddf1a8e5ec8_1 (e : Evidence) :
    review check_9ddf1a8e5ec8_1 e = .allSupported ↔ aligned check_9ddf1a8e5ec8_1 e :=
  allSupported_iff check_9ddf1a8e5ec8_1 e
example : tests check_9ddf1a8e5ec8_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《池州市居家养老服务条例》
https://flk.npc.gov.cn/detail?id=ff8081819dba1254019dd82ee85f4024
原文节选
第一条（节选）　为了规范居家养老服务工作，满足老年人居家养老服务需求，促进居家养老服务高质量发展，根据《中华人民共和国老年人权益保障法》和有关法律、行政法规，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_a25ae08e6792_1 : Rule :=
  ⟨"规范居家养老服务工作", "满足老年人居家养老服务需求", ["促进居家养老服务高质量发展"], (some "根据《中华人民共和国老年人权益保障法》和有关法律、行政法规"), (some "结合本市实际")⟩
theorem rule_a25ae08e6792_1 (e : Evidence) :
    review check_a25ae08e6792_1 e = .allSupported ↔ aligned check_a25ae08e6792_1 e :=
  allSupported_iff check_a25ae08e6792_1 e
example : tests check_a25ae08e6792_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《池州市旅游垃圾管理办法》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a08a4864d837f4
原文节选
第一条（节选）　为了加强旅游垃圾管理，优化旅游环境，促进旅游业高质量发展，根据《中华人民共和国生态环境法典》、《中华人民共和国旅游法》和有关法律、行政法规，结合本市实际，制定本办法。
并列立法目的与制定依据
-/
def check_258bd5866c6b_1 : Rule :=
  ⟨"加强旅游垃圾管理", "优化旅游环境", ["促进旅游业高质量发展"], (some "根据《中华人民共和国生态环境法典》、《中华人民共和国旅游法》和有关法律、行政法规"), (some "结合本市实际")⟩
theorem rule_258bd5866c6b_1 (e : Evidence) :
    review check_258bd5866c6b_1 e = .allSupported ↔ aligned check_258bd5866c6b_1 e :=
  allSupported_iff check_258bd5866c6b_1 e
example : tests check_258bd5866c6b_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《池州市河道采砂管理条例》
https://flk.npc.gov.cn/detail?id=ff808181915044450191b1a7b8a7521b
原文节选
第一条（节选）　为了加强河道采砂管理，保护河道生态环境，维护河势稳定，保障防洪、通航、涉河工程安全，根据《中华人民共和国水法》《中华人民共和国长江保护法》、国务院《中华人民共和国河道管理条例》和有关法律、行政法规的规定，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_5d04df693b27_1 : Rule :=
  ⟨"加强河道采砂管理", "保护河道生态环境", ["维护河势稳定", "保障防洪、通航、涉河工程安全"], (some "根据《中华人民共和国水法》《中华人民共和国长江保护法》、国务院《中华人民共和国河道管理条例》和有关法律、行政法规的规定"), (some "结合本市实际")⟩
theorem rule_5d04df693b27_1 (e : Evidence) :
    review check_5d04df693b27_1 e = .allSupported ↔ aligned check_5d04df693b27_1 e :=
  allSupported_iff check_5d04df693b27_1 e
example : tests check_5d04df693b27_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《池州市海绵城市建设和管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816f3cbb3c016f410b993d135a
原文节选
第一条（节选）　为了规范海绵城市建设和管理，保护和改善城市生态环境，根据《中华人民共和国城乡规划法》《城镇排水与污水处理条例》《建设工程质量管理条例》和有关法律、行政法规规定，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_6f9b970f7a58_1 : Rule :=
  ⟨"规范海绵城市建设和管理", "保护和改善城市生态环境", [], (some "根据《中华人民共和国城乡规划法》《城镇排水与污水处理条例》《建设工程质量管理条例》和有关法律、行政法规规定"), (some "结合本市实际")⟩
theorem rule_6f9b970f7a58_1 (e : Evidence) :
    review check_6f9b970f7a58_1 e = .allSupported ↔ aligned check_6f9b970f7a58_1 e :=
  allSupported_iff check_6f9b970f7a58_1 e
example : tests check_6f9b970f7a58_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

end LocalLaw.Supplement

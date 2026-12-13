import LocalLaw.StatedAims

/- 第一条的立法目的按并列短语分项建模，不给目的排序或赋权。
制定依据和地方实际另列为背景。给定同一方案对各目的的影响，区分支持、冲突和证据不足。
这只是目的对照，不由此认定具体义务、效力或方案合法性。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.StatedAims

/- 《芜湖市优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff80818185c455590185c79aa68a123c
原文节选
第一条（节选）　为了进一步优化营商环境，维护市场主体合法权益，激发市场主体活力，加快打造省域副中心城市，推动高质量发展，根据国务院《优化营商环境条例》和有关法律、行政法规，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_8ab36ce845a7_1 : Rule :=
  ⟨"进一步优化营商环境", "维护市场主体合法权益", ["激发市场主体活力", "加快打造省域副中心城市", "推动高质量发展"], (some "根据国务院《优化营商环境条例》和有关法律、行政法规"), (some "结合本市实际")⟩
theorem rule_8ab36ce845a7_1 (e : Evidence) :
    review check_8ab36ce845a7_1 e = .allSupported ↔ aligned check_8ab36ce845a7_1 e :=
  allSupported_iff check_8ab36ce845a7_1 e
example : tests check_8ab36ce845a7_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《芜湖市城市管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697249019ba07ea7494d78
原文节选
第一条（节选）　为了规范和加强城市管理，提高城市公共服务水平，建设创新、宜居、美丽、韧性、文明、智慧的现代化人民城市，根据有关法律、行政法规，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_f4b7ae0af577_1 : Rule :=
  ⟨"规范和加强城市管理", "提高城市公共服务水平", ["建设创新、宜居、美丽、韧性、文明、智慧的现代化人民城市"], (some "根据有关法律、行政法规"), (some "结合本市实际")⟩
theorem rule_f4b7ae0af577_1 (e : Evidence) :
    review check_f4b7ae0af577_1 e = .allSupported ↔ aligned check_f4b7ae0af577_1 e :=
  allSupported_iff check_f4b7ae0af577_1 e
example : tests check_f4b7ae0af577_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《芜湖市居家养老服务条例》
https://flk.npc.gov.cn/detail?id=ff8080816f3cbb3c016f410764ce123d
原文节选
第一条（节选）　为了促进居家养老服务规范化发展，满足老年人居家养老服务需求，根据《中华人民共和国老年人权益保障法》和有关法律、行政法规，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_1904fff16654_1 : Rule :=
  ⟨"促进居家养老服务规范化发展", "满足老年人居家养老服务需求", [], (some "根据《中华人民共和国老年人权益保障法》和有关法律、行政法规"), (some "结合本市实际")⟩
theorem rule_1904fff16654_1 (e : Evidence) :
    review check_1904fff16654_1 e = .allSupported ↔ aligned check_1904fff16654_1 e :=
  allSupported_iff check_1904fff16654_1 e
example : tests check_1904fff16654_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《芜湖市建筑垃圾管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a08a329e43364f
原文节选
第一条（节选）　为了加强建筑垃圾管理，保护和改善城乡环境，促进生态文明建设，根据有关法律、行政法规，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_307eb7b3cb39_1 : Rule :=
  ⟨"加强建筑垃圾管理", "保护和改善城乡环境", ["促进生态文明建设"], (some "根据有关法律、行政法规"), (some "结合本市实际")⟩
theorem rule_307eb7b3cb39_1 (e : Evidence) :
    review check_307eb7b3cb39_1 e = .allSupported ↔ aligned check_307eb7b3cb39_1 e :=
  allSupported_iff check_307eb7b3cb39_1 e
example : tests check_307eb7b3cb39_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《芜湖市房屋使用安全管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819c230ed9019c4559ca2a51a5
原文节选
第一条（节选）　为了加强房屋使用安全管理，维护公共安全，保障人身和财产安全，根据有关法律、行政法规，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_c2db54eb4bf2_1 : Rule :=
  ⟨"加强房屋使用安全管理", "维护公共安全", ["保障人身和财产安全"], (some "根据有关法律、行政法规"), (some "结合本市实际")⟩
theorem rule_c2db54eb4bf2_1 (e : Evidence) :
    review check_c2db54eb4bf2_1 e = .allSupported ↔ aligned check_c2db54eb4bf2_1 e :=
  allSupported_iff check_c2db54eb4bf2_1 e
example : tests check_c2db54eb4bf2_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《芜湖市河道管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818b81a500018b82dd11da0b60
原文节选
第一条（节选）　为了加强河道管理，保障防洪安全，发挥江河湖泊的综合效益，根据《中华人民共和国水法》《中华人民共和国河道管理条例》和有关法律、行政法规，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_f9994dfa1545_1 : Rule :=
  ⟨"加强河道管理", "保障防洪安全", ["发挥江河湖泊的综合效益"], (some "根据《中华人民共和国水法》《中华人民共和国河道管理条例》和有关法律、行政法规"), (some "结合本市实际")⟩
theorem rule_f9994dfa1545_1 (e : Evidence) :
    review check_f9994dfa1545_1 e = .allSupported ↔ aligned check_f9994dfa1545_1 e :=
  allSupported_iff check_f9994dfa1545_1 e
example : tests check_f9994dfa1545_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《芜湖市海绵城市建设管理条例》
https://flk.npc.gov.cn/detail?id=ff80818190735063019081aeae3a2acc
原文节选
第一条（节选）　为了规范海绵城市建设和管理，增强城市防涝能力，保护和改善城市生态环境，根据有关法律、行政法规，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_20a3838f59d5_1 : Rule :=
  ⟨"规范海绵城市建设和管理", "增强城市防涝能力", ["保护和改善城市生态环境"], (some "根据有关法律、行政法规"), (some "结合本市实际")⟩
theorem rule_20a3838f59d5_1 (e : Evidence) :
    review check_20a3838f59d5_1 e = .allSupported ↔ aligned check_20a3838f59d5_1 e :=
  allSupported_iff check_20a3838f59d5_1 e
example : tests check_20a3838f59d5_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《芜湖市瓶装燃气管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817dc2b0fd017dc630da38090d
原文节选
第一条（节选）　为了加强瓶装燃气管理，预防瓶装燃气安全事故，保障公民生命、财产安全和公共安全，根据有关法律、行政法规，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_ad0bf28ba75d_1 : Rule :=
  ⟨"加强瓶装燃气管理", "预防瓶装燃气安全事故", ["保障公民生命、财产安全和公共安全"], (some "根据有关法律、行政法规"), (some "结合本市实际")⟩
theorem rule_ad0bf28ba75d_1 (e : Evidence) :
    review check_ad0bf28ba75d_1 e = .allSupported ↔ aligned check_ad0bf28ba75d_1 e :=
  allSupported_iff check_ad0bf28ba75d_1 e
example : tests check_ad0bf28ba75d_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《芜湖市生活垃圾分类管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a08a31fe705a7c
原文节选
第一条（节选）　为了加强生活垃圾分类管理，改善人居环境，维护生态安全，促进经济社会可持续发展，根据《中华人民共和国生态环境法典》和有关法律、行政法规，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_2488ea1ba969_1 : Rule :=
  ⟨"加强生活垃圾分类管理", "改善人居环境", ["维护生态安全", "促进经济社会可持续发展"], (some "根据《中华人民共和国生态环境法典》和有关法律、行政法规"), (some "结合本市实际")⟩
theorem rule_2488ea1ba969_1 (e : Evidence) :
    review check_2488ea1ba969_1 e = .allSupported ↔ aligned check_2488ea1ba969_1 e :=
  allSupported_iff check_2488ea1ba969_1 e
example : tests check_2488ea1ba969_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《芜湖铁画保护和发展条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127dfcb491ead
原文节选
第一条（节选）　为了继承和弘扬优秀传统文化，加强对芜湖铁画的保护和传承，促进芜湖铁画的创新与发展，根据有关法律、行政法规，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_6c5f913967a1_1 : Rule :=
  ⟨"继承和弘扬优秀传统文化", "加强对芜湖铁画的保护和传承", ["促进芜湖铁画的创新与发展"], (some "根据有关法律、行政法规"), (some "结合本市实际")⟩
theorem rule_6c5f913967a1_1 (e : Evidence) :
    review check_6c5f913967a1_1 e = .allSupported ↔ aligned check_6c5f913967a1_1 e :=
  allSupported_iff check_6c5f913967a1_1 e
example : tests check_6c5f913967a1_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

end LocalLaw.Supplement

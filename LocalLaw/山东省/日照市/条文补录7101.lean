import LocalLaw.StatedAims

/- 第一条的立法目的按并列短语分项建模，不给目的排序或赋权。
制定依据和地方实际另列为背景。给定同一方案对各目的的影响，区分支持、冲突和证据不足。
这只是目的对照，不由此认定具体义务、效力或方案合法性。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.StatedAims

/- 《日照市12345政务服务便民热线条例》
https://flk.npc.gov.cn/detail?id=ff808181862eda2a0186352cad5a2610
原文节选
第一条（节选）　为了加强12345政务服务便民热线的建设和管理，维护自然人、法人和非法人组织的合法权益，提升政务服务和社会治理水平，根据有关法律、法规规定，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_7cec47f9997d_1 : Rule :=
  ⟨"加强12345政务服务便民热线的建设和管理", "维护自然人、法人和非法人组织的合法权益", ["提升政务服务和社会治理水平"], (some "根据有关法律、法规规定"), (some "结合本市实际")⟩
theorem rule_7cec47f9997d_1 (e : Evidence) :
    review check_7cec47f9997d_1 e = .allSupported ↔ aligned check_7cec47f9997d_1 e :=
  allSupported_iff check_7cec47f9997d_1 e
example : tests check_7cec47f9997d_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《日照市全域旅游促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818def544c018e074a65687e05
原文节选
第一条（节选）　为了满足人民群众多样化、多层次的旅游需求，促进全域旅游高质量发展，建设现代化国际海滨旅游度假名城，根据《中华人民共和国旅游法》《山东省旅游条例》等法律、法规，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_6d8022041311_1 : Rule :=
  ⟨"满足人民群众多样化、多层次的旅游需求", "促进全域旅游高质量发展", ["建设现代化国际海滨旅游度假名城"], (some "根据《中华人民共和国旅游法》《山东省旅游条例》等法律、法规"), (some "结合本市实际")⟩
theorem rule_6d8022041311_1 (e : Evidence) :
    review check_6d8022041311_1 e = .allSupported ↔ aligned check_6d8022041311_1 e :=
  allSupported_iff check_6d8022041311_1 e
example : tests check_6d8022041311_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《日照市全民健身促进条例》
https://flk.npc.gov.cn/detail?id=ff8081817f3b9178017f71cc20bf1775
原文节选
第一条（节选）　为了促进全民健身事业的发展，培育和践行社会主义核心价值观，满足公民多样化的健身需求，增强公民体质，推进活力日照建设，根据《中华人民共和国体育法》《全民健身条例》《山东省全民健身条例》等法律、法规，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_786d8fad970a_1 : Rule :=
  ⟨"促进全民健身事业的发展", "培育和践行社会主义核心价值观", ["满足公民多样化的健身需求", "增强公民体质", "推进活力日照建设"], (some "根据《中华人民共和国体育法》《全民健身条例》《山东省全民健身条例》等法律、法规"), (some "结合本市实际")⟩
theorem rule_786d8fad970a_1 (e : Evidence) :
    review check_786d8fad970a_1 e = .allSupported ↔ aligned check_786d8fad970a_1 e :=
  allSupported_iff check_786d8fad970a_1 e
example : tests check_786d8fad970a_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《日照市公园条例》
https://flk.npc.gov.cn/detail?id=ff80808177e757ac0177ec980cae0718
原文节选
第一条（节选）　为了促进公园事业健康发展，改善城市生态和人居环境，推动精致城市建设，根据有关法律、法规的规定，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_d3134a3c0314_1 : Rule :=
  ⟨"促进公园事业健康发展", "改善城市生态和人居环境", ["推动精致城市建设"], (some "根据有关法律、法规的规定"), (some "结合本市实际")⟩
theorem rule_d3134a3c0314_1 (e : Evidence) :
    review check_d3134a3c0314_1 e = .allSupported ↔ aligned check_d3134a3c0314_1 e :=
  allSupported_iff check_d3134a3c0314_1 e
example : tests check_d3134a3c0314_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《日照市养老服务条例》
https://flk.npc.gov.cn/detail?id=ff8081817f245c9f017f24d0448e0a1b
原文节选
第一条（节选）　为了积极应对人口老龄化，规范养老服务工作，健全养老服务体系，满足老年人养老服务需求，根据《中华人民共和国老年人权益保障法》《山东省养老服务条例》等法律、法规，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_3d1a6aedcaf1_1 : Rule :=
  ⟨"积极应对人口老龄化", "规范养老服务工作", ["健全养老服务体系", "满足老年人养老服务需求"], (some "根据《中华人民共和国老年人权益保障法》《山东省养老服务条例》等法律、法规"), (some "结合本市实际")⟩
theorem rule_3d1a6aedcaf1_1 (e : Evidence) :
    review check_3d1a6aedcaf1_1 e = .allSupported ↔ aligned check_3d1a6aedcaf1_1 e :=
  allSupported_iff check_3d1a6aedcaf1_1 e
example : tests check_3d1a6aedcaf1_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《日照市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612824d7066727
原文节选
第一条（节选）　为了规范制定地方性法规活动，提高立法质量，发挥地方立法的引领和推动作用，根据《中华人民共和国立法法》和《中华人民共和国地方各级人民代表大会和地方各级人民政府组织法》的规定，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_7c2358d84109_1 : Rule :=
  ⟨"规范制定地方性法规活动", "提高立法质量", ["发挥地方立法的引领和推动作用"], (some "根据《中华人民共和国立法法》和《中华人民共和国地方各级人民代表大会和地方各级人民政府组织法》的规定"), (some "结合本市实际")⟩
theorem rule_7c2358d84109_1 (e : Evidence) :
    review check_7c2358d84109_1 e = .allSupported ↔ aligned check_7c2358d84109_1 e :=
  allSupported_iff check_7c2358d84109_1 e
example : tests check_7c2358d84109_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《日照市大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a0240e180d5fea
原文节选
第一条（节选）　为了防治大气污染，保护和改善大气环境，保障公众健康，推进生态文明建设，促进经济社会可持续发展，根据《中华人民共和国生态环境法典》《山东省大气污染防治条例》等有关法律、法规，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_0246cfbb068a_1 : Rule :=
  ⟨"防治大气污染", "保护和改善大气环境", ["保障公众健康", "推进生态文明建设", "促进经济社会可持续发展"], (some "根据《中华人民共和国生态环境法典》《山东省大气污染防治条例》等有关法律、法规"), (some "结合本市实际")⟩
theorem rule_0246cfbb068a_1 (e : Evidence) :
    review check_0246cfbb068a_1 e = .allSupported ↔ aligned check_0246cfbb068a_1 e :=
  allSupported_iff check_0246cfbb068a_1 e
example : tests check_0246cfbb068a_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《日照市文物保护条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d43017587b03a2d530c
原文节选
第一条（节选）　为了加强文物保护，传承优秀历史文化遗产，根据《中华人民共和国文物保护法》《中华人民共和国文物保护法实施条例》《山东省文物保护条例》等法律、法规，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_02008b6a3c1d_1 : Rule :=
  ⟨"加强文物保护", "传承优秀历史文化遗产", [], (some "根据《中华人民共和国文物保护法》《中华人民共和国文物保护法实施条例》《山东省文物保护条例》等法律、法规"), (some "结合本市实际")⟩
theorem rule_02008b6a3c1d_1 (e : Evidence) :
    review check_02008b6a3c1d_1 e = .allSupported ↔ aligned check_02008b6a3c1d_1 e :=
  allSupported_iff check_02008b6a3c1d_1 e
example : tests check_02008b6a3c1d_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《日照市日照绿茶保护管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0193f79ff10a5e57
原文节选
第一条（节选）　为了保护和提升日照绿茶品质，加强日照绿茶品牌保护，促进日照茶产业高质量发展，根据有关法律、法规，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_c8919a5c769c_1 : Rule :=
  ⟨"保护和提升日照绿茶品质", "加强日照绿茶品牌保护", ["促进日照茶产业高质量发展"], (some "根据有关法律、法规"), (some "结合本市实际")⟩
theorem rule_c8919a5c769c_1 (e : Evidence) :
    review check_c8919a5c769c_1 e = .allSupported ↔ aligned check_c8919a5c769c_1 e :=
  allSupported_iff check_c8919a5c769c_1 e
example : tests check_c8919a5c769c_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《日照市海上交通安全条例》
https://flk.npc.gov.cn/detail?id=ff8081819c46fdc3019c5494989e55cd
原文节选
第一条（节选）　为了加强海上交通安全管理，维护海上交通秩序，保障生命财产安全，促进经济社会发展，根据《中华人民共和国海上交通安全法》《中华人民共和国安全生产法》《中华人民共和国港口法》等法律、法规，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_7d936bc43c44_1 : Rule :=
  ⟨"加强海上交通安全管理", "维护海上交通秩序", ["保障生命财产安全", "促进经济社会发展"], (some "根据《中华人民共和国海上交通安全法》《中华人民共和国安全生产法》《中华人民共和国港口法》等法律、法规"), (some "结合本市实际")⟩
theorem rule_7d936bc43c44_1 (e : Evidence) :
    review check_7d936bc43c44_1 e = .allSupported ↔ aligned check_7d936bc43c44_1 e :=
  allSupported_iff check_7d936bc43c44_1 e
example : tests check_7d936bc43c44_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《日照市海岸带保护与利用管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a0240f72da6911
原文节选
第一条（节选）　为了有效保护海岸带生态环境，科学利用海岸带资源，加强海岸带管理，发挥海岸带在经济、社会、文化和生态文明建设中的作用，根据有关法律、法规，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_12cac828da32_1 : Rule :=
  ⟨"有效保护海岸带生态环境", "科学利用海岸带资源", ["加强海岸带管理", "发挥海岸带在经济、社会、文化和生态文明建设中的作用"], (some "根据有关法律、法规"), (some "结合本市实际")⟩
theorem rule_12cac828da32_1 (e : Evidence) :
    review check_12cac828da32_1 e = .allSupported ↔ aligned check_12cac828da32_1 e :=
  allSupported_iff check_12cac828da32_1 e
example : tests check_12cac828da32_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《日照市海洋牧场管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817f214a63017f24d298d11f62
原文节选
第一条（节选）　为了规范海洋牧场管理，保护海洋生态环境，推动海洋经济高质量发展，根据有关法律、法规，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_8be92b1744b7_1 : Rule :=
  ⟨"规范海洋牧场管理", "保护海洋生态环境", ["推动海洋经济高质量发展"], (some "根据有关法律、法规"), (some "结合本市实际")⟩
theorem rule_8be92b1744b7_1 (e : Evidence) :
    review check_8be92b1744b7_1 e = .allSupported ↔ aligned check_8be92b1744b7_1 e :=
  allSupported_iff check_8be92b1744b7_1 e
example : tests check_8be92b1744b7_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《日照市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0193f7a4150b5e7c
原文节选
第一条（节选）　为了规范物业管理活动，维护业主、物业使用人、物业服务人的合法权益，改善居住环境，促进社会和谐，根据《中华人民共和国民法典》和国务院《物业管理条例》《山东省物业管理条例》等法律、法规，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_72c390d7a7aa_1 : Rule :=
  ⟨"规范物业管理活动", "维护业主、物业使用人、物业服务人的合法权益", ["改善居住环境", "促进社会和谐"], (some "根据《中华人民共和国民法典》和国务院《物业管理条例》《山东省物业管理条例》等法律、法规"), (some "结合本市实际")⟩
theorem rule_72c390d7a7aa_1 (e : Evidence) :
    review check_72c390d7a7aa_1 e = .allSupported ↔ aligned check_72c390d7a7aa_1 e :=
  allSupported_iff check_72c390d7a7aa_1 e
example : tests check_72c390d7a7aa_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《日照市生活垃圾分类管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a024103df7691a
原文节选
第一条（节选）　为了加强生活垃圾分类管理，改善人居环境，促进生态文明建设和经济社会可持续发展，根据《中华人民共和国生态环境法典》《中华人民共和国循环经济促进法》《山东省生活垃圾管理条例》等法律、法规，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_39147acbc030_1 : Rule :=
  ⟨"加强生活垃圾分类管理", "改善人居环境", ["促进生态文明建设和经济社会可持续发展"], (some "根据《中华人民共和国生态环境法典》《中华人民共和国循环经济促进法》《山东省生活垃圾管理条例》等法律、法规"), (some "结合本市实际")⟩
theorem rule_39147acbc030_1 (e : Evidence) :
    review check_39147acbc030_1 e = .allSupported ↔ aligned check_39147acbc030_1 e :=
  allSupported_iff check_39147acbc030_1 e
example : tests check_39147acbc030_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《日照市阳光海岸生态保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a02411ad7f6154
原文节选
第一条（节选）　为了保护阳光海岸生态环境，规范阳光海岸自然资源管理与利用，根据《中华人民共和国生态环境法典》《中华人民共和国森林法》《中华人民共和国湿地保护法》等法律、法规，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_1fb9812f3fb9_1 : Rule :=
  ⟨"保护阳光海岸生态环境", "规范阳光海岸自然资源管理与利用", [], (some "根据《中华人民共和国生态环境法典》《中华人民共和国森林法》《中华人民共和国湿地保护法》等法律、法规"), (some "结合本市实际")⟩
theorem rule_1fb9812f3fb9_1 (e : Evidence) :
    review check_1fb9812f3fb9_1 e = .allSupported ↔ aligned check_1fb9812f3fb9_1 e :=
  allSupported_iff check_1fb9812f3fb9_1 e
example : tests check_1fb9812f3fb9_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《日照市饮用水水源地保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a02412fd797f3f
原文节选
第一条（节选）　为了加强饮用水水源地保护，保障饮用水安全，维护公众健康，促进经济社会可持续发展，根据《中华人民共和国生态环境法典》《中华人民共和国水法》《山东省水污染防治条例》等有关法律、法规，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_bf14dc861168_1 : Rule :=
  ⟨"加强饮用水水源地保护", "保障饮用水安全", ["维护公众健康", "促进经济社会可持续发展"], (some "根据《中华人民共和国生态环境法典》《中华人民共和国水法》《山东省水污染防治条例》等有关法律、法规"), (some "结合本市实际")⟩
theorem rule_bf14dc861168_1 (e : Evidence) :
    review check_bf14dc861168_1 e = .allSupported ↔ aligned check_bf14dc861168_1 e :=
  allSupported_iff check_bf14dc861168_1 e
example : tests check_bf14dc861168_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

end LocalLaw.Supplement

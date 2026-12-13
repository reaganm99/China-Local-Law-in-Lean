import LocalLaw.StatedAims

/- 第一条的立法目的按并列短语分项建模，不给目的排序或赋权。
制定依据和地方实际另列为背景。给定同一方案对各目的的影响，区分支持、冲突和证据不足。
这只是目的对照，不由此认定具体义务、效力或方案合法性。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.StatedAims

/- 《商丘市中小学校幼儿园规划建设条例》
https://flk.npc.gov.cn/detail?id=ff8081818d0c9751018d1697e0d22706
原文节选
第一条（节选）　为了加强中小学校、幼儿园规划建设工作，促进教育事业持续健康发展，根据《中华人民共和国教育法》《中华人民共和国义务教育法》《中华人民共和国城乡规划法》等法律、法规，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_66a9bb86ca12_1 : Rule :=
  ⟨"加强中小学校、幼儿园规划建设工作", "促进教育事业持续健康发展", [], (some "根据《中华人民共和国教育法》《中华人民共和国义务教育法》《中华人民共和国城乡规划法》等法律、法规"), (some "结合本市实际")⟩
theorem rule_66a9bb86ca12_1 (e : Evidence) :
    review check_66a9bb86ca12_1 e = .allSupported ↔ aligned check_66a9bb86ca12_1 e :=
  allSupported_iff check_66a9bb86ca12_1 e
example : tests check_66a9bb86ca12_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《商丘市中心城区河道保护管理条例》
https://flk.npc.gov.cn/detail?id=ff80818189611b81018991bbaac43df3
原文节选
第一条（节选）　为了加强中心城区河道保护管理，保障中心城区河道防洪安全,改善中心城区河道生态环境，实现河畅、水清、岸绿、景美，根据有关法律、法规，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_dc52aa856450_1 : Rule :=
  ⟨"加强中心城区河道保护管理", "保障中心城区河道防洪安全,改善中心城区河道生态环境", ["实现河畅、水清、岸绿、景美"], (some "根据有关法律、法规"), (some "结合本市实际")⟩
theorem rule_dc52aa856450_1 (e : Evidence) :
    review check_dc52aa856450_1 e = .allSupported ↔ aligned check_dc52aa856450_1 e :=
  allSupported_iff check_dc52aa856450_1 e
example : tests check_dc52aa856450_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《商丘市农田机井沟渠管护条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72d6e019a76f4bf5a2049
原文节选
第一条（节选）　为了加强农田机井沟渠管护，提高农业综合生产能力，保障粮食安全，根据《中华人民共和国水法》、国务院《农田水利条例》等有关法律、法规，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_436f31576348_1 : Rule :=
  ⟨"加强农田机井沟渠管护", "提高农业综合生产能力", ["保障粮食安全"], (some "根据《中华人民共和国水法》、国务院《农田水利条例》等有关法律、法规"), (some "结合本市实际")⟩
theorem rule_436f31576348_1 (e : Evidence) :
    review check_436f31576348_1 e = .allSupported ↔ aligned check_436f31576348_1 e :=
  allSupported_iff check_436f31576348_1 e
example : tests check_436f31576348_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《商丘市城市供水条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a0807ea65172db
原文节选
第一条（节选）　为了加强和规范城市供水管理，保障城市生活、生产和其他用水，维护用户和公共供水企业的合法权益，根据《中华人民共和国水法》、国务院《城市供水条例》等有关法律、法规，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_ec39fe8976c3_1 : Rule :=
  ⟨"加强和规范城市供水管理", "保障城市生活、生产和其他用水", ["维护用户和公共供水企业的合法权益"], (some "根据《中华人民共和国水法》、国务院《城市供水条例》等有关法律、法规"), (some "结合本市实际")⟩
theorem rule_ec39fe8976c3_1 (e : Evidence) :
    review check_ec39fe8976c3_1 e = .allSupported ↔ aligned check_ec39fe8976c3_1 e :=
  allSupported_iff check_ec39fe8976c3_1 e
example : tests check_ec39fe8976c3_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《商丘市城市扬尘污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a0807c52af1d28
原文节选
第一条（节选）　为了有效防治扬尘污染，改善大气环境质量，保障公众健康，根据《中华人民共和国生态环境法典》、《河南省大气污染防治条例》等有关法律、法规，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_331a29eef70e_1 : Rule :=
  ⟨"有效防治扬尘污染", "改善大气环境质量", ["保障公众健康"], (some "根据《中华人民共和国生态环境法典》、《河南省大气污染防治条例》等有关法律、法规"), (some "结合本市实际")⟩
theorem rule_331a29eef70e_1 (e : Evidence) :
    review check_331a29eef70e_1 e = .allSupported ↔ aligned check_331a29eef70e_1 e :=
  allSupported_iff check_331a29eef70e_1 e
example : tests check_331a29eef70e_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《商丘市居民住宅区消防安全管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818364d9030183833e0faa5943
原文节选
第一条（节选）　为了预防火灾和减少火灾危害，加强居民住宅区消防安全管理，保护人身、财产安全，根据《中华人民共和国消防法》《河南省消防条例》等有关法律、法规，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_a8c97fc4fc55_1 : Rule :=
  ⟨"预防火灾和减少火灾危害", "加强居民住宅区消防安全管理", ["保护人身、财产安全"], (some "根据《中华人民共和国消防法》《河南省消防条例》等有关法律、法规"), (some "结合本市实际")⟩
theorem rule_a8c97fc4fc55_1 (e : Evidence) :
    review check_a8c97fc4fc55_1 e = .allSupported ↔ aligned check_a8c97fc4fc55_1 e :=
  allSupported_iff check_a8c97fc4fc55_1 e
example : tests check_a8c97fc4fc55_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《商丘市市区饮用水水源保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a0807d179f1087
原文节选
第一条（节选）　为了加强市区饮用水水源保护，保障饮用水安全，维护公众健康，根据《中华人民共和国生态环境法典》、《河南省水污染防治条例》等有关法律、法规，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_da10778a139f_1 : Rule :=
  ⟨"加强市区饮用水水源保护", "保障饮用水安全", ["维护公众健康"], (some "根据《中华人民共和国生态环境法典》、《河南省水污染防治条例》等有关法律、法规"), (some "结合本市实际")⟩
theorem rule_da10778a139f_1 (e : Evidence) :
    review check_da10778a139f_1 e = .allSupported ↔ aligned check_da10778a139f_1 e :=
  allSupported_iff check_da10778a139f_1 e
example : tests check_da10778a139f_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《商丘市淮海战役红色资源保护条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0196cc7964005b71
原文节选
第一条（节选）　为了加强淮海战役红色资源保护，传承红色基因，弘扬淮海战役精神，培育和践行社会主义核心价值观，根据《中华人民共和国文物保护法》、《中华人民共和国英雄烈士保护法》、《河南省革命文物保护条例》等有关法律、法规，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_797cf8e6ff6f_1 : Rule :=
  ⟨"加强淮海战役红色资源保护", "传承红色基因", ["弘扬淮海战役精神", "培育和践行社会主义核心价值观"], (some "根据《中华人民共和国文物保护法》、《中华人民共和国英雄烈士保护法》、《河南省革命文物保护条例》等有关法律、法规"), (some "结合本市实际")⟩
theorem rule_797cf8e6ff6f_1 (e : Evidence) :
    review check_797cf8e6ff6f_1 e = .allSupported ↔ aligned check_797cf8e6ff6f_1 e :=
  allSupported_iff check_797cf8e6ff6f_1 e
example : tests check_797cf8e6ff6f_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《商丘市黄河故道生态林保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a08046e8a01a53
原文节选
第一条（节选）　为了加强黄河故道生态林保护，维护生态安全，建设生态文明，促进人与自然和谐共生，根据有关法律、法规，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_aba14773c211_1 : Rule :=
  ⟨"加强黄河故道生态林保护", "维护生态安全", ["建设生态文明", "促进人与自然和谐共生"], (some "根据有关法律、法规"), (some "结合本市实际")⟩
theorem rule_aba14773c211_1 (e : Evidence) :
    review check_aba14773c211_1 e = .allSupported ↔ aligned check_aba14773c211_1 e :=
  allSupported_iff check_aba14773c211_1 e
example : tests check_aba14773c211_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

end LocalLaw.Supplement

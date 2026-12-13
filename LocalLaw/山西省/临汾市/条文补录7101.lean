import LocalLaw.StatedAims

/- 第一条的立法目的按并列短语分项建模，不给目的排序或赋权。
制定依据和地方实际另列为背景。给定同一方案对各目的的影响，区分支持、冲突和证据不足。
这只是目的对照，不由此认定具体义务、效力或方案合法性。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.StatedAims

/- 《临汾市体育设施建设和管理办法》
https://flk.npc.gov.cn/detail?id=ff80808177e75f880178017bab1d1de8
原文节选
第一条（节选）　为了加强体育设施的建设和管理，满足公众开展体育活动的需求，提升人民群众身体素质和健康水平，促进体育事业的发展，根据《中华人民共和国体育法》《山西省体育设施条例》等有关法律、法规，结合本市实际，制定本办法。
并列立法目的与制定依据
-/
def check_b331c9de7f92_1 : Rule :=
  ⟨"加强体育设施的建设和管理", "满足公众开展体育活动的需求", ["提升人民群众身体素质和健康水平", "促进体育事业的发展"], (some "根据《中华人民共和国体育法》《山西省体育设施条例》等有关法律、法规"), (some "结合本市实际")⟩
theorem rule_b331c9de7f92_1 (e : Evidence) :
    review check_b331c9de7f92_1 e = .allSupported ↔ aligned check_b331c9de7f92_1 e :=
  allSupported_iff check_b331c9de7f92_1 e
example : tests check_b331c9de7f92_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《临汾市农村环境卫生综合治理促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a1239e78672934
原文节选
第一条（节选）　为了促进和加强农村环境卫生综合治理，保护和改善农村人居环境，推进美丽宜居乡村和生态文明建设，根据有关法律法规，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_d2161f2e7789_1 : Rule :=
  ⟨"促进和加强农村环境卫生综合治理", "保护和改善农村人居环境", ["推进美丽宜居乡村和生态文明建设"], (some "根据有关法律法规"), (some "结合本市实际")⟩
theorem rule_d2161f2e7789_1 (e : Evidence) :
    review check_d2161f2e7789_1 e = .allSupported ↔ aligned check_d2161f2e7789_1 e :=
  allSupported_iff check_d2161f2e7789_1 e
example : tests check_d2161f2e7789_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《临汾市农村自建房屋质量管理办法》
https://flk.npc.gov.cn/detail?id=ff80808177e75f880177fc75dcc61763
原文节选
第一条（节选）　为了规范农村自建房屋质量管理与服务，提高农村自建房屋质量，保障人民群众生命财产安全，依据有关法律、法规，结合本市实际，制定本办法。
并列立法目的与制定依据
-/
def check_78ea5423b7fe_1 : Rule :=
  ⟨"规范农村自建房屋质量管理与服务", "提高农村自建房屋质量", ["保障人民群众生命财产安全"], (some "依据有关法律、法规"), (some "结合本市实际")⟩
theorem rule_78ea5423b7fe_1 (e : Evidence) :
    review check_78ea5423b7fe_1 e = .allSupported ↔ aligned check_78ea5423b7fe_1 e :=
  allSupported_iff check_78ea5423b7fe_1 e
example : tests check_78ea5423b7fe_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《临汾市国家湿地公园保护条例》
https://flk.npc.gov.cn/detail?id=ff8081817f3b2e8d017f53b35ea46337
原文节选
第一条（节选）　为了加强临汾市国家湿地公园的保护和管理，维护湿地生态平衡，保障湿地资源可持续利用，促进生态文明建设，根据有关法律、法规，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_0cf21354c052_1 : Rule :=
  ⟨"加强临汾市国家湿地公园的保护和管理", "维护湿地生态平衡", ["保障湿地资源可持续利用", "促进生态文明建设"], (some "根据有关法律、法规"), (some "结合本市实际")⟩
theorem rule_0cf21354c052_1 (e : Evidence) :
    review check_0cf21354c052_1 e = .allSupported ↔ aligned check_0cf21354c052_1 e :=
  allSupported_iff check_0cf21354c052_1 e
example : tests check_0cf21354c052_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《临汾市地方立法条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d612018f61b95cd82c8b
原文节选
第一条（节选）　为了规范地方立法活动，提高立法质量，发挥地方立法的引领和推动作用，根据立法法和本省地方立法条例的规定，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_832ca0ef4d41_1 : Rule :=
  ⟨"规范地方立法活动", "提高立法质量", ["发挥地方立法的引领和推动作用"], (some "根据立法法和本省地方立法条例的规定"), (some "结合本市实际")⟩
theorem rule_832ca0ef4d41_1 (e : Evidence) :
    review check_832ca0ef4d41_1 e = .allSupported ↔ aligned check_832ca0ef4d41_1 e :=
  allSupported_iff check_832ca0ef4d41_1 e
example : tests check_832ca0ef4d41_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《临汾市城市生活垃圾分类管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b44c019e6ddb2b4238c9
原文节选
第一条（节选）　为了加强城市生活垃圾分类管理，改善人居环境，推进生态文明建设，促进经济社会可持续发展，根据有关法律、法规，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_fd6de7a768f1_1 : Rule :=
  ⟨"加强城市生活垃圾分类管理", "改善人居环境", ["推进生态文明建设", "促进经济社会可持续发展"], (some "根据有关法律、法规"), (some "结合本市实际")⟩
theorem rule_fd6de7a768f1_1 (e : Evidence) :
    review check_fd6de7a768f1_1 e = .allSupported ↔ aligned check_fd6de7a768f1_1 e :=
  allSupported_iff check_fd6de7a768f1_1 e
example : tests check_fd6de7a768f1_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《临汾市大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a1239d3975292d
原文节选
第一条（节选）　为了防治大气污染，保护和改善大气环境，保障公众健康，推进生态文明建设，促进经济社会可持续发展，根据《中华人民共和国生态环境法典》《山西省大气污染防治条例》等法律法规，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_d442be7e0010_1 : Rule :=
  ⟨"防治大气污染", "保护和改善大气环境", ["保障公众健康", "推进生态文明建设", "促进经济社会可持续发展"], (some "根据《中华人民共和国生态环境法典》《山西省大气污染防治条例》等法律法规"), (some "结合本市实际")⟩
theorem rule_d442be7e0010_1 (e : Evidence) :
    review check_d442be7e0010_1 e = .allSupported ↔ aligned check_d442be7e0010_1 e :=
  allSupported_iff check_d442be7e0010_1 e
example : tests check_d442be7e0010_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《临汾市建筑工程施工扬尘污染防治规定》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a1239dc4002932
原文节选
第一条（节选）　为加强建筑工程施工扬尘污染防治管理，提高文明施工水平，保护大气环境，改善空气质量，保障公众健康，根据有关法律、法规，结合本市实际，制定本规定。
并列立法目的与制定依据
-/
def check_d3f127b8f70e_1 : Rule :=
  ⟨"加强建筑工程施工扬尘污染防治管理", "提高文明施工水平", ["保护大气环境", "改善空气质量", "保障公众健康"], (some "根据有关法律、法规"), (some "结合本市实际")⟩
theorem rule_d3f127b8f70e_1 (e : Evidence) :
    review check_d3f127b8f70e_1 e = .allSupported ↔ aligned check_d3f127b8f70e_1 e :=
  allSupported_iff check_d3f127b8f70e_1 e
example : tests check_d3f127b8f70e_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《临汾市文物建筑消防安全管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818fc8e30c018fe15b95685328
原文节选
第一条（节选）　为了加强文物建筑消防安全管理工作，预防和减少文物建筑火灾危害，根据《中华人民共和国文物保护法》《中华人民共和国消防法》《山西省消防条例》等法律、法规，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_ba257292c685_1 : Rule :=
  ⟨"加强文物建筑消防安全管理工作", "预防和减少文物建筑火灾危害", [], (some "根据《中华人民共和国文物保护法》《中华人民共和国消防法》《山西省消防条例》等法律、法规"), (some "结合本市实际")⟩
theorem rule_ba257292c685_1 (e : Evidence) :
    review check_ba257292c685_1 e = .allSupported ↔ aligned check_ba257292c685_1 e :=
  allSupported_iff check_ba257292c685_1 e
example : tests check_ba257292c685_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《临汾市海绵城市建设管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818996dd3d01899bdb04785a6d
原文节选
第一条（节选）　为了规范海绵城市规划建设管理工作，保护和改善城市生态环境，增强城市防涝能力，推进城市绿色发展，根据有关法律、法规，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_8fd637efd0d6_1 : Rule :=
  ⟨"规范海绵城市规划建设管理工作", "保护和改善城市生态环境", ["增强城市防涝能力", "推进城市绿色发展"], (some "根据有关法律、法规"), (some "结合本市实际")⟩
theorem rule_8fd637efd0d6_1 (e : Evidence) :
    review check_8fd637efd0d6_1 e = .allSupported ↔ aligned check_8fd637efd0d6_1 e :=
  allSupported_iff check_8fd637efd0d6_1 e
example : tests check_8fd637efd0d6_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《临汾市燃煤污染防治规定》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a123a0301c2951
原文节选
第一条（节选）　为了防治燃煤污染，改善大气环境质量，根据《中华人民共和国生态环境法典》等有关法律、法规的规定，结合本市实际，制定本规定。
并列立法目的与制定依据
-/
def check_80641606b31d_1 : Rule :=
  ⟨"防治燃煤污染", "改善大气环境质量", [], (some "根据《中华人民共和国生态环境法典》等有关法律、法规的规定"), (some "结合本市实际")⟩
theorem rule_80641606b31d_1 (e : Evidence) :
    review check_80641606b31d_1 e = .allSupported ↔ aligned check_80641606b31d_1 e :=
  allSupported_iff check_80641606b31d_1 e
example : tests check_80641606b31d_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《临汾市电动自行车管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817d0ea263017d12223054077f
原文节选
第一条（节选）　为了规范电动自行车管理，维护道路交通秩序，预防和减少道路交通事故和火灾事故，保障人民生命和财产安全，根据有关法律、法规，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_b2dfcd624314_1 : Rule :=
  ⟨"规范电动自行车管理", "维护道路交通秩序", ["预防和减少道路交通事故和火灾事故", "保障人民生命和财产安全"], (some "根据有关法律、法规"), (some "结合本市实际")⟩
theorem rule_b2dfcd624314_1 (e : Evidence) :
    review check_b2dfcd624314_1 e = .allSupported ↔ aligned check_b2dfcd624314_1 e :=
  allSupported_iff check_b2dfcd624314_1 e
example : tests check_b2dfcd624314_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《临汾市红色文化资源保护传承条例》
https://flk.npc.gov.cn/detail?id=ff80818186024df301860adbb58631d8
原文节选
第一条（节选）　为了加强红色文化资源的保护和传承，发扬红色传统，传承红色基因，弘扬革命精神，加强爱国主义和革命传统教育，培育和践行社会主义核心价值观，根据《中华人民共和国文物保护法》《中华人民共和国英雄烈士保护法》《山西省红色文化遗址保护利用条例》等法律、法规，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_91d93685b12e_1 : Rule :=
  ⟨"加强红色文化资源的保护和传承", "发扬红色传统", ["传承红色基因", "弘扬革命精神", "加强爱国主义和革命传统教育", "培育和践行社会主义核心价值观"], (some "根据《中华人民共和国文物保护法》《中华人民共和国英雄烈士保护法》《山西省红色文化遗址保护利用条例》等法律、法规"), (some "结合本市实际")⟩
theorem rule_91d93685b12e_1 (e : Evidence) :
    review check_91d93685b12e_1 e = .allSupported ↔ aligned check_91d93685b12e_1 e :=
  allSupported_iff check_91d93685b12e_1 e
example : tests check_91d93685b12e_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《临汾市饮用水水源保护条例》
https://flk.npc.gov.cn/detail?id=ff808181a0bc9b0a01a1239f6cde24f5
原文节选
第一条（节选）　为了加强饮用水水源保护，保障饮用水安全，维护公众身体健康和生命安全，根据《中华人民共和国生态环境法典》《中华人民共和国水法》等有关法律、法规，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_95c4083e6d74_1 : Rule :=
  ⟨"加强饮用水水源保护", "保障饮用水安全", ["维护公众身体健康和生命安全"], (some "根据《中华人民共和国生态环境法典》《中华人民共和国水法》等有关法律、法规"), (some "结合本市实际")⟩
theorem rule_95c4083e6d74_1 (e : Evidence) :
    review check_95c4083e6d74_1 e = .allSupported ↔ aligned check_95c4083e6d74_1 e :=
  allSupported_iff check_95c4083e6d74_1 e
example : tests check_95c4083e6d74_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

end LocalLaw.Supplement

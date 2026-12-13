import LocalLaw.StatedAims

/- 第一条的立法目的按并列短语分项建模，不给目的排序或赋权。
制定依据和地方实际另列为背景。给定同一方案对各目的的影响，区分支持、冲突和证据不足。
这只是目的对照，不由此认定具体义务、效力或方案合法性。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.StatedAims

/- 《常州市三星村遗址保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819c46fdc3019c94051003360f
原文节选
第一条（节选）　为了加强对三星村遗址的保护，继承和弘扬中华优秀传统文化，发挥文化遗产在经济社会发展中的作用，根据《中华人民共和国文物保护法》、《江苏省文物保护条例》等法律、法规，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_2b711e4313dd_1 : Rule :=
  ⟨"加强对三星村遗址的保护", "继承和弘扬中华优秀传统文化", ["发挥文化遗产在经济社会发展中的作用"], (some "根据《中华人民共和国文物保护法》、《江苏省文物保护条例》等法律、法规"), (some "结合本市实际")⟩
theorem rule_2b711e4313dd_1 (e : Evidence) :
    review check_2b711e4313dd_1 e = .allSupported ↔ aligned check_2b711e4313dd_1 e :=
  allSupported_iff check_2b711e4313dd_1 e
example : tests check_2b711e4313dd_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《常州市优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72aa4019a5351871e2a01
原文节选
第一条（节选）　为了持续优化营商环境，维护经营主体合法权益，激发经营主体活力和创造力，推动高质量发展，根据国务院《优化营商环境条例》、《江苏省优化营商环境条例》等法律、法规，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_1b1079f1390b_1 : Rule :=
  ⟨"持续优化营商环境", "维护经营主体合法权益", ["激发经营主体活力和创造力", "推动高质量发展"], (some "根据国务院《优化营商环境条例》、《江苏省优化营商环境条例》等法律、法规"), (some "结合本市实际")⟩
theorem rule_1b1079f1390b_1 (e : Evidence) :
    review check_1b1079f1390b_1 e = .allSupported ↔ aligned check_1b1079f1390b_1 e :=
  allSupported_iff check_1b1079f1390b_1 e
example : tests check_1b1079f1390b_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《常州市住宅物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819150444501919d684e3f325f
原文节选
第一条（节选）　为了规范住宅物业管理活动，维护物业管理各方的合法权益，营造良好的居住环境，根据《中华人民共和国民法典》、国务院《物业管理条例》、《江苏省物业管理条例》等法律、法规，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_b8e68550ffb2_1 : Rule :=
  ⟨"规范住宅物业管理活动", "维护物业管理各方的合法权益", ["营造良好的居住环境"], (some "根据《中华人民共和国民法典》、国务院《物业管理条例》、《江苏省物业管理条例》等法律、法规"), (some "结合本市实际")⟩
theorem rule_b8e68550ffb2_1 (e : Evidence) :
    review check_b8e68550ffb2_1 e = .allSupported ↔ aligned check_b8e68550ffb2_1 e :=
  allSupported_iff check_b8e68550ffb2_1 e
example : tests check_b8e68550ffb2_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《常州市促进智能制造发展条例》
https://flk.npc.gov.cn/detail?id=ff80818198a7ecd40198f39a6b8d0d95
原文节选
第一条（节选）　为了加快发展新质生产力，促进智能制造高质量发展，建设国际化智造名城，根据有关法律、法规，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_d736eb92c986_1 : Rule :=
  ⟨"加快发展新质生产力", "促进智能制造高质量发展", ["建设国际化智造名城"], (some "根据有关法律、法规"), (some "结合本市实际")⟩
theorem rule_d736eb92c986_1 (e : Evidence) :
    review check_d736eb92c986_1 e = .allSupported ↔ aligned check_d736eb92c986_1 e :=
  allSupported_iff check_d736eb92c986_1 e
example : tests check_d736eb92c986_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《常州市儿童友好城市建设条例》
https://flk.npc.gov.cn/detail?id=ff808181905e6917019072a770123c27
原文节选
第一条（节选）　为了推进儿童友好城市建设，优化儿童成长环境，保护儿童身心健康，保障儿童合法权益，根据《中华人民共和国未成年人保护法》等法律、法规，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_d3c245e3de8e_1 : Rule :=
  ⟨"推进儿童友好城市建设", "优化儿童成长环境", ["保护儿童身心健康", "保障儿童合法权益"], (some "根据《中华人民共和国未成年人保护法》等法律、法规"), (some "结合本市实际")⟩
theorem rule_d3c245e3de8e_1 (e : Evidence) :
    review check_d3c245e3de8e_1 e = .allSupported ↔ aligned check_d3c245e3de8e_1 e :=
  allSupported_iff check_d3c245e3de8e_1 e
example : tests check_d3c245e3de8e_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《常州市公共汽车客运条例》
https://flk.npc.gov.cn/detail?id=ff8081819150415e01919d6fad076fad
原文节选
第一条（节选）　为了规范公共汽车客运活动，提高服务质量，引导绿色出行，提升生活品质，根据《江苏省道路运输条例》和有关法律、法规，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_f610e5a9c0ba_1 : Rule :=
  ⟨"规范公共汽车客运活动", "提高服务质量", ["引导绿色出行", "提升生活品质"], (some "根据《江苏省道路运输条例》和有关法律、法规"), (some "结合本市实际")⟩
theorem rule_f610e5a9c0ba_1 (e : Evidence) :
    review check_f610e5a9c0ba_1 e = .allSupported ↔ aligned check_f610e5a9c0ba_1 e :=
  allSupported_iff check_f610e5a9c0ba_1 e
example : tests check_f610e5a9c0ba_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《常州市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d3bc018f61b6f6435d08
原文节选
第一条（节选）　为了规范制定地方性法规活动，提高立法质量，发挥立法的引领和推动作用，全面推进依法治市，根据《中华人民共和国地方各级人民代表大会和地方各级人民政府组织法》《中华人民共和国立法法》《江苏省制定和批准地方性法规条例》等法律、法规，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_35f278c2ae71_1 : Rule :=
  ⟨"规范制定地方性法规活动", "提高立法质量", ["发挥立法的引领和推动作用", "全面推进依法治市"], (some "根据《中华人民共和国地方各级人民代表大会和地方各级人民政府组织法》《中华人民共和国立法法》《江苏省制定和批准地方性法规条例》等法律、法规"), (some "结合本市实际")⟩
theorem rule_35f278c2ae71_1 (e : Evidence) :
    review check_35f278c2ae71_1 e = .allSupported ↔ aligned check_35f278c2ae71_1 e :=
  allSupported_iff check_35f278c2ae71_1 e
example : tests check_35f278c2ae71_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《常州市劳动教育促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818a22132f018a250fb6f505ef
原文节选
第一条（节选）　为了加强新时代劳动教育，培育学生良好劳动品质，引导学生尊重劳动、热爱劳动、珍惜劳动成果，推动全社会关心和支持劳动教育，根据《中华人民共和国教育法》《中华人民共和国职业教育法》《中华人民共和国家庭教育促进法》等法律、法规，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_7164a3c0e01f_1 : Rule :=
  ⟨"加强新时代劳动教育", "培育学生良好劳动品质", ["引导学生尊重劳动、热爱劳动、珍惜劳动成果", "推动全社会关心和支持劳动教育"], (some "根据《中华人民共和国教育法》《中华人民共和国职业教育法》《中华人民共和国家庭教育促进法》等法律、法规"), (some "结合本市实际")⟩
theorem rule_7164a3c0e01f_1 (e : Evidence) :
    review check_7164a3c0e01f_1 e = .allSupported ↔ aligned check_7164a3c0e01f_1 e :=
  allSupported_iff check_7164a3c0e01f_1 e
example : tests check_7164a3c0e01f_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《常州市历史文化名城保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612816034f56d0
原文节选
第一条（节选）　为了加强历史文化名城保护与管理，传承优秀历史文化遗产，根据《中华人民共和国城乡规划法》、《中华人民共和国文物保护法》、国务院《历史文化名城名镇名村保护条例》和《江苏省历史文化名城名镇保护条例》等法律、法规，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_b939f66f4944_1 : Rule :=
  ⟨"加强历史文化名城保护与管理", "传承优秀历史文化遗产", [], (some "根据《中华人民共和国城乡规划法》、《中华人民共和国文物保护法》、国务院《历史文化名城名镇名村保护条例》和《江苏省历史文化名城名镇保护条例》等法律、法规"), (some "结合本市实际")⟩
theorem rule_b939f66f4944_1 (e : Evidence) :
    review check_b939f66f4944_1 e = .allSupported ↔ aligned check_b939f66f4944_1 e :=
  allSupported_iff check_b939f66f4944_1 e
example : tests check_b939f66f4944_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《常州市地下管线管理条例》
https://flk.npc.gov.cn/detail?id=ff80818194a5cf290195412ef2232169
原文节选
第一条（节选）　为了加强地下管线管理，科学合理利用地下空间资源，保障地下管线有序建设和安全运行，根据《中华人民共和国城乡规划法》、《中华人民共和国建筑法》、国务院《建设工程质量管理条例》和《城市道路管理条例》等法律、法规，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_365cc74902ec_1 : Rule :=
  ⟨"加强地下管线管理", "科学合理利用地下空间资源", ["保障地下管线有序建设和安全运行"], (some "根据《中华人民共和国城乡规划法》、《中华人民共和国建筑法》、国务院《建设工程质量管理条例》和《城市道路管理条例》等法律、法规"), (some "结合本市实际")⟩
theorem rule_365cc74902ec_1 (e : Evidence) :
    review check_365cc74902ec_1 e = .allSupported ↔ aligned check_365cc74902ec_1 e :=
  allSupported_iff check_365cc74902ec_1 e
example : tests check_365cc74902ec_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《常州市城市绿化条例》
https://flk.npc.gov.cn/detail?id=ff80808176d5d4d80176d65af0fd010b
原文节选
第一条（节选）　为了促进城市绿化事业的发展，改善生态环境，建设美丽常州，根据国务院《城市绿化条例》《江苏省城市绿化管理条例》和有关法律、法规，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_262b98132db9_1 : Rule :=
  ⟨"促进城市绿化事业的发展", "改善生态环境", ["建设美丽常州"], (some "根据国务院《城市绿化条例》《江苏省城市绿化管理条例》和有关法律、法规"), (some "结合本市实际")⟩
theorem rule_262b98132db9_1 (e : Evidence) :
    review check_262b98132db9_1 e = .allSupported ↔ aligned check_262b98132db9_1 e :=
  allSupported_iff check_262b98132db9_1 e
example : tests check_262b98132db9_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《常州市天目湖保护条例》
https://flk.npc.gov.cn/detail?id=ff8081817ca25a70017ca6b501eb0f6b
原文节选
第一条（节选）　为了加强天目湖的保护，保障饮用水水源安全，改善流域生态环境，促进经济社会可持续发展，根据有关法律、法规，结合本地实际，制定本条例。
并列立法目的与制定依据
-/
def check_766cd8f4d8c7_1 : Rule :=
  ⟨"加强天目湖的保护", "保障饮用水水源安全", ["改善流域生态环境", "促进经济社会可持续发展"], (some "根据有关法律、法规"), (some "结合本地实际")⟩
theorem rule_766cd8f4d8c7_1 (e : Evidence) :
    review check_766cd8f4d8c7_1 e = .allSupported ↔ aligned check_766cd8f4d8c7_1 e :=
  allSupported_iff check_766cd8f4d8c7_1 e
example : tests check_766cd8f4d8c7_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《常州市居民住宅区消防安全条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b493019eee6abf4f5e41
原文节选
第一条（节选）　为了加强居民住宅区消防安全工作，预防火灾和减少火灾危害，保护人身、财产安全，维护公共安全，根据《中华人民共和国消防法》、《江苏省消防条例》等法律、法规，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_245a87d91a38_1 : Rule :=
  ⟨"加强居民住宅区消防安全工作", "预防火灾和减少火灾危害", ["保护人身、财产安全", "维护公共安全"], (some "根据《中华人民共和国消防法》、《江苏省消防条例》等法律、法规"), (some "结合本市实际")⟩
theorem rule_245a87d91a38_1 (e : Evidence) :
    review check_245a87d91a38_1 e = .allSupported ↔ aligned check_245a87d91a38_1 e :=
  allSupported_iff check_245a87d91a38_1 e
example : tests check_245a87d91a38_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《常州市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819150444501919d71c4f7327f
原文节选
第一条（节选）　为了培育和践行社会主义核心价值观，弘扬中华传统美德，提升公民文明素质和社会文明程度，推进全域文明城市建设，根据相关法律、法规，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_7972025b1b45_1 : Rule :=
  ⟨"培育和践行社会主义核心价值观", "弘扬中华传统美德", ["提升公民文明素质和社会文明程度", "推进全域文明城市建设"], (some "根据相关法律、法规"), (some "结合本市实际")⟩
theorem rule_7972025b1b45_1 (e : Evidence) :
    review check_7972025b1b45_1 e = .allSupported ↔ aligned check_7972025b1b45_1 e :=
  allSupported_iff check_7972025b1b45_1 e
example : tests check_7972025b1b45_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《常州市新能源产业促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d3bc018f61bc1f965d58
原文节选
第一条（节选）　为了实现碳达峰、碳中和目标，推动经济社会发展全面绿色转型，加快现代化产业体系建设，促进本市新能源产业高质量发展，建设新能源之都，根据有关法律、法规，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_5e1a84009411_1 : Rule :=
  ⟨"实现碳达峰、碳中和目标", "推动经济社会发展全面绿色转型", ["加快现代化产业体系建设", "促进本市新能源产业高质量发展", "建设新能源之都"], (some "根据有关法律、法规"), (some "结合本市实际")⟩
theorem rule_5e1a84009411_1 (e : Evidence) :
    review check_5e1a84009411_1 e = .allSupported ↔ aligned check_5e1a84009411_1 e :=
  allSupported_iff check_5e1a84009411_1 e
example : tests check_5e1a84009411_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《常州市旅游促进条例》
https://flk.npc.gov.cn/detail?id=ff8081817e00906b017e0a695a90267e
原文节选
第一条（节选）　为了促进旅游业高质量发展，满足人民群众多样化多层次的旅游需求，根据《中华人民共和国旅游法》《江苏省旅游条例》等有关法律、法规，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_e3a47bcb1548_1 : Rule :=
  ⟨"促进旅游业高质量发展", "满足人民群众多样化多层次的旅游需求", [], (some "根据《中华人民共和国旅游法》《江苏省旅游条例》等有关法律、法规"), (some "结合本市实际")⟩
theorem rule_e3a47bcb1548_1 (e : Evidence) :
    review check_e3a47bcb1548_1 e = .allSupported ↔ aligned check_e3a47bcb1548_1 e :=
  allSupported_iff check_e3a47bcb1548_1 e
example : tests check_e3a47bcb1548_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《常州市水生态环境保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a083f8a4d303b0
原文节选
第一条（节选）　为了加强水生态环境保护，保障饮用水安全，推进生态文明建设，根据《中华人民共和国生态环境法典》、《中华人民共和国长江保护法》、《江苏省水污染防治条例》等法律、法规，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_16696d088346_1 : Rule :=
  ⟨"加强水生态环境保护", "保障饮用水安全", ["推进生态文明建设"], (some "根据《中华人民共和国生态环境法典》、《中华人民共和国长江保护法》、《江苏省水污染防治条例》等法律、法规"), (some "结合本市实际")⟩
theorem rule_16696d088346_1 (e : Evidence) :
    review check_16696d088346_1 e = .allSupported ↔ aligned check_16696d088346_1 e :=
  allSupported_iff check_16696d088346_1 e
example : tests check_16696d088346_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《常州市河道保护管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24da9e018ca41753ef55bb
原文节选
第一条（节选）　为了加强河道保护管理，规范开发利用，保障防洪安全和供水安全，改善河道生态环境，发挥河道的综合效益，根据《中华人民共和国水法》《中华人民共和国长江保护法》《中华人民共和国河道管理条例》《江苏省河道管理条例》等法律、法规，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_9009cfd5370c_1 : Rule :=
  ⟨"加强河道保护管理", "规范开发利用", ["保障防洪安全和供水安全", "改善河道生态环境", "发挥河道的综合效益"], (some "根据《中华人民共和国水法》《中华人民共和国长江保护法》《中华人民共和国河道管理条例》《江苏省河道管理条例》等法律、法规"), (some "结合本市实际")⟩
theorem rule_9009cfd5370c_1 (e : Evidence) :
    review check_9009cfd5370c_1 e = .allSupported ↔ aligned check_9009cfd5370c_1 e :=
  allSupported_iff check_9009cfd5370c_1 e
example : tests check_9009cfd5370c_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《常州市生活垃圾分类管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a083f969171eef
原文节选
第一条（节选）　为了加强生活垃圾分类管理，改善人居环境，保障公众健康，推进生态文明建设，促进经济社会可持续发展，根据《中华人民共和国生态环境法典》、《中华人民共和国循环经济促进法》、国务院《城市市容和环境卫生管理条例》和《江苏省城市市容和环境卫生管理条例》等法律、法规，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_677d81819e91_1 : Rule :=
  ⟨"加强生活垃圾分类管理", "改善人居环境", ["保障公众健康", "推进生态文明建设", "促进经济社会可持续发展"], (some "根据《中华人民共和国生态环境法典》、《中华人民共和国循环经济促进法》、国务院《城市市容和环境卫生管理条例》和《江苏省城市市容和环境卫生管理条例》等法律、法规"), (some "结合本市实际")⟩
theorem rule_677d81819e91_1 (e : Evidence) :
    review check_677d81819e91_1 e = .allSupported ↔ aligned check_677d81819e91_1 e :=
  allSupported_iff check_677d81819e91_1 e
example : tests check_677d81819e91_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《常州市电梯安全管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817ca25a70017ca6a7f72f0f08
原文节选
第一条（节选）　为了加强电梯安全管理，保障人身和财产安全，提高人民生活质量，根据《中华人民共和国特种设备安全法》《江苏省特种设备安全条例》等法律、法规，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_31a59af7b458_1 : Rule :=
  ⟨"加强电梯安全管理", "保障人身和财产安全", ["提高人民生活质量"], (some "根据《中华人民共和国特种设备安全法》《江苏省特种设备安全条例》等法律、法规"), (some "结合本市实际")⟩
theorem rule_31a59af7b458_1 (e : Evidence) :
    review check_31a59af7b458_1 e = .allSupported ↔ aligned check_31a59af7b458_1 e :=
  allSupported_iff check_31a59af7b458_1 e
example : tests check_31a59af7b458_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《常州市租赁厂房安全管理规定》
https://flk.npc.gov.cn/detail?id=ff808181971b86bf0197c40e3b971394
原文节选
第一条（节选）　为了规范厂房租赁活动，加强租赁厂房的安全管理，防止和减少安全事故，保障人民群众生命和财产安全，促进经济社会高质量发展，根据《中华人民共和国安全生产法》、《中华人民共和国消防法》、《中华人民共和国建筑法》等法律、法规，结合本市实际，制定本规定。
并列立法目的与制定依据
-/
def check_ea3d823dac28_1 : Rule :=
  ⟨"规范厂房租赁活动", "加强租赁厂房的安全管理", ["防止和减少安全事故", "保障人民群众生命和财产安全", "促进经济社会高质量发展"], (some "根据《中华人民共和国安全生产法》、《中华人民共和国消防法》、《中华人民共和国建筑法》等法律、法规"), (some "结合本市实际")⟩
theorem rule_ea3d823dac28_1 (e : Evidence) :
    review check_ea3d823dac28_1 e = .allSupported ↔ aligned check_ea3d823dac28_1 e :=
  allSupported_iff check_ea3d823dac28_1 e
example : tests check_ea3d823dac28_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《常州市网络餐饮服务食品安全管理若干规定》
https://flk.npc.gov.cn/detail?id=ff8081818c24df58018ca41b98003b7a
原文节选
第一条（节选）　为了加强网络餐饮服务食品安全管理，保证餐饮食品安全，保障公众身体健康和生命安全，根据《中华人民共和国食品安全法》《中华人民共和国电子商务法》《中华人民共和国食品安全法实施条例》《江苏省人民代表大会常务委员会关于加强小餐饮管理的决定》等法律、法规，结合本市实际，制定本规定。
并列立法目的与制定依据
-/
def check_83b57a8ffa29_1 : Rule :=
  ⟨"加强网络餐饮服务食品安全管理", "保证餐饮食品安全", ["保障公众身体健康和生命安全"], (some "根据《中华人民共和国食品安全法》《中华人民共和国电子商务法》《中华人民共和国食品安全法实施条例》《江苏省人民代表大会常务委员会关于加强小餐饮管理的决定》等法律、法规"), (some "结合本市实际")⟩
theorem rule_83b57a8ffa29_1 (e : Evidence) :
    review check_83b57a8ffa29_1 e = .allSupported ↔ aligned check_83b57a8ffa29_1 e :=
  allSupported_iff check_83b57a8ffa29_1 e
example : tests check_83b57a8ffa29_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《常州市轨道交通条例》
https://flk.npc.gov.cn/detail?id=ff8081819150444501919d6df12f3272
原文节选
第一条（节选）　为了规范轨道交通管理，保障轨道交通安全，维护轨道交通相关主体的合法权益，促进轨道交通事业健康发展，根据有关法律、法规，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_29712bb6cde3_1 : Rule :=
  ⟨"规范轨道交通管理", "保障轨道交通安全", ["维护轨道交通相关主体的合法权益", "促进轨道交通事业健康发展"], (some "根据有关法律、法规"), (some "结合本市实际")⟩
theorem rule_29712bb6cde3_1 (e : Evidence) :
    review check_29712bb6cde3_1 e = .allSupported ↔ aligned check_29712bb6cde3_1 e :=
  allSupported_iff check_29712bb6cde3_1 e
example : tests check_29712bb6cde3_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《常州市道路交通安全条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c1016fc0e46aa705e4
原文节选
第一条（节选）　为了维护道路交通秩序，保障道路交通安全，提高通行效率，根据《中华人民共和国道路交通安全法》《中华人民共和国道路交通安全法实施条例》《江苏省道路交通安全条例》等法律、法规，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_924585373bff_1 : Rule :=
  ⟨"维护道路交通秩序", "保障道路交通安全", ["提高通行效率"], (some "根据《中华人民共和国道路交通安全法》《中华人民共和国道路交通安全法实施条例》《江苏省道路交通安全条例》等法律、法规"), (some "结合本市实际")⟩
theorem rule_924585373bff_1 (e : Evidence) :
    review check_924585373bff_1 e = .allSupported ↔ aligned check_924585373bff_1 e :=
  allSupported_iff check_924585373bff_1 e
example : tests check_924585373bff_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《常州市锡剧保护传承条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72aa4019a56c146132fbb
原文节选
第一条（节选）　为了加强锡剧保护传承，继承和弘扬中华优秀传统文化，根据《中华人民共和国非物质文化遗产法》、《江苏省非物质文化遗产保护条例》等法律、法规，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_ed37d0668b9d_1 : Rule :=
  ⟨"加强锡剧保护传承", "继承和弘扬中华优秀传统文化", [], (some "根据《中华人民共和国非物质文化遗产法》、《江苏省非物质文化遗产保护条例》等法律、法规"), (some "结合本市实际")⟩
theorem rule_ed37d0668b9d_1 (e : Evidence) :
    review check_ed37d0668b9d_1 e = .allSupported ↔ aligned check_ed37d0668b9d_1 e :=
  allSupported_iff check_ed37d0668b9d_1 e
example : tests check_ed37d0668b9d_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

end LocalLaw.Supplement

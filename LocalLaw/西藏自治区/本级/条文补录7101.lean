import LocalLaw.StatedAims

/- 第一条的立法目的按并列短语分项建模，不给目的排序或赋权。
制定依据和地方实际另列为背景。给定同一方案对各目的的影响，区分支持、冲突和证据不足。
这只是目的对照，不由此认定具体义务、效力或方案合法性。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.StatedAims

/- 《西藏自治区人力资源市场条例》
https://flk.npc.gov.cn/detail?id=ff8081818fe2c6ba01900a75302d68dd
原文节选
第一条（节选）　为了促进人力资源市场发展，规范人力资源市场活动，维护求职者、用人单位和人力资源服务机构的合法权益，促进就业创业，服务经济社会高质量发展，根据《中华人民共和国就业促进法》《人力资源市场暂行条例》等法律、行政法规，结合自治区实际，制定本条例。
并列立法目的与制定依据
-/
def check_be873c80843f_1 : Rule :=
  ⟨"促进人力资源市场发展", "规范人力资源市场活动", ["维护求职者、用人单位和人力资源服务机构的合法权益", "促进就业创业", "服务经济社会高质量发展"], (some "根据《中华人民共和国就业促进法》《人力资源市场暂行条例》等法律、行政法规"), (some "结合自治区实际")⟩
theorem rule_be873c80843f_1 (e : Evidence) :
    review check_be873c80843f_1 e = .allSupported ↔ aligned check_be873c80843f_1 e :=
  allSupported_iff check_be873c80843f_1 e
example : tests check_be873c80843f_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《西藏自治区人民代表大会代表建议、批评和意见办理工作条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24e05b018c812b7f0c5894
原文节选
第一条（节选）　为了保障自治区人民代表大会代表（以下简称代表）依法行使提出建议、批评和意见的权利，提高代表建议、批评和意见办理工作质量，更好发挥代表作用，根据《中华人民共和国地方各级人民代表大会和地方各级人民政府组织法》和《中华人民共和国全国人民代表大会和地方各级人民代表大会代表法》，结合自治区实际，制定本条例。
并列立法目的与制定依据
-/
def check_845ea936d5af_1 : Rule :=
  ⟨"保障自治区人民代表大会代表（以下简称代表）依法行使提出建议、批评和意见的权利", "提高代表建议、批评和意见办理工作质量", ["更好发挥代表作用"], (some "根据《中华人民共和国地方各级人民代表大会和地方各级人民政府组织法》和《中华人民共和国全国人民代表大会和地方各级人民代表大会代表法》"), (some "结合自治区实际")⟩
theorem rule_845ea936d5af_1 (e : Evidence) :
    review check_845ea936d5af_1 e = .allSupported ↔ aligned check_845ea936d5af_1 e :=
  allSupported_iff check_845ea936d5af_1 e
example : tests check_845ea936d5af_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《西藏自治区人民代表大会常务委员会专项工作评议条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127fef72b402e
原文节选
第一条（节选）　为了依法行使自治区人民代表大会常务委员会的监督职权，规范专项工作评议，促进自治区人民政府、高级人民法院和人民检察院依法行政、公正司法，根据《中华人民共和国各级人民代表大会常务委员会监督法》和有关法律，结合自治区实际，制定本条例。
并列立法目的与制定依据
-/
def check_015693da6be6_1 : Rule :=
  ⟨"依法行使自治区人民代表大会常务委员会的监督职权", "规范专项工作评议", ["促进自治区人民政府、高级人民法院和人民检察院依法行政、公正司法"], (some "根据《中华人民共和国各级人民代表大会常务委员会监督法》和有关法律"), (some "结合自治区实际")⟩
theorem rule_015693da6be6_1 (e : Evidence) :
    review check_015693da6be6_1 e = .allSupported ↔ aligned check_015693da6be6_1 e :=
  allSupported_iff check_015693da6be6_1 e
example : tests check_015693da6be6_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《西藏自治区人民代表大会常务委员会关于对法律、法规实施情况检查监督的规定》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612804caaf466c
原文节选
第一条（节选）　为规范自治区人民代表大会常务委员会对法律、法规实施情况检查监督工作，保障法律、法规的有效实施，促进自治区人民政府、高级人民法院、人民检察院依法行政和公政司法，根据《中华人民共和国各级人民代表大会常务委员会监督法》和有关法律，制定本规定。
并列立法目的与制定依据
-/
def check_f30a440b444a_1 : Rule :=
  ⟨"规范自治区人民代表大会常务委员会对法律、法规实施情况检查监督工作", "保障法律、法规的有效实施", ["促进自治区人民政府、高级人民法院、人民检察院依法行政和公政司法"], (some "根据《中华人民共和国各级人民代表大会常务委员会监督法》和有关法律"), none⟩
theorem rule_f30a440b444a_1 (e : Evidence) :
    review check_f30a440b444a_1 e = .allSupported ↔ aligned check_f30a440b444a_1 e :=
  allSupported_iff check_f30a440b444a_1 e
example : tests check_f30a440b444a_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .allSupported, .allSupported] := by rfl

/- 《西藏自治区人民代表大会常务委员会地区工作委员会工作条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612856bd2c1613
原文节选
第一条（节选）　为加强自治区人民代表大会常务委员会对地区行政公署、地区中级人民法院、地区检察分院的监督，明确自治区人民代表大会常务委员会地区工作委员会(以下简称人大地区工作委员会)的工作，根据《中华人民共和国地方各级人民代表大会和地方各级人民政府组织法》的有关规定，结合自治区实际，制定本条例。
并列立法目的与制定依据
-/
def check_0e96f363da99_1 : Rule :=
  ⟨"加强自治区人民代表大会常务委员会对地区行政公署、地区中级人民法院、地区检察分院的监督", "明确自治区人民代表大会常务委员会地区工作委员会(以下简称人大地区工作委员会)的工作", [], (some "根据《中华人民共和国地方各级人民代表大会和地方各级人民政府组织法》的有关规定"), (some "结合自治区实际")⟩
theorem rule_0e96f363da99_1 (e : Evidence) :
    review check_0e96f363da99_1 e = .allSupported ↔ aligned check_0e96f363da99_1 e :=
  allSupported_iff check_0e96f363da99_1 e
example : tests check_0e96f363da99_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《西藏自治区人民代表大会常务委员会组成人员守则》
https://flk.npc.gov.cn/detail?id=ff808181a0bc9b0a01a139d8e99e1fce
原文节选
第一条（节选）　为了加强自治区人民代表大会常务委员会（以下简称常委会）自身建设，保证常委会组成人员依法履行职责、开展工作，根据《中华人民共和国地方各级人民代表大会和地方各级人民政府组织法》等法律的规定，结合工作实际，制定本守则。
并列立法目的与制定依据
-/
def check_ab20a864266f_1 : Rule :=
  ⟨"加强自治区人民代表大会常务委员会（以下简称常委会）自身建设", "保证常委会组成人员依法履行职责、开展工作", [], (some "根据《中华人民共和国地方各级人民代表大会和地方各级人民政府组织法》等法律的规定"), (some "结合工作实际")⟩
theorem rule_ab20a864266f_1 (e : Evidence) :
    review check_ab20a864266f_1 e = .allSupported ↔ aligned check_ab20a864266f_1 e :=
  allSupported_iff check_ab20a864266f_1 e
example : tests check_ab20a864266f_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《西藏自治区人民代表大会常务委员会议事规则》
https://flk.npc.gov.cn/detail?id=ff80818186024e960186160e172e60a8
原文节选
第一条（节选）　为了健全自治区人民代表大会常务委员会议事程序，保障和规范其行使职权，根据《中华人民共和国地方各级人民代表大会和地方各级人民政府组织法》《中华人民共和国各级人民代表大会常务委员会监督法》等法律的规定，结合常务委员会工作实际，制定本规则。
并列立法目的与制定依据
-/
def check_fa0928595963_1 : Rule :=
  ⟨"健全自治区人民代表大会常务委员会议事程序", "保障和规范其行使职权", [], (some "根据《中华人民共和国地方各级人民代表大会和地方各级人民政府组织法》《中华人民共和国各级人民代表大会常务委员会监督法》等法律的规定"), (some "结合常务委员会工作实际")⟩
theorem rule_fa0928595963_1 (e : Evidence) :
    review check_fa0928595963_1 e = .allSupported ↔ aligned check_fa0928595963_1 e :=
  allSupported_iff check_fa0928595963_1 e
example : tests check_fa0928595963_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《西藏自治区人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=ff80818186024df3018615f74d9a03f0
原文节选
第一条（节选）　为了保障自治区人民代表大会依法行使职权，规范议事程序，提高议事效率，根据宪法和《中华人民共和国地方各级人民代表大会和地方各级人民政府组织法》《中华人民共和国民族区域自治法》等法律规定，结合自治区人民代表大会工作实际，制定本规则。
并列立法目的与制定依据
-/
def check_e0f536742ce6_1 : Rule :=
  ⟨"保障自治区人民代表大会依法行使职权", "规范议事程序", ["提高议事效率"], (some "根据宪法和《中华人民共和国地方各级人民代表大会和地方各级人民政府组织法》《中华人民共和国民族区域自治法》等法律规定"), (some "结合自治区人民代表大会工作实际")⟩
theorem rule_e0f536742ce6_1 (e : Evidence) :
    review check_e0f536742ce6_1 e = .allSupported ↔ aligned check_e0f536742ce6_1 e :=
  allSupported_iff check_e0f536742ce6_1 e
example : tests check_e0f536742ce6_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《西藏自治区人民调解条例》
https://flk.npc.gov.cn/detail?id=ff8081818a1cb546018b1343ca63117d
原文节选
第一条（节选）　为了加强和规范人民调解工作，有效预防和化解民间纠纷，促进社会和谐稳定，维护社会公平正义，推进社会治理体系和治理能力现代化，根据《中华人民共和国人民调解法》等法律法规，结合自治区实际，制定本条例。
并列立法目的与制定依据
-/
def check_396b79cd5006_1 : Rule :=
  ⟨"加强和规范人民调解工作", "有效预防和化解民间纠纷", ["促进社会和谐稳定", "维护社会公平正义", "推进社会治理体系和治理能力现代化"], (some "根据《中华人民共和国人民调解法》等法律法规"), (some "结合自治区实际")⟩
theorem rule_396b79cd5006_1 (e : Evidence) :
    review check_396b79cd5006_1 e = .allSupported ↔ aligned check_396b79cd5006_1 e :=
  allSupported_iff check_396b79cd5006_1 e
example : tests check_396b79cd5006_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《西藏自治区优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff808181923a4d0c01926f6956e834c1
原文节选
第一条（节选）　为了持续优化营商环境，规范行政权力运行，维护市场主体合法权益，创造更加公平、更有活力的市场环境，促进经济社会高质量发展，根据《中华人民共和国行政许可法》、国务院《优化营商环境条例》等法律、行政法规，结合自治区实际，制定本条例。
并列立法目的与制定依据
-/
def check_dcc6233eef38_1 : Rule :=
  ⟨"持续优化营商环境", "规范行政权力运行", ["维护市场主体合法权益", "创造更加公平、更有活力的市场环境", "促进经济社会高质量发展"], (some "根据《中华人民共和国行政许可法》、国务院《优化营商环境条例》等法律、行政法规"), (some "结合自治区实际")⟩
theorem rule_dcc6233eef38_1 (e : Evidence) :
    review check_dcc6233eef38_1 e = .allSupported ↔ aligned check_dcc6233eef38_1 e :=
  allSupported_iff check_dcc6233eef38_1 e
example : tests check_dcc6233eef38_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《西藏自治区公路条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612865e8a524be
原文节选
第一条（节选）　为加强公路的建设、养护和管理，促进公路事业的发展，根据《中华人民共和国公路法》及有关法律、法规，结合自治区实际，制定本条例。
并列立法目的与制定依据
-/
def check_e82a8b2dd0b1_1 : Rule :=
  ⟨"加强公路的建设、养护和管理", "促进公路事业的发展", [], (some "根据《中华人民共和国公路法》及有关法律、法规"), (some "结合自治区实际")⟩
theorem rule_e82a8b2dd0b1_1 (e : Evidence) :
    review check_e82a8b2dd0b1_1 e = .allSupported ↔ aligned check_e82a8b2dd0b1_1 e :=
  allSupported_iff check_e82a8b2dd0b1_1 e
example : tests check_e82a8b2dd0b1_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《西藏自治区冰川保护条例》
https://flk.npc.gov.cn/detail?id=ff808181907351a501914981a0e210a9
原文节选
第一条（节选）　为了加强冰川保护，保障生态安全，促进经济社会可持续发展，实现人与自然和谐共生，根据《中华人民共和国青藏高原生态保护法》等法律、行政法规，结合自治区实际，制定本条例。
并列立法目的与制定依据
-/
def check_3f3efb4dc3c9_1 : Rule :=
  ⟨"加强冰川保护", "保障生态安全", ["促进经济社会可持续发展", "实现人与自然和谐共生"], (some "根据《中华人民共和国青藏高原生态保护法》等法律、行政法规"), (some "结合自治区实际")⟩
theorem rule_3f3efb4dc3c9_1 (e : Evidence) :
    review check_3f3efb4dc3c9_1 e = .allSupported ↔ aligned check_3f3efb4dc3c9_1 e :=
  allSupported_iff check_3f3efb4dc3c9_1 e
example : tests check_3f3efb4dc3c9_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《西藏自治区司法鉴定管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb64fa831301658dc4a9d50eed
原文节选
第一条（节选）　为了规范司法鉴定活动，保障当事人的合法权益和诉讼活动的顺利进行，促进司法公正，根据《全国人民代表大会常务委员会关于司法鉴定管理问题的决定》和有关法律、法规，结合自治区实际，制定本条例。
并列立法目的与制定依据
-/
def check_81acc089d611_1 : Rule :=
  ⟨"规范司法鉴定活动", "保障当事人的合法权益和诉讼活动的顺利进行", ["促进司法公正"], (some "根据《全国人民代表大会常务委员会关于司法鉴定管理问题的决定》和有关法律、法规"), (some "结合自治区实际")⟩
theorem rule_81acc089d611_1 (e : Evidence) :
    review check_81acc089d611_1 e = .allSupported ↔ aligned check_81acc089d611_1 e :=
  allSupported_iff check_81acc089d611_1 e
example : tests check_81acc089d611_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《西藏自治区固体废物污染环境防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819f12cdb7019f16a0239d15e1
原文节选
第一条（节选）　为了保护和改善生态环境，防治固体废物污染环境，节约和合理利用资源，保障公众健康，维护生态安全，建设国家生态文明高地，促进经济社会可持续发展，根据《中华人民共和国生态环境法典》、《中华人民共和国青藏高原生态保护法》等法律、行政法规，结合自治区实际，制定本条例。
并列立法目的与制定依据
-/
def check_8ec04bb8721f_1 : Rule :=
  ⟨"保护和改善生态环境", "防治固体废物污染环境", ["节约和合理利用资源", "保障公众健康", "维护生态安全", "建设国家生态文明高地", "促进经济社会可持续发展"], (some "根据《中华人民共和国生态环境法典》、《中华人民共和国青藏高原生态保护法》等法律、行政法规"), (some "结合自治区实际")⟩
theorem rule_8ec04bb8721f_1 (e : Evidence) :
    review check_8ec04bb8721f_1 e = .allSupported ↔ aligned check_8ec04bb8721f_1 e :=
  allSupported_iff check_8ec04bb8721f_1 e
example : tests check_8ec04bb8721f_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《西藏自治区城乡社区治理促进条例》
https://flk.npc.gov.cn/detail?id=ff808181923a4d0c01926f3f00d033c4
原文节选
第一条（节选）　为了全面提升城乡社区治理能力和水平，促进西藏长治久安和高质量发展，根据相关法律、行政法规，结合自治区实际，制定本条例。
并列立法目的与制定依据
-/
def check_c4abc0ad9c84_1 : Rule :=
  ⟨"全面提升城乡社区治理能力和水平", "促进西藏长治久安和高质量发展", [], (some "根据相关法律、行政法规"), (some "结合自治区实际")⟩
theorem rule_c4abc0ad9c84_1 (e : Evidence) :
    review check_c4abc0ad9c84_1 e = .allSupported ↔ aligned check_c4abc0ad9c84_1 e :=
  allSupported_iff check_c4abc0ad9c84_1 e
example : tests check_c4abc0ad9c84_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《西藏自治区大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a139bb762923b3
原文节选
第一条（节选）　为了保护和改善生态环境，防治大气污染，保障公众健康，推进生态文明建设，促进经济社会可持续发展，根据《中华人民共和国生态环境法典》等法律法规，结合自治区实际，制定本条例。
并列立法目的与制定依据
-/
def check_1c5e40ec8ca9_1 : Rule :=
  ⟨"保护和改善生态环境", "防治大气污染", ["保障公众健康", "推进生态文明建设", "促进经济社会可持续发展"], (some "根据《中华人民共和国生态环境法典》等法律法规"), (some "结合自治区实际")⟩
theorem rule_1c5e40ec8ca9_1 (e : Evidence) :
    review check_1c5e40ec8ca9_1 e = .allSupported ↔ aligned check_1c5e40ec8ca9_1 e :=
  allSupported_iff check_1c5e40ec8ca9_1 e
example : tests check_1c5e40ec8ca9_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《西藏自治区安全生产条例》
https://flk.npc.gov.cn/detail?id=ff808181907351a5019149bd4d3a121b
原文节选
第一条（节选）　为了加强安全生产工作，防止和减少生产安全事故，保障人民群众生命和财产安全，促进经济社会高质量发展，根据《中华人民共和国安全生产法》等法律、行政法规，结合自治区实际，制定本条例。
并列立法目的与制定依据
-/
def check_c565314c7ae0_1 : Rule :=
  ⟨"加强安全生产工作", "防止和减少生产安全事故", ["保障人民群众生命和财产安全", "促进经济社会高质量发展"], (some "根据《中华人民共和国安全生产法》等法律、行政法规"), (some "结合自治区实际")⟩
theorem rule_c565314c7ae0_1 (e : Evidence) :
    review check_c565314c7ae0_1 e = .allSupported ↔ aligned check_c565314c7ae0_1 e :=
  allSupported_iff check_c565314c7ae0_1 e
example : tests check_c565314c7ae0_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《西藏自治区宗教事务条例》
https://flk.npc.gov.cn/detail?id=ff8081819c46fcc5019ca34fe4355989
原文节选
第一条（节选）　为了保障公民宗教信仰自由，维护宗教和顺与社会和谐，规范宗教事务管理，提高宗教工作法治化水平，根据宪法和国务院《宗教事务条例》等法律、行政法规，结合自治区实际，制定本条例。
并列立法目的与制定依据
-/
def check_72b689561d53_1 : Rule :=
  ⟨"保障公民宗教信仰自由", "维护宗教和顺与社会和谐", ["规范宗教事务管理", "提高宗教工作法治化水平"], (some "根据宪法和国务院《宗教事务条例》等法律、行政法规"), (some "结合自治区实际")⟩
theorem rule_72b689561d53_1 (e : Evidence) :
    review check_72b689561d53_1 e = .allSupported ↔ aligned check_72b689561d53_1 e :=
  allSupported_iff check_72b689561d53_1 e
example : tests check_72b689561d53_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《西藏自治区实施《中华人民共和国各级人民代表大会常务委员会监督法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819c46fcc5019ca333184e53af
原文节选
第一条（节选）　为了保障自治区各级人民代表大会常务委员会（以下简称人大常委会）依法行使监督职权，坚持好、完善好、运行好人民代表大会制度，发展社会主义民主政治，推进法治西藏建设，根据《中华人民共和国各级人民代表大会常务委员会监督法》等法律的规定，结合自治区实际，制定本办法。
并列立法目的与制定依据
-/
def check_f88e84215aea_1 : Rule :=
  ⟨"保障自治区各级人民代表大会常务委员会（以下简称人大常委会）依法行使监督职权", "坚持好、完善好、运行好人民代表大会制度", ["发展社会主义民主政治", "推进法治西藏建设"], (some "根据《中华人民共和国各级人民代表大会常务委员会监督法》等法律的规定"), (some "结合自治区实际")⟩
theorem rule_f88e84215aea_1 (e : Evidence) :
    review check_f88e84215aea_1 e = .allSupported ↔ aligned check_f88e84215aea_1 e :=
  allSupported_iff check_f88e84215aea_1 e
example : tests check_f88e84215aea_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《西藏自治区实施《中华人民共和国土地管理法》办法》
https://flk.npc.gov.cn/detail?id=ff8081818d736dae018dc98db5775c04
原文节选
第一条（节选）　为了加强土地管理，促进经济社会高质量发展，建设国家生态文明高地，根据《中华人民共和国土地管理法》《中华人民共和国土地管理法实施条例》等法律、行政法规，结合自治区实际，制定本办法。
并列立法目的与制定依据
-/
def check_b0e19c782bc7_1 : Rule :=
  ⟨"加强土地管理", "促进经济社会高质量发展", ["建设国家生态文明高地"], (some "根据《中华人民共和国土地管理法》《中华人民共和国土地管理法实施条例》等法律、行政法规"), (some "结合自治区实际")⟩
theorem rule_b0e19c782bc7_1 (e : Evidence) :
    review check_b0e19c782bc7_1 e = .allSupported ↔ aligned check_b0e19c782bc7_1 e :=
  allSupported_iff check_b0e19c782bc7_1 e
example : tests check_b0e19c782bc7_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《西藏自治区实施《中华人民共和国城市居民委员会组织法》办法》
https://flk.npc.gov.cn/detail?id=ff808081774c72b301776c0f83eb15d9
原文节选
第一条（节选）　为了加强城市居民委员会的建设，促进城市基层社会主义民主和两个文明建设的发展，根据《中华人民共和国宪法》和《中华人民共和国城市居民委员会组织法》的规定，结合西藏实际，制定本办法。
并列立法目的与制定依据
-/
def check_67c994c5df06_1 : Rule :=
  ⟨"加强城市居民委员会的建设", "促进城市基层社会主义民主和两个文明建设的发展", [], (some "根据《中华人民共和国宪法》和《中华人民共和国城市居民委员会组织法》的规定"), (some "结合西藏实际")⟩
theorem rule_67c994c5df06_1 (e : Evidence) :
    review check_67c994c5df06_1 e = .allSupported ↔ aligned check_67c994c5df06_1 e :=
  allSupported_iff check_67c994c5df06_1 e
example : tests check_67c994c5df06_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《西藏自治区实施《中华人民共和国妇女权益保障法》办法》
https://flk.npc.gov.cn/detail?id=ff8080816f21a161016f270e70bb0c3a
原文节选
第一条（节选）　为了保障妇女的合法权益，促进男女平等，推动妇女事业发展，根据《中华人民共和国妇女权益保障法》和相关法律法规，结合自治区实际，制定本办法。
并列立法目的与制定依据
-/
def check_c06d4353a3e2_1 : Rule :=
  ⟨"保障妇女的合法权益", "促进男女平等", ["推动妇女事业发展"], (some "根据《中华人民共和国妇女权益保障法》和相关法律法规"), (some "结合自治区实际")⟩
theorem rule_c06d4353a3e2_1 (e : Evidence) :
    review check_c06d4353a3e2_1 e = .allSupported ↔ aligned check_c06d4353a3e2_1 e :=
  allSupported_iff check_c06d4353a3e2_1 e
example : tests check_c06d4353a3e2_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《西藏自治区实施《中华人民共和国就业促进法》办法》
https://flk.npc.gov.cn/detail?id=ff8081817cdd483f017cdde450800ba9
原文节选
第一条（节选）　为了促进就业，促进经济发展与扩大就业相协调，促进社会和谐稳定，根据《中华人民共和国就业促进法》等法律、法规，结合自治区实际，制定本办法。
并列立法目的与制定依据
-/
def check_c2c340bb3ca0_1 : Rule :=
  ⟨"促进就业", "促进经济发展与扩大就业相协调", ["促进社会和谐稳定"], (some "根据《中华人民共和国就业促进法》等法律、法规"), (some "结合自治区实际")⟩
theorem rule_c2c340bb3ca0_1 (e : Evidence) :
    review check_c2c340bb3ca0_1 e = .allSupported ↔ aligned check_c2c340bb3ca0_1 e :=
  allSupported_iff check_c2c340bb3ca0_1 e
example : tests check_c2c340bb3ca0_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《西藏自治区实施《中华人民共和国教师法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612802e88e4488
原文节选
第一条（节选）　为保障教师的合法权益，提高教师素质，加强教师队伍建设，促进社会主义教育事业的发展和科教兴藏战略的实施，根据《中华人民共和国教师法》(以下简称《教师法》)和其他有关法律、法规，结合本自治区实际情况，制定本办法。
并列立法目的与制定依据
-/
def check_6ebbc5830e5a_1 : Rule :=
  ⟨"保障教师的合法权益", "提高教师素质", ["加强教师队伍建设", "促进社会主义教育事业的发展和科教兴藏战略的实施"], (some "根据《中华人民共和国教师法》(以下简称《教师法》)和其他有关法律、法规"), (some "结合本自治区实际情况")⟩
theorem rule_6ebbc5830e5a_1 (e : Evidence) :
    review check_6ebbc5830e5a_1 e = .allSupported ↔ aligned check_6ebbc5830e5a_1 e :=
  allSupported_iff check_6ebbc5830e5a_1 e
example : tests check_6ebbc5830e5a_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《西藏自治区实施《中华人民共和国母婴保健法》办法》
https://flk.npc.gov.cn/detail?id=ff808181971b86bf019752e79db03a52
原文节选
第一条（节选）　为保障母亲和婴儿健康，提高出生人口素质，根据《中华人民共和国母婴保健法》，结合西藏实际，制定本办法。
并列立法目的与制定依据
-/
def check_2d3f842df26e_1 : Rule :=
  ⟨"保障母亲和婴儿健康", "提高出生人口素质", [], (some "根据《中华人民共和国母婴保健法》"), (some "结合西藏实际")⟩
theorem rule_2d3f842df26e_1 (e : Evidence) :
    review check_2d3f842df26e_1 e = .allSupported ↔ aligned check_2d3f842df26e_1 e :=
  allSupported_iff check_2d3f842df26e_1 e
example : tests check_2d3f842df26e_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《西藏自治区实施《中华人民共和国消费者权益保护法》办法》
https://flk.npc.gov.cn/detail?id=ff8080816f21a161016f2702e13e0bd7
原文节选
第一条（节选）　为了保护消费者的合法权益，维护社会经济秩序，促进社会主义市场经济健康发展，根据《中华人民共和国消费者权益保护法》等法律、法规，结合自治区实际，制定本办法。
并列立法目的与制定依据
-/
def check_eb986fca3ed3_1 : Rule :=
  ⟨"保护消费者的合法权益", "维护社会经济秩序", ["促进社会主义市场经济健康发展"], (some "根据《中华人民共和国消费者权益保护法》等法律、法规"), (some "结合自治区实际")⟩
theorem rule_eb986fca3ed3_1 (e : Evidence) :
    review check_eb986fca3ed3_1 e = .allSupported ↔ aligned check_eb986fca3ed3_1 e :=
  allSupported_iff check_eb986fca3ed3_1 e
example : tests check_eb986fca3ed3_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《西藏自治区实施《中华人民共和国渔业法》办法》
https://flk.npc.gov.cn/detail?id=ff808181a0bc9b0a01a139c28ea41f0b
原文节选
第一条（节选）　为了加强渔业资源的保护、增殖、合理开发利用，发展水产养殖业，保障渔业生产者的合法权益，促进渔业生产的发展，根据《中华人民共和国生态环境法典》、《中华人民共和国渔业法》，结合自治区实际，制定本办法。
并列立法目的与制定依据
-/
def check_aa2f8c3a4e9c_1 : Rule :=
  ⟨"加强渔业资源的保护、增殖、合理开发利用", "发展水产养殖业", ["保障渔业生产者的合法权益", "促进渔业生产的发展"], (some "根据《中华人民共和国生态环境法典》、《中华人民共和国渔业法》"), (some "结合自治区实际")⟩
theorem rule_aa2f8c3a4e9c_1 (e : Evidence) :
    review check_aa2f8c3a4e9c_1 e = .allSupported ↔ aligned check_aa2f8c3a4e9c_1 e :=
  allSupported_iff check_aa2f8c3a4e9c_1 e
example : tests check_aa2f8c3a4e9c_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《西藏自治区实施《中华人民共和国矿山安全法》办法》
https://flk.npc.gov.cn/detail?id=ff80818198a7ecd40198e985d7a15362
原文节选
第一条（节选）　为保障矿山生产安全，防止矿山事故，保护矿山职工人身安全，促进我区采矿业的发展，根据《中华人民共和国矿山安全法》及《中华人民共和国矿山安全法实施条例》（以下简称《矿山安全法》、《实施条例》）结合我区矿产资源开采的实际情况，制定本实施办法。
并列立法目的与制定依据
-/
def check_6dd67b2d6b66_1 : Rule :=
  ⟨"保障矿山生产安全", "防止矿山事故", ["保护矿山职工人身安全", "促进我区采矿业的发展"], (some "根据《中华人民共和国矿山安全法》及《中华人民共和国矿山安全法实施条例》（以下简称《矿山安全法》、《实施条例》）结合我区矿产资源开采的实际情况"), none⟩
theorem rule_6dd67b2d6b66_1 (e : Evidence) :
    review check_6dd67b2d6b66_1 e = .allSupported ↔ aligned check_6dd67b2d6b66_1 e :=
  allSupported_iff check_6dd67b2d6b66_1 e
example : tests check_6dd67b2d6b66_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .allSupported, .allSupported] := by rfl

/- 《西藏自治区实施《中华人民共和国科学技术普及法》办法》
https://flk.npc.gov.cn/detail?id=ff8080816ea719d7016eab7dc29b1838
原文节选
第一条（节选）　为了实施科教兴藏和可持续发展战略，加强科学技术普及工作，提高公民的科学文化素质，推动经济发展和社会进步，根据《中华人民共和国科学技术普及法》，结合自治区实际，制定本办法。
并列立法目的与制定依据
-/
def check_e2d48b415f45_1 : Rule :=
  ⟨"实施科教兴藏和可持续发展战略", "加强科学技术普及工作", ["提高公民的科学文化素质", "推动经济发展和社会进步"], (some "根据《中华人民共和国科学技术普及法》"), (some "结合自治区实际")⟩
theorem rule_e2d48b415f45_1 (e : Evidence) :
    review check_e2d48b415f45_1 e = .allSupported ↔ aligned check_e2d48b415f45_1 e :=
  allSupported_iff check_e2d48b415f45_1 e
example : tests check_e2d48b415f45_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《西藏自治区实施《中华人民共和国科学技术进步法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819c46f9bb019ca348ad506fa3
原文节选
第一条（节选）　为了全面促进科学技术进步，发挥科学技术第一生产力、创新第一动力、人才第一资源的作用，促进科技成果向现实生产力转化，推动科技创新支撑和引领经济社会高质量发展，根据《中华人民共和国科学技术进步法》等法律、行政法规，结合自治区实际，制定本办法。
并列立法目的与制定依据
-/
def check_54079843570b_1 : Rule :=
  ⟨"全面促进科学技术进步", "发挥科学技术第一生产力、创新第一动力、人才第一资源的作用", ["促进科技成果向现实生产力转化", "推动科技创新支撑和引领经济社会高质量发展"], (some "根据《中华人民共和国科学技术进步法》等法律、行政法规"), (some "结合自治区实际")⟩
theorem rule_54079843570b_1 (e : Evidence) :
    review check_54079843570b_1 e = .allSupported ↔ aligned check_54079843570b_1 e :=
  allSupported_iff check_54079843570b_1 e
example : tests check_54079843570b_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《西藏自治区实施《中华人民共和国红十字会法》办法》
https://flk.npc.gov.cn/detail?id=ff80818199e72d6e019a0fdacba24d56
原文节选
第一条（节选）　为了保护人的生命和健康，维护人的尊严，发扬人道主义精神，保障和规范红十字会依法履行职责，促进红十字事业高质量发展，根据《中华人民共和国红十字会法》等法律、行政法规，结合自治区实际，制定本办法。
并列立法目的与制定依据
-/
def check_6a78d5be8e88_1 : Rule :=
  ⟨"保护人的生命和健康", "维护人的尊严", ["发扬人道主义精神", "保障和规范红十字会依法履行职责", "促进红十字事业高质量发展"], (some "根据《中华人民共和国红十字会法》等法律、行政法规"), (some "结合自治区实际")⟩
theorem rule_6a78d5be8e88_1 (e : Evidence) :
    review check_6a78d5be8e88_1 e = .allSupported ↔ aligned check_6a78d5be8e88_1 e :=
  allSupported_iff check_6a78d5be8e88_1 e
example : tests check_6a78d5be8e88_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《西藏自治区实施《中华人民共和国职业教育法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127ef48802f1f
原文节选
第一条（节选）　为了发展职业教育，提高劳动者素质，实施科教兴藏战略，促进西藏经济发展和社会进步，根据《中华人民共和国职业教育法》，结合自治区实际，制定本办法。
并列立法目的与制定依据
-/
def check_35d7427320a8_1 : Rule :=
  ⟨"发展职业教育", "提高劳动者素质", ["实施科教兴藏战略", "促进西藏经济发展和社会进步"], (some "根据《中华人民共和国职业教育法》"), (some "结合自治区实际")⟩
theorem rule_35d7427320a8_1 (e : Evidence) :
    review check_35d7427320a8_1 e = .allSupported ↔ aligned check_35d7427320a8_1 e :=
  allSupported_iff check_35d7427320a8_1 e
example : tests check_35d7427320a8_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《西藏自治区实施《中华人民共和国集会游行示威法》办法》
https://flk.npc.gov.cn/detail?id=ff808181971b83ab019758fa7d6c6b58
原文节选
第一条（节选）　为了保障公民依法行使集会、游行、示威的权利，维护西藏的社会安定和公共秩序，根据《中华人民共和国集会游行示威法》第三十五条规定，结合我区实际情况，制定本办法。
并列立法目的与制定依据
-/
def check_c081b77cdcfa_1 : Rule :=
  ⟨"保障公民依法行使集会、游行、示威的权利", "维护西藏的社会安定和公共秩序", [], (some "根据《中华人民共和国集会游行示威法》第三十五条规定"), (some "结合我区实际情况")⟩
theorem rule_c081b77cdcfa_1 (e : Evidence) :
    review check_c081b77cdcfa_1 e = .allSupported ↔ aligned check_c081b77cdcfa_1 e :=
  allSupported_iff check_c081b77cdcfa_1 e
example : tests check_c081b77cdcfa_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《西藏自治区实施《中华人民共和国非物质文化遗产法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f2c8b832a8
原文节选
第一条（节选）　为了加强非物质文化遗产的保护、保存工作，继承和弘扬中华民族优秀传统文化，促进社会主义精神文明建设，根据《中华人民共和国非物质文化遗产法》和有关法律、法规的规定，结合自治区实际，制定本办法。
并列立法目的与制定依据
-/
def check_2f78473c90f6_1 : Rule :=
  ⟨"加强非物质文化遗产的保护、保存工作", "继承和弘扬中华民族优秀传统文化", ["促进社会主义精神文明建设"], (some "根据《中华人民共和国非物质文化遗产法》和有关法律、法规的规定"), (some "结合自治区实际")⟩
theorem rule_2f78473c90f6_1 (e : Evidence) :
    review check_2f78473c90f6_1 e = .allSupported ↔ aligned check_2f78473c90f6_1 e :=
  allSupported_iff check_2f78473c90f6_1 e
example : tests check_2f78473c90f6_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《西藏自治区布达拉宫文化遗产保护管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816ea719d7016eab5b9c0c166b
原文节选
第一条（节选）　为了加强对布达拉宫文化遗产的保护管理，继承和弘扬优秀历史文化，根据《中华人民共和国文物保护法》等法律法规，结合自治区实际，制定本条例。
并列立法目的与制定依据
-/
def check_bc75d3aab00d_1 : Rule :=
  ⟨"加强对布达拉宫文化遗产的保护管理", "继承和弘扬优秀历史文化", [], (some "根据《中华人民共和国文物保护法》等法律法规"), (some "结合自治区实际")⟩
theorem rule_bc75d3aab00d_1 (e : Evidence) :
    review check_bc75d3aab00d_1 e = .allSupported ↔ aligned check_bc75d3aab00d_1 e :=
  allSupported_iff check_bc75d3aab00d_1 e
example : tests check_bc75d3aab00d_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《西藏自治区平安建设条例》
https://flk.npc.gov.cn/detail?id=ff80818181669aeb01816a389f7d0f3f
原文节选
第一条（节选）　为了提高社会治理现代化水平，营造共建共治共享的社会治理格局，推进西藏长治久安和高质量发展，建设平安西藏，确保国家安全、社会稳定、人民幸福，根据有关法律法规，结合自治区实际，制定本条例。
并列立法目的与制定依据
-/
def check_80f33d97f99c_1 : Rule :=
  ⟨"提高社会治理现代化水平", "营造共建共治共享的社会治理格局", ["推进西藏长治久安和高质量发展", "建设平安西藏", "确保国家安全、社会稳定、人民幸福"], (some "根据有关法律法规"), (some "结合自治区实际")⟩
theorem rule_80f33d97f99c_1 (e : Evidence) :
    review check_80f33d97f99c_1 e = .allSupported ↔ aligned check_80f33d97f99c_1 e :=
  allSupported_iff check_80f33d97f99c_1 e
example : tests check_80f33d97f99c_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《西藏自治区建筑市场管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd63e019afbeb461e56dd
原文节选
第一条（节选）　为了加强对建筑活动的监督管理，规范建筑市场秩序，保证建筑工程的质量和安全，维护建筑活动当事人的合法权益，促进建筑业健康发展，根据《中华人民共和国建筑法》和有关法律法规，结合自治区实际，制定本条例。
并列立法目的与制定依据
-/
def check_06ac4c5cfcec_1 : Rule :=
  ⟨"加强对建筑活动的监督管理", "规范建筑市场秩序", ["保证建筑工程的质量和安全", "维护建筑活动当事人的合法权益", "促进建筑业健康发展"], (some "根据《中华人民共和国建筑法》和有关法律法规"), (some "结合自治区实际")⟩
theorem rule_06ac4c5cfcec_1 (e : Evidence) :
    review check_06ac4c5cfcec_1 e = .allSupported ↔ aligned check_06ac4c5cfcec_1 e :=
  allSupported_iff check_06ac4c5cfcec_1 e
example : tests check_06ac4c5cfcec_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《西藏自治区建设工程安全生产管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127fcefa83dee
原文节选
第一条（节选）　为了加强建设工程安全生产管理，预防和减少安全生产事故，保障人民群众生命和财产安全，根据《中华人民共和国建筑法》、《中华人民共和国安全生产法》和《建设工程安全生产管理条例》等有关法律、法规，结合自治区实际，制定本条例。
并列立法目的与制定依据
-/
def check_0fc350cb0dbe_1 : Rule :=
  ⟨"加强建设工程安全生产管理", "预防和减少安全生产事故", ["保障人民群众生命和财产安全"], (some "根据《中华人民共和国建筑法》、《中华人民共和国安全生产法》和《建设工程安全生产管理条例》等有关法律、法规"), (some "结合自治区实际")⟩
theorem rule_0fc350cb0dbe_1 (e : Evidence) :
    review check_0fc350cb0dbe_1 e = .allSupported ↔ aligned check_0fc350cb0dbe_1 e :=
  allSupported_iff check_0fc350cb0dbe_1 e
example : tests check_0fc350cb0dbe_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《西藏自治区志愿服务条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127faf20e3bd5
原文节选
第一条（节选）　为了弘扬奉献、友爱、互助、进步的志愿服务精神，规范志愿服务活动,保障志愿者、志愿者组织和志愿服务对象的合法权益，促进和谐社会建设，结合自治区实际，制定本条例。
并列立法目的及地方背景
-/
def check_4981980315b6_1 : Rule :=
  ⟨"弘扬奉献、友爱、互助、进步的志愿服务精神", "规范志愿服务活动,保障志愿者、志愿者组织和志愿服务对象的合法权益", ["促进和谐社会建设"], none, (some "结合自治区实际")⟩
theorem rule_4981980315b6_1 (e : Evidence) :
    review check_4981980315b6_1 e = .allSupported ↔ aligned check_4981980315b6_1 e :=
  allSupported_iff check_4981980315b6_1 e
example : tests check_4981980315b6_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .allSupported, .allSupported, .wrongLocality, .pending] := by rfl

/- 《西藏自治区文化市场管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817cdb0404017cdef1bba91868
原文节选
第一条（节选）　为了加强文化市场管理，规范文化经营活动，维护消费者和经营者的合法权益，根据有关法律、法规，结合自治区实际，制定本条例。
并列立法目的与制定依据
-/
def check_b62d991f8e76_1 : Rule :=
  ⟨"加强文化市场管理", "规范文化经营活动", ["维护消费者和经营者的合法权益"], (some "根据有关法律、法规"), (some "结合自治区实际")⟩
theorem rule_b62d991f8e76_1 (e : Evidence) :
    review check_b62d991f8e76_1 e = .allSupported ↔ aligned check_b62d991f8e76_1 e :=
  allSupported_iff check_b62d991f8e76_1 e
example : tests check_b62d991f8e76_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《西藏自治区旅游条例》
https://flk.npc.gov.cn/detail?id=ff8081817cdd480b017cdddc106e061a
原文节选
第一条（节选）　为了保障旅游者、旅游经营者和旅游从业人员的合法权益，规范旅游市场秩序，保护和合理开发旅游资源，促进旅游业发展，根据《中华人民共和国旅游法》和有关法律、法规，结合自治区实际，制定本条例。
并列立法目的与制定依据
-/
def check_88912db05c36_1 : Rule :=
  ⟨"保障旅游者、旅游经营者和旅游从业人员的合法权益", "规范旅游市场秩序", ["保护和合理开发旅游资源", "促进旅游业发展"], (some "根据《中华人民共和国旅游法》和有关法律、法规"), (some "结合自治区实际")⟩
theorem rule_88912db05c36_1 (e : Evidence) :
    review check_88912db05c36_1 e = .allSupported ↔ aligned check_88912db05c36_1 e :=
  allSupported_iff check_88912db05c36_1 e
example : tests check_88912db05c36_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《西藏自治区无线电管理条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f8801790724c1125d4b
原文节选
第一条（节选）　为了加强无线电管理，维护空中电波秩序，有效利用无线电频谱资源，保证无线电业务的正常进行，维护国家安全和社会和谐稳定，促进经济社会发展，根据《中华人民共和国无线电管理条例》和有关法律、法规，结合自治区实际，制定本条例。
并列立法目的与制定依据
-/
def check_0bb85db506d1_1 : Rule :=
  ⟨"加强无线电管理", "维护空中电波秩序", ["有效利用无线电频谱资源", "保证无线电业务的正常进行", "维护国家安全和社会和谐稳定", "促进经济社会发展"], (some "根据《中华人民共和国无线电管理条例》和有关法律、法规"), (some "结合自治区实际")⟩
theorem rule_0bb85db506d1_1 (e : Evidence) :
    review check_0bb85db506d1_1 e = .allSupported ↔ aligned check_0bb85db506d1_1 e :=
  allSupported_iff check_0bb85db506d1_1 e
example : tests check_0bb85db506d1_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《西藏自治区村民委员会选举办法》
https://flk.npc.gov.cn/detail?id=ff808081752b7d4301766eba74ea01fa
原文节选
第一条（节选）　为了健全村民委员会选举制度，保障村民依法行使民主选举权利，根据《中华人民共和国村民委员会组织法》，结合我区实际，制定本条例。
并列立法目的与制定依据
-/
def check_86caae73d734_1 : Rule :=
  ⟨"健全村民委员会选举制度", "保障村民依法行使民主选举权利", [], (some "根据《中华人民共和国村民委员会组织法》"), (some "结合我区实际")⟩
theorem rule_86caae73d734_1 (e : Evidence) :
    review check_86caae73d734_1 e = .allSupported ↔ aligned check_86caae73d734_1 e :=
  allSupported_iff check_86caae73d734_1 e
example : tests check_86caae73d734_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《西藏自治区民用机场保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127ed80da2d3f
原文节选
第一条（节选）　为了加强对民用机场的保护，保障机场安全和有序运营，促进民用航空事业健康发展，根据《中华人民共和国民用航空法》、《民用机场管理条例》等法律、法规，结合自治区实际，制定本条例。
并列立法目的与制定依据
-/
def check_655d09f74285_1 : Rule :=
  ⟨"加强对民用机场的保护", "保障机场安全和有序运营", ["促进民用航空事业健康发展"], (some "根据《中华人民共和国民用航空法》、《民用机场管理条例》等法律、法规"), (some "结合自治区实际")⟩
theorem rule_655d09f74285_1 (e : Evidence) :
    review check_655d09f74285_1 e = .allSupported ↔ aligned check_655d09f74285_1 e :=
  allSupported_iff check_655d09f74285_1 e
example : tests check_655d09f74285_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《西藏自治区气候资源条例》
https://flk.npc.gov.cn/detail?id=ff8080816ea719d7016eab74cb1017dd
原文节选
第一条（节选）　为了加强气候资源管理，合理开发利用和保护气候资源，应对气候变化，促进经济社会和生态环境的协调发展，根据《中华人民共和国气象法》和有关法律法规，结合自治区实际，制定本条例。
并列立法目的与制定依据
-/
def check_94a51d5fa0e1_1 : Rule :=
  ⟨"加强气候资源管理", "合理开发利用和保护气候资源", ["应对气候变化", "促进经济社会和生态环境的协调发展"], (some "根据《中华人民共和国气象法》和有关法律法规"), (some "结合自治区实际")⟩
theorem rule_94a51d5fa0e1_1 (e : Evidence) :
    review check_94a51d5fa0e1_1 e = .allSupported ↔ aligned check_94a51d5fa0e1_1 e :=
  allSupported_iff check_94a51d5fa0e1_1 e
example : tests check_94a51d5fa0e1_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《西藏自治区水利工程管理条例》
https://flk.npc.gov.cn/detail?id=ff808181971b83ab019752f133494531
原文节选
第一条（节选）　为了加强对水利工程的建设、管理和保护，保障水利工程安全、正常运行，发挥水利工程的综合效益，适应国民经济和社会发展需要，根据《中华人民共和国水法》，结合自治区实际，制定本条例。
并列立法目的与制定依据
-/
def check_f40b13485c62_1 : Rule :=
  ⟨"加强对水利工程的建设、管理和保护", "保障水利工程安全、正常运行", ["发挥水利工程的综合效益", "适应国民经济和社会发展需要"], (some "根据《中华人民共和国水法》"), (some "结合自治区实际")⟩
theorem rule_f40b13485c62_1 (e : Evidence) :
    review check_f40b13485c62_1 e = .allSupported ↔ aligned check_f40b13485c62_1 e :=
  allSupported_iff check_f40b13485c62_1 e
example : tests check_f40b13485c62_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《西藏自治区水污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a139c366f43f45
原文节选
第一条（节选）　为了保护和改善环境，防治水污染，保护水生态，保障饮用水安全，维护公众健康，推进生态文明建设，促进经济社会可持续发展，根据《中华人民共和国生态环境法典》、《中华人民共和国青藏高原生态保护法》等法律、行政法规，结合自治区实际，制定本条例。
并列立法目的与制定依据
-/
def check_1b3607fc53e0_1 : Rule :=
  ⟨"保护和改善环境", "防治水污染", ["保护水生态", "保障饮用水安全", "维护公众健康", "推进生态文明建设", "促进经济社会可持续发展"], (some "根据《中华人民共和国生态环境法典》、《中华人民共和国青藏高原生态保护法》等法律、行政法规"), (some "结合自治区实际")⟩
theorem rule_1b3607fc53e0_1 (e : Evidence) :
    review check_1b3607fc53e0_1 e = .allSupported ↔ aligned check_1b3607fc53e0_1 e :=
  allSupported_iff check_1b3607fc53e0_1 e
example : tests check_1b3607fc53e0_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《西藏自治区法治宣传教育条例》
https://flk.npc.gov.cn/detail?id=ff8081817cdb024e017cdeba5c511626
原文节选
第一条（节选）　为了贯彻落实全面依法治国基本方略，加强法治宣传教育，推动全社会尊法学法守法用法，建设社会主义法治文化，提高社会治理法治化水平，推进法治西藏建设，促进西藏长治久安和高质量发展，根据宪法和有关法律法规，结合自治区实际，制定本条例。
并列立法目的与制定依据
-/
def check_ea614c42eb4b_1 : Rule :=
  ⟨"贯彻落实全面依法治国基本方略", "加强法治宣传教育", ["推动全社会尊法学法守法用法", "建设社会主义法治文化", "提高社会治理法治化水平", "推进法治西藏建设", "促进西藏长治久安和高质量发展"], (some "根据宪法和有关法律法规"), (some "结合自治区实际")⟩
theorem rule_ea614c42eb4b_1 (e : Evidence) :
    review check_ea614c42eb4b_1 e = .allSupported ↔ aligned check_ea614c42eb4b_1 e :=
  allSupported_iff check_ea614c42eb4b_1 e
example : tests check_ea614c42eb4b_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《西藏自治区流动人口服务管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816ea719d7016eab6301e016d6
原文节选
第一条（节选）　为了保障流动人口的合法权益，加强对流动人口的服务管理，维护社会稳定，促进经济社会协调发展，根据有关法律、法规，结合自治区实际，制定本条例。
并列立法目的与制定依据
-/
def check_485bb695aa8b_1 : Rule :=
  ⟨"保障流动人口的合法权益", "加强对流动人口的服务管理", ["维护社会稳定", "促进经济社会协调发展"], (some "根据有关法律、法规"), (some "结合自治区实际")⟩
theorem rule_485bb695aa8b_1 (e : Evidence) :
    review check_485bb695aa8b_1 e = .allSupported ↔ aligned check_485bb695aa8b_1 e :=
  allSupported_iff check_485bb695aa8b_1 e
example : tests check_485bb695aa8b_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《西藏自治区消防条例》
https://flk.npc.gov.cn/detail?id=ff80818181668bed01816a7dc3a6162d
原文节选
第一条（节选）　为了预防火灾和减少火灾危害，加强应急救援工作，保护人身、财产安全，维护公共安全，根据《中华人民共和国消防法》等有关法律法规，结合自治区实际，制定本条例。
并列立法目的与制定依据
-/
def check_a62c00e7ea04_1 : Rule :=
  ⟨"预防火灾和减少火灾危害", "加强应急救援工作", ["保护人身、财产安全", "维护公共安全"], (some "根据《中华人民共和国消防法》等有关法律法规"), (some "结合自治区实际")⟩
theorem rule_a62c00e7ea04_1 (e : Evidence) :
    review check_a62c00e7ea04_1 e = .allSupported ↔ aligned check_a62c00e7ea04_1 e :=
  allSupported_iff check_a62c00e7ea04_1 e
example : tests check_a62c00e7ea04_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《西藏自治区登山条例》
https://flk.npc.gov.cn/detail?id=ff80818189b5beeb018a0d5e93c123ea
原文节选
第一条（节选）　为了加强登山活动管理，促进登山事业发展，根据《中华人民共和国体育法》等法律法规，结合自治区实际，制定本条例。
并列立法目的与制定依据
-/
def check_f134837770a5_1 : Rule :=
  ⟨"加强登山活动管理", "促进登山事业发展", [], (some "根据《中华人民共和国体育法》等法律法规"), (some "结合自治区实际")⟩
theorem rule_f134837770a5_1 (e : Evidence) :
    review check_f134837770a5_1 e = .allSupported ↔ aligned check_f134837770a5_1 e :=
  allSupported_iff check_f134837770a5_1 e
example : tests check_f134837770a5_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《西藏自治区矿产资源管理条例》
https://flk.npc.gov.cn/detail?id=ff808181971b86bf019752ef4b8d3a6c
原文节选
第一条（节选）　为了加强矿产资源的勘查、开发利用、保护和管理，维护矿业秩序，促进经济发展，根据《中华人民共和国矿产资源法》和有关法律、法规，结合自治区实际，制定本条例。
并列立法目的与制定依据
-/
def check_94352a7cabee_1 : Rule :=
  ⟨"加强矿产资源的勘查、开发利用、保护和管理", "维护矿业秩序", ["促进经济发展"], (some "根据《中华人民共和国矿产资源法》和有关法律、法规"), (some "结合自治区实际")⟩
theorem rule_94352a7cabee_1 (e : Evidence) :
    review check_94352a7cabee_1 e = .allSupported ↔ aligned check_94352a7cabee_1 e :=
  allSupported_iff check_94352a7cabee_1 e
example : tests check_94352a7cabee_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《西藏自治区立法条例》
https://flk.npc.gov.cn/detail?id=ff8081819228951601926f4c47255c0d
原文节选
第一条（节选）　为了规范立法活动，完善立法程序，提高立法质量，发挥立法的引领和推动作用，全面推进依法治藏，根据《中华人民共和国宪法》、《中华人民共和国立法法》、《中华人民共和国民族区域自治法》，结合自治区实际，制定本条例。
并列立法目的与制定依据
-/
def check_53969ad9ee78_1 : Rule :=
  ⟨"规范立法活动", "完善立法程序", ["提高立法质量", "发挥立法的引领和推动作用", "全面推进依法治藏"], (some "根据《中华人民共和国宪法》、《中华人民共和国立法法》、《中华人民共和国民族区域自治法》"), (some "结合自治区实际")⟩
theorem rule_53969ad9ee78_1 (e : Evidence) :
    review check_53969ad9ee78_1 e = .allSupported ↔ aligned check_53969ad9ee78_1 e :=
  allSupported_iff check_53969ad9ee78_1 e
example : tests check_53969ad9ee78_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《西藏自治区职工代表大会条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612801f1614380
原文节选
第一条（节选）　为了加强基层民主政治建设，保障职工的民主权利，维护职工的合法权益，建立和谐的劳动关系，促进企业、事业单位的健康发展，根据《中华人民共和国劳动法》、《中华人民共和国公司法》和《中华人民共和国工会法》等有关法律、法规的规定，结合自治区实际，制定本条例。
并列立法目的与制定依据
-/
def check_573444d651a1_1 : Rule :=
  ⟨"加强基层民主政治建设", "保障职工的民主权利", ["维护职工的合法权益", "建立和谐的劳动关系", "促进企业、事业单位的健康发展"], (some "根据《中华人民共和国劳动法》、《中华人民共和国公司法》和《中华人民共和国工会法》等有关法律、法规的规定"), (some "结合自治区实际")⟩
theorem rule_573444d651a1_1 (e : Evidence) :
    review check_573444d651a1_1 e = .allSupported ↔ aligned check_573444d651a1_1 e :=
  allSupported_iff check_573444d651a1_1 e
example : tests check_573444d651a1_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《西藏自治区见义勇为人员表彰奖励和权益保障条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282d483b7081
原文节选
第一条（节选）　为了弘扬社会正气，促进社会主义精神文明建设，加强和规范见义勇为人员的奖励和保障，根据有关法律法规，结合自治区实际，制定本条例。
并列立法目的与制定依据
-/
def check_9964549933cd_1 : Rule :=
  ⟨"弘扬社会正气", "促进社会主义精神文明建设", ["加强和规范见义勇为人员的奖励和保障"], (some "根据有关法律法规"), (some "结合自治区实际")⟩
theorem rule_9964549933cd_1 (e : Evidence) :
    review check_9964549933cd_1 e = .allSupported ↔ aligned check_9964549933cd_1 e :=
  allSupported_iff check_9964549933cd_1 e
example : tests check_9964549933cd_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《西藏自治区通信设施建设与保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819c46f9bb019ca33c33fa6dac
原文节选
第一条（节选）　为了加强通信设施建设与保护，保障通信设施安全和通信网络畅通，提升通信服务水平，促进经济社会高质量发展，根据《中华人民共和国电信条例》等法律、行政法规，结合自治区实际，制定本条例。
并列立法目的与制定依据
-/
def check_6c815ebee569_1 : Rule :=
  ⟨"加强通信设施建设与保护", "保障通信设施安全和通信网络畅通", ["提升通信服务水平", "促进经济社会高质量发展"], (some "根据《中华人民共和国电信条例》等法律、行政法规"), (some "结合自治区实际")⟩
theorem rule_6c815ebee569_1 (e : Evidence) :
    review check_6c815ebee569_1 e = .allSupported ↔ aligned check_6c815ebee569_1 e :=
  allSupported_iff check_6c815ebee569_1 e
example : tests check_6c815ebee569_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《西藏自治区道路交通安全条例》
https://flk.npc.gov.cn/detail?id=ff80818186024e9601861698725165d0
原文节选
第一条（节选）　为了维护道路交通秩序，预防和减少道路交通事故，保护人身安全，保护公民、法人和其他组织的财产安全，根据《中华人民共和国道路交通安全法》和有关法律、法规的规定，结合自治区实际，制定本条例。
并列立法目的与制定依据
-/
def check_cd73cbb174f5_1 : Rule :=
  ⟨"维护道路交通秩序", "预防和减少道路交通事故", ["保护人身安全", "保护公民、法人和其他组织的财产安全"], (some "根据《中华人民共和国道路交通安全法》和有关法律、法规的规定"), (some "结合自治区实际")⟩
theorem rule_cd73cbb174f5_1 (e : Evidence) :
    review check_cd73cbb174f5_1 e = .allSupported ↔ aligned check_cd73cbb174f5_1 e :=
  allSupported_iff check_cd73cbb174f5_1 e
example : tests check_cd73cbb174f5_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《西藏自治区道路运输条例》
https://flk.npc.gov.cn/detail?id=ff808181927f093101939a7da3697a29
原文节选
第一条（节选）　为了维护道路运输市场秩序，保障道路运输安全，保护道路运输当事人的合法权益，促进道路运输业健康发展，根据《中华人民共和国道路运输条例》等有关法律、行政法规，结合自治区实际，制定本条例。
并列立法目的与制定依据
-/
def check_0ee86020247a_1 : Rule :=
  ⟨"维护道路运输市场秩序", "保障道路运输安全", ["保护道路运输当事人的合法权益", "促进道路运输业健康发展"], (some "根据《中华人民共和国道路运输条例》等有关法律、行政法规"), (some "结合自治区实际")⟩
theorem rule_0ee86020247a_1 (e : Evidence) :
    review check_0ee86020247a_1 e = .allSupported ↔ aligned check_0ee86020247a_1 e :=
  allSupported_iff check_0ee86020247a_1 e
example : tests check_0ee86020247a_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《西藏自治区邮政条例》
https://flk.npc.gov.cn/detail?id=ff8081817cdd483f017cddf0630e0c0c
原文节选
第一条（节选）　为了保障邮政普遍服务，加强对邮政市场的监督管理，维护邮政通信与信息安全，保护通信自由和通信秘密，维护用户的合法权益，促进邮政业健康持续发展，适应经济社会发展和人民生活需要，根据《中华人民共和国邮政法》和有关法律、法规，结合自治区实际，制定本条例。
并列立法目的与制定依据
-/
def check_0d2d1d5d9e34_1 : Rule :=
  ⟨"保障邮政普遍服务", "加强对邮政市场的监督管理", ["维护邮政通信与信息安全", "保护通信自由和通信秘密", "维护用户的合法权益", "促进邮政业健康持续发展", "适应经济社会发展和人民生活需要"], (some "根据《中华人民共和国邮政法》和有关法律、法规"), (some "结合自治区实际")⟩
theorem rule_0d2d1d5d9e34_1 (e : Evidence) :
    review check_0d2d1d5d9e34_1 e = .allSupported ↔ aligned check_0d2d1d5d9e34_1 e :=
  allSupported_iff check_0d2d1d5d9e34_1 e
example : tests check_0d2d1d5d9e34_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

end LocalLaw.Supplement

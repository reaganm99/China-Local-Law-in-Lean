import LocalLaw.StatedAims

/- 第一条的立法目的按并列短语分项建模，不给目的排序或赋权。
制定依据和地方实际另列为背景。给定同一方案对各目的的影响，区分支持、冲突和证据不足。
这只是目的对照，不由此认定具体义务、效力或方案合法性。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.StatedAims

/- 《云冈石窟保护条例》
https://flk.npc.gov.cn/detail?id=ff808081736ba74201744e1b73d70b2d
原文节选
第一条（节选）　为了加强云冈石窟的保护和管理，促进云冈石窟文化研究，弘扬中华民族优秀历史文化，根据《中华人民共和国文物保护法》等法律、法规，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_200a2db448db_1 : Rule :=
  ⟨"加强云冈石窟的保护和管理", "促进云冈石窟文化研究", ["弘扬中华民族优秀历史文化"], (some "根据《中华人民共和国文物保护法》等法律、法规"), (some "结合本市实际")⟩
theorem rule_200a2db448db_1 (e : Evidence) :
    review check_200a2db448db_1 e = .allSupported ↔ aligned check_200a2db448db_1 e :=
  allSupported_iff check_200a2db448db_1 e
example : tests check_200a2db448db_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《大同市乡镇人民代表大会工作条例》
https://flk.npc.gov.cn/detail?id=ff80808172b5fee80172fa1d7ed61d1d
原文节选
第一条（节选）　为了加强乡、镇人民代表大会制度的建设，规范乡、镇人民代表大会的工作，根据《中华人民共和国宪法》《中华人民共和国地方各级人民代表大会和地方各级人民政府组织法》《山西省乡镇人民代表大会工作条例》的规定，结合本市工作的实际，制定本条例。
并列立法目的与制定依据
-/
def check_5b8472ceeae1_1 : Rule :=
  ⟨"加强乡、镇人民代表大会制度的建设", "规范乡、镇人民代表大会的工作", [], (some "根据《中华人民共和国宪法》《中华人民共和国地方各级人民代表大会和地方各级人民政府组织法》《山西省乡镇人民代表大会工作条例》的规定"), (some "结合本市工作的实际")⟩
theorem rule_5b8472ceeae1_1 (e : Evidence) :
    review check_5b8472ceeae1_1 e = .allSupported ↔ aligned check_5b8472ceeae1_1 e :=
  allSupported_iff check_5b8472ceeae1_1 e
example : tests check_5b8472ceeae1_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《大同市人民代表大会常务委员会人事任免办法》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01965b8992316df3
原文节选
第一条（节选）　为了保障市人民代表大会常务委员会依法行使任免权，规范人事任免工作，根据宪法和《中华人民共和国地方各级人民代表大会和地方各级人民政府组织法》等有关法律，结合我市实际，制定本办法。
并列立法目的与制定依据
-/
def check_9fe493ce44e8_1 : Rule :=
  ⟨"保障市人民代表大会常务委员会依法行使任免权", "规范人事任免工作", [], (some "根据宪法和《中华人民共和国地方各级人民代表大会和地方各级人民政府组织法》等有关法律"), (some "结合我市实际")⟩
theorem rule_9fe493ce44e8_1 (e : Evidence) :
    review check_9fe493ce44e8_1 e = .allSupported ↔ aligned check_9fe493ce44e8_1 e :=
  allSupported_iff check_9fe493ce44e8_1 e
example : tests check_9fe493ce44e8_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《大同市人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=ff8081819e20a843019e3e5437476663
原文节选
第一条（节选）　为了规范市人民代表大会（以下简称代表大会）的议事制度，提高议事质量和效率，根据宪法和《中华人民共和国地方各级人民代表大会和地方各级人民政府组织法》等法律法规的规定，结合工作实际，制定本规则。
并列立法目的与制定依据
-/
def check_c1021ec9d121_1 : Rule :=
  ⟨"规范市人民代表大会（以下简称代表大会）的议事制度", "提高议事质量和效率", [], (some "根据宪法和《中华人民共和国地方各级人民代表大会和地方各级人民政府组织法》等法律法规的规定"), (some "结合工作实际")⟩
theorem rule_c1021ec9d121_1 (e : Evidence) :
    review check_c1021ec9d121_1 e = .allSupported ↔ aligned check_c1021ec9d121_1 e :=
  allSupported_iff check_c1021ec9d121_1 e
example : tests check_c1021ec9d121_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《大同市企业集体合同条例》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d0174344ce1a97df9
原文节选
第一条（节选）　为维护企业与职工的合法权益，建立和谐稳定的劳动关系，根据《中华人民共和国劳动法》《中华人民共和国工会法》《山西省企业集体合同条例》和有关法律法规的规定，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_2c095083ca06_1 : Rule :=
  ⟨"维护企业与职工的合法权益", "建立和谐稳定的劳动关系", [], (some "根据《中华人民共和国劳动法》《中华人民共和国工会法》《山西省企业集体合同条例》和有关法律法规的规定"), (some "结合本市实际")⟩
theorem rule_2c095083ca06_1 (e : Evidence) :
    review check_2c095083ca06_1 e = .allSupported ↔ aligned check_2c095083ca06_1 e :=
  allSupported_iff check_2c095083ca06_1 e
example : tests check_2c095083ca06_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《大同市企务公开条例》
https://flk.npc.gov.cn/detail?id=ff808081736ba7420174346d47237b55
原文节选
第一条（节选）　为加强企业民主决策、民主管理和民主监督，维护职工合法权益，根据有关法律法规的规定，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_feb4429d0b5c_1 : Rule :=
  ⟨"加强企业民主决策、民主管理和民主监督", "维护职工合法权益", [], (some "根据有关法律法规的规定"), (some "结合本市实际")⟩
theorem rule_feb4429d0b5c_1 (e : Evidence) :
    review check_feb4429d0b5c_1 e = .allSupported ↔ aligned check_feb4429d0b5c_1 e :=
  allSupported_iff check_feb4429d0b5c_1 e
example : tests check_feb4429d0b5c_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《大同市促进博物馆发展条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d70e018f5b563d63379e
原文节选
第一条（节选）　为了促进博物馆事业高质量发展，发挥博物馆功能，提高公共文化服务水平，满足公众精神文化需求，提高公民思想道德和科学文化素质，提升城市文化影响力，根据有关法律、法规的规定，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_40e50f5f2d1b_1 : Rule :=
  ⟨"促进博物馆事业高质量发展", "发挥博物馆功能", ["提高公共文化服务水平", "满足公众精神文化需求", "提高公民思想道德和科学文化素质", "提升城市文化影响力"], (some "根据有关法律、法规的规定"), (some "结合本市实际")⟩
theorem rule_40e50f5f2d1b_1 (e : Evidence) :
    review check_40e50f5f2d1b_1 e = .allSupported ↔ aligned check_40e50f5f2d1b_1 e :=
  allSupported_iff check_40e50f5f2d1b_1 e
example : tests check_40e50f5f2d1b_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《大同市农村公路养护管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612870f0e02f06
原文节选
第一条（节选）　为加强农村公路的养护管理，保障农村公路的安全畅通，促进农村经济社会发展，根据《中华人民共和国公路法》及相关法律、法规的规定，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_fdc9dd0261d6_1 : Rule :=
  ⟨"加强农村公路的养护管理", "保障农村公路的安全畅通", ["促进农村经济社会发展"], (some "根据《中华人民共和国公路法》及相关法律、法规的规定"), (some "结合本市实际")⟩
theorem rule_fdc9dd0261d6_1 (e : Evidence) :
    review check_fdc9dd0261d6_1 e = .allSupported ↔ aligned check_fdc9dd0261d6_1 e :=
  allSupported_iff check_fdc9dd0261d6_1 e
example : tests check_fdc9dd0261d6_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《大同市农村自建房屋质量管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817f420ac8017f673fc4761b25
原文节选
第一条（节选）　为了规范农村自建房屋质量管理，提高农村自建房屋质量，保障人民群众生命财产安全，根据有关法律、法规，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_ffef50bce652_1 : Rule :=
  ⟨"规范农村自建房屋质量管理", "提高农村自建房屋质量", ["保障人民群众生命财产安全"], (some "根据有关法律、法规"), (some "结合本市实际")⟩
theorem rule_ffef50bce652_1 (e : Evidence) :
    review check_ffef50bce652_1 e = .allSupported ↔ aligned check_ffef50bce652_1 e :=
  allSupported_iff check_ffef50bce652_1 e
example : tests check_ffef50bce652_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《大同市地下空间规划管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d70e018f5c62e7313e93
原文节选
第一条（节选）　为了加强地下空间规划管理，促进地下空间资源合理利用，提升城市综合承载能力，根据有关法律、法规规定，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_d8950c058a24_1 : Rule :=
  ⟨"加强地下空间规划管理", "促进地下空间资源合理利用", ["提升城市综合承载能力"], (some "根据有关法律、法规规定"), (some "结合本市实际")⟩
theorem rule_d8950c058a24_1 (e : Evidence) :
    review check_d8950c058a24_1 e = .allSupported ↔ aligned check_d8950c058a24_1 e :=
  allSupported_iff check_d8950c058a24_1 e
example : tests check_d8950c058a24_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《大同市地方立法条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161287a54f53709
原文节选
第一条（节选）　为了规范本市立法活动，提高立法质量，发挥立法的引领和推动作用，全面推进依法治国，建设社会主义法治国家，根据《中华人民共和国立法法》等法律法规，结合实际，制定本条例。
并列立法目的与制定依据
-/
def check_96651660d287_1 : Rule :=
  ⟨"规范本市立法活动", "提高立法质量", ["发挥立法的引领和推动作用", "全面推进依法治国", "建设社会主义法治国家"], (some "根据《中华人民共和国立法法》等法律法规"), (some "结合实际")⟩
theorem rule_96651660d287_1 (e : Evidence) :
    review check_96651660d287_1 e = .allSupported ↔ aligned check_96651660d287_1 e :=
  allSupported_iff check_96651660d287_1 e
example : tests check_96651660d287_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《大同市城乡规划条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128754502332c
原文节选
第一条（节选）　为了加强城乡规划管理，协调城乡空间布局，改善人居环境，促进城乡经济社会全面协调可持续发展，根据《中华人民共和国城乡规划法》、《山西省城乡规划条例》等法律法规，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_f61218c63b89_1 : Rule :=
  ⟨"加强城乡规划管理", "协调城乡空间布局", ["改善人居环境", "促进城乡经济社会全面协调可持续发展"], (some "根据《中华人民共和国城乡规划法》、《山西省城乡规划条例》等法律法规"), (some "结合本市实际")⟩
theorem rule_f61218c63b89_1 (e : Evidence) :
    review check_f61218c63b89_1 e = .allSupported ↔ aligned check_f61218c63b89_1 e :=
  allSupported_iff check_f61218c63b89_1 e
example : tests check_f61218c63b89_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《大同市城市供水条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612813346053c2
原文节选
第一条（节选）　为加强城市供水管理，发展城市供水事业，保障城市供水用水安全，维护城市供用水双方的合法权益，根据国务院《城市供水条例》、《山西省城市供水和节约用水条例》和其他有关法律、法规，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_5134dad0058b_1 : Rule :=
  ⟨"加强城市供水管理", "发展城市供水事业", ["保障城市供水用水安全", "维护城市供用水双方的合法权益"], (some "根据国务院《城市供水条例》、《山西省城市供水和节约用水条例》和其他有关法律、法规"), (some "结合本市实际")⟩
theorem rule_5134dad0058b_1 (e : Evidence) :
    review check_5134dad0058b_1 e = .allSupported ↔ aligned check_5134dad0058b_1 e :=
  allSupported_iff check_5134dad0058b_1 e
example : tests check_5134dad0058b_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《大同市城市供热条例》
https://flk.npc.gov.cn/detail?id=ff808081736ba74201744cac2b5f0808
原文节选
第一条（节选）　为了加强城市供热管理，节约能源，保护环境，维护用户和热源单位、供热单位的合法权益，促进城市供热事业发展，确保供热安全，根据有关法律、法规的规定，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_972a537b5bc5_1 : Rule :=
  ⟨"加强城市供热管理", "节约能源", ["保护环境", "维护用户和热源单位、供热单位的合法权益", "促进城市供热事业发展", "确保供热安全"], (some "根据有关法律、法规的规定"), (some "结合本市实际")⟩
theorem rule_972a537b5bc5_1 (e : Evidence) :
    review check_972a537b5bc5_1 e = .allSupported ↔ aligned check_972a537b5bc5_1 e :=
  allSupported_iff check_972a537b5bc5_1 e
example : tests check_972a537b5bc5_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《大同市城市市容和环境卫生管理办法》
https://flk.npc.gov.cn/detail?id=ff80808177e75f8801781a1d513c3350
原文节选
第一条（节选）　为了加强城市市容和环境卫生管理，创造整洁、优美、文明、宜居的城市环境，根据相关法律、法规，结合本市实际，制定本办法。
并列立法目的与制定依据
-/
def check_c4f271ab3711_1 : Rule :=
  ⟨"加强城市市容和环境卫生管理", "创造整洁、优美、文明、宜居的城市环境", [], (some "根据相关法律、法规"), (some "结合本市实际")⟩
theorem rule_c4f271ab3711_1 (e : Evidence) :
    review check_c4f271ab3711_1 e = .allSupported ↔ aligned check_c4f271ab3711_1 e :=
  allSupported_iff check_c4f271ab3711_1 e
example : tests check_c4f271ab3711_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《大同市城市绿化条例》
https://flk.npc.gov.cn/detail?id=ff8081817f3b2e8d017f673831313778
原文节选
第一条（节选）　为了促进城市绿化建设，改善生态环境，建设美丽宜居城市，根据有关法律、法规的规定，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_5b060620975d_1 : Rule :=
  ⟨"促进城市绿化建设", "改善生态环境", ["建设美丽宜居城市"], (some "根据有关法律、法规的规定"), (some "结合本市实际")⟩
theorem rule_5b060620975d_1 (e : Evidence) :
    review check_5b060620975d_1 e = .allSupported ↔ aligned check_5b060620975d_1 e :=
  allSupported_iff check_5b060620975d_1 e
example : tests check_5b060620975d_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《大同市城市节约用水管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161287659fe3444
原文节选
第一条（节选）　为加强城市节约用水管理工作，保护和合理利用水资源，促进国民经济和社会发展，根据国家有关法律和法规的规定，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_f0669015943f_1 : Rule :=
  ⟨"加强城市节约用水管理工作", "保护和合理利用水资源", ["促进国民经济和社会发展"], (some "根据国家有关法律和法规的规定"), (some "结合本市实际")⟩
theorem rule_f0669015943f_1 (e : Evidence) :
    review check_f0669015943f_1 e = .allSupported ↔ aligned check_f0669015943f_1 e :=
  allSupported_iff check_f0669015943f_1 e
example : tests check_f0669015943f_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《大同市城镇排水与污水处理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0931019407389e4b272b
原文节选
第一条（节选）　为了加强排水与污水处理的管理，保障排水与污水处理设施安全正常运行，防治水环境污染和内涝灾害，保障公民生命安全、财产安全和公共安全，根据有关法律、法规，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_81893798a640_1 : Rule :=
  ⟨"加强排水与污水处理的管理", "保障排水与污水处理设施安全正常运行", ["防治水环境污染和内涝灾害", "保障公民生命安全、财产安全和公共安全"], (some "根据有关法律、法规"), (some "结合本市实际")⟩
theorem rule_81893798a640_1 (e : Evidence) :
    review check_81893798a640_1 e = .allSupported ↔ aligned check_81893798a640_1 e :=
  allSupported_iff check_81893798a640_1 e
example : tests check_81893798a640_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《大同市大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440bbc01a1a9413daf5037
原文节选
第一条（节选）　为了保护和改善生态环境，防治大气污染，保障公众健康，推进生态文明建设，促进经济社会可持续发展，根据有关法律、法规的规定，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_6937638dab03_1 : Rule :=
  ⟨"保护和改善生态环境", "防治大气污染", ["保障公众健康", "推进生态文明建设", "促进经济社会可持续发展"], (some "根据有关法律、法规的规定"), (some "结合本市实际")⟩
theorem rule_6937638dab03_1 (e : Evidence) :
    review check_6937638dab03_1 e = .allSupported ↔ aligned check_6937638dab03_1 e :=
  allSupported_iff check_6937638dab03_1 e
example : tests check_6937638dab03_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《大同市学校校园和周边环境保护条例》
https://flk.npc.gov.cn/detail?id=ff808081736ba742017433f8d50f78c0
原文节选
第一条（节选）　为保护学校环境，维护学校合法权益和教育教学秩序，根据《中华人民共和国教育法》等法律法规，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_ad8cd816021b_1 : Rule :=
  ⟨"保护学校环境", "维护学校合法权益和教育教学秩序", [], (some "根据《中华人民共和国教育法》等法律法规"), (some "结合本市实际")⟩
theorem rule_ad8cd816021b_1 (e : Evidence) :
    review check_ad8cd816021b_1 e = .allSupported ↔ aligned check_ad8cd816021b_1 e :=
  allSupported_iff check_ad8cd816021b_1 e
example : tests check_ad8cd816021b_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《大同市市政设施管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760196a4eb5d2a1913
原文节选
第一条（节选）　为了加强城市市政设施管理，保障市政设施完好，发挥市政设施使用功能，改善城市市容环境，促进城市经济和社会高质量发展，根据有关法律、法规的规定，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_945a181b61ed_1 : Rule :=
  ⟨"加强城市市政设施管理", "保障市政设施完好", ["发挥市政设施使用功能", "改善城市市容环境", "促进城市经济和社会高质量发展"], (some "根据有关法律、法规的规定"), (some "结合本市实际")⟩
theorem rule_945a181b61ed_1 (e : Evidence) :
    review check_945a181b61ed_1 e = .allSupported ↔ aligned check_945a181b61ed_1 e :=
  allSupported_iff check_945a181b61ed_1 e
example : tests check_945a181b61ed_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《大同市建筑安全生产监督管理条例》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d0174340b76847cea
原文节选
第一条（节选）　为加强建筑安全生产监督管理，保证施工安全，根据《中华人民共和国建筑法》和《中华人民共和国安全生产法》等有关法律、法规的规定，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_163982b22200_1 : Rule :=
  ⟨"加强建筑安全生产监督管理", "保证施工安全", [], (some "根据《中华人民共和国建筑法》和《中华人民共和国安全生产法》等有关法律、法规的规定"), (some "结合本市实际")⟩
theorem rule_163982b22200_1 (e : Evidence) :
    review check_163982b22200_1 e = .allSupported ↔ aligned check_163982b22200_1 e :=
  allSupported_iff check_163982b22200_1 e
example : tests check_163982b22200_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《大同市御河流域生态保护条例》
https://flk.npc.gov.cn/detail?id=ff808181a144173201a1a9437077281f
原文节选
第一条（节选）　为了加强御河流域生态保护，规范流域开发、利用、治理等活动，保障御河流域生态良好，促进经济社会可持续发展，根据有关法律、法规的规定，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_d55b51104188_1 : Rule :=
  ⟨"加强御河流域生态保护", "规范流域开发、利用、治理等活动", ["保障御河流域生态良好", "促进经济社会可持续发展"], (some "根据有关法律、法规的规定"), (some "结合本市实际")⟩
theorem rule_d55b51104188_1 (e : Evidence) :
    review check_d55b51104188_1 e = .allSupported ↔ aligned check_d55b51104188_1 e :=
  allSupported_iff check_d55b51104188_1 e
example : tests check_d55b51104188_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《大同市户外广告管理规定》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d017433f01a2f7c66
原文节选
第一条（节选）　为了规范本市的户外广告活动，促进户外广告的健康发展，根据《中华人民共和国广告法》和有关法律、法规的规定，结合本市实际，制定本规定。
并列立法目的与制定依据
-/
def check_bb825c5980f3_1 : Rule :=
  ⟨"规范本市的户外广告活动", "促进户外广告的健康发展", [], (some "根据《中华人民共和国广告法》和有关法律、法规的规定"), (some "结合本市实际")⟩
theorem rule_bb825c5980f3_1 (e : Evidence) :
    review check_bb825c5980f3_1 e = .allSupported ↔ aligned check_bb825c5980f3_1 e :=
  allSupported_iff check_bb825c5980f3_1 e
example : tests check_bb825c5980f3_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《大同市散装水泥和预拌混凝土管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161288da0da4408
原文节选
第一条（节选）　为加快发展散装水泥和预拌混凝土、预拌砂浆，节约资源，保护环境，促进经济与社会可持续发展，根据有关法律、法规的规定，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_7eb7bb3d4109_1 : Rule :=
  ⟨"加快发展散装水泥和预拌混凝土、预拌砂浆", "节约资源", ["保护环境", "促进经济与社会可持续发展"], (some "根据有关法律、法规的规定"), (some "结合本市实际")⟩
theorem rule_7eb7bb3d4109_1 (e : Evidence) :
    review check_7eb7bb3d4109_1 e = .allSupported ↔ aligned check_7eb7bb3d4109_1 e :=
  allSupported_iff check_7eb7bb3d4109_1 e
example : tests check_7eb7bb3d4109_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《大同市文瀛湖保护条例》
https://flk.npc.gov.cn/detail?id=2c90e5b9692e8253016947cb37221cb8
原文节选
第一条（节选）　为了加强文瀛湖的保护和管理，改善文瀛湖流域生态环境，促进文瀛湖资源科学合理利用，根据法律法规的有关规定，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_49f911ba85e6_1 : Rule :=
  ⟨"加强文瀛湖的保护和管理", "改善文瀛湖流域生态环境", ["促进文瀛湖资源科学合理利用"], (some "根据法律法规的有关规定"), (some "结合本市实际")⟩
theorem rule_49f911ba85e6_1 (e : Evidence) :
    review check_49f911ba85e6_1 e = .allSupported ↔ aligned check_49f911ba85e6_1 e :=
  allSupported_iff check_49f911ba85e6_1 e
example : tests check_49f911ba85e6_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《大同市旅游条例》
https://flk.npc.gov.cn/detail?id=ff808081777d0c940177d304b21655cc
原文节选
第一条（节选）　为了保障旅游者和旅游经营者的合法权益，规范旅游市场秩序，保护和合理利用旅游资源，促进旅游业持续健康发展，根据《中华人民共和国旅游法》《山西省旅游条例》等法律、法规，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_6749ea80942f_1 : Rule :=
  ⟨"保障旅游者和旅游经营者的合法权益", "规范旅游市场秩序", ["保护和合理利用旅游资源", "促进旅游业持续健康发展"], (some "根据《中华人民共和国旅游法》《山西省旅游条例》等法律、法规"), (some "结合本市实际")⟩
theorem rule_6749ea80942f_1 (e : Evidence) :
    review check_6749ea80942f_1 e = .allSupported ↔ aligned check_6749ea80942f_1 e :=
  allSupported_iff check_6749ea80942f_1 e
example : tests check_6749ea80942f_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《大同市智慧城市促进条例》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d01744e08caa80dd3
原文节选
第一条（节选）　为了加快新型智慧城市建设，提升城市治理和服务水平，促进大同转型发展、绿色发展、智慧发展，根据有关法律法规的规定，结合大同实际，制定本条例。
并列立法目的与制定依据
-/
def check_e5835f755be7_1 : Rule :=
  ⟨"加快新型智慧城市建设", "提升城市治理和服务水平", ["促进大同转型发展、绿色发展、智慧发展"], (some "根据有关法律法规的规定"), (some "结合大同实际")⟩
theorem rule_e5835f755be7_1 (e : Evidence) :
    review check_e5835f755be7_1 e = .allSupported ↔ aligned check_e5835f755be7_1 e :=
  allSupported_iff check_e5835f755be7_1 e
example : tests check_e5835f755be7_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《大同市机动车排气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d01744dadbff10c2d
原文节选
第一条（节选）　为了防治机动车排气污染，保护和改善大气环境，保障公民身体健康，促进经济和社会的可持续发展，根据《中华人民共和国大气污染防治法》及其他有关法律、行政法规的规定，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_cdff58aa8f4d_1 : Rule :=
  ⟨"防治机动车排气污染", "保护和改善大气环境", ["保障公民身体健康", "促进经济和社会的可持续发展"], (some "根据《中华人民共和国大气污染防治法》及其他有关法律、行政法规的规定"), (some "结合本市实际")⟩
theorem rule_cdff58aa8f4d_1 (e : Evidence) :
    review check_cdff58aa8f4d_1 e = .allSupported ↔ aligned check_cdff58aa8f4d_1 e :=
  allSupported_iff check_cdff58aa8f4d_1 e
example : tests check_cdff58aa8f4d_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《大同市村务公开条例》
https://flk.npc.gov.cn/detail?id=ff808081736ba74201744799ab360453
原文节选
第一条（节选）　为推进农村民主政治建设，保证和促进村民充分行使民主决策、民主管理和民主监督的权利，根据《中华人民共和国村民委员会组织法》及其他法律、法规的规定，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_6b9f14cb7402_1 : Rule :=
  ⟨"推进农村民主政治建设", "保证和促进村民充分行使民主决策、民主管理和民主监督的权利", [], (some "根据《中华人民共和国村民委员会组织法》及其他法律、法规的规定"), (some "结合本市实际")⟩
theorem rule_6b9f14cb7402_1 (e : Evidence) :
    review check_6b9f14cb7402_1 e = .allSupported ↔ aligned check_6b9f14cb7402_1 e :=
  allSupported_iff check_6b9f14cb7402_1 e
example : tests check_6b9f14cb7402_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《大同市村民讨论决定重大事项条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280674f34827
原文节选
第一条（节选）　为了推进农村民主政治建设，保障村民依法行使重大事项决定权，根据《中华人民共和国村民委员会组织法》及其他法律、法规的规定，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_4fa1d4f2493f_1 : Rule :=
  ⟨"推进农村民主政治建设", "保障村民依法行使重大事项决定权", [], (some "根据《中华人民共和国村民委员会组织法》及其他法律、法规的规定"), (some "结合本市实际")⟩
theorem rule_4fa1d4f2493f_1 (e : Evidence) :
    review check_4fa1d4f2493f_1 e = .allSupported ↔ aligned check_4fa1d4f2493f_1 e :=
  allSupported_iff check_4fa1d4f2493f_1 e
example : tests check_4fa1d4f2493f_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《大同市殡葬管理办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161285ea7321ddd
原文节选
第一条（节选）　为了推行殡葬改革，加强殡葬管理，促进社会主义物质文明和精神文明的建设，根据国务院《殡葬管理条例》结合我市实际，制定本办法。
并列立法目的与制定依据
-/
def check_4282971dfe6b_1 : Rule :=
  ⟨"推行殡葬改革", "加强殡葬管理", ["促进社会主义物质文明和精神文明的建设"], (some "根据国务院《殡葬管理条例》结合我市实际"), none⟩
theorem rule_4282971dfe6b_1 (e : Evidence) :
    review check_4282971dfe6b_1 e = .allSupported ↔ aligned check_4282971dfe6b_1 e :=
  allSupported_iff check_4282971dfe6b_1 e
example : tests check_4282971dfe6b_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .allSupported, .allSupported] := by rfl

/- 《大同市气象设施和探测环境保护条例》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d01744db9de220c69
原文节选
第一条（节选）　为了保护气象设施和探测环境，保障气象探测信息的代表性、准确性、比较性和连续性，根据《中华人民共和国气象法》《气象设施和气象探测环境保护条例》等有关法律、法规，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_1559e72d6e75_1 : Rule :=
  ⟨"保护气象设施和探测环境", "保障气象探测信息的代表性、准确性、比较性和连续性", [], (some "根据《中华人民共和国气象法》《气象设施和气象探测环境保护条例》等有关法律、法规"), (some "结合本市实际")⟩
theorem rule_1559e72d6e75_1 (e : Evidence) :
    review check_1559e72d6e75_1 e = .allSupported ↔ aligned check_1559e72d6e75_1 e :=
  allSupported_iff check_1559e72d6e75_1 e
example : tests check_1559e72d6e75_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《大同市水污染防治条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440cda01a1a94434514ee8
原文节选
第一条（节选）　为了保护和改善生态环境，防治水污染，保护水生态，保障饮用水安全，维护公众健康，推进生态文明建设，根据有关法律、法规的规定，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_e3b261dde8e6_1 : Rule :=
  ⟨"保护和改善生态环境", "防治水污染", ["保护水生态", "保障饮用水安全", "维护公众健康", "推进生态文明建设"], (some "根据有关法律、法规的规定"), (some "结合本市实际")⟩
theorem rule_e3b261dde8e6_1 (e : Evidence) :
    review check_e3b261dde8e6_1 e = .allSupported ↔ aligned check_e3b261dde8e6_1 e :=
  allSupported_iff check_e3b261dde8e6_1 e
example : tests check_e3b261dde8e6_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《大同市水资源管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818beaa195018beac93682017e
原文节选
第一条（节选）　为了合理开发、利用、节约和保护水资源，发挥水资源的综合效益，促进经济社会高质量发展，根据《中华人民共和国水法》《山西省水资源管理条例》等法律、法规，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_479b0ee48358_1 : Rule :=
  ⟨"合理开发、利用、节约和保护水资源", "发挥水资源的综合效益", ["促进经济社会高质量发展"], (some "根据《中华人民共和国水法》《山西省水资源管理条例》等法律、法规"), (some "结合本市实际")⟩
theorem rule_479b0ee48358_1 (e : Evidence) :
    review check_479b0ee48358_1 e = .allSupported ↔ aligned check_479b0ee48358_1 e :=
  allSupported_iff check_479b0ee48358_1 e
example : tests check_479b0ee48358_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《大同市泉域水资源保护条例》
https://flk.npc.gov.cn/detail?id=ff8081817f3b2e8d017f6744fcb73e88
原文节选
第一条（节选）　为了加强泉域水资源保护，合理利用泉域水资源，改善泉域生态环境，根据《中华人民共和国水法》《山西省泉域水资源保护条例》等有关法律、法规，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_0d75c8bb2881_1 : Rule :=
  ⟨"加强泉域水资源保护", "合理利用泉域水资源", ["改善泉域生态环境"], (some "根据《中华人民共和国水法》《山西省泉域水资源保护条例》等有关法律、法规"), (some "结合本市实际")⟩
theorem rule_0d75c8bb2881_1 (e : Evidence) :
    review check_0d75c8bb2881_1 e = .allSupported ↔ aligned check_0d75c8bb2881_1 e :=
  allSupported_iff check_0d75c8bb2881_1 e
example : tests check_0d75c8bb2881_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《大同市海绵城市建设管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818bd2739d018bec30beed6404
原文节选
第一条（节选）　为了推进海绵城市建设，提升城市生态系统功能，增强预防洪涝灾害的能力，促进人与自然和谐发展，根据有关法律、法规，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_f1fbfd5b9a98_1 : Rule :=
  ⟨"推进海绵城市建设", "提升城市生态系统功能", ["增强预防洪涝灾害的能力", "促进人与自然和谐发展"], (some "根据有关法律、法规"), (some "结合本市实际")⟩
theorem rule_f1fbfd5b9a98_1 (e : Evidence) :
    review check_f1fbfd5b9a98_1 e = .allSupported ↔ aligned check_f1fbfd5b9a98_1 e :=
  allSupported_iff check_f1fbfd5b9a98_1 e
example : tests check_f1fbfd5b9a98_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《大同市消防条例》
https://flk.npc.gov.cn/detail?id=ff8081819e20aae5019e3e701e166412
原文节选
第一条（节选）　为了预防火灾和减少火灾危害，加强应急救援工作，保护人身、财产安全，维护公共安全，根据《中华人民共和国消防法》、《山西省消防条例》等有关法律、法规，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_117594f21418_1 : Rule :=
  ⟨"预防火灾和减少火灾危害", "加强应急救援工作", ["保护人身、财产安全", "维护公共安全"], (some "根据《中华人民共和国消防法》、《山西省消防条例》等有关法律、法规"), (some "结合本市实际")⟩
theorem rule_117594f21418_1 (e : Evidence) :
    review check_117594f21418_1 e = .allSupported ↔ aligned check_117594f21418_1 e :=
  allSupported_iff check_117594f21418_1 e
example : tests check_117594f21418_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《大同市煤炭资源保护办法》
https://flk.npc.gov.cn/detail?id=ff808081736ba74201744c66b5d40735
原文节选
第一条（节选）　为了充分发挥本市煤炭资源优势，保护和合理开发利用煤炭资源，根据《中华人民共和国矿产资源法》《中华人民共和国煤炭法》《山西省矿产资源管理条例》《山西省煤炭管理条例》等法律、法规的规定，结合本市实际，制定本办法。
并列立法目的与制定依据
-/
def check_a58592d3c24a_1 : Rule :=
  ⟨"充分发挥本市煤炭资源优势", "保护和合理开发利用煤炭资源", [], (some "根据《中华人民共和国矿产资源法》《中华人民共和国煤炭法》《山西省矿产资源管理条例》《山西省煤炭管理条例》等法律、法规的规定"), (some "结合本市实际")⟩
theorem rule_a58592d3c24a_1 (e : Evidence) :
    review check_a58592d3c24a_1 e = .allSupported ↔ aligned check_a58592d3c24a_1 e :=
  allSupported_iff check_a58592d3c24a_1 e
example : tests check_a58592d3c24a_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《大同市燃煤污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8080816eea6bee016f0e1b10a0658e
原文节选
第一条（节选）　为了防治燃煤污染，改善大气环境质量，根据《中华人民共和国大气污染防治法》《山西省大气污染防治条例》等法律法规的规定，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_712ad7bfcee8_1 : Rule :=
  ⟨"防治燃煤污染", "改善大气环境质量", [], (some "根据《中华人民共和国大气污染防治法》《山西省大气污染防治条例》等法律法规的规定"), (some "结合本市实际")⟩
theorem rule_712ad7bfcee8_1 (e : Evidence) :
    review check_712ad7bfcee8_1 e = .allSupported ↔ aligned check_712ad7bfcee8_1 e :=
  allSupported_iff check_712ad7bfcee8_1 e
example : tests check_712ad7bfcee8_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《大同市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816ea719d7016eaf96bc6136d1
原文节选
第一条（节选）　为了维护物业管理各方的合法权益，规范物业管理活动，根据国务院《物业管理条例》和《山西省物业管理条例》以及其他有关法律、法规，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_e3545483c009_1 : Rule :=
  ⟨"维护物业管理各方的合法权益", "规范物业管理活动", [], (some "根据国务院《物业管理条例》和《山西省物业管理条例》以及其他有关法律、法规"), (some "结合本市实际")⟩
theorem rule_e3545483c009_1 (e : Evidence) :
    review check_e3545483c009_1 e = .allSupported ↔ aligned check_e3545483c009_1 e :=
  allSupported_iff check_e3545483c009_1 e
example : tests check_e3545483c009_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《大同市生活垃圾分类管理条例》
https://flk.npc.gov.cn/detail?id=ff808181a144173201a1a942cf5f2812
原文节选
第一条（节选）　为了加强生活垃圾分类管理，改善城乡人居环境，保障公众健康，推进生态文明建设，促进经济社会可持续发展，根据有关法律、法规的规定，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_08e395906c66_1 : Rule :=
  ⟨"加强生活垃圾分类管理", "改善城乡人居环境", ["保障公众健康", "推进生态文明建设", "促进经济社会可持续发展"], (some "根据有关法律、法规的规定"), (some "结合本市实际")⟩
theorem rule_08e395906c66_1 (e : Evidence) :
    review check_08e395906c66_1 e = .allSupported ↔ aligned check_08e395906c66_1 e :=
  allSupported_iff check_08e395906c66_1 e
example : tests check_08e395906c66_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《大同市电动车管理条例》
https://flk.npc.gov.cn/detail?id=ff80818187c29b50018828a6286e1f59
原文节选
第一条（节选）　为了加强电动车管理，维护道路交通秩序，保障交通安全畅通，保护公民、法人和其他组织的合法权益，根据《中华人民共和国道路交通安全法》《山西省实施〈中华人民共和国道路交通安全法〉办法》等法律法规的规定，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_e5991f501558_1 : Rule :=
  ⟨"加强电动车管理", "维护道路交通秩序", ["保障交通安全畅通", "保护公民、法人和其他组织的合法权益"], (some "根据《中华人民共和国道路交通安全法》《山西省实施〈中华人民共和国道路交通安全法〉办法》等法律法规的规定"), (some "结合本市实际")⟩
theorem rule_e5991f501558_1 (e : Evidence) :
    review check_e5991f501558_1 e = .allSupported ↔ aligned check_e5991f501558_1 e :=
  allSupported_iff check_e5991f501558_1 e
example : tests check_e5991f501558_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《大同市电梯安全条例》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d01744e13763d0e01
原文节选
第一条（节选）　为了加强电梯安全管理，预防和减少事故，保障人身和财产安全，促进经济社会发展，根据《中华人民共和国特种设备安全法》等法律法规，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_939d1fcd30ea_1 : Rule :=
  ⟨"加强电梯安全管理", "预防和减少事故", ["保障人身和财产安全", "促进经济社会发展"], (some "根据《中华人民共和国特种设备安全法》等法律法规"), (some "结合本市实际")⟩
theorem rule_939d1fcd30ea_1 (e : Evidence) :
    review check_939d1fcd30ea_1 e = .allSupported ↔ aligned check_939d1fcd30ea_1 e :=
  allSupported_iff check_939d1fcd30ea_1 e
example : tests check_939d1fcd30ea_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《大同市餐厨废弃物管理条例》
https://flk.npc.gov.cn/detail?id=ff8080817321d5560173460037981837
原文节选
第一条（节选）　为加强餐厨废弃物管理，维护城市市容和环境卫生，促进无害化处理和资源化利用，保障食品安全，根据《城市市容和环境卫生管理条例》等相关法律、法规，结合实际，制定本条例。
并列立法目的与制定依据
-/
def check_484ceb686cc5_1 : Rule :=
  ⟨"加强餐厨废弃物管理", "维护城市市容和环境卫生", ["促进无害化处理和资源化利用", "保障食品安全"], (some "根据《城市市容和环境卫生管理条例》等相关法律、法规"), (some "结合实际")⟩
theorem rule_484ceb686cc5_1 (e : Evidence) :
    review check_484ceb686cc5_1 e = .allSupported ↔ aligned check_484ceb686cc5_1 e :=
  allSupported_iff check_484ceb686cc5_1 e
example : tests check_484ceb686cc5_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《大同市饮用水水源保护条例》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d01744ca81c4f0a77
原文节选
第一条（节选）　为加强饮用水水源保护，防治水体污染，保障城乡居民饮用水安全，根据《中华人民共和国水污染防治法》《中华人民共和国水法》等有关法律、法规，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_c27d2bfe9133_1 : Rule :=
  ⟨"加强饮用水水源保护", "防治水体污染", ["保障城乡居民饮用水安全"], (some "根据《中华人民共和国水污染防治法》《中华人民共和国水法》等有关法律、法规"), (some "结合本市实际")⟩
theorem rule_c27d2bfe9133_1 (e : Evidence) :
    review check_c27d2bfe9133_1 e = .allSupported ↔ aligned check_c27d2bfe9133_1 e :=
  allSupported_iff check_c27d2bfe9133_1 e
example : tests check_c27d2bfe9133_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《大同火山群保护条例》
https://flk.npc.gov.cn/detail?id=ff808181791b839c017968b38732595c
原文节选
第一条（节选）　为了加强大同火山群保护和管理，合理利用自然资源，根据有关法律、法规的规定，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_1fa4be074cf1_1 : Rule :=
  ⟨"加强大同火山群保护和管理", "合理利用自然资源", [], (some "根据有关法律、法规的规定"), (some "结合本市实际")⟩
theorem rule_1fa4be074cf1_1 (e : Evidence) :
    review check_1fa4be074cf1_1 e = .allSupported ↔ aligned check_1fa4be074cf1_1 e :=
  allSupported_iff check_1fa4be074cf1_1 e
example : tests check_1fa4be074cf1_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《恒山风景名胜区保护条例》
https://flk.npc.gov.cn/detail?id=ff808081713927d101716358eaae34ee
原文节选
第一条（节选）　为了加强恒山风景名胜区的管理，有效保护和合理利用恒山风景名胜资源，根据国务院《风景名胜区条例》《山西省风景名胜区条例》和其他有关法律、法规，结合实际，制定本条例。
并列立法目的与制定依据
-/
def check_3c85cd6c83a1_1 : Rule :=
  ⟨"加强恒山风景名胜区的管理", "有效保护和合理利用恒山风景名胜资源", [], (some "根据国务院《风景名胜区条例》《山西省风景名胜区条例》和其他有关法律、法规"), (some "结合实际")⟩
theorem rule_3c85cd6c83a1_1 (e : Evidence) :
    review check_3c85cd6c83a1_1 e = .allSupported ↔ aligned check_3c85cd6c83a1_1 e :=
  allSupported_iff check_3c85cd6c83a1_1 e
example : tests check_3c85cd6c83a1_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

end LocalLaw.Supplement

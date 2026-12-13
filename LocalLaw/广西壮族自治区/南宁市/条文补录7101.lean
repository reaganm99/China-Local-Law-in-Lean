import LocalLaw.StatedAims

/- 第一条的立法目的按并列短语分项建模，不给目的排序或赋权。
制定依据和地方实际另列为背景。给定同一方案对各目的的影响，区分支持、冲突和证据不足。
这只是目的对照，不由此认定具体义务、效力或方案合法性。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.StatedAims

/- 《南宁—东盟经济开发区条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d9a9851893
原文节选
第一条（节选）　为了加强与东盟各国经济交流、合作，发挥东盟各国侨力资源优势，促进我市经济发展，根据有关法律、法规，结合实际，制定本条例。
并列立法目的与制定依据
-/
def check_da0d7566ae59_1 : Rule :=
  ⟨"加强与东盟各国经济交流、合作", "发挥东盟各国侨力资源优势", ["促进我市经济发展"], (some "根据有关法律、法规"), (some "结合实际")⟩
theorem rule_da0d7566ae59_1 (e : Evidence) :
    review check_da0d7566ae59_1 e = .allSupported ↔ aligned check_da0d7566ae59_1 e :=
  allSupported_iff check_da0d7566ae59_1 e
example : tests check_da0d7566ae59_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《南宁市五象岭保护条例》
https://flk.npc.gov.cn/detail?id=ff8081817b9fa115017baf022ca14fc0
原文节选
第一条（节选）　为了保护五象岭生态环境，发挥五象岭生态功能，规范五象岭资源开发利用和管理，根据有关法律、法规，制定本条例。
并列立法目的与制定依据
-/
def check_ae646ead47a4_1 : Rule :=
  ⟨"保护五象岭生态环境", "发挥五象岭生态功能", ["规范五象岭资源开发利用和管理"], (some "根据有关法律、法规"), none⟩
theorem rule_ae646ead47a4_1 (e : Evidence) :
    review check_ae646ead47a4_1 e = .allSupported ↔ aligned check_ae646ead47a4_1 e :=
  allSupported_iff check_ae646ead47a4_1 e
example : tests check_ae646ead47a4_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .allSupported, .allSupported] := by rfl

/- 《南宁市停车场管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817a8aaffb017a8e632c1e03f9
原文节选
第一条（节选）　为了加强停车场的规划和建设，规范停车秩序，改善城市交通环境，提升城市交通管理水平，根据《中华人民共和国城乡规划法》《中华人民共和国道路交通安全法》等有关法律、法规，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_22daafd5699d_1 : Rule :=
  ⟨"加强停车场的规划和建设", "规范停车秩序", ["改善城市交通环境", "提升城市交通管理水平"], (some "根据《中华人民共和国城乡规划法》《中华人民共和国道路交通安全法》等有关法律、法规"), (some "结合本市实际")⟩
theorem rule_22daafd5699d_1 (e : Evidence) :
    review check_22daafd5699d_1 e = .allSupported ↔ aligned check_22daafd5699d_1 e :=
  allSupported_iff check_22daafd5699d_1 e
example : tests check_22daafd5699d_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《南宁市公园条例》
https://flk.npc.gov.cn/detail?id=ff8081817b9fa4e9017baee7c3310dcf
原文节选
第一条（节选）　为了加强本市公园的规划、建设、保护和管理，改善城市生态和人居环境，根据有关法律、法规的规定，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_53f630ee850d_1 : Rule :=
  ⟨"加强本市公园的规划、建设、保护和管理", "改善城市生态和人居环境", [], (some "根据有关法律、法规的规定"), (some "结合本市实际")⟩
theorem rule_53f630ee850d_1 (e : Evidence) :
    review check_53f630ee850d_1 e = .allSupported ↔ aligned check_53f630ee850d_1 e :=
  allSupported_iff check_53f630ee850d_1 e
example : tests check_53f630ee850d_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《南宁市公益林条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127daf50719d6
原文节选
第一条（节选）　为了规范公益林建设、保护和管理，促进生态环境保护，维护公益林林权权利人的合法权益，根据《中华人民共和国森林法》等法律、法规，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_849f0217b32c_1 : Rule :=
  ⟨"规范公益林建设、保护和管理", "促进生态环境保护", ["维护公益林林权权利人的合法权益"], (some "根据《中华人民共和国森林法》等法律、法规"), (some "结合本市实际")⟩
theorem rule_849f0217b32c_1 (e : Evidence) :
    review check_849f0217b32c_1 e = .allSupported ↔ aligned check_849f0217b32c_1 e :=
  allSupported_iff check_849f0217b32c_1 e
example : tests check_849f0217b32c_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《南宁市养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817b9fa3e0017baf06d09b352b
原文节选
第一条（节选）　为了规范养犬活动，保障公民健康和人身安全，维护环境卫生和社会秩序，根据有关法律、法规的规定，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_858182c09009_1 : Rule :=
  ⟨"规范养犬活动", "保障公民健康和人身安全", ["维护环境卫生和社会秩序"], (some "根据有关法律、法规的规定"), (some "结合本市实际")⟩
theorem rule_858182c09009_1 (e : Evidence) :
    review check_858182c09009_1 e = .allSupported ↔ aligned check_858182c09009_1 e :=
  allSupported_iff check_858182c09009_1 e
example : tests check_858182c09009_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《南宁市农贸市场管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f093101929e1b8cba57f6
原文节选
第一条（节选）　为了加强农贸市场管理，规范农贸市场秩序，促进农贸市场持续健康发展，发挥农贸市场服务保障民生功能，根据有关法律、法规，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_2a2244430007_1 : Rule :=
  ⟨"加强农贸市场管理", "规范农贸市场秩序", ["促进农贸市场持续健康发展", "发挥农贸市场服务保障民生功能"], (some "根据有关法律、法规"), (some "结合本市实际")⟩
theorem rule_2a2244430007_1 (e : Evidence) :
    review check_2a2244430007_1 e = .allSupported ↔ aligned check_2a2244430007_1 e :=
  allSupported_iff check_2a2244430007_1 e
example : tests check_2a2244430007_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《南宁市出租汽车客运管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819dba1254019dbe9e8584135f
原文节选
第一条（节选）　为了加强出租汽车客运管理，维护出租汽车行业秩序，保障乘客、出租汽车企业和从业人员的合法权益，根据有关法律法规的规定，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_402b60b11e76_1 : Rule :=
  ⟨"加强出租汽车客运管理", "维护出租汽车行业秩序", ["保障乘客、出租汽车企业和从业人员的合法权益"], (some "根据有关法律法规的规定"), (some "结合本市实际")⟩
theorem rule_402b60b11e76_1 (e : Evidence) :
    review check_402b60b11e76_1 e = .allSupported ↔ aligned check_402b60b11e76_1 e :=
  allSupported_iff check_402b60b11e76_1 e
example : tests check_402b60b11e76_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《南宁市历史文化街区和历史建筑保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819b5e2525019b683013dd29a1
原文节选
第一条（节选）　为了加强历史文化街区和历史建筑的保护，传承中华民族优秀历史文化遗产，根据《中华人民共和国文物保护法》、《历史文化名城名镇名村保护条例》等法律、法规，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_341b2698eb44_1 : Rule :=
  ⟨"加强历史文化街区和历史建筑的保护", "传承中华民族优秀历史文化遗产", [], (some "根据《中华人民共和国文物保护法》、《历史文化名城名镇名村保护条例》等法律、法规"), (some "结合本市实际")⟩
theorem rule_341b2698eb44_1 (e : Evidence) :
    review check_341b2698eb44_1 e = .allSupported ↔ aligned check_341b2698eb44_1 e :=
  allSupported_iff check_341b2698eb44_1 e
example : tests check_341b2698eb44_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《南宁市地方性法规制定条例》
https://flk.npc.gov.cn/detail?id=ff8081819dba0be4019dbea683821485
原文节选
第一条（节选）　为了规范市人民代表大会及其常务委员会的立法活动，提高立法质量，发挥立法的引领和推动作用，全面推进依法治市，根据《中华人民共和国地方各级人民代表大会和地方各级人民政府组织法》、《中华人民共和国立法法》、《广西壮族自治区立法条例》的规定，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_1cf7b48db569_1 : Rule :=
  ⟨"规范市人民代表大会及其常务委员会的立法活动", "提高立法质量", ["发挥立法的引领和推动作用", "全面推进依法治市"], (some "根据《中华人民共和国地方各级人民代表大会和地方各级人民政府组织法》、《中华人民共和国立法法》、《广西壮族自治区立法条例》的规定"), (some "结合本市实际")⟩
theorem rule_1cf7b48db569_1 (e : Evidence) :
    review check_1cf7b48db569_1 e = .allSupported ↔ aligned check_1cf7b48db569_1 e :=
  allSupported_iff check_1cf7b48db569_1 e
example : tests check_1cf7b48db569_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《南宁市城乡容貌和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128430686027f
原文节选
第一条（节选）　为了加强城乡容貌和环境卫生管理，创造和维护整洁、优美的环境，根据《城市市容和环境卫生管理条例》等行政法规，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_51533e75f860_1 : Rule :=
  ⟨"加强城乡容貌和环境卫生管理", "创造和维护整洁、优美的环境", [], (some "根据《城市市容和环境卫生管理条例》等行政法规"), (some "结合本市实际")⟩
theorem rule_51533e75f860_1 (e : Evidence) :
    review check_51533e75f860_1 e = .allSupported ↔ aligned check_51533e75f860_1 e :=
  allSupported_iff check_51533e75f860_1 e
example : tests check_51533e75f860_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《南宁市城市内河湖泊保护管理规定》
https://flk.npc.gov.cn/detail?id=ff80818190734f1d01912ae03f537d1d
原文节选
第一条（节选）　为了加强城市内河湖泊保护管理，防止污染、侵占城市内河湖泊，根据《中华人民共和国水法》《中华人民共和国水污染防治法》《中华人民共和国河道管理条例》《广西壮族自治区河道管理规定》等法律、法规，结合本市实际，制定本规定。
并列立法目的与制定依据
-/
def check_fc0bdabb3c50_1 : Rule :=
  ⟨"加强城市内河湖泊保护管理", "防止污染、侵占城市内河湖泊", [], (some "根据《中华人民共和国水法》《中华人民共和国水污染防治法》《中华人民共和国河道管理条例》《广西壮族自治区河道管理规定》等法律、法规"), (some "结合本市实际")⟩
theorem rule_fc0bdabb3c50_1 (e : Evidence) :
    review check_fc0bdabb3c50_1 e = .allSupported ↔ aligned check_fc0bdabb3c50_1 e :=
  allSupported_iff check_fc0bdabb3c50_1 e
example : tests check_fc0bdabb3c50_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《南宁市城市桥梁管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818996dba40189a98fc5ff4050
原文节选
第一条（节选）　为了加强城市桥梁管理，确保城市桥梁完好、安全和通畅，充分发挥城市桥梁的功能，根据国务院《城市道路管理条例》的规定，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_3146eda80855_1 : Rule :=
  ⟨"加强城市桥梁管理", "确保城市桥梁完好、安全和通畅", ["充分发挥城市桥梁的功能"], (some "根据国务院《城市道路管理条例》的规定"), (some "结合本市实际")⟩
theorem rule_3146eda80855_1 (e : Evidence) :
    review check_3146eda80855_1 e = .allSupported ↔ aligned check_3146eda80855_1 e :=
  allSupported_iff check_3146eda80855_1 e
example : tests check_3146eda80855_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《南宁市城市轨道交通管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817b9fa115017bab4dc4563be1
原文节选
第一条（节选）　为了规范城市轨道交通管理，保障城市轨道交通安全，维护乘客的合法权益，根据有关法律、法规，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_809b243de5be_1 : Rule :=
  ⟨"规范城市轨道交通管理", "保障城市轨道交通安全", ["维护乘客的合法权益"], (some "根据有关法律、法规"), (some "结合本市实际")⟩
theorem rule_809b243de5be_1 (e : Evidence) :
    review check_809b243de5be_1 e = .allSupported ↔ aligned check_809b243de5be_1 e :=
  allSupported_iff check_809b243de5be_1 e
example : tests check_809b243de5be_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《南宁市城镇排水与污水处理条例》
https://flk.npc.gov.cn/detail?id=ff8081817f3b9178017f5324aa3e135e
原文节选
第一条（节选）　为了加强城镇排水与污水处理的管理，保障城镇排水与污水处理设施安全运行，防治城镇水污染和内涝灾害，保障公民生命、财产安全和公共安全，保护环境，根据《中华人民共和国水污染防治法》《城镇排水与污水处理条例》等法律、法规，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_67da9d6cf326_1 : Rule :=
  ⟨"加强城镇排水与污水处理的管理", "保障城镇排水与污水处理设施安全运行", ["防治城镇水污染和内涝灾害", "保障公民生命、财产安全和公共安全", "保护环境"], (some "根据《中华人民共和国水污染防治法》《城镇排水与污水处理条例》等法律、法规"), (some "结合本市实际")⟩
theorem rule_67da9d6cf326_1 (e : Evidence) :
    review check_67da9d6cf326_1 e = .allSupported ↔ aligned check_67da9d6cf326_1 e :=
  allSupported_iff check_67da9d6cf326_1 e
example : tests check_67da9d6cf326_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《南宁市大明山保护管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817b9fa4e9017baee480760968
原文节选
第一条（节选）　为了保护大明山生态环境，合理利用大明山资源，推进生态文明建设，促进人与自然和谐发展，根据《中华人民共和国自然保护区条例》等有关法律、法规，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_594d0714b7a3_1 : Rule :=
  ⟨"保护大明山生态环境", "合理利用大明山资源", ["推进生态文明建设", "促进人与自然和谐发展"], (some "根据《中华人民共和国自然保护区条例》等有关法律、法规"), (some "结合本市实际")⟩
theorem rule_594d0714b7a3_1 (e : Evidence) :
    review check_594d0714b7a3_1 e = .allSupported ↔ aligned check_594d0714b7a3_1 e :=
  allSupported_iff check_594d0714b7a3_1 e
example : tests check_594d0714b7a3_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《南宁市奖励和保护见义勇为人员规定》
https://flk.npc.gov.cn/detail?id=ff8081819014efb4019052a4294f0ca1
原文节选
第一条（节选）　为了加强和规范见义勇为人员的奖励和保护工作，保障见义勇为人员的合法权益，弘扬社会正气，培育和践行社会主义核心价值观，根据《广西壮族自治区见义勇为人员奖励和保护条例》以及有关法律、法规，结合本市实际，制定本规定。
并列立法目的与制定依据
-/
def check_d3a0b07802f0_1 : Rule :=
  ⟨"加强和规范见义勇为人员的奖励和保护工作", "保障见义勇为人员的合法权益", ["弘扬社会正气", "培育和践行社会主义核心价值观"], (some "根据《广西壮族自治区见义勇为人员奖励和保护条例》以及有关法律、法规"), (some "结合本市实际")⟩
theorem rule_d3a0b07802f0_1 (e : Evidence) :
    review check_d3a0b07802f0_1 e = .allSupported ↔ aligned check_d3a0b07802f0_1 e :=
  allSupported_iff check_d3a0b07802f0_1 e
example : tests check_d3a0b07802f0_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《南宁市宾阳炮龙文化保护规定》
https://flk.npc.gov.cn/detail?id=ff80818199e72c4f019a25582c8674d0
原文节选
第一条（节选）　为了加强宾阳炮龙文化的保护工作，继承和弘扬中华优秀传统文化，根据有关法律、法规，结合本市实际，制定本规定。
并列立法目的与制定依据
-/
def check_b451cc6968c0_1 : Rule :=
  ⟨"加强宾阳炮龙文化的保护工作", "继承和弘扬中华优秀传统文化", [], (some "根据有关法律、法规"), (some "结合本市实际")⟩
theorem rule_b451cc6968c0_1 (e : Evidence) :
    review check_b451cc6968c0_1 e = .allSupported ↔ aligned check_b451cc6968c0_1 e :=
  allSupported_iff check_b451cc6968c0_1 e
example : tests check_b451cc6968c0_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《南宁市居家社区养老服务规定》
https://flk.npc.gov.cn/detail?id=ff808181968021090196b2849f351e27
原文节选
第一条（节选）　为了规范居家社区养老服务工作，满足居家老年人的养老服务需求，促进居家社区养老服务健康发展，根据《中华人民共和国老年人权益保障法》、《广西壮族自治区养老服务条例》等法律、法规，结合本市实际，制定本规定。
并列立法目的与制定依据
-/
def check_ee41caa27c41_1 : Rule :=
  ⟨"规范居家社区养老服务工作", "满足居家老年人的养老服务需求", ["促进居家社区养老服务健康发展"], (some "根据《中华人民共和国老年人权益保障法》、《广西壮族自治区养老服务条例》等法律、法规"), (some "结合本市实际")⟩
theorem rule_ee41caa27c41_1 (e : Evidence) :
    review check_ee41caa27c41_1 e = .allSupported ↔ aligned check_ee41caa27c41_1 e :=
  allSupported_iff check_ee41caa27c41_1 e
example : tests check_ee41caa27c41_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《南宁市居民生活用水二次供水管理规定》
https://flk.npc.gov.cn/detail?id=ff8081818f19d3bc018f5cb1a9c443ef
原文节选
第一条（节选）　为了加强居民生活用水二次供水管理，保障居民生活用水质量和安全，根据《城市供水条例》《建设工程质量管理条例》以及相关法律、法规，结合本市实际，制定本规定。
并列立法目的与制定依据
-/
def check_add27807f3fc_1 : Rule :=
  ⟨"加强居民生活用水二次供水管理", "保障居民生活用水质量和安全", [], (some "根据《城市供水条例》《建设工程质量管理条例》以及相关法律、法规"), (some "结合本市实际")⟩
theorem rule_add27807f3fc_1 (e : Evidence) :
    review check_add27807f3fc_1 e = .allSupported ↔ aligned check_add27807f3fc_1 e :=
  allSupported_iff check_add27807f3fc_1 e
example : tests check_add27807f3fc_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《南宁市市政设施管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818996d8fa01899a4aadbd15bf
原文节选
第一条（节选）　为加强市政设施管理，保护和改善城市生产和生活环境，充分发挥市政设施的使用功能，促进城市经济和社会的发展，根据国家有关法律、法规的规定，结合本市实际情况，制定本条例。
并列立法目的与制定依据
-/
def check_8307063fe04e_1 : Rule :=
  ⟨"加强市政设施管理", "保护和改善城市生产和生活环境", ["充分发挥市政设施的使用功能", "促进城市经济和社会的发展"], (some "根据国家有关法律、法规的规定"), (some "结合本市实际情况")⟩
theorem rule_8307063fe04e_1 (e : Evidence) :
    review check_8307063fe04e_1 e = .allSupported ↔ aligned check_8307063fe04e_1 e :=
  allSupported_iff check_8307063fe04e_1 e
example : tests check_8307063fe04e_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《南宁市志愿服务条例》
https://flk.npc.gov.cn/detail?id=ff8081818a1cb546018b07ebfb7c675b
原文节选
第一条（节选）　为了保障志愿者、志愿服务组织、志愿服务对象的合法权益，鼓励和规范志愿服务，发展志愿服务事业，弘扬志愿精神，培育和践行社会主义核心价值观，促进社会文明进步，根据国务院《志愿服务条例》《广西壮族自治区志愿服务条例》和有关法律、法规，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_7f8e15064049_1 : Rule :=
  ⟨"保障志愿者、志愿服务组织、志愿服务对象的合法权益", "鼓励和规范志愿服务", ["发展志愿服务事业", "弘扬志愿精神", "培育和践行社会主义核心价值观", "促进社会文明进步"], (some "根据国务院《志愿服务条例》《广西壮族自治区志愿服务条例》和有关法律、法规"), (some "结合本市实际")⟩
theorem rule_7f8e15064049_1 (e : Evidence) :
    review check_7f8e15064049_1 e = .allSupported ↔ aligned check_7f8e15064049_1 e :=
  allSupported_iff check_7f8e15064049_1 e
example : tests check_7f8e15064049_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《南宁市扬尘污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081817e008eb5017e03ae9f020521
原文节选
第一条（节选）　为了防治扬尘污染，保护和改善大气环境，保障公众健康，根据《中华人民共和国环境保护法》《中华人民共和国大气污染防治法》等法律、法规，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_24ad716a342c_1 : Rule :=
  ⟨"防治扬尘污染", "保护和改善大气环境", ["保障公众健康"], (some "根据《中华人民共和国环境保护法》《中华人民共和国大气污染防治法》等法律、法规"), (some "结合本市实际")⟩
theorem rule_24ad716a342c_1 (e : Evidence) :
    review check_24ad716a342c_1 e = .allSupported ↔ aligned check_24ad716a342c_1 e :=
  allSupported_iff check_24ad716a342c_1 e
example : tests check_24ad716a342c_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《南宁市扬美古镇保护管理条例》
https://flk.npc.gov.cn/detail?id=ff808181813cacea0181482fc2173ab2
原文节选
第一条（节选）　为了加强扬美古镇（以下简称古镇）的保护管理，继承优秀历史文化遗产，根据《历史文化名城名镇名村保护条例》等有关法律、法规，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_7983f969d207_1 : Rule :=
  ⟨"加强扬美古镇（以下简称古镇）的保护管理", "继承优秀历史文化遗产", [], (some "根据《历史文化名城名镇名村保护条例》等有关法律、法规"), (some "结合本市实际")⟩
theorem rule_7983f969d207_1 (e : Evidence) :
    review check_7983f969d207_1 e = .allSupported ↔ aligned check_7983f969d207_1 e :=
  allSupported_iff check_7983f969d207_1 e
example : tests check_7983f969d207_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《南宁市机动车和非道路移动机械排气污染防治条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016ade6ac5f50edb
原文节选
第一条（节选）　为了防治机动车和非道路移动机械排气污染，保护和改善大气环境，保障公众健康，促进经济社会可持续发展，根据《中华人民共和国大气污染防治法》等法律法规，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_3e0acf13b01c_1 : Rule :=
  ⟨"防治机动车和非道路移动机械排气污染", "保护和改善大气环境", ["保障公众健康", "促进经济社会可持续发展"], (some "根据《中华人民共和国大气污染防治法》等法律法规"), (some "结合本市实际")⟩
theorem rule_3e0acf13b01c_1 (e : Evidence) :
    review check_3e0acf13b01c_1 e = .allSupported ↔ aligned check_3e0acf13b01c_1 e :=
  allSupported_iff check_3e0acf13b01c_1 e
example : tests check_3e0acf13b01c_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《南宁市殡葬管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819dba1254019dbdd3a4390c7e
原文节选
第一条（节选）　为加强殡葬管理，推进殡葬改革，保护环境资源，促进社会主义物质文明和精神文明建设，根据国务院《殡葬管理条例》的规定，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_cb2c1575f409_1 : Rule :=
  ⟨"加强殡葬管理", "推进殡葬改革", ["保护环境资源", "促进社会主义物质文明和精神文明建设"], (some "根据国务院《殡葬管理条例》的规定"), (some "结合本市实际")⟩
theorem rule_cb2c1575f409_1 (e : Evidence) :
    review check_cb2c1575f409_1 e = .allSupported ↔ aligned check_cb2c1575f409_1 e :=
  allSupported_iff check_cb2c1575f409_1 e
example : tests check_cb2c1575f409_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《南宁市民族教育条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612845942604d2
原文节选
第一条（节选）　为发展南宁市民族教育事业，维护少数民族受教育的合法权益，提高少数民族人口素质，根据《中华人民共和国民族区域自治法》、《中华人民共和国教育法》等有关法律、法规的规定，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_e5cc2164df2d_1 : Rule :=
  ⟨"发展南宁市民族教育事业", "维护少数民族受教育的合法权益", ["提高少数民族人口素质"], (some "根据《中华人民共和国民族区域自治法》、《中华人民共和国教育法》等有关法律、法规的规定"), (some "结合本市实际")⟩
theorem rule_e5cc2164df2d_1 (e : Evidence) :
    review check_e5cc2164df2d_1 e = .allSupported ↔ aligned check_e5cc2164df2d_1 e :=
  allSupported_iff check_e5cc2164df2d_1 e
example : tests check_e5cc2164df2d_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《南宁市水土保持若干规定》
https://flk.npc.gov.cn/detail?id=ff8081817a8aaffb017a8e5c5ee4039a
原文节选
第一条（节选）　为了预防和治理水土流失，保护和合理利用水土资源，改善生态环境，根据《中华人民共和国水土保持法》等法律、法规，结合本市实际，制定本规定。
并列立法目的与制定依据
-/
def check_760497c8118b_1 : Rule :=
  ⟨"预防和治理水土流失", "保护和合理利用水土资源", ["改善生态环境"], (some "根据《中华人民共和国水土保持法》等法律、法规"), (some "结合本市实际")⟩
theorem rule_760497c8118b_1 (e : Evidence) :
    review check_760497c8118b_1 e = .allSupported ↔ aligned check_760497c8118b_1 e :=
  allSupported_iff check_760497c8118b_1 e
example : tests check_760497c8118b_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《南宁市消防条例》
https://flk.npc.gov.cn/detail?id=ff8081819dba0be4019dbea31c61144d
原文节选
第一条（节选）　为了预防火灾和减少火灾危害，加强应急救援工作，保障人身、财产安全，维护公共安全，根据《中华人民共和国消防法》等法律、法规的规定，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_4ce3e9d15f02_1 : Rule :=
  ⟨"预防火灾和减少火灾危害", "加强应急救援工作", ["保障人身、财产安全", "维护公共安全"], (some "根据《中华人民共和国消防法》等法律、法规的规定"), (some "结合本市实际")⟩
theorem rule_4ce3e9d15f02_1 (e : Evidence) :
    review check_4ce3e9d15f02_1 e = .allSupported ↔ aligned check_4ce3e9d15f02_1 e :=
  allSupported_iff check_4ce3e9d15f02_1 e
example : tests check_4ce3e9d15f02_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《南宁市燃气管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819dba1254019dbe9aa876132b
原文节选
第一条（节选）　为了加强燃气管理，保障燃气供应和使用安全，维护用户和经营企业的合法权益，根据《城镇燃气管理条例》，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_03e98c852a3e_1 : Rule :=
  ⟨"加强燃气管理", "保障燃气供应和使用安全", ["维护用户和经营企业的合法权益"], (some "根据《城镇燃气管理条例》"), (some "结合本市实际")⟩
theorem rule_03e98c852a3e_1 (e : Evidence) :
    review check_03e98c852a3e_1 e = .allSupported ↔ aligned check_03e98c852a3e_1 e :=
  allSupported_iff check_03e98c852a3e_1 e
example : tests check_03e98c852a3e_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《南宁市环境噪声污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081817b9fa4e9017baeebb22b131e
原文节选
第一条（节选）　为防治环境噪声污染，保护和改善生活环境，保障人体健康，促进社会和谐，根据《中华人民共和国环境噪声污染防治法》等法律、法规，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_19822b9404c3_1 : Rule :=
  ⟨"防治环境噪声污染", "保护和改善生活环境", ["保障人体健康", "促进社会和谐"], (some "根据《中华人民共和国环境噪声污染防治法》等法律、法规"), (some "结合本市实际")⟩
theorem rule_19822b9404c3_1 (e : Evidence) :
    review check_19822b9404c3_1 e = .allSupported ↔ aligned check_19822b9404c3_1 e :=
  allSupported_iff check_19822b9404c3_1 e
example : tests check_19822b9404c3_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《南宁市生活垃圾分类管理条例》
https://flk.npc.gov.cn/detail?id=ff808081749157b2017499abbff30357
原文节选
第一条（节选）　为了规范生活垃圾分类管理，实现生活垃圾减量化、资源化、无害化，改善城乡生态环境，推进生态文明建设，促进经济社会可持续发展，根据《中华人民共和国固体废物污染环境防治法》《城市市容和环境卫生管理条例》等有关法律、法规，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_6a263c1c4962_1 : Rule :=
  ⟨"规范生活垃圾分类管理", "实现生活垃圾减量化、资源化、无害化", ["改善城乡生态环境", "推进生态文明建设", "促进经济社会可持续发展"], (some "根据《中华人民共和国固体废物污染环境防治法》《城市市容和环境卫生管理条例》等有关法律、法规"), (some "结合本市实际")⟩
theorem rule_6a263c1c4962_1 (e : Evidence) :
    review check_6a263c1c4962_1 e = .allSupported ↔ aligned check_6a263c1c4962_1 e :=
  allSupported_iff check_6a263c1c4962_1 e
example : tests check_6a263c1c4962_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《南宁市电动自行车管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819dba1254019dbeaa4f0f13e7
原文节选
第一条（节选）　为了加强电动自行车管理，保障道路交通安全和畅通，维护公民、法人和其他组织的合法权益，根据《中华人民共和国道路交通安全法》等法律、法规，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_35a80e532b79_1 : Rule :=
  ⟨"加强电动自行车管理", "保障道路交通安全和畅通", ["维护公民、法人和其他组织的合法权益"], (some "根据《中华人民共和国道路交通安全法》等法律、法规"), (some "结合本市实际")⟩
theorem rule_35a80e532b79_1 (e : Evidence) :
    review check_35a80e532b79_1 e = .allSupported ↔ aligned check_35a80e532b79_1 e :=
  allSupported_iff check_35a80e532b79_1 e
example : tests check_35a80e532b79_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《南宁市科技创新促进规定》
https://flk.npc.gov.cn/detail?id=ff808181927f093101929e1f6f385814
原文节选
第一条（节选）　为了深入实施创新驱动发展战略，大力发展新质生产力，推进创新型城市建设，推动经济社会高质量发展，根据《中华人民共和国科学技术进步法》、《广西壮族自治区科技创新条例》等法律、法规，结合本市实际，制定本规定。
并列立法目的与制定依据
-/
def check_2148dbf131d9_1 : Rule :=
  ⟨"深入实施创新驱动发展战略", "大力发展新质生产力", ["推进创新型城市建设", "推动经济社会高质量发展"], (some "根据《中华人民共和国科学技术进步法》、《广西壮族自治区科技创新条例》等法律、法规"), (some "结合本市实际")⟩
theorem rule_2148dbf131d9_1 (e : Evidence) :
    review check_2148dbf131d9_1 e = .allSupported ↔ aligned check_2148dbf131d9_1 e :=
  allSupported_iff check_2148dbf131d9_1 e
example : tests check_2148dbf131d9_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《南宁市道路交通安全条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b44c019f0318f1c37752
原文节选
第一条（节选）　为了维护道路交通秩序，预防和减少道路交通事故，保障道路交通安全，提高道路通行效率，根据《中华人民共和国道路交通安全法》《中华人民共和国道路交通安全法实施条例》等法律、法规，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_c0ea741b3101_1 : Rule :=
  ⟨"维护道路交通秩序", "预防和减少道路交通事故", ["保障道路交通安全", "提高道路通行效率"], (some "根据《中华人民共和国道路交通安全法》《中华人民共和国道路交通安全法实施条例》等法律、法规"), (some "结合本市实际")⟩
theorem rule_c0ea741b3101_1 (e : Evidence) :
    review check_c0ea741b3101_1 e = .allSupported ↔ aligned check_c0ea741b3101_1 e :=
  allSupported_iff check_c0ea741b3101_1 e
example : tests check_c0ea741b3101_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《南宁市郁江流域水污染防治条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127ea1248297f
原文节选
第一条（节选）　为了防治郁江流域水污染，保护和改善水环境，促进经济社会持续健康发展，根据《中华人民共和国水污染防治法》等法律、法规，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_04302eb74247_1 : Rule :=
  ⟨"防治郁江流域水污染", "保护和改善水环境", ["促进经济社会持续健康发展"], (some "根据《中华人民共和国水污染防治法》等法律、法规"), (some "结合本市实际")⟩
theorem rule_04302eb74247_1 (e : Evidence) :
    review check_04302eb74247_1 e = .allSupported ↔ aligned check_04302eb74247_1 e :=
  allSupported_iff check_04302eb74247_1 e
example : tests check_04302eb74247_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《南宁市饮用水水源保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128431eb00297
原文节选
第一条（节选）　为加强饮用水水源保护，保障饮用水安全，根据《中华人民共和国水法》、《中华人民共和国水污染防治法》等法律、法规，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_0c6ee43ad832_1 : Rule :=
  ⟨"加强饮用水水源保护", "保障饮用水安全", [], (some "根据《中华人民共和国水法》、《中华人民共和国水污染防治法》等法律、法规"), (some "结合本市实际")⟩
theorem rule_0c6ee43ad832_1 (e : Evidence) :
    review check_0c6ee43ad832_1 e = .allSupported ↔ aligned check_0c6ee43ad832_1 e :=
  allSupported_iff check_0c6ee43ad832_1 e
example : tests check_0c6ee43ad832_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《南宁横州市茉莉花保护发展条例》
https://flk.npc.gov.cn/detail?id=ff8081817e00906b017e03b3547d05bb
原文节选
第一条（节选）　为了加强横州市茉莉花的保护，传承茉莉花文化，促进茉莉花产业健康可持续发展，根据有关法律、法规，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_849bde8cc364_1 : Rule :=
  ⟨"加强横州市茉莉花的保护", "传承茉莉花文化", ["促进茉莉花产业健康可持续发展"], (some "根据有关法律、法规"), (some "结合本市实际")⟩
theorem rule_849bde8cc364_1 (e : Evidence) :
    review check_849bde8cc364_1 e = .allSupported ↔ aligned check_849bde8cc364_1 e :=
  allSupported_iff check_849bde8cc364_1 e
example : tests check_849bde8cc364_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《南宁经济技术开发区条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f370a83365
原文节选
第一条（节选）　为了加快南宁经济技术开发区（以下简称经济技术开发区）的发展，充分发挥其在本市经济发展中的示范、带动和幅射作用，根据国家有关法律、法规的规定，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_be165f0c0486_1 : Rule :=
  ⟨"加快南宁经济技术开发区（以下简称经济技术开发区）的发展", "充分发挥其在本市经济发展中的示范、带动和幅射作用", [], (some "根据国家有关法律、法规的规定"), (some "结合本市实际")⟩
theorem rule_be165f0c0486_1 (e : Evidence) :
    review check_be165f0c0486_1 e = .allSupported ↔ aligned check_be165f0c0486_1 e :=
  allSupported_iff check_be165f0c0486_1 e
example : tests check_be165f0c0486_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

end LocalLaw.Supplement

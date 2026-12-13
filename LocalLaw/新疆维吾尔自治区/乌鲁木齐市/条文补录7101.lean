import LocalLaw.StatedAims

/- 第一条的立法目的按并列短语分项建模，不给目的排序或赋权。
制定依据和地方实际另列为背景。给定同一方案对各目的的影响，区分支持、冲突和证据不足。
这只是目的对照，不由此认定具体义务、效力或方案合法性。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.StatedAims

/- 《乌鲁木齐市公共场所禁止穿戴蒙面罩袍的规定》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281f2bd86095
原文节选
第一条（节选）　为维护社会稳定，遏制宗教极端思想渗透，保障各族群众正常生产生活秩序，传承中华文化和优良传统，依据有关法律、法规，结合本市实际，制定本规定。
并列立法目的与制定依据
-/
def check_cb2b2b2597cb_1 : Rule :=
  ⟨"维护社会稳定", "遏制宗教极端思想渗透", ["保障各族群众正常生产生活秩序", "传承中华文化和优良传统"], (some "依据有关法律、法规"), (some "结合本市实际")⟩
theorem rule_cb2b2b2597cb_1 (e : Evidence) :
    review check_cb2b2b2597cb_1 e = .allSupported ↔ aligned check_cb2b2b2597cb_1 e :=
  allSupported_iff check_cb2b2b2597cb_1 e
example : tests check_cb2b2b2597cb_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《乌鲁木齐市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff808181971b89730197ce9bc3683f94
原文节选
第一条（节选）　为了规范市人民代表大会及其常务委员会立法活动，完善立法程序，提高地方立法质量和效率，发挥立法的引领和推动作用，保障和发展社会主义民主，全面推进依法治市，根据宪法、《中华人民共和国地方各级人民代表大会和地方各级人民政府组织法》、《中华人民共和国立法法》等有关法律、法规的规定，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_4fb05441b184_1 : Rule :=
  ⟨"规范市人民代表大会及其常务委员会立法活动", "完善立法程序", ["提高地方立法质量和效率", "发挥立法的引领和推动作用", "保障和发展社会主义民主", "全面推进依法治市"], (some "根据宪法、《中华人民共和国地方各级人民代表大会和地方各级人民政府组织法》、《中华人民共和国立法法》等有关法律、法规的规定"), (some "结合本市实际")⟩
theorem rule_4fb05441b184_1 (e : Evidence) :
    review check_4fb05441b184_1 e = .allSupported ↔ aligned check_4fb05441b184_1 e :=
  allSupported_iff check_4fb05441b184_1 e
example : tests check_4fb05441b184_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《乌鲁木齐市国民经济和社会发展计划、预算的审批监督规定》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281fb4246131
原文节选
第一条（节选）　为保障本市国民经济和社会发展计划、预算及其执行情况（以下简称计划和预算）的审批监督工作制度化、规范化，促进我市经济社会持续、健康发展，根据有关法律、法规，结合本市实际，制定本规定。
并列立法目的与制定依据
-/
def check_55f0e797b17b_1 : Rule :=
  ⟨"保障本市国民经济和社会发展计划、预算及其执行情况（以下简称计划和预算）的审批监督工作制度化、规范化", "促进我市经济社会持续、健康发展", [], (some "根据有关法律、法规"), (some "结合本市实际")⟩
theorem rule_55f0e797b17b_1 (e : Evidence) :
    review check_55f0e797b17b_1 e = .allSupported ↔ aligned check_55f0e797b17b_1 e :=
  allSupported_iff check_55f0e797b17b_1 e
example : tests check_55f0e797b17b_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《乌鲁木齐市城乡规划管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818cfd7b15018d0c3894e734ea
原文节选
第一条（节选）　为了加强城乡规划管理，协调城乡空间布局，改善人居环境，促进城乡经济社会全面协调可持续发展，根据《中华人民共和国城乡规划法》、《新疆维吾尔自治区实施〈中华人民共和国城乡规划法〉办法》，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_4c38efe96492_1 : Rule :=
  ⟨"加强城乡规划管理", "协调城乡空间布局", ["改善人居环境", "促进城乡经济社会全面协调可持续发展"], (some "根据《中华人民共和国城乡规划法》、《新疆维吾尔自治区实施〈中华人民共和国城乡规划法〉办法》"), (some "结合本市实际")⟩
theorem rule_4c38efe96492_1 (e : Evidence) :
    review check_4c38efe96492_1 e = .allSupported ↔ aligned check_4c38efe96492_1 e :=
  allSupported_iff check_4c38efe96492_1 e
example : tests check_4c38efe96492_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《乌鲁木齐市城市供水用水条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96c128b4c016d675d45ec2bdb
原文节选
第一条（节选）　为规范城市供水用水管理，保障城市供水用水安全，维护供水用水双方的合法权益，根据国务院《城市供水条例》及有关法律、法规，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_59caad0b5898_1 : Rule :=
  ⟨"规范城市供水用水管理", "保障城市供水用水安全", ["维护供水用水双方的合法权益"], (some "根据国务院《城市供水条例》及有关法律、法规"), (some "结合本市实际")⟩
theorem rule_59caad0b5898_1 (e : Evidence) :
    review check_59caad0b5898_1 e = .allSupported ↔ aligned check_59caad0b5898_1 e :=
  allSupported_iff check_59caad0b5898_1 e
example : tests check_59caad0b5898_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《乌鲁木齐市城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016d6783950a6079
原文节选
第一条（节选）　为加强乌鲁木齐市城市市容环境卫生管理，创造清洁、优美的城市卫生环境，根据国务院《城市市容和环境卫生管理条例》，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_c566d4a0ec6d_1 : Rule :=
  ⟨"加强乌鲁木齐市城市市容环境卫生管理", "创造清洁、优美的城市卫生环境", [], (some "根据国务院《城市市容和环境卫生管理条例》"), (some "结合本市实际")⟩
theorem rule_c566d4a0ec6d_1 (e : Evidence) :
    review check_c566d4a0ec6d_1 e = .allSupported ↔ aligned check_c566d4a0ec6d_1 e :=
  allSupported_iff check_c566d4a0ec6d_1 e
example : tests check_c566d4a0ec6d_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《乌鲁木齐市城市排水管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96c128b4c016daaa9f59931a5
原文节选
第一条（节选）　为加强城市排水管理，保证城市排水设施安全、有效运行，保护城市水环境，根据国家有关法律、法规，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_50a753d7c8bd_1 : Rule :=
  ⟨"加强城市排水管理", "保证城市排水设施安全、有效运行", ["保护城市水环境"], (some "根据国家有关法律、法规"), (some "结合本市实际")⟩
theorem rule_50a753d7c8bd_1 (e : Evidence) :
    review check_50a753d7c8bd_1 e = .allSupported ↔ aligned check_50a753d7c8bd_1 e :=
  allSupported_iff check_50a753d7c8bd_1 e
example : tests check_50a753d7c8bd_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《乌鲁木齐市城市热力管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612862217e2136
原文节选
第一条（节选）　为了加强城市热力管理，保障供热，节约能源，保护环境，维护供用热双方的合法权益，根据有关法律、法规，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_b5316fb27c78_1 : Rule :=
  ⟨"加强城市热力管理", "保障供热", ["节约能源", "保护环境", "维护供用热双方的合法权益"], (some "根据有关法律、法规"), (some "结合本市实际")⟩
theorem rule_b5316fb27c78_1 (e : Evidence) :
    review check_b5316fb27c78_1 e = .allSupported ↔ aligned check_b5316fb27c78_1 e :=
  allSupported_iff check_b5316fb27c78_1 e
example : tests check_b5316fb27c78_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《乌鲁木齐市城市绿化条例》
https://flk.npc.gov.cn/detail?id=ff8081818d170bdb018d35d4f059431a
原文节选
第一条（节选）　为加强城市绿化建设和管理，保护和改善生态环境，促进人与自然和谐共生，根据国务院《城市绿化条例》等有关法律、法规，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_ac4ce39fa7fc_1 : Rule :=
  ⟨"加强城市绿化建设和管理", "保护和改善生态环境", ["促进人与自然和谐共生"], (some "根据国务院《城市绿化条例》等有关法律、法规"), (some "结合本市实际")⟩
theorem rule_ac4ce39fa7fc_1 (e : Evidence) :
    review check_ac4ce39fa7fc_1 e = .allSupported ↔ aligned check_ac4ce39fa7fc_1 e :=
  allSupported_iff check_ac4ce39fa7fc_1 e
example : tests check_ac4ce39fa7fc_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《乌鲁木齐市城市节约用水管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816f21a161016f2227791c026b
原文节选
第一条（节选）　为加强城市节约用水管理，合理利用和保护水资源，促进国民经济和社会发展，保障城市建设和人民生活需要，根据《中华人民共和国水法》和有关法律、法规，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_e2be91c522d3_1 : Rule :=
  ⟨"加强城市节约用水管理", "合理利用和保护水资源", ["促进国民经济和社会发展", "保障城市建设和人民生活需要"], (some "根据《中华人民共和国水法》和有关法律、法规"), (some "结合本市实际")⟩
theorem rule_e2be91c522d3_1 (e : Evidence) :
    review check_e2be91c522d3_1 e = .allSupported ↔ aligned check_e2be91c522d3_1 e :=
  allSupported_iff check_e2be91c522d3_1 e
example : tests check_e2be91c522d3_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《乌鲁木齐市城市道路管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612861fc9c2110
原文节选
第一条（节选）　为加强城市道路管理，保障城市道路完好，充分发挥城市道路功能，促进城市经济和社会发展，根据国务院《城市道路管理条例》及有关法律、法规，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_5263dfcf94ea_1 : Rule :=
  ⟨"加强城市道路管理", "保障城市道路完好", ["充分发挥城市道路功能", "促进城市经济和社会发展"], (some "根据国务院《城市道路管理条例》及有关法律、法规"), (some "结合本市实际")⟩
theorem rule_5263dfcf94ea_1 (e : Evidence) :
    review check_5263dfcf94ea_1 e = .allSupported ↔ aligned check_5263dfcf94ea_1 e :=
  allSupported_iff check_5263dfcf94ea_1 e
example : tests check_5263dfcf94ea_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《乌鲁木齐市客运出租汽车管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd759019b539fbb966ed1
原文节选
第一条（节选）　为了规范客运出租汽车经营和管理，保障经营者、驾驶员、乘客的合法权益，推进客运出租汽车行业健康发展，更好地满足社会公众出行需求，根据有关法律、法规，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_1593c14a785c_1 : Rule :=
  ⟨"规范客运出租汽车经营和管理", "保障经营者、驾驶员、乘客的合法权益", ["推进客运出租汽车行业健康发展", "更好地满足社会公众出行需求"], (some "根据有关法律、法规"), (some "结合本市实际")⟩
theorem rule_1593c14a785c_1 (e : Evidence) :
    review check_1593c14a785c_1 e = .allSupported ↔ aligned check_1593c14a785c_1 e :=
  allSupported_iff check_1593c14a785c_1 e
example : tests check_1593c14a785c_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《乌鲁木齐市居家养老服务条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281fc2576142
原文节选
第一条（节选）　为了满足老年人居家养老服务需求，规范居家养老服务行业，根据国家有关法律法规，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_8bd8b17d80c3_1 : Rule :=
  ⟨"满足老年人居家养老服务需求", "规范居家养老服务行业", [], (some "根据国家有关法律法规"), (some "结合本市实际")⟩
theorem rule_8bd8b17d80c3_1 (e : Evidence) :
    review check_8bd8b17d80c3_1 e = .allSupported ↔ aligned check_8bd8b17d80c3_1 e :=
  allSupported_iff check_8bd8b17d80c3_1 e
example : tests check_8bd8b17d80c3_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《乌鲁木齐市投资环境保障条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96c128b4c016d6b9b5d492c48
原文节选
第一条（节选）　为了保障投资环境，维护投资者和企业的合法权益，促进经济和社会全面发展，根据有关法律、法规的规定，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_55bb1cc815a9_1 : Rule :=
  ⟨"保障投资环境", "维护投资者和企业的合法权益", ["促进经济和社会全面发展"], (some "根据有关法律、法规的规定"), (some "结合本市实际")⟩
theorem rule_55bb1cc815a9_1 (e : Evidence) :
    review check_55bb1cc815a9_1 e = .allSupported ↔ aligned check_55bb1cc815a9_1 e :=
  allSupported_iff check_55bb1cc815a9_1 e
example : tests check_55bb1cc815a9_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《乌鲁木齐市机动车停车场管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128034bd444f7
原文节选
第一条（节选）　为了加强机动车停车场的规划、建设和管理，保障城市道路安全畅通，改善道路交通状况，规范机动车停车场的服务活动，根据有关法律法规，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_3d742c8d7643_1 : Rule :=
  ⟨"加强机动车停车场的规划、建设和管理", "保障城市道路安全畅通", ["改善道路交通状况", "规范机动车停车场的服务活动"], (some "根据有关法律法规"), (some "结合本市实际")⟩
theorem rule_3d742c8d7643_1 (e : Evidence) :
    review check_3d742c8d7643_1 e = .allSupported ↔ aligned check_3d742c8d7643_1 e :=
  allSupported_iff check_3d742c8d7643_1 e
example : tests check_3d742c8d7643_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《乌鲁木齐市机动车和非道路移动机械排气污染防治条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba681ce0d401683cd8218609b1
原文节选
第一条（节选）　为了防治机动车和非道路移动机械排气污染，保护和改善大气环境，保障公众健康，根据《中华人民共和国大气污染防治法》等有关法律、法规，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_bb0aee8de5a2_1 : Rule :=
  ⟨"防治机动车和非道路移动机械排气污染", "保护和改善大气环境", ["保障公众健康"], (some "根据《中华人民共和国大气污染防治法》等有关法律、法规"), (some "结合本市实际")⟩
theorem rule_bb0aee8de5a2_1 (e : Evidence) :
    review check_bb0aee8de5a2_1 e = .allSupported ↔ aligned check_bb0aee8de5a2_1 e :=
  allSupported_iff check_bb0aee8de5a2_1 e
example : tests check_bb0aee8de5a2_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《乌鲁木齐市水资源管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f5cdb1360d
原文节选
第一条（节选）　为合理开发、利用和保护水资源，实现水资源的可持续利用，根据《中华人民共和国水法》和国务院《取水许可和水资源费征收管理条例》及有关法律、法规，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_d381e2ed950a_1 : Rule :=
  ⟨"合理开发、利用和保护水资源", "实现水资源的可持续利用", [], (some "根据《中华人民共和国水法》和国务院《取水许可和水资源费征收管理条例》及有关法律、法规"), (some "结合本市实际")⟩
theorem rule_d381e2ed950a_1 (e : Evidence) :
    review check_d381e2ed950a_1 e = .allSupported ↔ aligned check_d381e2ed950a_1 e :=
  allSupported_iff check_d381e2ed950a_1 e
example : tests check_d381e2ed950a_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《乌鲁木齐市消防条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760194023407661fed
原文节选
第一条（节选）　为了预防火灾和减少火灾危害，加强应急救援工作，保护人身、财产安全，维护公共安全，根据《中华人民共和国消防法》《新疆维吾尔自治区消防条例》等有关法律、法规，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_1750f1c76530_1 : Rule :=
  ⟨"预防火灾和减少火灾危害", "加强应急救援工作", ["保护人身、财产安全", "维护公共安全"], (some "根据《中华人民共和国消防法》《新疆维吾尔自治区消防条例》等有关法律、法规"), (some "结合本市实际")⟩
theorem rule_1750f1c76530_1 (e : Evidence) :
    review check_1750f1c76530_1 e = .allSupported ↔ aligned check_1750f1c76530_1 e :=
  allSupported_iff check_1750f1c76530_1 e
example : tests check_1750f1c76530_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《乌鲁木齐市物业管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612861e0e020f4
原文节选
第一条（节选）　为了规范物业管理活动，维护业主和物业服务企业的合法权益，营造良好的居住和工作环境，根据《中华人民共和国物权法》和国务院《物业管理条例》及有关法律、法规，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_5a700e25ed78_1 : Rule :=
  ⟨"规范物业管理活动", "维护业主和物业服务企业的合法权益", ["营造良好的居住和工作环境"], (some "根据《中华人民共和国物权法》和国务院《物业管理条例》及有关法律、法规"), (some "结合本市实际")⟩
theorem rule_5a700e25ed78_1 (e : Evidence) :
    review check_5a700e25ed78_1 e = .allSupported ↔ aligned check_5a700e25ed78_1 e :=
  allSupported_iff check_5a700e25ed78_1 e
example : tests check_5a700e25ed78_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《乌鲁木齐市节约用水管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016cd2f293274b06
原文节选
第一条（节选）　为了加强节约用水管理，提高水资源利用效率，保护和改善生态环境，促进经济和社会的可持续发展，根据《中华人民共和国水法》和有关法律、法规，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_6ecc7719b904_1 : Rule :=
  ⟨"加强节约用水管理", "提高水资源利用效率", ["保护和改善生态环境", "促进经济和社会的可持续发展"], (some "根据《中华人民共和国水法》和有关法律、法规"), (some "结合本市实际")⟩
theorem rule_6ecc7719b904_1 (e : Evidence) :
    review check_6ecc7719b904_1 e = .allSupported ↔ aligned check_6ecc7719b904_1 e :=
  allSupported_iff check_6ecc7719b904_1 e
example : tests check_6ecc7719b904_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《乌鲁木齐市轨道交通管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0196ce6ff69b6b8d
原文节选
第一条（节选）　为了规范城市轨道交通管理，保障城市轨道交通安全，维护各方合法权益，根据国务院《城市公共交通条例》和有关法律、法规，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_5c8ff840c3c6_1 : Rule :=
  ⟨"规范城市轨道交通管理", "保障城市轨道交通安全", ["维护各方合法权益"], (some "根据国务院《城市公共交通条例》和有关法律、法规"), (some "结合本市实际")⟩
theorem rule_5c8ff840c3c6_1 (e : Evidence) :
    review check_5c8ff840c3c6_1 e = .allSupported ↔ aligned check_5c8ff840c3c6_1 e :=
  allSupported_iff check_5c8ff840c3c6_1 e
example : tests check_5c8ff840c3c6_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《乌鲁木齐市邮政管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c1016fcc5bb9d41fef
原文节选
第一条（节选）　为了保障邮政普遍服务，加强对邮政市场的监督管理，维护邮政通信与信息安全，保护用户和邮政企业、快递企业的合法权益，促进邮政业健康发展，根据《中华人民共和国邮政法》、《快递暂行条例》、《新疆维吾尔自治区邮政条例》和有关法律法规，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_eb4dafc7cff9_1 : Rule :=
  ⟨"保障邮政普遍服务", "加强对邮政市场的监督管理", ["维护邮政通信与信息安全", "保护用户和邮政企业、快递企业的合法权益", "促进邮政业健康发展"], (some "根据《中华人民共和国邮政法》、《快递暂行条例》、《新疆维吾尔自治区邮政条例》和有关法律法规"), (some "结合本市实际")⟩
theorem rule_eb4dafc7cff9_1 (e : Evidence) :
    review check_eb4dafc7cff9_1 e = .allSupported ↔ aligned check_eb4dafc7cff9_1 e :=
  allSupported_iff check_eb4dafc7cff9_1 e
example : tests check_eb4dafc7cff9_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《乌鲁木齐市防雷减灾管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816f21a161016f285e69511161
原文节选
第一条（节选）　为了加强雷电灾害防御工作，保障人民生命财产安全，维护公共安全，促进经济建设和社会发展，根据《中华人民共和国气象法》和国务院《气象灾害防御条例》及有关法律、法规，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_4dbf274a3075_1 : Rule :=
  ⟨"加强雷电灾害防御工作", "保障人民生命财产安全", ["维护公共安全", "促进经济建设和社会发展"], (some "根据《中华人民共和国气象法》和国务院《气象灾害防御条例》及有关法律、法规"), (some "结合本市实际")⟩
theorem rule_4dbf274a3075_1 (e : Evidence) :
    review check_4dbf274a3075_1 e = .allSupported ↔ aligned check_4dbf274a3075_1 e :=
  allSupported_iff check_4dbf274a3075_1 e
example : tests check_4dbf274a3075_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《乌鲁木齐市高新技术产业开发区管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016d6739fb99606a
原文节选
第一条（节选）　为加强乌鲁木齐高新技术产业开发区的建设和管理，发展高新技术产业，根据《中华人民共和国科学技术进步法》及有关法律、法规的规定，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_e0ec2a3c178f_1 : Rule :=
  ⟨"加强乌鲁木齐高新技术产业开发区的建设和管理", "发展高新技术产业", [], (some "根据《中华人民共和国科学技术进步法》及有关法律、法规的规定"), (some "结合本市实际")⟩
theorem rule_e0ec2a3c178f_1 (e : Evidence) :
    review check_e0ec2a3c178f_1 e = .allSupported ↔ aligned check_e0ec2a3c178f_1 e :=
  allSupported_iff check_e0ec2a3c178f_1 e
example : tests check_e0ec2a3c178f_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《乌鲁木齐高新技术产业开发区管理条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd4017627495d074a3d
原文节选
第一条（节选）　为加强乌鲁木齐高新技术产业开发区的建设和管理，提升高新技术产业发展质量和水平，发挥高新技术产业开发区开放引领作用，根据有关法律法规，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_b3838dfe8653_1 : Rule :=
  ⟨"加强乌鲁木齐高新技术产业开发区的建设和管理", "提升高新技术产业发展质量和水平", ["发挥高新技术产业开发区开放引领作用"], (some "根据有关法律法规"), (some "结合本市实际")⟩
theorem rule_b3838dfe8653_1 (e : Evidence) :
    review check_b3838dfe8653_1 e = .allSupported ↔ aligned check_b3838dfe8653_1 e :=
  allSupported_iff check_b3838dfe8653_1 e
example : tests check_b3838dfe8653_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

end LocalLaw.Supplement

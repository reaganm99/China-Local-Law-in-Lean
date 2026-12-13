import LocalLaw.StatedAims

/- 第一条的立法目的按并列短语分项建模，不给目的排序或赋权。
制定依据和地方实际另列为背景。给定同一方案对各目的的影响，区分支持、冲突和证据不足。
这只是目的对照，不由此认定具体义务、效力或方案合法性。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.StatedAims

/- 《南昌市中心城区农贸市场管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817f3b1c84017f43a1ea4300c8
原文节选
第一条（节选）　为了规范农贸市场建设和管理，保护农贸市场开办者、场内经营者和消费者合法权益，促进农贸市场健康发展，根据有关法律、法规，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_738bdd90df0a_1 : Rule :=
  ⟨"规范农贸市场建设和管理", "保护农贸市场开办者、场内经营者和消费者合法权益", ["促进农贸市场健康发展"], (some "根据有关法律、法规"), (some "结合本市实际")⟩
theorem rule_738bdd90df0a_1 (e : Evidence) :
    review check_738bdd90df0a_1 e = .allSupported ↔ aligned check_738bdd90df0a_1 e :=
  allSupported_iff check_738bdd90df0a_1 e
example : tests check_738bdd90df0a_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《南昌市人民代表大会常务委员会规范性文件备案审查规定》
https://flk.npc.gov.cn/detail?id=ff80818199e72d6e019a44afd4e361d3
原文节选
第一条（节选）　为了加强规范性文件备案审查工作，完善备案审查制度，维护宪法、法律权威，根据《全国人民代表大会常务委员会关于完善和加强备案审查制度的决定》和《江西省各级人民代表大会常务委员会规范性文件备案审查条例》，结合本市实际，制定本规定。
并列立法目的与制定依据
-/
def check_9c1d506c6f19_1 : Rule :=
  ⟨"加强规范性文件备案审查工作", "完善备案审查制度", ["维护宪法、法律权威"], (some "根据《全国人民代表大会常务委员会关于完善和加强备案审查制度的决定》和《江西省各级人民代表大会常务委员会规范性文件备案审查条例》"), (some "结合本市实际")⟩
theorem rule_9c1d506c6f19_1 (e : Evidence) :
    review check_9c1d506c6f19_1 e = .allSupported ↔ aligned check_9c1d506c6f19_1 e :=
  allSupported_iff check_9c1d506c6f19_1 e
example : tests check_9c1d506c6f19_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《南昌市低碳发展促进条例》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d017452bd8863109a
原文节选
第一条（节选）　为加强对温室气体排放的控制和管理，促进经济社会向低碳发展模式转变，保护生态环境，根据有关法律、法规的规定，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_ee196aaff2f9_1 : Rule :=
  ⟨"加强对温室气体排放的控制和管理", "促进经济社会向低碳发展模式转变", ["保护生态环境"], (some "根据有关法律、法规的规定"), (some "结合本市实际")⟩
theorem rule_ee196aaff2f9_1 (e : Evidence) :
    review check_ee196aaff2f9_1 e = .allSupported ↔ aligned check_ee196aaff2f9_1 e :=
  allSupported_iff check_ee196aaff2f9_1 e
example : tests check_ee196aaff2f9_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《南昌市住房公积金管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128155b025615
原文节选
第一条（节选）　为了加强住房公积金的管理，维护住房公积金所有者的合法权益，提高居民居住水平，根据国务院《住房公积金管理条例》的规定，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_f9e05c0efb2a_1 : Rule :=
  ⟨"加强住房公积金的管理", "维护住房公积金所有者的合法权益", ["提高居民居住水平"], (some "根据国务院《住房公积金管理条例》的规定"), (some "结合本市实际")⟩
theorem rule_f9e05c0efb2a_1 (e : Evidence) :
    review check_f9e05c0efb2a_1 e = .allSupported ↔ aligned check_f9e05c0efb2a_1 e :=
  allSupported_iff check_f9e05c0efb2a_1 e
example : tests check_f9e05c0efb2a_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《南昌市促进发展新型墙体材料条例》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d017451c976860fa5
原文节选
第一条（节选）　为了发展新型墙体材料，保护土地资源和生态环境，促进资源综合利用，节约能源，根据《中华人民共和国循环经济促进法》和有关法律、法规的规定，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_7bbd16edca40_1 : Rule :=
  ⟨"发展新型墙体材料", "保护土地资源和生态环境", ["促进资源综合利用", "节约能源"], (some "根据《中华人民共和国循环经济促进法》和有关法律、法规的规定"), (some "结合本市实际")⟩
theorem rule_7bbd16edca40_1 (e : Evidence) :
    review check_7bbd16edca40_1 e = .allSupported ↔ aligned check_7bbd16edca40_1 e :=
  allSupported_iff check_7bbd16edca40_1 e
example : tests check_7bbd16edca40_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《南昌市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281beea65d06
原文节选
第一条（节选）　为了规范本市地方立法活动，完善立法程序，提高立法质量，加强社会主义民主与法制建设，根据《中华人民共和国地方各级人民代表大会和地方各级人民政府组织法》《中华人民共和国立法法》和《江西省立法条例》的有关规定，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_3147a4f1ca12_1 : Rule :=
  ⟨"规范本市地方立法活动", "完善立法程序", ["提高立法质量", "加强社会主义民主与法制建设"], (some "根据《中华人民共和国地方各级人民代表大会和地方各级人民政府组织法》《中华人民共和国立法法》和《江西省立法条例》的有关规定"), (some "结合本市实际")⟩
theorem rule_3147a4f1ca12_1 (e : Evidence) :
    review check_3147a4f1ca12_1 e = .allSupported ↔ aligned check_3147a4f1ca12_1 e :=
  allSupported_iff check_3147a4f1ca12_1 e
example : tests check_3147a4f1ca12_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《南昌市历史文化名城保护条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96214c5010162f61ace3125b8
原文节选
第一条（节选）　为了加强历史文化名城的保护，传承优秀历史文化遗产，促进经济社会协调发展，根据《中华人民共和国城乡规划法》、国务院《历史文化名城名镇名村保护条例》等法律、法规的规定，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_1b54e1fab548_1 : Rule :=
  ⟨"加强历史文化名城的保护", "传承优秀历史文化遗产", ["促进经济社会协调发展"], (some "根据《中华人民共和国城乡规划法》、国务院《历史文化名城名镇名村保护条例》等法律、法规的规定"), (some "结合本市实际")⟩
theorem rule_1b54e1fab548_1 (e : Evidence) :
    review check_1b54e1fab548_1 e = .allSupported ↔ aligned check_1b54e1fab548_1 e :=
  allSupported_iff check_1b54e1fab548_1 e
example : tests check_1b54e1fab548_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《南昌市国民经济和社会发展计划审查监督条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281853a15907
原文节选
第一条（节选）　为了加强和规范对南昌市国民经济和社会发展年度计划和五年规划（以下简称计划）的审查及其执行情况的监督，促进经济社会持续、健康发展，根据《中华人民共和国地方各级人民代表大会和地方各级人民政府组织法》和《中华人民共和国各级人民代表大会常务委员会监督法》，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_16199372f0d1_1 : Rule :=
  ⟨"加强和规范对南昌市国民经济和社会发展年度计划和五年规划（以下简称计划）的审查及其执行情况的监督", "促进经济社会持续、健康发展", [], (some "根据《中华人民共和国地方各级人民代表大会和地方各级人民政府组织法》和《中华人民共和国各级人民代表大会常务委员会监督法》"), (some "结合本市实际")⟩
theorem rule_16199372f0d1_1 (e : Evidence) :
    review check_16199372f0d1_1 e = .allSupported ↔ aligned check_16199372f0d1_1 e :=
  allSupported_iff check_16199372f0d1_1 e
example : tests check_16199372f0d1_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《南昌市城乡规划管理规定》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612817503457e4
原文节选
第一条（节选）　为了加强城乡规划管理，协调城乡空间布局，改善人居环境，促进城乡经济社会全面协调可持续发展，根据《中华人民共和国城乡规划法》《江西省城乡规划条例》等法律、法规，结合本市实际，制定本规定。
并列立法目的与制定依据
-/
def check_452da1ed019b_1 : Rule :=
  ⟨"加强城乡规划管理", "协调城乡空间布局", ["改善人居环境", "促进城乡经济社会全面协调可持续发展"], (some "根据《中华人民共和国城乡规划法》《江西省城乡规划条例》等法律、法规"), (some "结合本市实际")⟩
theorem rule_452da1ed019b_1 (e : Evidence) :
    review check_452da1ed019b_1 e = .allSupported ↔ aligned check_452da1ed019b_1 e :=
  allSupported_iff check_452da1ed019b_1 e
example : tests check_452da1ed019b_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《南昌市城市中小学校用地保护规定》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d01744df6dce50d5c
原文节选
第一条（节选）　为了保护城市中小学校用地，促进教育事业发展，根据《中华人民共和国教育法》《中华人民共和国城乡规划法》《中华人民共和国土地管理法》等有关法律、法规，结合本市实际，制定本规定。
并列立法目的与制定依据
-/
def check_df496f307854_1 : Rule :=
  ⟨"保护城市中小学校用地", "促进教育事业发展", [], (some "根据《中华人民共和国教育法》《中华人民共和国城乡规划法》《中华人民共和国土地管理法》等有关法律、法规"), (some "结合本市实际")⟩
theorem rule_df496f307854_1 (e : Evidence) :
    review check_df496f307854_1 e = .allSupported ↔ aligned check_df496f307854_1 e :=
  allSupported_iff check_df496f307854_1 e
example : tests check_df496f307854_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《南昌市城市供水和节约用水管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128752765330e
原文节选
第一条（节选）　为了加强城市供水和节约用水管理，保障城市供水，促进节约用水，建设节水型城市，根据《中华人民共和国水法》、国务院《城市供水条例》等法律、法规的规定，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_76fc65901529_1 : Rule :=
  ⟨"加强城市供水和节约用水管理", "保障城市供水", ["促进节约用水", "建设节水型城市"], (some "根据《中华人民共和国水法》、国务院《城市供水条例》等法律、法规的规定"), (some "结合本市实际")⟩
theorem rule_76fc65901529_1 (e : Evidence) :
    review check_76fc65901529_1 e = .allSupported ↔ aligned check_76fc65901529_1 e :=
  allSupported_iff check_76fc65901529_1 e
example : tests check_76fc65901529_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《南昌市城市地下管线管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819dba0be4019ddd6c78ee32ef
原文节选
第一条（节选）　为了加强城市地下管线管理，科学合理利用城市地下空间资源，保障城市地下管线安全运行，根据相关法律、法规，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_34d68d0bc6cb_1 : Rule :=
  ⟨"加强城市地下管线管理", "科学合理利用城市地下空间资源", ["保障城市地下管线安全运行"], (some "根据相关法律、法规"), (some "结合本市实际")⟩
theorem rule_34d68d0bc6cb_1 (e : Evidence) :
    review check_34d68d0bc6cb_1 e = .allSupported ↔ aligned check_34d68d0bc6cb_1 e :=
  allSupported_iff check_34d68d0bc6cb_1 e
example : tests check_34d68d0bc6cb_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《南昌市城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d01744deaa3e00ce1
原文节选
第一条（节选）　为加强城市市容和环境卫生管理，创造清洁、优美的工作和生活环境，促进社会主义物质文明和精神文明建设，根据国务院《城市市容和环境卫生管理条例》及其他有关法律、法规的规定，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_839286ba6fc9_1 : Rule :=
  ⟨"加强城市市容和环境卫生管理", "创造清洁、优美的工作和生活环境", ["促进社会主义物质文明和精神文明建设"], (some "根据国务院《城市市容和环境卫生管理条例》及其他有关法律、法规的规定"), (some "结合本市实际")⟩
theorem rule_839286ba6fc9_1 (e : Evidence) :
    review check_839286ba6fc9_1 e = .allSupported ↔ aligned check_839286ba6fc9_1 e :=
  allSupported_iff check_839286ba6fc9_1 e
example : tests check_839286ba6fc9_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《南昌市城市建筑垃圾管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281bb7065ce2
原文节选
第一条（节选）　为了加强城市建筑垃圾的管理，维护城市市容和环境卫生，保护和改善生态环境，根据《中华人民共和国固体废物污染环境防治法》、《城市市容和环境卫生管理条例》和其他法律、法规的规定，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_d6e0ab594e11_1 : Rule :=
  ⟨"加强城市建筑垃圾的管理", "维护城市市容和环境卫生", ["保护和改善生态环境"], (some "根据《中华人民共和国固体废物污染环境防治法》、《城市市容和环境卫生管理条例》和其他法律、法规的规定"), (some "结合本市实际")⟩
theorem rule_d6e0ab594e11_1 (e : Evidence) :
    review check_d6e0ab594e11_1 e = .allSupported ↔ aligned check_d6e0ab594e11_1 e :=
  allSupported_iff check_d6e0ab594e11_1 e
example : tests check_d6e0ab594e11_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《南昌市城市房屋租赁管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819150458d0191690962063142
原文节选
第一条（节选）　为了加强城市房屋租赁管理，维护房屋租赁市场秩序，保障房屋租赁当事人合法权益，根据《中华人民共和国城市房地产管理法》等有关法律、法规，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_b73e223be60e_1 : Rule :=
  ⟨"加强城市房屋租赁管理", "维护房屋租赁市场秩序", ["保障房屋租赁当事人合法权益"], (some "根据《中华人民共和国城市房地产管理法》等有关法律、法规"), (some "结合本市实际")⟩
theorem rule_b73e223be60e_1 (e : Evidence) :
    review check_b73e223be60e_1 e = .allSupported ↔ aligned check_b73e223be60e_1 e :=
  allSupported_iff check_b73e223be60e_1 e
example : tests check_b73e223be60e_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《南昌市城市管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280935c84b1e
原文节选
第一条（节选）　为了加强城市管理，提高城市公共服务水平，建设整洁有序、文明和谐、生态宜居的城市环境，根据有关法律、法规，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_9618c25b6bd6_1 : Rule :=
  ⟨"加强城市管理", "提高城市公共服务水平", ["建设整洁有序、文明和谐、生态宜居的城市环境"], (some "根据有关法律、法规"), (some "结合本市实际")⟩
theorem rule_9618c25b6bd6_1 (e : Evidence) :
    review check_9618c25b6bd6_1 e = .allSupported ↔ aligned check_9618c25b6bd6_1 e :=
  allSupported_iff check_9618c25b6bd6_1 e
example : tests check_9618c25b6bd6_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《南昌市城市道路管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612874b8e932a2
原文节选
第一条（节选）　为了加强城市道路管理，保障城市道路完好，充分发挥城市道路功能，根据国务院《城市道路管理条例》和其他有关法律、法规的规定，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_40c423ded152_1 : Rule :=
  ⟨"加强城市道路管理", "保障城市道路完好", ["充分发挥城市道路功能"], (some "根据国务院《城市道路管理条例》和其他有关法律、法规的规定"), (some "结合本市实际")⟩
theorem rule_40c423ded152_1 (e : Evidence) :
    review check_40c423ded152_1 e = .allSupported ↔ aligned check_40c423ded152_1 e :=
  allSupported_iff check_40c423ded152_1 e
example : tests check_40c423ded152_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《南昌市工业园区环境保护管理条例》
https://flk.npc.gov.cn/detail?id=ff808081736ba742017452d2b9720e0d
原文节选
第一条（节选）　为加强工业园区环境保护管理，促进经济、社会和环境的协调发展，根据《中华人民共和国环境保护法》《中华人民共和国环境影响评价法》等有关法律、法规的规定，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_6c695ef1562d_1 : Rule :=
  ⟨"加强工业园区环境保护管理", "促进经济、社会和环境的协调发展", [], (some "根据《中华人民共和国环境保护法》《中华人民共和国环境影响评价法》等有关法律、法规的规定"), (some "结合本市实际")⟩
theorem rule_6c695ef1562d_1 (e : Evidence) :
    review check_6c695ef1562d_1 e = .allSupported ↔ aligned check_6c695ef1562d_1 e :=
  allSupported_iff check_6c695ef1562d_1 e
example : tests check_6c695ef1562d_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《南昌市工会劳动法律监督条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128156477561f
原文节选
第一条（节选）　为规范和促进工会劳动法律监督工作，维护劳动者的合法权益，建立和谐稳定劳动关系，根据《中华人民共和国工会法》《中华人民共和国劳动法》等法律、法规，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_e02a24ca1f51_1 : Rule :=
  ⟨"规范和促进工会劳动法律监督工作", "维护劳动者的合法权益", ["建立和谐稳定劳动关系"], (some "根据《中华人民共和国工会法》《中华人民共和国劳动法》等法律、法规"), (some "结合本市实际")⟩
theorem rule_e02a24ca1f51_1 (e : Evidence) :
    review check_e02a24ca1f51_1 e = .allSupported ↔ aligned check_e02a24ca1f51_1 e :=
  allSupported_iff check_e02a24ca1f51_1 e
example : tests check_e02a24ca1f51_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《南昌市市政工程设施管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161287591d53377
原文节选
第一条（节选）　为了加强市政工程设施管理，保障市政工程设施完好，充分发挥市政工程设施功能，促进经济和社会发展，根据有关法律、法规的规定，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_626236e74fa5_1 : Rule :=
  ⟨"加强市政工程设施管理", "保障市政工程设施完好", ["充分发挥市政工程设施功能", "促进经济和社会发展"], (some "根据有关法律、法规的规定"), (some "结合本市实际")⟩
theorem rule_626236e74fa5_1 (e : Evidence) :
    review check_626236e74fa5_1 e = .allSupported ↔ aligned check_626236e74fa5_1 e :=
  allSupported_iff check_626236e74fa5_1 e
example : tests check_626236e74fa5_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《南昌市建筑市场管理规定》
https://flk.npc.gov.cn/detail?id=ff808081736ba742017452fb47350e44
原文节选
第一条（节选）　为了加强建筑市场管理，规范建筑市场秩序，保障建设工程的质量和安全，维护当事人的合法权益，根据《中华人民共和国建筑法》和有关法律、法规的规定，结合本市实际情况，制定本规定。
并列立法目的与制定依据
-/
def check_dd59a274bea0_1 : Rule :=
  ⟨"加强建筑市场管理", "规范建筑市场秩序", ["保障建设工程的质量和安全", "维护当事人的合法权益"], (some "根据《中华人民共和国建筑法》和有关法律、法规的规定"), (some "结合本市实际情况")⟩
theorem rule_dd59a274bea0_1 (e : Evidence) :
    review check_dd59a274bea0_1 e = .allSupported ↔ aligned check_dd59a274bea0_1 e :=
  allSupported_iff check_dd59a274bea0_1 e
example : tests check_dd59a274bea0_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《南昌市房屋使用安全管理条例》
https://flk.npc.gov.cn/detail?id=ff808081777d0c940177dd5a99d1626d
原文节选
第一条（节选）　为了加强房屋使用安全管理，保障人民群众人身财产安全，根据有关法律、法规的规定，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_b95c3b1f5bf4_1 : Rule :=
  ⟨"加强房屋使用安全管理", "保障人民群众人身财产安全", [], (some "根据有关法律、法规的规定"), (some "结合本市实际")⟩
theorem rule_b95c3b1f5bf4_1 (e : Evidence) :
    review check_b95c3b1f5bf4_1 e = .allSupported ↔ aligned check_b95c3b1f5bf4_1 e :=
  allSupported_iff check_b95c3b1f5bf4_1 e
example : tests check_b95c3b1f5bf4_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《南昌市散装水泥应用管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612817e6a85886
原文节选
第一条（节选）　为了加快发展散装水泥和推广应用预拌混凝土、预拌砂浆，保护环境，节约资源，根据《中华人民共和国循环经济促进法》等有关法律、法规的规定，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_1f655f44a267_1 : Rule :=
  ⟨"加快发展散装水泥和推广应用预拌混凝土、预拌砂浆", "保护环境", ["节约资源"], (some "根据《中华人民共和国循环经济促进法》等有关法律、法规的规定"), (some "结合本市实际")⟩
theorem rule_1f655f44a267_1 (e : Evidence) :
    review check_1f655f44a267_1 e = .allSupported ↔ aligned check_1f655f44a267_1 e :=
  allSupported_iff check_1f655f44a267_1 e
example : tests check_1f655f44a267_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《南昌市数字经济促进条例》
https://flk.npc.gov.cn/detail?id=ff80818185e7f9390185f77485b25e99
原文节选
第一条（节选）　为了促进数字经济发展，加快数字技术与实体经济深度融合，提升数字化治理水平，建设数字经济强市，根据相关法律、法规，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_807617607413_1 : Rule :=
  ⟨"促进数字经济发展", "加快数字技术与实体经济深度融合", ["提升数字化治理水平", "建设数字经济强市"], (some "根据相关法律、法规"), (some "结合本市实际")⟩
theorem rule_807617607413_1 (e : Evidence) :
    review check_807617607413_1 e = .allSupported ↔ aligned check_807617607413_1 e :=
  allSupported_iff check_807617607413_1 e
example : tests check_807617607413_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《南昌市机动车和非道路移动机械排放污染防治若干规定》
https://flk.npc.gov.cn/detail?id=ff808181927f09310194a21fe7254981
原文节选
第一条（节选）　为了防治机动车和非道路移动机械排放污染，保护和改善大气环境，保障公众健康，根据《中华人民共和国大气污染防治法》、《江西省机动车排气污染防治条例》、《江西省非道路移动机械排气污染防治条例》等法律、法规，结合本市实际，制定本规定。
并列立法目的与制定依据
-/
def check_f786fecdf63c_1 : Rule :=
  ⟨"防治机动车和非道路移动机械排放污染", "保护和改善大气环境", ["保障公众健康"], (some "根据《中华人民共和国大气污染防治法》、《江西省机动车排气污染防治条例》、《江西省非道路移动机械排气污染防治条例》等法律、法规"), (some "结合本市实际")⟩
theorem rule_f786fecdf63c_1 (e : Evidence) :
    review check_f786fecdf63c_1 e = .allSupported ↔ aligned check_f786fecdf63c_1 e :=
  allSupported_iff check_f786fecdf63c_1 e
example : tests check_f786fecdf63c_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《南昌市水资源条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612818db53599f
原文节选
第一条（节选）　为了合理开发、利用、节约、保护和管理水资源，发挥水资源综合效益，实现水资源可持续利用，促进节水型社会和生态文明建设，根据《中华人民共和国水法》、《中华人民共和国水污染防治法》、《江西省水资源条例》和其他法律、法规的规定，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_05eb593f5e0d_1 : Rule :=
  ⟨"合理开发、利用、节约、保护和管理水资源", "发挥水资源综合效益", ["实现水资源可持续利用", "促进节水型社会和生态文明建设"], (some "根据《中华人民共和国水法》、《中华人民共和国水污染防治法》、《江西省水资源条例》和其他法律、法规的规定"), (some "结合本市实际")⟩
theorem rule_05eb593f5e0d_1 (e : Evidence) :
    review check_05eb593f5e0d_1 e = .allSupported ↔ aligned check_05eb593f5e0d_1 e :=
  allSupported_iff check_05eb593f5e0d_1 e
example : tests check_05eb593f5e0d_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《南昌市消防条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281b11205c25
原文节选
第一条（节选）　为了预防火灾和减少火灾危害，加强应急救援工作，保护人身和财产安全，维护公共安全，根据《中华人民共和国消防法》、《江西省消防条例》等法律、法规的规定，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_41fd782ea5b0_1 : Rule :=
  ⟨"预防火灾和减少火灾危害", "加强应急救援工作", ["保护人身和财产安全", "维护公共安全"], (some "根据《中华人民共和国消防法》、《江西省消防条例》等法律、法规的规定"), (some "结合本市实际")⟩
theorem rule_41fd782ea5b0_1 (e : Evidence) :
    review check_41fd782ea5b0_1 e = .allSupported ↔ aligned check_41fd782ea5b0_1 e :=
  allSupported_iff check_41fd782ea5b0_1 e
example : tests check_41fd782ea5b0_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《南昌市涉及国家安全事项建设项目管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612817ebab588b
原文节选
第一条（节选）　为了加强涉及国家安全事项建设项目的管理，维护国家安全与利益，根据《中华人民共和国国家安全法》和有关法律、法规的规定，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_34ea27415a29_1 : Rule :=
  ⟨"加强涉及国家安全事项建设项目的管理", "维护国家安全与利益", [], (some "根据《中华人民共和国国家安全法》和有关法律、法规的规定"), (some "结合本市实际")⟩
theorem rule_34ea27415a29_1 (e : Evidence) :
    review check_34ea27415a29_1 e = .allSupported ↔ aligned check_34ea27415a29_1 e :=
  allSupported_iff check_34ea27415a29_1 e
example : tests check_34ea27415a29_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《南昌市燃气管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161287d57553886
原文节选
第一条（节选）　为了加强燃气管理，保障燃气供应，防止和减少燃气安全事故，保障公民生命、财产安全和公共安全，维护燃气经营者和燃气用户的合法权益，促进燃气事业健康发展，根据国务院《城镇燃气管理条例》和有关法律、法规，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_dfc427545f59_1 : Rule :=
  ⟨"加强燃气管理", "保障燃气供应", ["防止和减少燃气安全事故", "保障公民生命、财产安全和公共安全", "维护燃气经营者和燃气用户的合法权益", "促进燃气事业健康发展"], (some "根据国务院《城镇燃气管理条例》和有关法律、法规"), (some "结合本市实际")⟩
theorem rule_dfc427545f59_1 (e : Evidence) :
    review check_dfc427545f59_1 e = .allSupported ↔ aligned check_dfc427545f59_1 e :=
  allSupported_iff check_dfc427545f59_1 e
example : tests check_dfc427545f59_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《南昌市电动自行车管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24df58018ce864f71c3fa2
原文节选
第一条（节选）　为了加强电动自行车管理，维护道路交通秩序，预防和减少交通事故和火灾事故，保障人民群众生命财产安全，根据《中华人民共和国道路交通安全法》《中华人民共和国消防法》等法律、法规的规定，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_fc47150c1b83_1 : Rule :=
  ⟨"加强电动自行车管理", "维护道路交通秩序", ["预防和减少交通事故和火灾事故", "保障人民群众生命财产安全"], (some "根据《中华人民共和国道路交通安全法》《中华人民共和国消防法》等法律、法规的规定"), (some "结合本市实际")⟩
theorem rule_fc47150c1b83_1 (e : Evidence) :
    review check_fc47150c1b83_1 e = .allSupported ↔ aligned check_fc47150c1b83_1 e :=
  allSupported_iff check_fc47150c1b83_1 e
example : tests check_fc47150c1b83_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《南昌市电梯安全管理条例》
https://flk.npc.gov.cn/detail?id=ff808181971b83ab0197a60ec7604076
原文节选
第一条（节选）　为了加强电梯安全管理，预防电梯安全事故，保障人身和财产安全，根据《中华人民共和国特种设备安全法》、《江西省特种设备安全条例》等法律、法规，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_0b990ed5de5e_1 : Rule :=
  ⟨"加强电梯安全管理", "预防电梯安全事故", ["保障人身和财产安全"], (some "根据《中华人民共和国特种设备安全法》、《江西省特种设备安全条例》等法律、法规"), (some "结合本市实际")⟩
theorem rule_0b990ed5de5e_1 (e : Evidence) :
    review check_0b990ed5de5e_1 e = .allSupported ↔ aligned check_0b990ed5de5e_1 e :=
  allSupported_iff check_0b990ed5de5e_1 e
example : tests check_0b990ed5de5e_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《南昌市粉煤灰综合利用管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161286b2a2729ad
原文节选
第一条（节选）　为了推动粉煤灰综合利用，保护环境和土地资源，根据《中华人民共和国固体废物污染环境防治法》等有关法律、法规的规定，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_9c8449e245f8_1 : Rule :=
  ⟨"推动粉煤灰综合利用", "保护环境和土地资源", [], (some "根据《中华人民共和国固体废物污染环境防治法》等有关法律、法规的规定"), (some "结合本市实际")⟩
theorem rule_9c8449e245f8_1 (e : Evidence) :
    review check_9c8449e245f8_1 e = .allSupported ↔ aligned check_9c8449e245f8_1 e :=
  allSupported_iff check_9c8449e245f8_1 e
example : tests check_9c8449e245f8_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《南昌市职业教育条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612817defc587c
原文节选
第一条（节选）　为了发展职业教育，提高劳动者素质，促进本市经济和社会发展，根据《中华人民共和国职业教育法》《中华人民共和国民办教育促进法》和其他有关法律、法规的规定，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_d4e08f31507b_1 : Rule :=
  ⟨"发展职业教育", "提高劳动者素质", ["促进本市经济和社会发展"], (some "根据《中华人民共和国职业教育法》《中华人民共和国民办教育促进法》和其他有关法律、法规的规定"), (some "结合本市实际")⟩
theorem rule_d4e08f31507b_1 (e : Evidence) :
    review check_d4e08f31507b_1 e = .allSupported ↔ aligned check_d4e08f31507b_1 e :=
  allSupported_iff check_d4e08f31507b_1 e
example : tests check_d4e08f31507b_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《南昌市轨道交通条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612817ef815890
原文节选
第一条（节选）　为了规范轨道交通管理，促进轨道交通建设，保障安全运营，维护乘客的合法权益，根据有关法律、法规，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_28c96519ed73_1 : Rule :=
  ⟨"规范轨道交通管理", "促进轨道交通建设", ["保障安全运营", "维护乘客的合法权益"], (some "根据有关法律、法规"), (some "结合本市实际")⟩
theorem rule_28c96519ed73_1 (e : Evidence) :
    review check_28c96519ed73_1 e = .allSupported ↔ aligned check_28c96519ed73_1 e :=
  allSupported_iff check_28c96519ed73_1 e
example : tests check_28c96519ed73_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《南昌市饮用水水源保护条例》
https://flk.npc.gov.cn/detail?id=ff8081818d170bdb018d2fa2c2ff0f43
原文节选
第一条（节选）　为了加强饮用水水源保护，保障饮用水安全，维护公众健康，推进生态文明建设，根据《中华人民共和国水法》《中华人民共和国水污染防治法》《中华人民共和国长江保护法》等法律、法规，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_acf80030145a_1 : Rule :=
  ⟨"加强饮用水水源保护", "保障饮用水安全", ["维护公众健康", "推进生态文明建设"], (some "根据《中华人民共和国水法》《中华人民共和国水污染防治法》《中华人民共和国长江保护法》等法律、法规"), (some "结合本市实际")⟩
theorem rule_acf80030145a_1 (e : Evidence) :
    review check_acf80030145a_1 e = .allSupported ↔ aligned check_acf80030145a_1 e :=
  allSupported_iff check_acf80030145a_1 e
example : tests check_acf80030145a_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

end LocalLaw.Supplement

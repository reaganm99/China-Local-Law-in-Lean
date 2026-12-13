import LocalLaw.StatedAims

/- 第一条的立法目的按并列短语分项建模，不给目的排序或赋权。
制定依据和地方实际另列为背景。给定同一方案对各目的的影响，区分支持、冲突和证据不足。
这只是目的对照，不由此认定具体义务、效力或方案合法性。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.StatedAims

/- 《西宁市人民代表大会及其常务委员会立法程序规定》
https://flk.npc.gov.cn/detail?id=ff8081818e750aac018ef459d32a2d9f
原文节选
第一条（节选）　为了规范市人民代表大会及其常务委员会的立法活动，提高立法质量，发挥立法的引领和推动作用，根据《中华人民共和国地方各级人民代表大会和地方各级人民政府组织法》《中华人民共和国立法法》等有关规定，结合本市实际，制定本规定。
并列立法目的与制定依据
-/
def check_7e740532c39c_1 : Rule :=
  ⟨"规范市人民代表大会及其常务委员会的立法活动", "提高立法质量", ["发挥立法的引领和推动作用"], (some "根据《中华人民共和国地方各级人民代表大会和地方各级人民政府组织法》《中华人民共和国立法法》等有关规定"), (some "结合本市实际")⟩
theorem rule_7e740532c39c_1 (e : Evidence) :
    review check_7e740532c39c_1 e = .allSupported ↔ aligned check_7e740532c39c_1 e :=
  allSupported_iff check_7e740532c39c_1 e
example : tests check_7e740532c39c_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《西宁市出租汽车客运管理条例》
https://flk.npc.gov.cn/detail?id=ff80818198a7eafa0198efc43a625b2c
原文节选
第一条（节选）　为了加强出租汽车客运管理，维护正常的运营秩序，保障经营者、从业人员和乘客的合法权益，促进出租汽车客运市场的健康发展，根据有关法律、法规的规定，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_8dfa612722eb_1 : Rule :=
  ⟨"加强出租汽车客运管理", "维护正常的运营秩序", ["保障经营者、从业人员和乘客的合法权益", "促进出租汽车客运市场的健康发展"], (some "根据有关法律、法规的规定"), (some "结合本市实际")⟩
theorem rule_8dfa612722eb_1 (e : Evidence) :
    review check_8dfa612722eb_1 e = .allSupported ↔ aligned check_8dfa612722eb_1 e :=
  allSupported_iff check_8dfa612722eb_1 e
example : tests check_8dfa612722eb_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《西宁市南北山绿化管理条例》
https://flk.npc.gov.cn/detail?id=ff80818179b2b3250179f401537f76e2
原文节选
第一条（节选）　为了巩固西宁南北山绿化成果，促进南北山绿化可持续发展，改善生态环境，根据《中华人民共和国森林法》等有关法律、法规，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_313ea1f1c963_1 : Rule :=
  ⟨"巩固西宁南北山绿化成果", "促进南北山绿化可持续发展", ["改善生态环境"], (some "根据《中华人民共和国森林法》等有关法律、法规"), (some "结合本市实际")⟩
theorem rule_313ea1f1c963_1 (e : Evidence) :
    review check_313ea1f1c963_1 e = .allSupported ↔ aligned check_313ea1f1c963_1 e :=
  allSupported_iff check_313ea1f1c963_1 e
example : tests check_313ea1f1c963_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《西宁市噪声污染防治条例》
https://flk.npc.gov.cn/detail?id=ff808181a144173201a18bd9a6181729
原文节选
第一条（节选）　为了防治噪声污染，保障公众健康，保护和改善生活环境，维护社会和谐安宁，推进生态文明建设，促进经济社会高质量发展，根据《中华人民共和国生态环境法典》等法律、法规，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_c2cb99ba4d3c_1 : Rule :=
  ⟨"防治噪声污染", "保障公众健康", ["保护和改善生活环境", "维护社会和谐安宁", "推进生态文明建设", "促进经济社会高质量发展"], (some "根据《中华人民共和国生态环境法典》等法律、法规"), (some "结合本市实际")⟩
theorem rule_c2cb99ba4d3c_1 (e : Evidence) :
    review check_c2cb99ba4d3c_1 e = .allSupported ↔ aligned check_c2cb99ba4d3c_1 e :=
  allSupported_iff check_c2cb99ba4d3c_1 e
example : tests check_c2cb99ba4d3c_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《西宁市城乡规划管理条例》
https://flk.npc.gov.cn/detail?id=ff80818179b2b3250179f3fef06e76d1
原文节选
第一条（节选）　为了加强城乡规划管理，科学统筹城乡空间布局，改善人居环境，促进城乡经济社会全面协调可持续发展，根据《中华人民共和国城乡规划法》、《青海省实施〈中华人民共和国城乡规划法〉办法》等法律、法规，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_162beafa22b5_1 : Rule :=
  ⟨"加强城乡规划管理", "科学统筹城乡空间布局", ["改善人居环境", "促进城乡经济社会全面协调可持续发展"], (some "根据《中华人民共和国城乡规划法》、《青海省实施〈中华人民共和国城乡规划法〉办法》等法律、法规"), (some "结合本市实际")⟩
theorem rule_162beafa22b5_1 (e : Evidence) :
    review check_162beafa22b5_1 e = .allSupported ↔ aligned check_162beafa22b5_1 e :=
  allSupported_iff check_162beafa22b5_1 e
example : tests check_162beafa22b5_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《西宁市城市供水用水条例》
https://flk.npc.gov.cn/detail?id=ff8080816e885374016e8ba71e970330
原文节选
第一条（节选）　为了加强城市供水用水管理，保证城市供水用水安全，保障城市生活、生产和其他各项建设用水，维护用户和供水单位的合法权益，根据《中华人民共和国水法》《中华人民共和国水污染防治法》《城市供水条例》《青海省饮用水水源保护条例》等法律法规，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_a9b90ffd6e59_1 : Rule :=
  ⟨"加强城市供水用水管理", "保证城市供水用水安全", ["保障城市生活、生产和其他各项建设用水", "维护用户和供水单位的合法权益"], (some "根据《中华人民共和国水法》《中华人民共和国水污染防治法》《城市供水条例》《青海省饮用水水源保护条例》等法律法规"), (some "结合本市实际")⟩
theorem rule_a9b90ffd6e59_1 (e : Evidence) :
    review check_a9b90ffd6e59_1 e = .allSupported ↔ aligned check_a9b90ffd6e59_1 e :=
  allSupported_iff check_a9b90ffd6e59_1 e
example : tests check_a9b90ffd6e59_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《西宁市城市园林绿化条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d430175ab07ea0f6f61
原文节选
第一条（节选）　为了加强城市园林绿化建设和管理，保护和改善生态环境，促进绿色发展样板城市和高原特色公园城市建设，根据《中华人民共和国城乡规划法》《城市绿化条例》等法律、法规，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_1afd785b7837_1 : Rule :=
  ⟨"加强城市园林绿化建设和管理", "保护和改善生态环境", ["促进绿色发展样板城市和高原特色公园城市建设"], (some "根据《中华人民共和国城乡规划法》《城市绿化条例》等法律、法规"), (some "结合本市实际")⟩
theorem rule_1afd785b7837_1 (e : Evidence) :
    review check_1afd785b7837_1 e = .allSupported ↔ aligned check_1afd785b7837_1 e :=
  allSupported_iff check_1afd785b7837_1 e
example : tests check_1afd785b7837_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《西宁市城市建设档案管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127fe940a3fbf
原文节选
第一条（节选）　为了加强城市建设档案（以下简称城建档案）管理，充分发挥城建档案在城市规划、建设、管理中的作用，根据《中华人民共和国档案法》等有关法律、法规的规定，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_a064dd8dea17_1 : Rule :=
  ⟨"加强城市建设档案（以下简称城建档案）管理", "充分发挥城建档案在城市规划、建设、管理中的作用", [], (some "根据《中华人民共和国档案法》等有关法律、法规的规定"), (some "结合本市实际")⟩
theorem rule_a064dd8dea17_1 (e : Evidence) :
    review check_a064dd8dea17_1 e = .allSupported ↔ aligned check_a064dd8dea17_1 e :=
  allSupported_iff check_a064dd8dea17_1 e
example : tests check_a064dd8dea17_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《西宁市大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760196cda5087c3883
原文节选
第一条（节选）　为了防治大气污染，改善大气环境质量，保障公众健康，坚持人与自然和谐共生，推进生态文明建设，促进经济社会可持续发展，根据《中华人民共和国环境保护法》《中华人民共和国大气污染防治法》等法律、法规，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_28e72d5853b2_1 : Rule :=
  ⟨"防治大气污染", "改善大气环境质量", ["保障公众健康", "坚持人与自然和谐共生", "推进生态文明建设", "促进经济社会可持续发展"], (some "根据《中华人民共和国环境保护法》《中华人民共和国大气污染防治法》等法律、法规"), (some "结合本市实际")⟩
theorem rule_28e72d5853b2_1 (e : Evidence) :
    review check_28e72d5853b2_1 e = .allSupported ↔ aligned check_28e72d5853b2_1 e :=
  allSupported_iff check_28e72d5853b2_1 e
example : tests check_28e72d5853b2_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《西宁市安全生产条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b493019f07250cce707c
原文节选
第一条（节选）　为了加强安全生产工作，防止和减少生产安全事故，保障人民群众生命和财产安全，促进经济社会高质量发展，根据《中华人民共和国安全生产法》、《青海省安全生产条例》等法律、法规，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_19e1887cc19d_1 : Rule :=
  ⟨"加强安全生产工作", "防止和减少生产安全事故", ["保障人民群众生命和财产安全", "促进经济社会高质量发展"], (some "根据《中华人民共和国安全生产法》、《青海省安全生产条例》等法律、法规"), (some "结合本市实际")⟩
theorem rule_19e1887cc19d_1 (e : Evidence) :
    review check_19e1887cc19d_1 e = .allSupported ↔ aligned check_19e1887cc19d_1 e :=
  allSupported_iff check_19e1887cc19d_1 e
example : tests check_19e1887cc19d_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《西宁市市容环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff80818179c0e42e0179cba99dde12fa
原文节选
第一条（节选）　为了加强市容环境卫生管理，创造整洁优美、文明和谐的城市环境，保障公众身体健康，根据《中华人民共和国固体废物污染环境防治法》、国务院《城市市容和环境卫生管理条例》和有关法律、法规，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_c1b654bc03ab_1 : Rule :=
  ⟨"加强市容环境卫生管理", "创造整洁优美、文明和谐的城市环境", ["保障公众身体健康"], (some "根据《中华人民共和国固体废物污染环境防治法》、国务院《城市市容和环境卫生管理条例》和有关法律、法规"), (some "结合本市实际")⟩
theorem rule_c1b654bc03ab_1 (e : Evidence) :
    review check_c1b654bc03ab_1 e = .allSupported ↔ aligned check_c1b654bc03ab_1 e :=
  allSupported_iff check_c1b654bc03ab_1 e
example : tests check_c1b654bc03ab_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《西宁市市政设施管理条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72aa40199f10959292252
原文节选
第一条（节选）　为了加强市政设施管理，发挥市政设施综合服务功能，保障城市运行安全，提升公共服务水平，促进城市经济社会高质量发展，根据《城市道路管理条例》、《城镇排水与污水处理条例》和有关法律、法规，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_972e51a6eb71_1 : Rule :=
  ⟨"加强市政设施管理", "发挥市政设施综合服务功能", ["保障城市运行安全", "提升公共服务水平", "促进城市经济社会高质量发展"], (some "根据《城市道路管理条例》、《城镇排水与污水处理条例》和有关法律、法规"), (some "结合本市实际")⟩
theorem rule_972e51a6eb71_1 (e : Evidence) :
    review check_972e51a6eb71_1 e = .allSupported ↔ aligned check_972e51a6eb71_1 e :=
  allSupported_iff check_972e51a6eb71_1 e
example : tests check_972e51a6eb71_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《西宁市建设绿色发展样板城市促进条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb65c68cfd0167e3155582451e
原文节选
第一条（节选）　为了促进建设绿色发展样板城市，实现城市发展与生态环境相融合、人与自然和谐相处，根据《中华人民共和国环境保护法》《中华人民共和国节约能源法》《青海省生态文明建设促进条例》等法律、法规规定，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_1445905ad4fa_1 : Rule :=
  ⟨"促进建设绿色发展样板城市", "实现城市发展与生态环境相融合、人与自然和谐相处", [], (some "根据《中华人民共和国环境保护法》《中华人民共和国节约能源法》《青海省生态文明建设促进条例》等法律、法规规定"), (some "结合本市实际")⟩
theorem rule_1445905ad4fa_1 (e : Evidence) :
    review check_1445905ad4fa_1 e = .allSupported ↔ aligned check_1445905ad4fa_1 e :=
  allSupported_iff check_1445905ad4fa_1 e
example : tests check_1445905ad4fa_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《西宁市旅游市场管理条例》
https://flk.npc.gov.cn/detail?id=ff808181922891870192700a348173d0
原文节选
第一条（节选）　为了规范旅游市场秩序，提升旅游服务水平，维护旅游者、旅游经营者和旅游从业人员的合法权益，促进旅游业持续健康发展和国际生态旅游目的地中心城市建设，根据《中华人民共和国旅游法》《青海省旅游条例》等有关法律、法规，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_282bce5024c0_1 : Rule :=
  ⟨"规范旅游市场秩序", "提升旅游服务水平", ["维护旅游者、旅游经营者和旅游从业人员的合法权益", "促进旅游业持续健康发展和国际生态旅游目的地中心城市建设"], (some "根据《中华人民共和国旅游法》《青海省旅游条例》等有关法律、法规"), (some "结合本市实际")⟩
theorem rule_282bce5024c0_1 (e : Evidence) :
    review check_282bce5024c0_1 e = .allSupported ↔ aligned check_282bce5024c0_1 e :=
  allSupported_iff check_282bce5024c0_1 e
example : tests check_282bce5024c0_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《西宁市有诉必应马上办工作条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a04764758d75f4
原文节选
第一条（节选）　为了规范提升本市党建引领有诉必应马上办工作，深化基层治理改革，优化营商环境，坚持人民至上，提高为民服务水平，根据有关法律、法规，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_2940e00c9d87_1 : Rule :=
  ⟨"规范提升本市党建引领有诉必应马上办工作", "深化基层治理改革", ["优化营商环境", "坚持人民至上", "提高为民服务水平"], (some "根据有关法律、法规"), (some "结合本市实际")⟩
theorem rule_2940e00c9d87_1 (e : Evidence) :
    review check_2940e00c9d87_1 e = .allSupported ↔ aligned check_2940e00c9d87_1 e :=
  allSupported_iff check_2940e00c9d87_1 e
example : tests check_2940e00c9d87_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《西宁市服务行业环境保护管理条例》
https://flk.npc.gov.cn/detail?id=ff80818179c0e42e0179d0a92aa720c4
原文节选
第一条（节选）　为加强服务行业环境管理，防治环境污染，保护和改善居民生活环境，保障公众健康，促进经济社会与环境保护协调发展，根据《中华人民共和国环境保护法》等有关法律法规的规定，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_61f8618d7f65_1 : Rule :=
  ⟨"加强服务行业环境管理", "防治环境污染", ["保护和改善居民生活环境", "保障公众健康", "促进经济社会与环境保护协调发展"], (some "根据《中华人民共和国环境保护法》等有关法律法规的规定"), (some "结合本市实际")⟩
theorem rule_61f8618d7f65_1 (e : Evidence) :
    review check_61f8618d7f65_1 e = .allSupported ↔ aligned check_61f8618d7f65_1 e :=
  allSupported_iff check_61f8618d7f65_1 e
example : tests check_61f8618d7f65_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《西宁市殡葬管理条例》
https://flk.npc.gov.cn/detail?id=ff80818179b2b3250179f404ed9176fe
原文节选
第一条（节选）　为了加强殡葬管理，推进殡葬改革，节约土地资源和保护生态环境，促进社会主义精神文明建设，根据国务院《殡葬管理条例》等法律法规，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_907ec1880fad_1 : Rule :=
  ⟨"加强殡葬管理", "推进殡葬改革", ["节约土地资源和保护生态环境", "促进社会主义精神文明建设"], (some "根据国务院《殡葬管理条例》等法律法规"), (some "结合本市实际")⟩
theorem rule_907ec1880fad_1 (e : Evidence) :
    review check_907ec1880fad_1 e = .allSupported ↔ aligned check_907ec1880fad_1 e :=
  allSupported_iff check_907ec1880fad_1 e
example : tests check_907ec1880fad_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《西宁市水资源管理条例》
https://flk.npc.gov.cn/detail?id=ff808181907350630190e99f2e861f60
原文节选
第一条（节选）　为了加强水资源管理和保护，促进水资源节约集约高效利用，发挥水资源的经济、社会和生态等综合效益，实现水资源可持续利用，根据《中华人民共和国水法》等法律法规规定，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_87d5b40165a1_1 : Rule :=
  ⟨"加强水资源管理和保护", "促进水资源节约集约高效利用", ["发挥水资源的经济、社会和生态等综合效益", "实现水资源可持续利用"], (some "根据《中华人民共和国水法》等法律法规规定"), (some "结合本市实际")⟩
theorem rule_87d5b40165a1_1 (e : Evidence) :
    review check_87d5b40165a1_1 e = .allSupported ↔ aligned check_87d5b40165a1_1 e :=
  allSupported_iff check_87d5b40165a1_1 e
example : tests check_87d5b40165a1_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《西宁市消防条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24da9e018c6266e2ec70d4
原文节选
第一条（节选）　为了预防火灾和减少火灾危害，加强应急救援工作，保护人身、财产安全，维护公共安全，根据《中华人民共和国消防法》《青海省消防条例》等有关法律法规的规定，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_628a85878e3b_1 : Rule :=
  ⟨"预防火灾和减少火灾危害", "加强应急救援工作", ["保护人身、财产安全", "维护公共安全"], (some "根据《中华人民共和国消防法》《青海省消防条例》等有关法律法规的规定"), (some "结合本市实际")⟩
theorem rule_628a85878e3b_1 (e : Evidence) :
    review check_628a85878e3b_1 e = .allSupported ↔ aligned check_628a85878e3b_1 e :=
  allSupported_iff check_628a85878e3b_1 e
example : tests check_628a85878e3b_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《西宁市湟水流域水生态环境保护条例》
https://flk.npc.gov.cn/detail?id=ff808181927f09310194438ef0106e6d
原文节选
第一条（节选）　为了保护和改善湟水流域水生态环境，防治水污染，推进湟水流域生态文明建设和高质量发展，根据《中华人民共和国环境保护法》《中华人民共和国黄河保护法》《中华人民共和国青藏高原生态保护法》《青海省湟水流域水污染防治条例》等法律、法规，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_6ace1ba4279a_1 : Rule :=
  ⟨"保护和改善湟水流域水生态环境", "防治水污染", ["推进湟水流域生态文明建设和高质量发展"], (some "根据《中华人民共和国环境保护法》《中华人民共和国黄河保护法》《中华人民共和国青藏高原生态保护法》《青海省湟水流域水污染防治条例》等法律、法规"), (some "结合本市实际")⟩
theorem rule_6ace1ba4279a_1 (e : Evidence) :
    review check_6ace1ba4279a_1 e = .allSupported ↔ aligned check_6ace1ba4279a_1 e :=
  allSupported_iff check_6ace1ba4279a_1 e
example : tests check_6ace1ba4279a_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《西宁市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff808181844232f701857ba2b0986a01
原文节选
第一条（节选）　为了规范物业管理活动，维护物业管理各方的合法权益，改善业主的生活和工作环境，促进和谐社区建设，根据《中华人民共和国民法典》、《物业管理条例》和《青海省物业管理条例》等法律、法规，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_0e50ab69a8e7_1 : Rule :=
  ⟨"规范物业管理活动", "维护物业管理各方的合法权益", ["改善业主的生活和工作环境", "促进和谐社区建设"], (some "根据《中华人民共和国民法典》、《物业管理条例》和《青海省物业管理条例》等法律、法规"), (some "结合本市实际")⟩
theorem rule_0e50ab69a8e7_1 (e : Evidence) :
    review check_0e50ab69a8e7_1 e = .allSupported ↔ aligned check_0e50ab69a8e7_1 e :=
  allSupported_iff check_0e50ab69a8e7_1 e
example : tests check_0e50ab69a8e7_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《西宁市生态环境保护条例》
https://flk.npc.gov.cn/detail?id=ff8081818d170bdb018d1b59eb9a10e3
原文节选
第一条（节选）　为了保护和改善生态环境，防治污染和其他公害，保障公众健康，维护生态环境安全，建设生态文明高地，促进人与自然和谐共生，根据《中华人民共和国环境保护法》《中华人民共和国黄河保护法》《中华人民共和国青藏高原生态保护法》《青海省生态环境保护条例》等法律法规，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_666ea80f18bf_1 : Rule :=
  ⟨"保护和改善生态环境", "防治污染和其他公害", ["保障公众健康", "维护生态环境安全", "建设生态文明高地", "促进人与自然和谐共生"], (some "根据《中华人民共和国环境保护法》《中华人民共和国黄河保护法》《中华人民共和国青藏高原生态保护法》《青海省生态环境保护条例》等法律法规"), (some "结合本市实际")⟩
theorem rule_666ea80f18bf_1 (e : Evidence) :
    review check_666ea80f18bf_1 e = .allSupported ↔ aligned check_666ea80f18bf_1 e :=
  allSupported_iff check_666ea80f18bf_1 e
example : tests check_666ea80f18bf_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《西宁市生活垃圾分类管理条例》
https://flk.npc.gov.cn/detail?id=ff80818185c967e20185cd6e92b434b3
原文节选
第一条（节选）　为了加强生活垃圾分类管理，推进生活垃圾源头减量、资源化利用和无害化处理，改善人居环境，保障公众健康，促进生态文明建设和经济社会可持续发展，根据《中华人民共和国固体废物污染环境防治法》《中华人民共和国循环经济促进法》《城市市容和环境卫生管理条例》等法律法规的规定，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_31c67b253720_1 : Rule :=
  ⟨"加强生活垃圾分类管理", "推进生活垃圾源头减量、资源化利用和无害化处理", ["改善人居环境", "保障公众健康", "促进生态文明建设和经济社会可持续发展"], (some "根据《中华人民共和国固体废物污染环境防治法》《中华人民共和国循环经济促进法》《城市市容和环境卫生管理条例》等法律法规的规定"), (some "结合本市实际")⟩
theorem rule_31c67b253720_1 (e : Evidence) :
    review check_31c67b253720_1 e = .allSupported ↔ aligned check_31c67b253720_1 e :=
  allSupported_iff check_31c67b253720_1 e
example : tests check_31c67b253720_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《西宁市电梯安全条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb65c68cfd0167e3135f2c44fb
原文节选
第一条（节选）　为了加强电梯安全工作，预防和减少电梯安全事故，保障人民群众人身和财产安全，根据《中华人民共和国特种设备安全法》等法律、法规，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_fa6a11f072a8_1 : Rule :=
  ⟨"加强电梯安全工作", "预防和减少电梯安全事故", ["保障人民群众人身和财产安全"], (some "根据《中华人民共和国特种设备安全法》等法律、法规"), (some "结合本市实际")⟩
theorem rule_fa6a11f072a8_1 (e : Evidence) :
    review check_fa6a11f072a8_1 e = .allSupported ↔ aligned check_fa6a11f072a8_1 e :=
  allSupported_iff check_fa6a11f072a8_1 e
example : tests check_fa6a11f072a8_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《西宁市节约用水条例》
https://flk.npc.gov.cn/detail?id=ff80818188d322d501895334a8ee126c
原文节选
第一条（节选）　为了加强用水管理，促进水资源合理有效利用，推进节水型社会和生态文明建设，保障经济社会高质量发展，根据《中华人民共和国水法》等法律法规，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_10aa276102e6_1 : Rule :=
  ⟨"加强用水管理", "促进水资源合理有效利用", ["推进节水型社会和生态文明建设", "保障经济社会高质量发展"], (some "根据《中华人民共和国水法》等法律法规"), (some "结合本市实际")⟩
theorem rule_10aa276102e6_1 (e : Evidence) :
    review check_10aa276102e6_1 e = .allSupported ↔ aligned check_10aa276102e6_1 e :=
  allSupported_iff check_10aa276102e6_1 e
example : tests check_10aa276102e6_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《西宁市餐厨垃圾管理条例》
https://flk.npc.gov.cn/detail?id=ff80818179f5d52f0179fa57500e0750
原文节选
第一条（节选）　为加强城市餐厨垃圾的管理，改善城市市容环境卫生，保障人民群众身体健康，促进餐厨垃圾无害化处置和再利用，根据《中华人民共和国固体废物污染环境防治法》、国务院《城市市容和环境卫生管理条例》等有关法律法规，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_d4c7f8dc6bba_1 : Rule :=
  ⟨"加强城市餐厨垃圾的管理", "改善城市市容环境卫生", ["保障人民群众身体健康", "促进餐厨垃圾无害化处置和再利用"], (some "根据《中华人民共和国固体废物污染环境防治法》、国务院《城市市容和环境卫生管理条例》等有关法律法规"), (some "结合本市实际")⟩
theorem rule_d4c7f8dc6bba_1 (e : Evidence) :
    review check_d4c7f8dc6bba_1 e = .allSupported ↔ aligned check_d4c7f8dc6bba_1 e :=
  allSupported_iff check_d4c7f8dc6bba_1 e
example : tests check_d4c7f8dc6bba_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

end LocalLaw.Supplement

import LocalLaw.StatedAims

/- 第一条的立法目的按并列短语分项建模，不给目的排序或赋权。
制定依据和地方实际另列为背景。给定同一方案对各目的的影响，区分支持、冲突和证据不足。
这只是目的对照，不由此认定具体义务、效力或方案合法性。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.StatedAims

/- 《晋城市全民健身场地设施条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b493019e6db260e345a4
原文节选
第一条（节选）　为了推进全民健身场地设施建设，加强全民健身场地设施管理，提升全民健身公共服务水平，根据《中华人民共和国体育法》等有关法律法规，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_3d0e9796345c_1 : Rule :=
  ⟨"推进全民健身场地设施建设", "加强全民健身场地设施管理", ["提升全民健身公共服务水平"], (some "根据《中华人民共和国体育法》等有关法律法规"), (some "结合本市实际")⟩
theorem rule_3d0e9796345c_1 (e : Evidence) :
    review check_3d0e9796345c_1 e = .allSupported ↔ aligned check_3d0e9796345c_1 e :=
  allSupported_iff check_3d0e9796345c_1 e
example : tests check_3d0e9796345c_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《晋城市公共交通条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282ad6086dc7
原文节选
第一条（节选）　为了加快推进城乡发展一体化，方便公众出行，规范公共交通秩序，保障公共交通运营安全，根据有关法律、法规的规定，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_efc1c5e5ae5d_1 : Rule :=
  ⟨"加快推进城乡发展一体化", "方便公众出行", ["规范公共交通秩序", "保障公共交通运营安全"], (some "根据有关法律、法规的规定"), (some "结合本市实际")⟩
theorem rule_efc1c5e5ae5d_1 (e : Evidence) :
    review check_efc1c5e5ae5d_1 e = .allSupported ↔ aligned check_efc1c5e5ae5d_1 e :=
  allSupported_iff check_efc1c5e5ae5d_1 e
example : tests check_efc1c5e5ae5d_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《晋城市养老服务条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f880177fc6c205c1727
原文节选
第一条（节选）　为了应对人口老龄化，规范养老服务工作，完善养老服务体系，促进养老服务业健康发展，根据《中华人民共和国老年人权益保障法》《山西省实施〈中华人民共和国老年人权益保障法〉办法》等法律、法规，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_63739f6a5d7f_1 : Rule :=
  ⟨"应对人口老龄化", "规范养老服务工作", ["完善养老服务体系", "促进养老服务业健康发展"], (some "根据《中华人民共和国老年人权益保障法》《山西省实施〈中华人民共和国老年人权益保障法〉办法》等法律、法规"), (some "结合本市实际")⟩
theorem rule_63739f6a5d7f_1 (e : Evidence) :
    review check_63739f6a5d7f_1 e = .allSupported ↔ aligned check_63739f6a5d7f_1 e :=
  allSupported_iff check_63739f6a5d7f_1 e
example : tests check_63739f6a5d7f_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《晋城市农村自建房管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817fc0f0f0017fd39125e55385
原文节选
第一条（节选）　为了加强农村自建房管理，节约集约利用土地，提高房屋质量，保障农村村民合法权益，改善农村人居环境，根据《中华人民共和国土地管理法》《中华人民共和国城乡规划法》等法律、法规，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_f22978287496_1 : Rule :=
  ⟨"加强农村自建房管理", "节约集约利用土地", ["提高房屋质量", "保障农村村民合法权益", "改善农村人居环境"], (some "根据《中华人民共和国土地管理法》《中华人民共和国城乡规划法》等法律、法规"), (some "结合本市实际")⟩
theorem rule_f22978287496_1 (e : Evidence) :
    review check_f22978287496_1 e = .allSupported ↔ aligned check_f22978287496_1 e :=
  allSupported_iff check_f22978287496_1 e
example : tests check_f22978287496_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《晋城市地方立法条例》
https://flk.npc.gov.cn/detail?id=ff8081819150415e0191a24e619107c6
原文节选
第一条（节选）　为了规范地方立法活动，健全地方立法制度，提高地方立法质量，根据《中华人民共和国立法法》和《山西省地方立法条例》等有关法律法规规定，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_a4984693d1e8_1 : Rule :=
  ⟨"规范地方立法活动", "健全地方立法制度", ["提高地方立法质量"], (some "根据《中华人民共和国立法法》和《山西省地方立法条例》等有关法律法规规定"), (some "结合本市实际")⟩
theorem rule_a4984693d1e8_1 (e : Evidence) :
    review check_a4984693d1e8_1 e = .allSupported ↔ aligned check_a4984693d1e8_1 e :=
  allSupported_iff check_a4984693d1e8_1 e
example : tests check_a4984693d1e8_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《晋城市城市供水管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818d736ac1018dd3fe11fc5d47
原文节选
第一条（节选）　为了加强城市供水用水管理，保障城市供水用水安全，维护供水用水双方合法权益，根据《中华人民共和国水法》《城市供水条例》等法律、法规，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_5800c291cb21_1 : Rule :=
  ⟨"加强城市供水用水管理", "保障城市供水用水安全", ["维护供水用水双方合法权益"], (some "根据《中华人民共和国水法》《城市供水条例》等法律、法规"), (some "结合本市实际")⟩
theorem rule_5800c291cb21_1 (e : Evidence) :
    review check_5800c291cb21_1 e = .allSupported ↔ aligned check_5800c291cb21_1 e :=
  allSupported_iff check_5800c291cb21_1 e
example : tests check_5800c291cb21_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《晋城市城市绿化条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c10171066187cb777a
原文节选
第一条（节选）　为了促进城市绿化事业发展，保护和改善生态环境，建设宜居城市，根据《中华人民共和国城乡规划法》《城市绿化条例》等有关法律、法规，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_2d6f0502d85c_1 : Rule :=
  ⟨"促进城市绿化事业发展", "保护和改善生态环境", ["建设宜居城市"], (some "根据《中华人民共和国城乡规划法》《城市绿化条例》等有关法律、法规"), (some "结合本市实际")⟩
theorem rule_2d6f0502d85c_1 (e : Evidence) :
    review check_2d6f0502d85c_1 e = .allSupported ↔ aligned check_2d6f0502d85c_1 e :=
  allSupported_iff check_2d6f0502d85c_1 e
example : tests check_2d6f0502d85c_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《晋城市大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8080817486163e01748a948df60337
原文节选
第一条（节选）　为了防治大气污染，改善大气环境质量，保障公众健康，推进生态文明建设，促进经济社会可持续发展，根据《中华人民共和国大气污染防治法》等法律法规，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_4a6dbf91c731_1 : Rule :=
  ⟨"防治大气污染", "改善大气环境质量", ["保障公众健康", "推进生态文明建设", "促进经济社会可持续发展"], (some "根据《中华人民共和国大气污染防治法》等法律法规"), (some "结合本市实际")⟩
theorem rule_4a6dbf91c731_1 (e : Evidence) :
    review check_4a6dbf91c731_1 e = .allSupported ↔ aligned check_4a6dbf91c731_1 e :=
  allSupported_iff check_4a6dbf91c731_1 e
example : tests check_4a6dbf91c731_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《晋城市太行古堡群保护条例》
https://flk.npc.gov.cn/detail?id=2c90e5b9692e825301694bc332f01e33
原文节选
第一条（节选）　为了加强对太行古堡群的保护和管理，传承优秀历史文化遗产，根据《中华人民共和国文物保护法》《中华人民共和国文物保护法实施条例》《历史文化名城名镇名村保护条例》等有关法律、法规，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_ac4325271650_1 : Rule :=
  ⟨"加强对太行古堡群的保护和管理", "传承优秀历史文化遗产", [], (some "根据《中华人民共和国文物保护法》《中华人民共和国文物保护法实施条例》《历史文化名城名镇名村保护条例》等有关法律、法规"), (some "结合本市实际")⟩
theorem rule_ac4325271650_1 (e : Evidence) :
    review check_ac4325271650_1 e = .allSupported ↔ aligned check_ac4325271650_1 e :=
  allSupported_iff check_ac4325271650_1 e
example : tests check_ac4325271650_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《晋城市延河泉域和三姑泉域水资源保护条例》
https://flk.npc.gov.cn/detail?id=ff80818186024faf01860acdab7335f0
原文节选
第一条（节选）　为了加强延河泉域和三姑泉域水资源保护，促进生态文明建设，推动经济社会高质量发展，根据《中华人民共和国水法》《地下水管理条例》《山西省泉域水资源保护条例》等法律、法规的规定，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_9391715c42a3_1 : Rule :=
  ⟨"加强延河泉域和三姑泉域水资源保护", "促进生态文明建设", ["推动经济社会高质量发展"], (some "根据《中华人民共和国水法》《地下水管理条例》《山西省泉域水资源保护条例》等法律、法规的规定"), (some "结合本市实际")⟩
theorem rule_9391715c42a3_1 (e : Evidence) :
    review check_9391715c42a3_1 e = .allSupported ↔ aligned check_9391715c42a3_1 e :=
  allSupported_iff check_9391715c42a3_1 e
example : tests check_9391715c42a3_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《晋城市机动车停车条例》
https://flk.npc.gov.cn/detail?id=ff808181844232f7018518dffcb355c4
原文节选
第一条（节选）　为了加强机动车停车管理，促进停车场规划、建设、使用，规范停车秩序，引导绿色出行，改善交通环境，根据有关法律、法规，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_75f9b2eea2da_1 : Rule :=
  ⟨"加强机动车停车管理", "促进停车场规划、建设、使用", ["规范停车秩序", "引导绿色出行", "改善交通环境"], (some "根据有关法律、法规"), (some "结合本市实际")⟩
theorem rule_75f9b2eea2da_1 (e : Evidence) :
    review check_75f9b2eea2da_1 e = .allSupported ↔ aligned check_75f9b2eea2da_1 e :=
  allSupported_iff check_75f9b2eea2da_1 e
example : tests check_75f9b2eea2da_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《晋城市村庄规划建设条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c1017106674e6377f9
原文节选
第一条（节选）　为了规范我市村庄规划建设，提升农村人居环境质量，促进城乡融合发展，推动乡村全面振兴，根据《中华人民共和国土地管理法》《中华人民共和国城乡规划法》《山西省城乡环境综合治理条例》等有关法律、法规，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_f1fafba5e8d3_1 : Rule :=
  ⟨"规范我市村庄规划建设", "提升农村人居环境质量", ["促进城乡融合发展", "推动乡村全面振兴"], (some "根据《中华人民共和国土地管理法》《中华人民共和国城乡规划法》《山西省城乡环境综合治理条例》等有关法律、法规"), (some "结合本市实际")⟩
theorem rule_f1fafba5e8d3_1 (e : Evidence) :
    review check_f1fafba5e8d3_1 e = .allSupported ↔ aligned check_f1fafba5e8d3_1 e :=
  allSupported_iff check_f1fafba5e8d3_1 e
example : tests check_f1fafba5e8d3_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《晋城市民宿促进与管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760196ad88f07f354b
原文节选
第一条（节选）　为了规范民宿经营管理，保障民宿经营者与消费者的合法权益，促进民宿业持续健康发展，根据有关法律、法规，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_2f93ba61a67d_1 : Rule :=
  ⟨"规范民宿经营管理", "保障民宿经营者与消费者的合法权益", ["促进民宿业持续健康发展"], (some "根据有关法律、法规"), (some "结合本市实际")⟩
theorem rule_2f93ba61a67d_1 (e : Evidence) :
    review check_2f93ba61a67d_1 e = .allSupported ↔ aligned check_2f93ba61a67d_1 e :=
  allSupported_iff check_2f93ba61a67d_1 e
example : tests check_2f93ba61a67d_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《晋城市沁河流域生态保护与修复条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0931019305955d3c7780
原文节选
第一条（节选）　为了保护和改善沁河流域生态环境，规范流域保护、治理、开发、利用等活动，保障流域用水安全和生态健康，促进流域高质量发展，推进水资源节约集约利用，根据相关法律、法规，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_597826c4111f_1 : Rule :=
  ⟨"保护和改善沁河流域生态环境", "规范流域保护、治理、开发、利用等活动", ["保障流域用水安全和生态健康", "促进流域高质量发展", "推进水资源节约集约利用"], (some "根据相关法律、法规"), (some "结合本市实际")⟩
theorem rule_597826c4111f_1 (e : Evidence) :
    review check_597826c4111f_1 e = .allSupported ↔ aligned check_597826c4111f_1 e :=
  allSupported_iff check_597826c4111f_1 e
example : tests check_597826c4111f_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《晋城市海绵城市建设管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24df58018cf2c2868611c1
原文节选
第一条（节选）　为了规范海绵城市建设和管理，保护和改善城市生态环境，促进城市建设与生态系统和谐发展，根据相关法律法规，结合本市实际情况，制定本条例。
并列立法目的与制定依据
-/
def check_018d9e7c0ba6_1 : Rule :=
  ⟨"规范海绵城市建设和管理", "保护和改善城市生态环境", ["促进城市建设与生态系统和谐发展"], (some "根据相关法律法规"), (some "结合本市实际情况")⟩
theorem rule_018d9e7c0ba6_1 (e : Evidence) :
    review check_018d9e7c0ba6_1 e = .allSupported ↔ aligned check_018d9e7c0ba6_1 e :=
  allSupported_iff check_018d9e7c0ba6_1 e
example : tests check_018d9e7c0ba6_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《晋城市湿地公园保护条例》
https://flk.npc.gov.cn/detail?id=ff8081818a22132f018a83b1a6917275
原文节选
第一条（节选）　为了加强湿地公园保护，规范湿地公园管理，促进湿地资源可持续利用，根据有关法律、法规，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_2b42f313ba9f_1 : Rule :=
  ⟨"加强湿地公园保护", "规范湿地公园管理", ["促进湿地资源可持续利用"], (some "根据有关法律、法规"), (some "结合本市实际")⟩
theorem rule_2b42f313ba9f_1 (e : Evidence) :
    review check_2b42f313ba9f_1 e = .allSupported ↔ aligned check_2b42f313ba9f_1 e :=
  allSupported_iff check_2b42f313ba9f_1 e
example : tests check_2b42f313ba9f_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《晋城市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff80818186024e960186058093f80739
原文节选
第一条（节选）　为了规范物业管理活动，维护业主和物业服务人的合法权益，营造良好的居住和工作环境，根据《中华人民共和国民法典》《物业管理条例》等法律、法规，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_c1de956f4ed7_1 : Rule :=
  ⟨"规范物业管理活动", "维护业主和物业服务人的合法权益", ["营造良好的居住和工作环境"], (some "根据《中华人民共和国民法典》《物业管理条例》等法律、法规"), (some "结合本市实际")⟩
theorem rule_c1de956f4ed7_1 (e : Evidence) :
    review check_c1de956f4ed7_1 e = .allSupported ↔ aligned check_c1de956f4ed7_1 e :=
  allSupported_iff check_c1de956f4ed7_1 e
example : tests check_c1de956f4ed7_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《晋城市生活垃圾分类管理条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f880177f733dcad0f08
原文节选
第一条（节选）　为了加强生活垃圾分类管理，改善城乡人居环境，促进生态文明建设和经济社会可持续发展，根据《中华人民共和国固体废物污染环境防治法》《中华人民共和国循环经济促进法》《城市市容和环境卫生管理条例》等法律、法规，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_f9da8cd4ec11_1 : Rule :=
  ⟨"加强生活垃圾分类管理", "改善城乡人居环境", ["促进生态文明建设和经济社会可持续发展"], (some "根据《中华人民共和国固体废物污染环境防治法》《中华人民共和国循环经济促进法》《城市市容和环境卫生管理条例》等法律、法规"), (some "结合本市实际")⟩
theorem rule_f9da8cd4ec11_1 (e : Evidence) :
    review check_f9da8cd4ec11_1 e = .allSupported ↔ aligned check_f9da8cd4ec11_1 e :=
  allSupported_iff check_f9da8cd4ec11_1 e
example : tests check_f9da8cd4ec11_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《晋城市电动汽车充电基础设施管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819e20afae019e3f2d2fe272bb
原文节选
第一条（节选）　为了规范电动汽车充电基础设施的建设和运营，提高电动汽车充电基础设施管理服务水平，推动电动汽车充电行业高质量发展，根据有关法律、法规，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_9fda3f706ca9_1 : Rule :=
  ⟨"规范电动汽车充电基础设施的建设和运营", "提高电动汽车充电基础设施管理服务水平", ["推动电动汽车充电行业高质量发展"], (some "根据有关法律、法规"), (some "结合本市实际")⟩
theorem rule_9fda3f706ca9_1 (e : Evidence) :
    review check_9fda3f706ca9_1 e = .allSupported ↔ aligned check_9fda3f706ca9_1 e :=
  allSupported_iff check_9fda3f706ca9_1 e
example : tests check_9fda3f706ca9_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《晋城市电动车管理条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d43017693b10c1825e6
原文节选
第一条（节选）　为了加强电动车管理，预防和减少交通事故，维护道路交通秩序，保护人民群众生命财产安全，根据《中华人民共和国道路交通安全法》《中华人民共和国产品质量法》《中华人民共和国道路交通安全法实施条例》等法律、法规的规定，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_148d9875ddd9_1 : Rule :=
  ⟨"加强电动车管理", "预防和减少交通事故", ["维护道路交通秩序", "保护人民群众生命财产安全"], (some "根据《中华人民共和国道路交通安全法》《中华人民共和国产品质量法》《中华人民共和国道路交通安全法实施条例》等法律、法规的规定"), (some "结合本市实际")⟩
theorem rule_148d9875ddd9_1 (e : Evidence) :
    review check_148d9875ddd9_1 e = .allSupported ↔ aligned check_148d9875ddd9_1 e :=
  allSupported_iff check_148d9875ddd9_1 e
example : tests check_148d9875ddd9_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《晋城市电梯安全管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24df58018cce861293670a
原文节选
第一条（节选）　为了加强电梯安全管理，预防和减少事故，保障人身和财产安全，根据《中华人民共和国特种设备安全法》《特种设备安全监察条例》等有关法律法规，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_902c95b2f951_1 : Rule :=
  ⟨"加强电梯安全管理", "预防和减少事故", ["保障人身和财产安全"], (some "根据《中华人民共和国特种设备安全法》《特种设备安全监察条例》等有关法律法规"), (some "结合本市实际")⟩
theorem rule_902c95b2f951_1 (e : Evidence) :
    review check_902c95b2f951_1 e = .allSupported ↔ aligned check_902c95b2f951_1 e :=
  allSupported_iff check_902c95b2f951_1 e
example : tests check_902c95b2f951_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

end LocalLaw.Supplement

import LocalLaw.StatedAims

/- 第一条的立法目的按并列短语分项建模，不给目的排序或赋权。
制定依据和地方实际另列为背景。给定同一方案对各目的的影响，区分支持、冲突和证据不足。
这只是目的对照，不由此认定具体义务、效力或方案合法性。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.StatedAims

/- 《蚌埠市优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24e05b018c8a2ed4380704
原文节选
第一条（节选）　为了持续优化营商环境，维护市场主体合法权益，激发市场主体活力，增强投资吸引力，推动高质量发展，根据国务院《优化营商环境条例》和有关法律、行政法规，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_5888c4d61225_1 : Rule :=
  ⟨"持续优化营商环境", "维护市场主体合法权益", ["激发市场主体活力", "增强投资吸引力", "推动高质量发展"], (some "根据国务院《优化营商环境条例》和有关法律、行政法规"), (some "结合本市实际")⟩
theorem rule_5888c4d61225_1 (e : Evidence) :
    review check_5888c4d61225_1 e = .allSupported ↔ aligned check_5888c4d61225_1 e :=
  allSupported_iff check_5888c4d61225_1 e
example : tests check_5888c4d61225_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《蚌埠市住宅物业管理条例》
https://flk.npc.gov.cn/detail?id=ff808181971b86bf01975223de4d316e
原文节选
第一条（节选）　为了规范物业管理活动，提升物业服务水平，维护业主、物业使用人和物业服务企业的合法权益，建设和谐宜居社区，根据《中华人民共和国民法典》、国务院《物业管理条例》和有关法律、行政法规，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_95f0f617c283_1 : Rule :=
  ⟨"规范物业管理活动", "提升物业服务水平", ["维护业主、物业使用人和物业服务企业的合法权益", "建设和谐宜居社区"], (some "根据《中华人民共和国民法典》、国务院《物业管理条例》和有关法律、行政法规"), (some "结合本市实际")⟩
theorem rule_95f0f617c283_1 (e : Evidence) :
    review check_95f0f617c283_1 e = .allSupported ↔ aligned check_95f0f617c283_1 e :=
  allSupported_iff check_95f0f617c283_1 e
example : tests check_95f0f617c283_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《蚌埠市促进智能传感产业发展条例》
https://flk.npc.gov.cn/detail?id=ff8081819c230ff2019c4546f07e7c9d
原文节选
第一条（节选）　为了促进智能传感产业高质量发展，加快关键核心技术攻关，提升自主可控水平和国际竞争力，建设国内外有重要影响力的产业集聚地，发展壮大新质生产力，根据有关法律和行政法规，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_7617de8bee8e_1 : Rule :=
  ⟨"促进智能传感产业高质量发展", "加快关键核心技术攻关", ["提升自主可控水平和国际竞争力", "建设国内外有重要影响力的产业集聚地", "发展壮大新质生产力"], (some "根据有关法律和行政法规"), (some "结合本市实际")⟩
theorem rule_7617de8bee8e_1 (e : Evidence) :
    review check_7617de8bee8e_1 e = .allSupported ↔ aligned check_7617de8bee8e_1 e :=
  allSupported_iff check_7617de8bee8e_1 e
example : tests check_7617de8bee8e_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《蚌埠市停车管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817e581772017e6ffca5a80b39
原文节选
第一条（节选）　为了加强停车管理，规范停车秩序，保障城市交通安全、有序、畅通，促进城市综合交通体系协调发展，根据有关法律和行政法规，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_ee42c72bc1f9_1 : Rule :=
  ⟨"加强停车管理", "规范停车秩序", ["保障城市交通安全、有序、畅通", "促进城市综合交通体系协调发展"], (some "根据有关法律和行政法规"), (some "结合本市实际")⟩
theorem rule_ee42c72bc1f9_1 (e : Evidence) :
    review check_ee42c72bc1f9_1 e = .allSupported ↔ aligned check_ee42c72bc1f9_1 e :=
  allSupported_iff check_ee42c72bc1f9_1 e
example : tests check_ee42c72bc1f9_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《蚌埠市公共资源交易监督管理条例》
https://flk.npc.gov.cn/detail?id=ff80818185c455590185c792225110e3
原文节选
第一条（节选）　为了规范公共资源交易活动，加强公共资源交易监督管理，提高公共资源配置效率，维护公平、诚信的公共资源交易秩序，根据《中华人民共和国招标投标法》《中华人民共和国政府采购法》和有关法律、行政法规，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_394f4cc1c28f_1 : Rule :=
  ⟨"规范公共资源交易活动", "加强公共资源交易监督管理", ["提高公共资源配置效率", "维护公平、诚信的公共资源交易秩序"], (some "根据《中华人民共和国招标投标法》《中华人民共和国政府采购法》和有关法律、行政法规"), (some "结合本市实际")⟩
theorem rule_394f4cc1c28f_1 (e : Evidence) :
    review check_394f4cc1c28f_1 e = .allSupported ↔ aligned check_394f4cc1c28f_1 e :=
  allSupported_iff check_394f4cc1c28f_1 e
example : tests check_394f4cc1c28f_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《蚌埠市城市生活垃圾管理条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d4301761ce63b5847f2
原文节选
第一条（节选）　为了加强城市生活垃圾管理，改善人居环境，提升城市品质，促进经济社会可持续发展，根据《中华人民共和国固体废物污染环境防治法》、国务院《城市市容和环境卫生管理条例》等有关法律、行政法规，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_d3ef94b8b963_1 : Rule :=
  ⟨"加强城市生活垃圾管理", "改善人居环境", ["提升城市品质", "促进经济社会可持续发展"], (some "根据《中华人民共和国固体废物污染环境防治法》、国务院《城市市容和环境卫生管理条例》等有关法律、行政法规"), (some "结合本市实际")⟩
theorem rule_d3ef94b8b963_1 (e : Evidence) :
    review check_d3ef94b8b963_1 e = .allSupported ↔ aligned check_d3ef94b8b963_1 e :=
  allSupported_iff check_d3ef94b8b963_1 e
example : tests check_d3ef94b8b963_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《蚌埠市城市管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a0853ce9a02d7f
原文节选
第一条（节选）　为了规范城市管理，提升城市公共服务水平，建设文明和谐、生态宜居城市，根据有关法律、行政法规，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_06a49b6dc57f_1 : Rule :=
  ⟨"规范城市管理", "提升城市公共服务水平", ["建设文明和谐、生态宜居城市"], (some "根据有关法律、行政法规"), (some "结合本市实际")⟩
theorem rule_06a49b6dc57f_1 (e : Evidence) :
    review check_06a49b6dc57f_1 e = .allSupported ↔ aligned check_06a49b6dc57f_1 e :=
  allSupported_iff check_06a49b6dc57f_1 e
example : tests check_06a49b6dc57f_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《蚌埠市城镇绿化条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ec0e9df981713
原文节选
第一条（节选）　为了加强城镇绿化规划、建设、保护和管理，促进城镇绿化事业发展，改善城镇生态环境，根据国务院《城市绿化条例》和有关法律、行政法规，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_28538618fb8a_1 : Rule :=
  ⟨"加强城镇绿化规划、建设、保护和管理", "促进城镇绿化事业发展", ["改善城镇生态环境"], (some "根据国务院《城市绿化条例》和有关法律、行政法规"), (some "结合本市实际")⟩
theorem rule_28538618fb8a_1 (e : Evidence) :
    review check_28538618fb8a_1 e = .allSupported ↔ aligned check_28538618fb8a_1 e :=
  allSupported_iff check_28538618fb8a_1 e
example : tests check_28538618fb8a_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《蚌埠市大遗址保护条例》
https://flk.npc.gov.cn/detail?id=ff8081817a9a35ae017aa29aa1c63012
原文节选
第一条（节选）　为了加强对本市大遗址的保护，传承弘扬优秀历史文化，依据《中华人民共和国文物保护法》和有关法律、行政法规，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_6d5f6a366d15_1 : Rule :=
  ⟨"加强对本市大遗址的保护", "传承弘扬优秀历史文化", [], (some "依据《中华人民共和国文物保护法》和有关法律、行政法规"), (some "结合本市实际")⟩
theorem rule_6d5f6a366d15_1 (e : Evidence) :
    review check_6d5f6a366d15_1 e = .allSupported ↔ aligned check_6d5f6a366d15_1 e :=
  allSupported_iff check_6d5f6a366d15_1 e
example : tests check_6d5f6a366d15_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《蚌埠市居家养老服务条例》
https://flk.npc.gov.cn/detail?id=ff8081818a1cb546018a203ad7df05e2
原文节选
第一条（节选）　为了规范居家养老服务工作，保障老年人合法权益，促进居家养老服务健康发展，弘扬敬老爱老传统美德，根据《中华人民共和国老年人权益保障法》和有关法律、行政法规，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_6bc60f43a4a2_1 : Rule :=
  ⟨"规范居家养老服务工作", "保障老年人合法权益", ["促进居家养老服务健康发展", "弘扬敬老爱老传统美德"], (some "根据《中华人民共和国老年人权益保障法》和有关法律、行政法规"), (some "结合本市实际")⟩
theorem rule_6bc60f43a4a2_1 (e : Evidence) :
    review check_6bc60f43a4a2_1 e = .allSupported ↔ aligned check_6bc60f43a4a2_1 e :=
  allSupported_iff check_6bc60f43a4a2_1 e
example : tests check_6bc60f43a4a2_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《蚌埠市电动自行车管理规定》
https://flk.npc.gov.cn/detail?id=ff8081818b6b8423018b8481307152d7
原文节选
第一条（节选）　为了加强电动自行车管理，维护道路交通秩序，预防和减少交通、火灾事故，保护人身、财产安全，根据《中华人民共和国道路交通安全法》和有关法律、行政法规，结合本市实际，制定本规定。
并列立法目的与制定依据
-/
def check_e43c8de0c809_1 : Rule :=
  ⟨"加强电动自行车管理", "维护道路交通秩序", ["预防和减少交通、火灾事故", "保护人身、财产安全"], (some "根据《中华人民共和国道路交通安全法》和有关法律、行政法规"), (some "结合本市实际")⟩
theorem rule_e43c8de0c809_1 (e : Evidence) :
    review check_e43c8de0c809_1 e = .allSupported ↔ aligned check_e43c8de0c809_1 e :=
  allSupported_iff check_e43c8de0c809_1 e
example : tests check_e43c8de0c809_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《蚌埠市非物质文化遗产条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba67fb093a01681bc14eb80258
原文节选
第一条（节选）　为了做好非物质文化遗产工作，继承和弘扬优秀传统文化，推进文化强市建设，根据《中华人民共和国非物质文化遗产法》和有关法律、行政法规，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_c1217b4f2188_1 : Rule :=
  ⟨"做好非物质文化遗产工作", "继承和弘扬优秀传统文化", ["推进文化强市建设"], (some "根据《中华人民共和国非物质文化遗产法》和有关法律、行政法规"), (some "结合本市实际")⟩
theorem rule_c1217b4f2188_1 (e : Evidence) :
    review check_c1217b4f2188_1 e = .allSupported ↔ aligned check_c1217b4f2188_1 e :=
  allSupported_iff check_c1217b4f2188_1 e
example : tests check_c1217b4f2188_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《（已记录）蚌埠市电梯安全管理条例》
https://flk.npc.gov.cn/detail?id=ff8080817703add201773d8019ea4771
原文节选
第一条（节选）　为了加强电梯安全管理，预防和减少电梯事故，保障人民群众生命和财产安全，根据《中华人民共和国特种设备安全法》、国务院《特种设备安全监察条例》和有关法律、行政法规，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_ec22b26bd359_1 : Rule :=
  ⟨"加强电梯安全管理", "预防和减少电梯事故", ["保障人民群众生命和财产安全"], (some "根据《中华人民共和国特种设备安全法》、国务院《特种设备安全监察条例》和有关法律、行政法规"), (some "结合本市实际")⟩
theorem rule_ec22b26bd359_1 (e : Evidence) :
    review check_ec22b26bd359_1 e = .allSupported ↔ aligned check_ec22b26bd359_1 e :=
  allSupported_iff check_ec22b26bd359_1 e
example : tests check_ec22b26bd359_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

end LocalLaw.Supplement

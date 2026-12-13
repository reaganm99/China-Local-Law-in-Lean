import LocalLaw.StatedAims

/- 第一条的立法目的按并列短语分项建模，不给目的排序或赋权。
制定依据和地方实际另列为背景。给定同一方案对各目的的影响，区分支持、冲突和证据不足。
这只是目的对照，不由此认定具体义务、效力或方案合法性。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.StatedAims

/- 《合肥市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128406b197feb
原文节选
第一条（节选）　为了规范地方立法工作，提高地方立法质量，发挥立法的引领和推动作用，根据《中华人民共和国立法法》，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_85032ca7f8cb_1 : Rule :=
  ⟨"规范地方立法工作", "提高地方立法质量", ["发挥立法的引领和推动作用"], (some "根据《中华人民共和国立法法》"), (some "结合本市实际")⟩
theorem rule_85032ca7f8cb_1 (e : Evidence) :
    review check_85032ca7f8cb_1 e = .allSupported ↔ aligned check_85032ca7f8cb_1 e :=
  allSupported_iff check_85032ca7f8cb_1 e
example : tests check_85032ca7f8cb_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《合肥市优化投资环境条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128440aec0381
原文节选
第一条（节选）　为了优化投资环境，保障投资者和企业合法权益，促进经济和社会持续、健康、快速发展，根据有关法律、法规规定，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_ff2f8f34ec24_1 : Rule :=
  ⟨"优化投资环境", "保障投资者和企业合法权益", ["促进经济和社会持续、健康、快速发展"], (some "根据有关法律、法规规定"), (some "结合本市实际")⟩
theorem rule_ff2f8f34ec24_1 (e : Evidence) :
    review check_ff2f8f34ec24_1 e = .allSupported ↔ aligned check_ff2f8f34ec24_1 e :=
  allSupported_iff check_ff2f8f34ec24_1 e
example : tests check_ff2f8f34ec24_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《合肥市优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24da9e018c8a1f5ad167e9
原文节选
第一条（节选）　为了持续优化营商环境，激发市场主体活力，维护市场主体合法权益，提高投资吸引力和发展竞争力，推动合肥高质量发展，建设具有国际影响力的创新之都，根据国务院《优化营商环境条例》和有关法律、行政法规，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_b99e924cb398_1 : Rule :=
  ⟨"持续优化营商环境", "激发市场主体活力", ["维护市场主体合法权益", "提高投资吸引力和发展竞争力", "推动合肥高质量发展", "建设具有国际影响力的创新之都"], (some "根据国务院《优化营商环境条例》和有关法律、行政法规"), (some "结合本市实际")⟩
theorem rule_b99e924cb398_1 (e : Evidence) :
    review check_b99e924cb398_1 e = .allSupported ↔ aligned check_b99e924cb398_1 e :=
  allSupported_iff check_b99e924cb398_1 e
example : tests check_b99e924cb398_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《合肥市住宅小区物业管理条例》
https://flk.npc.gov.cn/detail?id=ff80818187c296200187efd450eb73ff
原文节选
第一条（节选）　为了规范住宅小区物业管理活动，维护物业管理相关主体的合法权益，营造良好的居住环境，根据《中华人民共和国民法典》、国务院《物业管理条例》和有关法律、行政法规，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_acefd529c497_1 : Rule :=
  ⟨"规范住宅小区物业管理活动", "维护物业管理相关主体的合法权益", ["营造良好的居住环境"], (some "根据《中华人民共和国民法典》、国务院《物业管理条例》和有关法律、行政法规"), (some "结合本市实际")⟩
theorem rule_acefd529c497_1 (e : Evidence) :
    review check_acefd529c497_1 e = .allSupported ↔ aligned check_acefd529c497_1 e :=
  allSupported_iff check_acefd529c497_1 e
example : tests check_acefd529c497_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《合肥市促进民营经济发展条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96a292396016a66c1b46c0624
原文节选
第一条（节选）　为了促进民营经济高质量发展，保护民营经济组织的合法权益，根据《中华人民共和国中小企业促进法》和有关法律、行政法规，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_a9054735f30c_1 : Rule :=
  ⟨"促进民营经济高质量发展", "保护民营经济组织的合法权益", [], (some "根据《中华人民共和国中小企业促进法》和有关法律、行政法规"), (some "结合本市实际")⟩
theorem rule_a9054735f30c_1 (e : Evidence) :
    review check_a9054735f30c_1 e = .allSupported ↔ aligned check_a9054735f30c_1 e :=
  allSupported_iff check_a9054735f30c_1 e
example : tests check_a9054735f30c_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《合肥市全民健身场地设施条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601932d5dceca5a14
原文节选
第一条（节选）　为了推进全民健身场地设施建设，加强全民健身场地设施的管理，完善全民健身公共服务体系，根据《中华人民共和国体育法》和有关法律、行政法规，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_f42f52b7c44c_1 : Rule :=
  ⟨"推进全民健身场地设施建设", "加强全民健身场地设施的管理", ["完善全民健身公共服务体系"], (some "根据《中华人民共和国体育法》和有关法律、行政法规"), (some "结合本市实际")⟩
theorem rule_f42f52b7c44c_1 (e : Evidence) :
    review check_f42f52b7c44c_1 e = .allSupported ↔ aligned check_f42f52b7c44c_1 e :=
  allSupported_iff check_f42f52b7c44c_1 e
example : tests check_f42f52b7c44c_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《合肥市公共资源交易管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96e213d25016e24d29280002b
原文节选
第一条（节选）　为了加强对公共资源交易活动的监督管理，提高公共资源配置的效率和质量，建立公平、诚信的公共资源交易秩序，根据《中华人民共和国招标投标法》《中华人民共和国政府采购法》等法律、行政法规，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_8d9ba4f5e1fb_1 : Rule :=
  ⟨"加强对公共资源交易活动的监督管理", "提高公共资源配置的效率和质量", ["建立公平、诚信的公共资源交易秩序"], (some "根据《中华人民共和国招标投标法》《中华人民共和国政府采购法》等法律、行政法规"), (some "结合本市实际")⟩
theorem rule_8d9ba4f5e1fb_1 (e : Evidence) :
    review check_8d9ba4f5e1fb_1 e = .allSupported ↔ aligned check_8d9ba4f5e1fb_1 e :=
  allSupported_iff check_8d9ba4f5e1fb_1 e
example : tests check_8d9ba4f5e1fb_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《合肥市公园条例》
https://flk.npc.gov.cn/detail?id=ff80818182fddabe01831bf2add86046
原文节选
第一条（节选）　为了促进公园事业健康发展，改善城乡人居环境，推动城市高质量发展，推进生态文明建设，满足人民日益增长的美好生活需要，根据有关法律和行政法规，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_d615cb1ded8d_1 : Rule :=
  ⟨"促进公园事业健康发展", "改善城乡人居环境", ["推动城市高质量发展", "推进生态文明建设", "满足人民日益增长的美好生活需要"], (some "根据有关法律和行政法规"), (some "结合本市实际")⟩
theorem rule_d615cb1ded8d_1 (e : Evidence) :
    review check_d615cb1ded8d_1 e = .allSupported ↔ aligned check_d615cb1ded8d_1 e :=
  allSupported_iff check_d615cb1ded8d_1 e
example : tests check_d615cb1ded8d_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《合肥市古树名木保护条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72d6e0199f0e14d122632
原文节选
第一条（节选）　为了加强古树名木和古树后备资源保护，合理利用古树名木资源，促进生态文明建设，根据国务院《古树名木保护条例》和有关法律、行政法规，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_982f50e8f9d3_1 : Rule :=
  ⟨"加强古树名木和古树后备资源保护", "合理利用古树名木资源", ["促进生态文明建设"], (some "根据国务院《古树名木保护条例》和有关法律、行政法规"), (some "结合本市实际")⟩
theorem rule_982f50e8f9d3_1 (e : Evidence) :
    review check_982f50e8f9d3_1 e = .allSupported ↔ aligned check_982f50e8f9d3_1 e :=
  allSupported_iff check_982f50e8f9d3_1 e
example : tests check_982f50e8f9d3_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《合肥市噪声污染防治条例》
https://flk.npc.gov.cn/detail?id=ff808181915044450191b18f472a518c
原文节选
第一条（节选）　为了防治噪声污染，保障公众健康，保护和改善生活环境，维护社会和谐，推进生态文明建设，促进经济社会可持续发展，依据《中华人民共和国噪声污染防治法》和有关法律、行政法规，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_c18dfeedc321_1 : Rule :=
  ⟨"防治噪声污染", "保障公众健康", ["保护和改善生活环境", "维护社会和谐", "推进生态文明建设", "促进经济社会可持续发展"], (some "依据《中华人民共和国噪声污染防治法》和有关法律、行政法规"), (some "结合本市实际")⟩
theorem rule_c18dfeedc321_1 (e : Evidence) :
    review check_c18dfeedc321_1 e = .allSupported ↔ aligned check_c18dfeedc321_1 e :=
  allSupported_iff check_c18dfeedc321_1 e
example : tests check_c18dfeedc321_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《合肥市地下管线条例》
https://flk.npc.gov.cn/detail?id=2c90e5b967fb05d301681bb4aa100293
原文节选
第一条（节选）　为了加强地下管线规划、建设和管理，科学合理利用地下空间资源，保障城市安全运行，依据《中华人民共和国城乡规划法》、国务院《建设工程质量管理条例》和有关法律、行政法规，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_7e4dea7042cf_1 : Rule :=
  ⟨"加强地下管线规划、建设和管理", "科学合理利用地下空间资源", ["保障城市安全运行"], (some "依据《中华人民共和国城乡规划法》、国务院《建设工程质量管理条例》和有关法律、行政法规"), (some "结合本市实际")⟩
theorem rule_7e4dea7042cf_1 (e : Evidence) :
    review check_7e4dea7042cf_1 e = .allSupported ↔ aligned check_7e4dea7042cf_1 e :=
  allSupported_iff check_7e4dea7042cf_1 e
example : tests check_7e4dea7042cf_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《合肥市地下综合管廊条例》
https://flk.npc.gov.cn/detail?id=ff8081818b6b8423018b847d11b2529c
原文节选
第一条（节选）　为了加强地下综合管廊规划、建设、运营和管理，科学利用地下空间资源，保障城市安全运行，提高城市综合承载能力和城镇化发展质量，根据《中华人民共和国城乡规划法》和有关法律、行政法规，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_b6de4ce093af_1 : Rule :=
  ⟨"加强地下综合管廊规划、建设、运营和管理", "科学利用地下空间资源", ["保障城市安全运行", "提高城市综合承载能力和城镇化发展质量"], (some "根据《中华人民共和国城乡规划法》和有关法律、行政法规"), (some "结合本市实际")⟩
theorem rule_b6de4ce093af_1 (e : Evidence) :
    review check_b6de4ce093af_1 e = .allSupported ↔ aligned check_b6de4ce093af_1 e :=
  allSupported_iff check_b6de4ce093af_1 e
example : tests check_b6de4ce093af_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《合肥市城乡网格化服务管理条例》
https://flk.npc.gov.cn/detail?id=ff808181971b897301975219a72e29b3
原文节选
第一条（节选）　为了规范城乡网格化服务管理工作，加强党建引领，完善治理机制，构建精细化服务、信息化支撑、多元化参与、多网格合一的基层治理体系，根据有关法律、行政法规，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_82f0cc302c97_1 : Rule :=
  ⟨"规范城乡网格化服务管理工作", "加强党建引领", ["完善治理机制", "构建精细化服务、信息化支撑、多元化参与、多网格合一的基层治理体系"], (some "根据有关法律、行政法规"), (some "结合本市实际")⟩
theorem rule_82f0cc302c97_1 (e : Evidence) :
    review check_82f0cc302c97_1 e = .allSupported ↔ aligned check_82f0cc302c97_1 e :=
  allSupported_iff check_82f0cc302c97_1 e
example : tests check_82f0cc302c97_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《合肥市城市供水条例》
https://flk.npc.gov.cn/detail?id=ff808181971b89730197521e9dd929e4
原文节选
第一条（节选）　为了加强城市供水管理，保障城市供水和用水安全，维护用户和供水单位的合法权益，根据国务院《城市供水条例》和有关法律、行政法规，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_26073ceee461_1 : Rule :=
  ⟨"加强城市供水管理", "保障城市供水和用水安全", ["维护用户和供水单位的合法权益"], (some "根据国务院《城市供水条例》和有关法律、行政法规"), (some "结合本市实际")⟩
theorem rule_26073ceee461_1 (e : Evidence) :
    review check_26073ceee461_1 e = .allSupported ↔ aligned check_26073ceee461_1 e :=
  allSupported_iff check_26073ceee461_1 e
example : tests check_26073ceee461_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《合肥市城市更新条例》
https://flk.npc.gov.cn/detail?id=ff808181a1cf000801a1e8c2deb07fa9
原文节选
第一条（节选）　为了规范城市更新活动，推动城市高质量发展、不断满足人民美好生活需要，建设创新、宜居、美丽、韧性、文明、智慧的现代化人民城市，根据有关法律、行政法规，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_efbf6f3cbffc_1 : Rule :=
  ⟨"规范城市更新活动", "推动城市高质量发展、不断满足人民美好生活需要", ["建设创新、宜居、美丽、韧性、文明、智慧的现代化人民城市"], (some "根据有关法律、行政法规"), (some "结合本市实际")⟩
theorem rule_efbf6f3cbffc_1 (e : Evidence) :
    review check_efbf6f3cbffc_1 e = .allSupported ↔ aligned check_efbf6f3cbffc_1 e :=
  allSupported_iff check_efbf6f3cbffc_1 e
example : tests check_efbf6f3cbffc_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《合肥市城市绿化管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816ecb2302016ecfa64f6410ed
原文节选
第一条（节选）　为了加强城市绿化建设、保护和管理，改善城市生态环境，依据国务院《城市绿化条例》等法律、行政法规，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_b01603cd0151_1 : Rule :=
  ⟨"加强城市绿化建设、保护和管理", "改善城市生态环境", [], (some "依据国务院《城市绿化条例》等法律、行政法规"), (some "结合本市实际")⟩
theorem rule_b01603cd0151_1 (e : Evidence) :
    review check_b01603cd0151_1 e = .allSupported ↔ aligned check_b01603cd0151_1 e :=
  allSupported_iff check_b01603cd0151_1 e
example : tests check_b01603cd0151_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《合肥市城市节约用水管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817a9a3557017aa28f39f927a2
原文节选
第一条（节选）　为了加强城市节约用水管理，保护和合理利用水资源，保障城市经济和社会可持续发展，根据《中华人民共和国水法》和有关法律、行政法规，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_218386b4a27e_1 : Rule :=
  ⟨"加强城市节约用水管理", "保护和合理利用水资源", ["保障城市经济和社会可持续发展"], (some "根据《中华人民共和国水法》和有关法律、行政法规"), (some "结合本市实际")⟩
theorem rule_218386b4a27e_1 (e : Evidence) :
    review check_218386b4a27e_1 e = .allSupported ↔ aligned check_218386b4a27e_1 e :=
  allSupported_iff check_218386b4a27e_1 e
example : tests check_218386b4a27e_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《合肥市城市轨道交通条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c1016fcae0912d173f
原文节选
第一条（节选）　为了规范城市轨道交通建设和运营管理，保障城市轨道交通运行安全，维护乘客的合法权益，促进城市轨道交通事业健康发展，根据有关法律、行政法规，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_e1d4b77b5a38_1 : Rule :=
  ⟨"规范城市轨道交通建设和运营管理", "保障城市轨道交通运行安全", ["维护乘客的合法权益", "促进城市轨道交通事业健康发展"], (some "根据有关法律、行政法规"), (some "结合本市实际")⟩
theorem rule_e1d4b77b5a38_1 (e : Evidence) :
    review check_e1d4b77b5a38_1 e = .allSupported ↔ aligned check_e1d4b77b5a38_1 e :=
  allSupported_iff check_e1d4b77b5a38_1 e
example : tests check_e1d4b77b5a38_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《合肥市大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a084f91b561006
原文节选
第一条（节选）　为防治大气污染，保护和改善环境，保障人体健康，促进经济和社会的可持续发展，根据《中华人民共和国生态环境法典》等有关法律、行政法规，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_efcd18cdaea5_1 : Rule :=
  ⟨"防治大气污染", "保护和改善环境", ["保障人体健康", "促进经济和社会的可持续发展"], (some "根据《中华人民共和国生态环境法典》等有关法律、行政法规"), (some "结合本市实际")⟩
theorem rule_efcd18cdaea5_1 (e : Evidence) :
    review check_efcd18cdaea5_1 e = .allSupported ↔ aligned check_efcd18cdaea5_1 e :=
  allSupported_iff check_efcd18cdaea5_1 e
example : tests check_efcd18cdaea5_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《合肥市居家养老服务条例》
https://flk.npc.gov.cn/detail?id=ff8081818b6b8423018b84788b41526c
原文节选
第一条（节选）　为了促进和规范居家养老服务，满足老年人居家养老需求，根据《中华人民共和国老年人权益保障法》和有关法律、行政法规，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_de787ca0874e_1 : Rule :=
  ⟨"促进和规范居家养老服务", "满足老年人居家养老需求", [], (some "根据《中华人民共和国老年人权益保障法》和有关法律、行政法规"), (some "结合本市实际")⟩
theorem rule_de787ca0874e_1 (e : Evidence) :
    review check_de787ca0874e_1 e = .allSupported ↔ aligned check_de787ca0874e_1 e :=
  allSupported_iff check_de787ca0874e_1 e
example : tests check_de787ca0874e_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《合肥市工会劳动法律监督条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127deee671dc0
原文节选
第一条（节选）　为了保障和规范工会对劳动法律、法规执行情况的监督，维护劳动者合法权益，协调劳动关系，根据《中华人民共和国工会法》、《中华人民共和国劳动法》、《中华人民共和国劳动合同法》、《安徽省实施〈中华人民共和国工会法〉办法》等法律、法规，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_d12ec12d1618_1 : Rule :=
  ⟨"保障和规范工会对劳动法律、法规执行情况的监督", "维护劳动者合法权益", ["协调劳动关系"], (some "根据《中华人民共和国工会法》、《中华人民共和国劳动法》、《中华人民共和国劳动合同法》、《安徽省实施〈中华人民共和国工会法〉办法》等法律、法规"), (some "结合本市实际")⟩
theorem rule_d12ec12d1618_1 (e : Evidence) :
    review check_d12ec12d1618_1 e = .allSupported ↔ aligned check_d12ec12d1618_1 e :=
  allSupported_iff check_d12ec12d1618_1 e
example : tests check_d12ec12d1618_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《合肥市市区义务教育阶段学校规划建设的规定》
https://flk.npc.gov.cn/detail?id=ff8080816ecb2302016ecfdb120d1332
原文节选
第一条（节选）　为了加强城市义务教育阶段学校的规划与建设，促进教育事业发展，依据有关法律、行政法规，结合本市实际，制定本规定。
并列立法目的与制定依据
-/
def check_86919fe9a9e0_1 : Rule :=
  ⟨"加强城市义务教育阶段学校的规划与建设", "促进教育事业发展", [], (some "依据有关法律、行政法规"), (some "结合本市实际")⟩
theorem rule_86919fe9a9e0_1 (e : Evidence) :
    review check_86919fe9a9e0_1 e = .allSupported ↔ aligned check_86919fe9a9e0_1 e :=
  allSupported_iff check_86919fe9a9e0_1 e
example : tests check_86919fe9a9e0_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《合肥市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a084f95c802a38
原文节选
第一条（节选）　为了加强市容和环境卫生管理，创造整洁、优美、文明的工作和生活环境，促进社会主义物质文明和精神文明建设，依据有关法律、行政法规，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_de04d8fbddfd_1 : Rule :=
  ⟨"加强市容和环境卫生管理", "创造整洁、优美、文明的工作和生活环境", ["促进社会主义物质文明和精神文明建设"], (some "依据有关法律、行政法规"), (some "结合本市实际")⟩
theorem rule_de04d8fbddfd_1 (e : Evidence) :
    review check_de04d8fbddfd_1 e = .allSupported ↔ aligned check_de04d8fbddfd_1 e :=
  allSupported_iff check_de04d8fbddfd_1 e
example : tests check_de04d8fbddfd_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《合肥市市政设施管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161283f6f0c7eea
原文节选
第一条（节选）　为加强市政设施管理，保障市政设施完好，充分发挥市政设施的功能，促进城市经济和社会发展，根据有关法律、法规的规定，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_bf2c6b460b4e_1 : Rule :=
  ⟨"加强市政设施管理", "保障市政设施完好", ["充分发挥市政设施的功能", "促进城市经济和社会发展"], (some "根据有关法律、法规的规定"), (some "结合本市实际")⟩
theorem rule_bf2c6b460b4e_1 (e : Evidence) :
    review check_bf2c6b460b4e_1 e = .allSupported ↔ aligned check_bf2c6b460b4e_1 e :=
  allSupported_iff check_bf2c6b460b4e_1 e
example : tests check_bf2c6b460b4e_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《合肥市市直机关公务员转任办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127dce3f81bab
原文节选
第一条（节选）　为深化干部人事制度改革，规范公务员转任工作，建设高素质公务员队伍，根据《中华人民共和国公务员法》和有关法律法规，结合本市公务员转任工作实际，制定本办法。
并列立法目的与制定依据
-/
def check_0f53aeecd945_1 : Rule :=
  ⟨"深化干部人事制度改革", "规范公务员转任工作", ["建设高素质公务员队伍"], (some "根据《中华人民共和国公务员法》和有关法律法规"), (some "结合本市公务员转任工作实际")⟩
theorem rule_0f53aeecd945_1 (e : Evidence) :
    review check_0f53aeecd945_1 e = .allSupported ↔ aligned check_0f53aeecd945_1 e :=
  allSupported_iff check_0f53aeecd945_1 e
example : tests check_0f53aeecd945_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《合肥市建筑垃圾管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819dba131e019dd81aa4f0678f
原文节选
第一条（节选）　为了加强建筑垃圾治理，促进源头减量，提升资源化利用水平，推动城市高质量发展和精细化管理，根据有关法律、行政法规，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_5a8f058c4f93_1 : Rule :=
  ⟨"加强建筑垃圾治理", "促进源头减量", ["提升资源化利用水平", "推动城市高质量发展和精细化管理"], (some "根据有关法律、行政法规"), (some "结合本市实际")⟩
theorem rule_5a8f058c4f93_1 (e : Evidence) :
    review check_5a8f058c4f93_1 e = .allSupported ↔ aligned check_5a8f058c4f93_1 e :=
  allSupported_iff check_5a8f058c4f93_1 e
example : tests check_5a8f058c4f93_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《合肥市志愿服务条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d3c36312f1
原文节选
第一条（节选）　为了弘扬志愿服务精神，普及志愿服务理念，规范志愿服务活动，保障志愿者和志愿服务组织的合法权利，根据法律、法规的有关规定，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_badc40058ed6_1 : Rule :=
  ⟨"弘扬志愿服务精神", "普及志愿服务理念", ["规范志愿服务活动", "保障志愿者和志愿服务组织的合法权利"], (some "根据法律、法规的有关规定"), (some "结合本市实际")⟩
theorem rule_badc40058ed6_1 (e : Evidence) :
    review check_badc40058ed6_1 e = .allSupported ↔ aligned check_badc40058ed6_1 e :=
  allSupported_iff check_badc40058ed6_1 e
example : tests check_badc40058ed6_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《合肥市技术经理人培育发展条例》
https://flk.npc.gov.cn/detail?id=ff8081819c230fa1019c453772a04ec5
原文节选
第一条（节选）　为了加强技术经理人队伍建设，促进科技成果转化，推动发展新质生产力，根据有关法律和行政法规，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_efe234ed0d7d_1 : Rule :=
  ⟨"加强技术经理人队伍建设", "促进科技成果转化", ["推动发展新质生产力"], (some "根据有关法律和行政法规"), (some "结合本市实际")⟩
theorem rule_efe234ed0d7d_1 (e : Evidence) :
    review check_efe234ed0d7d_1 e = .allSupported ↔ aligned check_efe234ed0d7d_1 e :=
  allSupported_iff check_efe234ed0d7d_1 e
example : tests check_efe234ed0d7d_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《合肥市控制义务教育阶段学生非正常辍学的规定》
https://flk.npc.gov.cn/detail?id=ff8080816ecb2302016ecfd21cb412ac
原文节选
第一条（节选）　为了控制义务教育阶段学生非正常辍学，保障适龄儿童、少年接受义务教育的权利，巩固实施义务教育成果，依据《中华人民共和国义务教育法》等法律、行政法规，结合本市实际，制定本规定。
并列立法目的与制定依据
-/
def check_0ae5cfdd4786_1 : Rule :=
  ⟨"控制义务教育阶段学生非正常辍学", "保障适龄儿童、少年接受义务教育的权利", ["巩固实施义务教育成果"], (some "依据《中华人民共和国义务教育法》等法律、行政法规"), (some "结合本市实际")⟩
theorem rule_0ae5cfdd4786_1 (e : Evidence) :
    review check_0ae5cfdd4786_1 e = .allSupported ↔ aligned check_0ae5cfdd4786_1 e :=
  allSupported_iff check_0ae5cfdd4786_1 e
example : tests check_0ae5cfdd4786_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《合肥市文物保护办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161288ae68e419c
原文节选
第一条（节选）　为了加强文物保护与管理，促进对文物的合理利用，根据《中华人民共和国文物保护法》等法律、行政法规，结合本市实际，制定本办法。
并列立法目的与制定依据
-/
def check_c88ce677dfa7_1 : Rule :=
  ⟨"加强文物保护与管理", "促进对文物的合理利用", [], (some "根据《中华人民共和国文物保护法》等法律、行政法规"), (some "结合本市实际")⟩
theorem rule_c88ce677dfa7_1 (e : Evidence) :
    review check_c88ce677dfa7_1 e = .allSupported ↔ aligned check_c88ce677dfa7_1 e :=
  allSupported_iff check_c88ce677dfa7_1 e
example : tests check_c88ce677dfa7_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《合肥市智能网联汽车应用促进条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760194da0584e162e1
原文节选
第一条（节选）　为了规范和促进智能网联汽车应用，推进智能网联汽车产业高质量发展，提升智能交通水平，根据有关法律、行政法规，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_58d4255729b2_1 : Rule :=
  ⟨"规范和促进智能网联汽车应用", "推进智能网联汽车产业高质量发展", ["提升智能交通水平"], (some "根据有关法律、行政法规"), (some "结合本市实际")⟩
theorem rule_58d4255729b2_1 (e : Evidence) :
    review check_58d4255729b2_1 e = .allSupported ↔ aligned check_58d4255729b2_1 e :=
  allSupported_iff check_58d4255729b2_1 e
example : tests check_58d4255729b2_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《合肥市机动车公共停车场条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760196616e7b7744f9
原文节选
第一条（节选）　为了加强本市机动车公共停车场规划、建设和管理，改善交通环境，推动高质量发展，根据有关法律、行政法规，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_f48c7f0b6012_1 : Rule :=
  ⟨"加强本市机动车公共停车场规划、建设和管理", "改善交通环境", ["推动高质量发展"], (some "根据有关法律、行政法规"), (some "结合本市实际")⟩
theorem rule_f48c7f0b6012_1 (e : Evidence) :
    review check_f48c7f0b6012_1 e = .allSupported ↔ aligned check_f48c7f0b6012_1 e :=
  allSupported_iff check_f48c7f0b6012_1 e
example : tests check_f48c7f0b6012_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《合肥市机动车和非道路移动机械排放污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a084f8bb591004
原文节选
第一条（节选）　为了防治机动车和非道路移动机械排放污染，保护和改善大气环境，保障公众健康，推进生态文明建设，促进经济社会可持续发展，根据《中华人民共和国生态环境法典》等有关法律、行政法规，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_9fa3009e1518_1 : Rule :=
  ⟨"防治机动车和非道路移动机械排放污染", "保护和改善大气环境", ["保障公众健康", "推进生态文明建设", "促进经济社会可持续发展"], (some "根据《中华人民共和国生态环境法典》等有关法律、行政法规"), (some "结合本市实际")⟩
theorem rule_9fa3009e1518_1 (e : Evidence) :
    review check_9fa3009e1518_1 e = .allSupported ↔ aligned check_9fa3009e1518_1 e :=
  allSupported_iff check_9fa3009e1518_1 e
example : tests check_9fa3009e1518_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《合肥市水环境保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a084f8273c0ffa
原文节选
第一条（节选）　为了保护和改善水环境，促进经济社会全面、协调、可持续发展，根据《中华人民共和国生态环境法典》等法律、行政法规，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_9dc5c5065217_1 : Rule :=
  ⟨"保护和改善水环境", "促进经济社会全面、协调、可持续发展", [], (some "根据《中华人民共和国生态环境法典》等法律、行政法规"), (some "结合本市实际")⟩
theorem rule_9dc5c5065217_1 (e : Evidence) :
    review check_9dc5c5065217_1 e = .allSupported ↔ aligned check_9dc5c5065217_1 e :=
  allSupported_iff check_9dc5c5065217_1 e
example : tests check_9dc5c5065217_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《合肥市水资源管理办法》
https://flk.npc.gov.cn/detail?id=ff8080816ecb2302016ecfe7cf471553
原文节选
第一条（节选）　为了加强水资源管理，防治水害，合理开发、利用、节约和保护水资源，充分发挥水资源的社会、经济和生态环境的综合效益，适应国民经济发展和人民生活的需要，依据《中华人民共和国水法》、国务院《取水许可和水资源费征收管理条例》等法律、行政法规，结合本市实际，制定本办法。
并列立法目的与制定依据
-/
def check_c6737056e579_1 : Rule :=
  ⟨"加强水资源管理", "防治水害", ["合理开发、利用、节约和保护水资源", "充分发挥水资源的社会、经济和生态环境的综合效益", "适应国民经济发展和人民生活的需要"], (some "依据《中华人民共和国水法》、国务院《取水许可和水资源费征收管理条例》等法律、行政法规"), (some "结合本市实际")⟩
theorem rule_c6737056e579_1 (e : Evidence) :
    review check_c6737056e579_1 e = .allSupported ↔ aligned check_c6737056e579_1 e :=
  allSupported_iff check_c6737056e579_1 e
example : tests check_c6737056e579_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《合肥市河道管理条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd401761ced99bd4024
原文节选
第一条（节选）　为了加强河道管理，保障防洪安全，改善水环境、修复水生态、保护水资源，发挥河道综合效益，根据《中华人民共和国河道管理条例》和有关法律、行政法规，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_537a7c9d3a5a_1 : Rule :=
  ⟨"加强河道管理", "保障防洪安全", ["改善水环境、修复水生态、保护水资源", "发挥河道综合效益"], (some "根据《中华人民共和国河道管理条例》和有关法律、行政法规"), (some "结合本市实际")⟩
theorem rule_537a7c9d3a5a_1 (e : Evidence) :
    review check_537a7c9d3a5a_1 e = .allSupported ↔ aligned check_537a7c9d3a5a_1 e :=
  allSupported_iff check_537a7c9d3a5a_1 e
example : tests check_537a7c9d3a5a_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《合肥市消防条例》
https://flk.npc.gov.cn/detail?id=ff80818185c453880185c78a0e0306d9
原文节选
第一条（节选）　为了预防和减少火灾危害，加强应急救援工作，保护人身、财产安全，维护公共安全，根据《中华人民共和国消防法》和有关法律、行政法规，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_d236f17a97c9_1 : Rule :=
  ⟨"预防和减少火灾危害", "加强应急救援工作", ["保护人身、财产安全", "维护公共安全"], (some "根据《中华人民共和国消防法》和有关法律、行政法规"), (some "结合本市实际")⟩
theorem rule_d236f17a97c9_1 (e : Evidence) :
    review check_d236f17a97c9_1 e = .allSupported ↔ aligned check_d236f17a97c9_1 e :=
  allSupported_iff check_d236f17a97c9_1 e
example : tests check_d236f17a97c9_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《合肥市燃气管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818073c85f0180747d968d124d
原文节选
第一条（节选）　为了加强燃气管理，保障燃气供应，防止和减少燃气安全事故，保障公民生命、财产安全和公共安全，维护燃气经营企业和燃气用户的合法权益，促进燃气事业健康发展，根据《城镇燃气管理条例》和有关法律、行政法规，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_4025f028eb97_1 : Rule :=
  ⟨"加强燃气管理", "保障燃气供应", ["防止和减少燃气安全事故", "保障公民生命、财产安全和公共安全", "维护燃气经营企业和燃气用户的合法权益", "促进燃气事业健康发展"], (some "根据《城镇燃气管理条例》和有关法律、行政法规"), (some "结合本市实际")⟩
theorem rule_4025f028eb97_1 (e : Evidence) :
    review check_4025f028eb97_1 e = .allSupported ↔ aligned check_4025f028eb97_1 e :=
  allSupported_iff check_4025f028eb97_1 e
example : tests check_4025f028eb97_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《合肥市环城公园管理办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161283e4e757dca
原文节选
第一条（节选）　为加强环城公园管理，有效保护和合理利用景区资源，保护生态环境，根据国务院《风景名胜区条例》、《城市绿化条例》和有关法律、法规，结合本市实际，制定本办法。
并列立法目的与制定依据
-/
def check_f0ff3d26269a_1 : Rule :=
  ⟨"加强环城公园管理", "有效保护和合理利用景区资源", ["保护生态环境"], (some "根据国务院《风景名胜区条例》、《城市绿化条例》和有关法律、法规"), (some "结合本市实际")⟩
theorem rule_f0ff3d26269a_1 (e : Evidence) :
    review check_f0ff3d26269a_1 e = .allSupported ↔ aligned check_f0ff3d26269a_1 e :=
  allSupported_iff check_f0ff3d26269a_1 e
example : tests check_f0ff3d26269a_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《合肥市生活垃圾分类管理条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d4301754a31cacc1ad4
原文节选
第一条（节选）　为了加强生活垃圾分类管理，实现生活垃圾减量化、资源化、无害化，促进生态文明建设，根据《中华人民共和国固体废物污染环境防治法》和有关法律、行政法规，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_e29b95f24a95_1 : Rule :=
  ⟨"加强生活垃圾分类管理", "实现生活垃圾减量化、资源化、无害化", ["促进生态文明建设"], (some "根据《中华人民共和国固体废物污染环境防治法》和有关法律、行政法规"), (some "结合本市实际")⟩
theorem rule_e29b95f24a95_1 (e : Evidence) :
    review check_e29b95f24a95_1 e = .allSupported ↔ aligned check_e29b95f24a95_1 e :=
  allSupported_iff check_e29b95f24a95_1 e
example : tests check_e29b95f24a95_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《合肥市知识产权保护与促进条例》
https://flk.npc.gov.cn/detail?id=ff808181907351a50190819565032205
原文节选
第一条（节选）　为了全面加强知识产权保护，激发创新活力，促进科技和产业创新，建设具有国际影响力的综合性国家科学中心，推动新质生产力发展，根据有关法律和行政法规，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_f5d3abf38a96_1 : Rule :=
  ⟨"全面加强知识产权保护", "激发创新活力", ["促进科技和产业创新", "建设具有国际影响力的综合性国家科学中心", "推动新质生产力发展"], (some "根据有关法律和行政法规"), (some "结合本市实际")⟩
theorem rule_f5d3abf38a96_1 (e : Evidence) :
    review check_f5d3abf38a96_1 e = .allSupported ↔ aligned check_f5d3abf38a96_1 e :=
  allSupported_iff check_f5d3abf38a96_1 e
example : tests check_f5d3abf38a96_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《合肥市科学技术普及条例》
https://flk.npc.gov.cn/detail?id=ff80818188c8b06b0188dcf28f1849e4
原文节选
第一条（节选）　为了加强科学技术普及工作，深入实施全民科学素质提升行动，提高公民科学文化素质，促进合肥综合性国家科学中心建设，推动经济社会高质量发展，根据《中华人民共和国科学技术普及法》和有关法律、行政法规，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_b98b59b26b32_1 : Rule :=
  ⟨"加强科学技术普及工作", "深入实施全民科学素质提升行动", ["提高公民科学文化素质", "促进合肥综合性国家科学中心建设", "推动经济社会高质量发展"], (some "根据《中华人民共和国科学技术普及法》和有关法律、行政法规"), (some "结合本市实际")⟩
theorem rule_b98b59b26b32_1 (e : Evidence) :
    review check_b98b59b26b32_1 e = .allSupported ↔ aligned check_b98b59b26b32_1 e :=
  allSupported_iff check_b98b59b26b32_1 e
example : tests check_b98b59b26b32_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《合肥市科技创新条例》
https://flk.npc.gov.cn/detail?id=ff8081817d283644017d2b4b048703ab
原文节选
第一条（节选）　为了深入贯彻实施创新驱动发展战略，加快推进合肥综合性国家科学中心建设，全面塑造创新驱动发展新优势，根据有关法律和行政法规，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_9f4cb42d018c_1 : Rule :=
  ⟨"深入贯彻实施创新驱动发展战略", "加快推进合肥综合性国家科学中心建设", ["全面塑造创新驱动发展新优势"], (some "根据有关法律和行政法规"), (some "结合本市实际")⟩
theorem rule_9f4cb42d018c_1 (e : Evidence) :
    review check_9f4cb42d018c_1 e = .allSupported ↔ aligned check_9f4cb42d018c_1 e :=
  allSupported_iff check_9f4cb42d018c_1 e
example : tests check_9f4cb42d018c_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《合肥市统计管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816ecb2302016ecfebca2316ea
原文节选
第一条（节选）　为了加强统计工作的管理和监督，保证统计资料的真实、准确、及时和完整，依据《中华人民共和国统计法》等法律、行政法规，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_5a98621ecafb_1 : Rule :=
  ⟨"加强统计工作的管理和监督", "保证统计资料的真实、准确、及时和完整", [], (some "依据《中华人民共和国统计法》等法律、行政法规"), (some "结合本市实际")⟩
theorem rule_5a98621ecafb_1 (e : Evidence) :
    review check_5a98621ecafb_1 e = .allSupported ↔ aligned check_5a98621ecafb_1 e :=
  allSupported_iff check_5a98621ecafb_1 e
example : tests check_5a98621ecafb_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《合肥市绿色建筑发展条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281e18f65f65
原文节选
第一条（节选）　为了节约资源，保护自然环境，促进绿色建筑发展，推动生态文明建设，根据《中华人民共和国建筑法》、《中华人民共和国节约能源法》、国务院《民用建筑节能条例》等法律、行政法规，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_70211215ceab_1 : Rule :=
  ⟨"节约资源", "保护自然环境", ["促进绿色建筑发展", "推动生态文明建设"], (some "根据《中华人民共和国建筑法》、《中华人民共和国节约能源法》、国务院《民用建筑节能条例》等法律、行政法规"), (some "结合本市实际")⟩
theorem rule_70211215ceab_1 (e : Evidence) :
    review check_70211215ceab_1 e = .allSupported ↔ aligned check_70211215ceab_1 e :=
  allSupported_iff check_70211215ceab_1 e
example : tests check_70211215ceab_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《合肥市道路交通安全条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161284603bd0539
原文节选
第一条（节选）　为维护道路交通秩序，预防和减少交通事故，提高道路通行效率，根据《中华人民共和国道路交通安全法》、《中华人民共和国道路交通安全法实施条例》、《安徽省实施〈中华人民共和国道路交通安全法〉办法》等法律、法规，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_c8b59d605363_1 : Rule :=
  ⟨"维护道路交通秩序", "预防和减少交通事故", ["提高道路通行效率"], (some "根据《中华人民共和国道路交通安全法》、《中华人民共和国道路交通安全法实施条例》、《安徽省实施〈中华人民共和国道路交通安全法〉办法》等法律、法规"), (some "结合本市实际")⟩
theorem rule_c8b59d605363_1 (e : Evidence) :
    review check_c8b59d605363_1 e = .allSupported ↔ aligned check_c8b59d605363_1 e :=
  allSupported_iff check_c8b59d605363_1 e
example : tests check_c8b59d605363_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《合肥市非机动车安全管理条例》
https://flk.npc.gov.cn/detail?id=ff808181844230ec01844f848b5e305f
原文节选
第一条（节选）　为了加强非机动车管理，预防和减少交通、火灾等安全事故，保障人身、财产安全，根据《中华人民共和国道路交通安全法》和有关法律、行政法规，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_a761f4bb454d_1 : Rule :=
  ⟨"加强非机动车管理", "预防和减少交通、火灾等安全事故", ["保障人身、财产安全"], (some "根据《中华人民共和国道路交通安全法》和有关法律、行政法规"), (some "结合本市实际")⟩
theorem rule_a761f4bb454d_1 (e : Evidence) :
    review check_a761f4bb454d_1 e = .allSupported ↔ aligned check_a761f4bb454d_1 e :=
  allSupported_iff check_a761f4bb454d_1 e
example : tests check_a761f4bb454d_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《合肥市饮用水水源保护条例》
https://flk.npc.gov.cn/detail?id=ff8081817a9a330e017aa293e9742bbb
原文节选
第一条（节选）　为了加强饮用水水源保护，保护饮用水水源水质，保证饮用水安全，保障公众身体健康和生命安全，促进经济社会高质量发展，根据《中华人民共和国水污染防治法》和有关法律、行政法规的规定，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_a377b3df02c0_1 : Rule :=
  ⟨"加强饮用水水源保护", "保护饮用水水源水质", ["保证饮用水安全", "保障公众身体健康和生命安全", "促进经济社会高质量发展"], (some "根据《中华人民共和国水污染防治法》和有关法律、行政法规的规定"), (some "结合本市实际")⟩
theorem rule_a377b3df02c0_1 (e : Evidence) :
    review check_a377b3df02c0_1 e = .allSupported ↔ aligned check_a377b3df02c0_1 e :=
  allSupported_iff check_a377b3df02c0_1 e
example : tests check_a377b3df02c0_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

end LocalLaw.Supplement

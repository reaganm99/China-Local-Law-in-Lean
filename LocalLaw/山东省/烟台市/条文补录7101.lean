import LocalLaw.StatedAims

/- 第一条的立法目的按并列短语分项建模，不给目的排序或赋权。
制定依据和地方实际另列为背景。给定同一方案对各目的的影响，区分支持、冲突和证据不足。
这只是目的对照，不由此认定具体义务、效力或方案合法性。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.StatedAims

/- 《烟台市优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff8081817e008c43017e0a5f6acd25d0
原文节选
第一条（节选）　为了营造稳定、公平、透明、可预期的营商环境，推动经济社会高质量发展，根据有关法律、法规，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_8fb5e13079f6_1 : Rule :=
  ⟨"营造稳定、公平、透明、可预期的营商环境", "推动经济社会高质量发展", [], (some "根据有关法律、法规"), (some "结合本市实际")⟩
theorem rule_8fb5e13079f6_1 (e : Evidence) :
    review check_8fb5e13079f6_1 e = .allSupported ↔ aligned check_8fb5e13079f6_1 e :=
  allSupported_iff check_8fb5e13079f6_1 e
example : tests check_8fb5e13079f6_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《烟台市停车管理条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72aa4019a102fafd52d38
原文节选
第一条（节选）　为了加强停车管理，规范停车秩序，改善城市交通环境，满足人民群众合理停车需求，根据《中华人民共和国道路交通安全法》、《中华人民共和国城乡规划法》等有关法律、法规，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_1bd7a1e7e2e0_1 : Rule :=
  ⟨"加强停车管理", "规范停车秩序", ["改善城市交通环境", "满足人民群众合理停车需求"], (some "根据《中华人民共和国道路交通安全法》、《中华人民共和国城乡规划法》等有关法律、法规"), (some "结合本市实际")⟩
theorem rule_1bd7a1e7e2e0_1 (e : Evidence) :
    review check_1bd7a1e7e2e0_1 e = .allSupported ↔ aligned check_1bd7a1e7e2e0_1 e :=
  allSupported_iff check_1bd7a1e7e2e0_1 e
example : tests check_1bd7a1e7e2e0_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《烟台市养老服务条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24df58018cafb96e4f08b3
原文节选
第一条（节选）　为了积极应对人口老龄化，完善养老服务体系，满足老年人养老服务需求，促进养老服务事业健康发展，根据《中华人民共和国老年人权益保障法》《山东省老年人权益保障条例》《山东省养老服务条例》等法律、法规，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_bd1639866ec0_1 : Rule :=
  ⟨"积极应对人口老龄化", "完善养老服务体系", ["满足老年人养老服务需求", "促进养老服务事业健康发展"], (some "根据《中华人民共和国老年人权益保障法》《山东省老年人权益保障条例》《山东省养老服务条例》等法律、法规"), (some "结合本市实际")⟩
theorem rule_bd1639866ec0_1 (e : Evidence) :
    review check_bd1639866ec0_1 e = .allSupported ↔ aligned check_bd1639866ec0_1 e :=
  allSupported_iff check_bd1639866ec0_1 e
example : tests check_bd1639866ec0_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《烟台市养马岛生态环境保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a023d644825ef4
原文节选
第一条（节选）　为了保护养马岛及其周边海域的生态环境，科学合理利用海岛自然资源，根据《中华人民共和国生态环境法典》、《中华人民共和国海岛保护法》等法律、法规，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_9f80de44b6b3_1 : Rule :=
  ⟨"保护养马岛及其周边海域的生态环境", "科学合理利用海岛自然资源", [], (some "根据《中华人民共和国生态环境法典》、《中华人民共和国海岛保护法》等法律、法规"), (some "结合本市实际")⟩
theorem rule_9f80de44b6b3_1 (e : Evidence) :
    review check_9f80de44b6b3_1 e = .allSupported ↔ aligned check_9f80de44b6b3_1 e :=
  allSupported_iff check_9f80de44b6b3_1 e
example : tests check_9f80de44b6b3_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《烟台市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e793f026c3
原文节选
第一条（节选）　为了规范制定地方性法规活动，保证地方性法规质量，根据《中华人民共和国立法法》、《中华人民共和国地方各级人民代表大会和地方各级人民政府组织法》和《山东省制定和批准地方性法规条例》的有关规定，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_77fa3048e858_1 : Rule :=
  ⟨"规范制定地方性法规活动", "保证地方性法规质量", [], (some "根据《中华人民共和国立法法》、《中华人民共和国地方各级人民代表大会和地方各级人民政府组织法》和《山东省制定和批准地方性法规条例》的有关规定"), (some "结合本市实际")⟩
theorem rule_77fa3048e858_1 (e : Evidence) :
    review check_77fa3048e858_1 e = .allSupported ↔ aligned check_77fa3048e858_1 e :=
  allSupported_iff check_77fa3048e858_1 e
example : tests check_77fa3048e858_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《烟台市城市供水条例》
https://flk.npc.gov.cn/detail?id=ff8081818b6b8423018b6f72978f0e22
原文节选
第一条（节选）　为了加强城市供水管理，保障城市供水安全，根据《中华人民共和国水法》、国务院《城市供水条例》等有关法律、法规，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_331ac3496683_1 : Rule :=
  ⟨"加强城市供水管理", "保障城市供水安全", [], (some "根据《中华人民共和国水法》、国务院《城市供水条例》等有关法律、法规"), (some "结合本市实际")⟩
theorem rule_331ac3496683_1 (e : Evidence) :
    review check_331ac3496683_1 e = .allSupported ↔ aligned check_331ac3496683_1 e :=
  allSupported_iff check_331ac3496683_1 e
example : tests check_331ac3496683_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《烟台市安全生产监督管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818364d9030183ea35db2f1223
原文节选
第一条（节选）　为了加强安全生产监督管理，防止和减少生产安全事故，保障人民群众生命和财产安全，促进经济社会持续健康发展，根据《中华人民共和国安全生产法》《山东省安全生产条例》等有关法律、法规，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_a3518b1c0700_1 : Rule :=
  ⟨"加强安全生产监督管理", "防止和减少生产安全事故", ["保障人民群众生命和财产安全", "促进经济社会持续健康发展"], (some "根据《中华人民共和国安全生产法》《山东省安全生产条例》等有关法律、法规"), (some "结合本市实际")⟩
theorem rule_a3518b1c0700_1 (e : Evidence) :
    review check_a3518b1c0700_1 e = .allSupported ↔ aligned check_a3518b1c0700_1 e :=
  allSupported_iff check_a3518b1c0700_1 e
example : tests check_a3518b1c0700_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《烟台市山体保护条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c101703c4f3285530c
原文节选
第一条（节选）　为了加强山体保护，促进生态文明建设，根据《中华人民共和国环境保护法》《中华人民共和国城乡规划法》《中华人民共和国矿产资源法》《中华人民共和国森林法》等法律法规，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_7fc810291c8b_1 : Rule :=
  ⟨"加强山体保护", "促进生态文明建设", [], (some "根据《中华人民共和国环境保护法》《中华人民共和国城乡规划法》《中华人民共和国矿产资源法》《中华人民共和国森林法》等法律法规"), (some "结合本市实际")⟩
theorem rule_7fc810291c8b_1 (e : Evidence) :
    review check_7fc810291c8b_1 e = .allSupported ↔ aligned check_7fc810291c8b_1 e :=
  allSupported_iff check_7fc810291c8b_1 e
example : tests check_7fc810291c8b_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《烟台市房屋使用安全管理条例》
https://flk.npc.gov.cn/detail?id=ff808181862eda2a01863534b74f26a5
原文节选
第一条（节选）　为了加强房屋使用安全管理，保障公民、法人和其他组织人身、财产安全，维护公共安全，根据《中华人民共和国民法典》《中华人民共和国建筑法》等有关法律、法规，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_07aa9b60418a_1 : Rule :=
  ⟨"加强房屋使用安全管理", "保障公民、法人和其他组织人身、财产安全", ["维护公共安全"], (some "根据《中华人民共和国民法典》《中华人民共和国建筑法》等有关法律、法规"), (some "结合本市实际")⟩
theorem rule_07aa9b60418a_1 (e : Evidence) :
    review check_07aa9b60418a_1 e = .allSupported ↔ aligned check_07aa9b60418a_1 e :=
  allSupported_iff check_07aa9b60418a_1 e
example : tests check_07aa9b60418a_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《烟台市数字经济促进条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0193f7b5454e5edf
原文节选
第一条（节选）　为了促进数字经济高质量发展，加快数字技术与实体经济深度融合，推进数字产业化和产业数字化，提升数字化治理水平，建设数字经济强市，根据相关法律、法规，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_2e22afbcfe0a_1 : Rule :=
  ⟨"促进数字经济高质量发展", "加快数字技术与实体经济深度融合", ["推进数字产业化和产业数字化", "提升数字化治理水平", "建设数字经济强市"], (some "根据相关法律、法规"), (some "结合本市实际")⟩
theorem rule_2e22afbcfe0a_1 (e : Evidence) :
    review check_2e22afbcfe0a_1 e = .allSupported ↔ aligned check_2e22afbcfe0a_1 e :=
  allSupported_iff check_2e22afbcfe0a_1 e
example : tests check_2e22afbcfe0a_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《烟台市民营经济促进条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c1017075bb7c147be0
原文节选
第一条（节选）　为了优化民营经济发展环境，保障民营经济组织公平参与市场竞争，维护民营经济组织合法权益，促进民营经济健康发展，根据有关法律、法规，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_e5b0635233d0_1 : Rule :=
  ⟨"优化民营经济发展环境", "保障民营经济组织公平参与市场竞争", ["维护民营经济组织合法权益", "促进民营经济健康发展"], (some "根据有关法律、法规"), (some "结合本市实际")⟩
theorem rule_e5b0635233d0_1 (e : Evidence) :
    review check_e5b0635233d0_1 e = .allSupported ↔ aligned check_e5b0635233d0_1 e :=
  allSupported_iff check_e5b0635233d0_1 e
example : tests check_e5b0635233d0_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《烟台市海上交通安全条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd63e019b356fe1980955
原文节选
第一条（节选）　为了加强海上交通安全管理，维护海上交通秩序，保障生命财产安全，促进经济社会可持续发展，根据《中华人民共和国海上交通安全法》等法律、法规，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_f8f28f0c95a6_1 : Rule :=
  ⟨"加强海上交通安全管理", "维护海上交通秩序", ["保障生命财产安全", "促进经济社会可持续发展"], (some "根据《中华人民共和国海上交通安全法》等法律、法规"), (some "结合本市实际")⟩
theorem rule_f8f28f0c95a6_1 (e : Evidence) :
    review check_f8f28f0c95a6_1 e = .allSupported ↔ aligned check_f8f28f0c95a6_1 e :=
  allSupported_iff check_f8f28f0c95a6_1 e
example : tests check_f8f28f0c95a6_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《烟台市海岸带保护条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c101703c5ac0a85339
原文节选
第一条（节选）　为了保护和改善海岸带环境，维护生态平衡，根据《中华人民共和国环境保护法》《中华人民共和国海洋环境保护法》《中华人民共和国海域使用管理法》等法律法规，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_3b89890049c7_1 : Rule :=
  ⟨"保护和改善海岸带环境", "维护生态平衡", [], (some "根据《中华人民共和国环境保护法》《中华人民共和国海洋环境保护法》《中华人民共和国海域使用管理法》等法律法规"), (some "结合本市实际")⟩
theorem rule_3b89890049c7_1 (e : Evidence) :
    review check_3b89890049c7_1 e = .allSupported ↔ aligned check_3b89890049c7_1 e :=
  allSupported_iff check_3b89890049c7_1 e
example : tests check_3b89890049c7_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《烟台市海洋牧场管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817f214a63017f24df89a81fe8
原文节选
第一条（节选）　为了规范海洋牧场管理，保护海洋生态环境，推动海洋经济高质量发展，根据《中华人民共和国渔业法》《中华人民共和国海洋环境保护法》《中华人民共和国海上交通安全法》等相关法律法规，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_2775d25e9fc9_1 : Rule :=
  ⟨"规范海洋牧场管理", "保护海洋生态环境", ["推动海洋经济高质量发展"], (some "根据《中华人民共和国渔业法》《中华人民共和国海洋环境保护法》《中华人民共和国海上交通安全法》等相关法律法规"), (some "结合本市实际")⟩
theorem rule_2775d25e9fc9_1 (e : Evidence) :
    review check_2775d25e9fc9_1 e = .allSupported ↔ aligned check_2775d25e9fc9_1 e :=
  allSupported_iff check_2775d25e9fc9_1 e
example : tests check_2775d25e9fc9_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《烟台市海洋生态环境保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a023d3ff8b5eea
原文节选
第一条（节选）　为了保护和改善海洋生态环境，保护海洋资源，防治污染损害，维护生态平衡，保障海洋生态安全，推进生态文明建设，根据《中华人民共和国生态环境法典》等法律、法规，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_e4c982dcb40d_1 : Rule :=
  ⟨"保护和改善海洋生态环境", "保护海洋资源", ["防治污染损害", "维护生态平衡", "保障海洋生态安全", "推进生态文明建设"], (some "根据《中华人民共和国生态环境法典》等法律、法规"), (some "结合本市实际")⟩
theorem rule_e4c982dcb40d_1 (e : Evidence) :
    review check_e4c982dcb40d_1 e = .allSupported ↔ aligned check_e4c982dcb40d_1 e :=
  allSupported_iff check_e4c982dcb40d_1 e
example : tests check_e4c982dcb40d_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《烟台市科技创新促进条例》
https://flk.npc.gov.cn/detail?id=ff80818198a7ecd40198f58517892869
原文节选
第一条（节选）　为了深入实施创新驱动发展战略，培育发展新质生产力，推动科技创新和产业创新深度融合，促进绿色低碳高质量发展，推进新时代高水平科技强市建设，根据《中华人民共和国科学技术进步法》、《山东省科学技术进步条例》等有关法律、法规，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_fe5095ff7cc8_1 : Rule :=
  ⟨"深入实施创新驱动发展战略", "培育发展新质生产力", ["推动科技创新和产业创新深度融合", "促进绿色低碳高质量发展", "推进新时代高水平科技强市建设"], (some "根据《中华人民共和国科学技术进步法》、《山东省科学技术进步条例》等有关法律、法规"), (some "结合本市实际")⟩
theorem rule_fe5095ff7cc8_1 (e : Evidence) :
    review check_fe5095ff7cc8_1 e = .allSupported ↔ aligned check_fe5095ff7cc8_1 e :=
  allSupported_iff check_fe5095ff7cc8_1 e
example : tests check_fe5095ff7cc8_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《烟台市节约用水条例》
https://flk.npc.gov.cn/detail?id=ff808181927f09310193f7b154b752a3
原文节选
第一条（节选）　为了促进全社会节约用水，加强水资源节约集约利用，推动生态文明建设和经济社会高质量发展，根据《中华人民共和国水法》、《节约用水条例》、《山东省节约用水条例》等法律、法规，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_6401d47f0ce9_1 : Rule :=
  ⟨"促进全社会节约用水", "加强水资源节约集约利用", ["推动生态文明建设和经济社会高质量发展"], (some "根据《中华人民共和国水法》、《节约用水条例》、《山东省节约用水条例》等法律、法规"), (some "结合本市实际")⟩
theorem rule_6401d47f0ce9_1 (e : Evidence) :
    review check_6401d47f0ce9_1 e = .allSupported ↔ aligned check_6401d47f0ce9_1 e :=
  allSupported_iff check_6401d47f0ce9_1 e
example : tests check_6401d47f0ce9_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《烟台市芝罘岛生态环境保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a023d7c924681e
原文节选
第一条（节选）　为了保护芝罘岛及其周边海域的生态环境，科学合理利用岛上自然资源，根据《中华人民共和国生态环境法典》等法律、法规，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_80597f13aeed_1 : Rule :=
  ⟨"保护芝罘岛及其周边海域的生态环境", "科学合理利用岛上自然资源", [], (some "根据《中华人民共和国生态环境法典》等法律、法规"), (some "结合本市实际")⟩
theorem rule_80597f13aeed_1 (e : Evidence) :
    review check_80597f13aeed_1 e = .allSupported ↔ aligned check_80597f13aeed_1 e :=
  allSupported_iff check_80597f13aeed_1 e
example : tests check_80597f13aeed_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《烟台市饮用水水源保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a023d7058c5ef6
原文节选
第一条（节选）　为了加强饮用水水源保护，改善饮用水水源质量，保障饮用水安全，根据《中华人民共和国生态环境法典》、《中华人民共和国水法》等有关法律、法规，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_d9ce413369ea_1 : Rule :=
  ⟨"加强饮用水水源保护", "改善饮用水水源质量", ["保障饮用水安全"], (some "根据《中华人民共和国生态环境法典》、《中华人民共和国水法》等有关法律、法规"), (some "结合本市实际")⟩
theorem rule_d9ce413369ea_1 (e : Evidence) :
    review check_d9ce413369ea_1 e = .allSupported ↔ aligned check_d9ce413369ea_1 e :=
  allSupported_iff check_d9ce413369ea_1 e
example : tests check_d9ce413369ea_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《烟台葡萄酒产区保护条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d430176b7fe16a84b5b
原文节选
第一条（节选）　为了加强烟台葡萄酒产区保护，保障烟台葡萄酒质量和品牌信誉，促进烟台葡萄酒产业健康有序发展，根据有关法律、法规，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_20a4169b798d_1 : Rule :=
  ⟨"加强烟台葡萄酒产区保护", "保障烟台葡萄酒质量和品牌信誉", ["促进烟台葡萄酒产业健康有序发展"], (some "根据有关法律、法规"), (some "结合本市实际")⟩
theorem rule_20a4169b798d_1 (e : Evidence) :
    review check_20a4169b798d_1 e = .allSupported ↔ aligned check_20a4169b798d_1 e :=
  allSupported_iff check_20a4169b798d_1 e
example : tests check_20a4169b798d_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

end LocalLaw.Supplement

import LocalLaw.StatedAims

/- 第一条的立法目的按并列短语分项建模，不给目的排序或赋权。
制定依据和地方实际另列为背景。给定同一方案对各目的的影响，区分支持、冲突和证据不足。
这只是目的对照，不由此认定具体义务、效力或方案合法性。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.StatedAims

/- 《本溪市中小企业促进条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127ee16512dde
原文节选
第一条（节选）　为了改善中小企业经营环境，促进中小企业快速健康发展，根据《中华人民共和国中小企业促进法》《辽宁省促进中小企业发展条例》等法律、法规，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_3f46e00aabba_1 : Rule :=
  ⟨"改善中小企业经营环境", "促进中小企业快速健康发展", [], (some "根据《中华人民共和国中小企业促进法》《辽宁省促进中小企业发展条例》等法律、法规"), (some "结合本市实际")⟩
theorem rule_3f46e00aabba_1 (e : Evidence) :
    review check_3f46e00aabba_1 e = .allSupported ↔ aligned check_3f46e00aabba_1 e :=
  allSupported_iff check_3f46e00aabba_1 e
example : tests check_3f46e00aabba_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《本溪市制定地方性法规程序规定》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612801648d42de
原文节选
第一条（节选）　为了规范地方立法活动，健全立法程序，提高立法质量，根据《中华人民共和国地方各级人民代表大会和地方各级人民政府组织法》《中华人民共和国立法法》的规定，结合本市实际，制定本规定。
并列立法目的与制定依据
-/
def check_d80fd827f5dc_1 : Rule :=
  ⟨"规范地方立法活动", "健全立法程序", ["提高立法质量"], (some "根据《中华人民共和国地方各级人民代表大会和地方各级人民政府组织法》《中华人民共和国立法法》的规定"), (some "结合本市实际")⟩
theorem rule_d80fd827f5dc_1 (e : Evidence) :
    review check_d80fd827f5dc_1 e = .allSupported ↔ aligned check_d80fd827f5dc_1 e :=
  allSupported_iff check_d80fd827f5dc_1 e
example : tests check_d80fd827f5dc_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《本溪市城市供水用水条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127fdb0883ebc
原文节选
第一条（节选）　为了加强城市供水管理，保障城市生活、生产用水和其他各项建设用水，根据国家有关法律、法规的规定，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_2e50890532d3_1 : Rule :=
  ⟨"加强城市供水管理", "保障城市生活、生产用水和其他各项建设用水", [], (some "根据国家有关法律、法规的规定"), (some "结合本市实际")⟩
theorem rule_2e50890532d3_1 (e : Evidence) :
    review check_2e50890532d3_1 e = .allSupported ↔ aligned check_2e50890532d3_1 e :=
  allSupported_iff check_2e50890532d3_1 e
example : tests check_2e50890532d3_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《本溪市城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff80818188321ae101886fce57eb1946
原文节选
第一条（节选）　为加强城市市容和环境卫生管理，创造整洁、优美、文明的城市环境，根据有关法律、法规，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_706c2240a204_1 : Rule :=
  ⟨"加强城市市容和环境卫生管理", "创造整洁、优美、文明的城市环境", [], (some "根据有关法律、法规"), (some "结合本市实际")⟩
theorem rule_706c2240a204_1 (e : Evidence) :
    review check_706c2240a204_1 e = .allSupported ↔ aligned check_706c2240a204_1 e :=
  allSupported_iff check_706c2240a204_1 e
example : tests check_706c2240a204_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《本溪市城市房产管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161285b56ea1aac
原文节选
第一条（节选）　为了加强城市房产管理，维护房产市场秩序，保障房产权利人的合法权益，促进房产行业健康发展，依据《中华人民共和国物权法》《中华人民共和国城市房地产管理法》及有关法律、法规，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_20d1ccc376ad_1 : Rule :=
  ⟨"加强城市房产管理", "维护房产市场秩序", ["保障房产权利人的合法权益", "促进房产行业健康发展"], (some "依据《中华人民共和国物权法》《中华人民共和国城市房地产管理法》及有关法律、法规"), (some "结合本市实际")⟩
theorem rule_20d1ccc376ad_1 (e : Evidence) :
    review check_20d1ccc376ad_1 e = .allSupported ↔ aligned check_20d1ccc376ad_1 e :=
  allSupported_iff check_20d1ccc376ad_1 e
example : tests check_20d1ccc376ad_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《本溪市城市房屋室内装饰装修管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280328ba44d1
原文节选
第一条（节选）　为了加强城市房屋室内装饰装修活动管理，规范装饰装修市场秩序，保障装饰装修的工程质量和公共安全，维护装饰装修活动当事人的合法权益，根据《中华人民共和国建筑法》《建筑工程质量管理条例》等法律、法规，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_41179af19f2f_1 : Rule :=
  ⟨"加强城市房屋室内装饰装修活动管理", "规范装饰装修市场秩序", ["保障装饰装修的工程质量和公共安全", "维护装饰装修活动当事人的合法权益"], (some "根据《中华人民共和国建筑法》《建筑工程质量管理条例》等法律、法规"), (some "结合本市实际")⟩
theorem rule_41179af19f2f_1 (e : Evidence) :
    review check_41179af19f2f_1 e = .allSupported ↔ aligned check_41179af19f2f_1 e :=
  allSupported_iff check_41179af19f2f_1 e
example : tests check_41179af19f2f_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《本溪市城市机动车停放管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e2da2821d1
原文节选
第一条（节选）　为了规范机动车停车场建设，维护机动车停放秩序，保障城市交通协调发展，依据国家和省有关法律、法规的规定，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_e342a16ff523_1 : Rule :=
  ⟨"规范机动车停车场建设", "维护机动车停放秩序", ["保障城市交通协调发展"], (some "依据国家和省有关法律、法规的规定"), (some "结合本市实际")⟩
theorem rule_e342a16ff523_1 (e : Evidence) :
    review check_e342a16ff523_1 e = .allSupported ↔ aligned check_e342a16ff523_1 e :=
  allSupported_iff check_e342a16ff523_1 e
example : tests check_e342a16ff523_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《本溪市城市绿化管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96a292396016b22753b421a0b
原文节选
第一条（节选）　为了加强城市绿化建设和管理，保护和改善生态环境，根据《城市绿化条例》和《辽宁省城镇绿化条例》及有关法律法规，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_ccc165c7283c_1 : Rule :=
  ⟨"加强城市绿化建设和管理", "保护和改善生态环境", [], (some "根据《城市绿化条例》和《辽宁省城镇绿化条例》及有关法律法规"), (some "结合本市实际")⟩
theorem rule_ccc165c7283c_1 (e : Evidence) :
    review check_ccc165c7283c_1 e = .allSupported ↔ aligned check_ccc165c7283c_1 e :=
  allSupported_iff check_ccc165c7283c_1 e
example : tests check_ccc165c7283c_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《本溪市太子河景区管理条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd40175975d94e76172
原文节选
第一条（节选）　为了加强太子河景区管理，建设生态园林宜居城市，根据有关法律、法规，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_a96037fe70b4_1 : Rule :=
  ⟨"加强太子河景区管理", "建设生态园林宜居城市", [], (some "根据有关法律、法规"), (some "结合本市实际")⟩
theorem rule_a96037fe70b4_1 (e : Evidence) :
    review check_a96037fe70b4_1 e = .allSupported ↔ aligned check_a96037fe70b4_1 e :=
  allSupported_iff check_a96037fe70b4_1 e
example : tests check_a96037fe70b4_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《本溪市安全生产条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01933e1a0b8b2b69
原文节选
第一条（节选）　为了加强安全生产工作，防止和减少生产安全事故，保障人民群众生命和财产安全，促进经济社会高质量发展，根据《中华人民共和国安全生产法》《辽宁省安全生产条例》等法律法规，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_65ffe5cd980a_1 : Rule :=
  ⟨"加强安全生产工作", "防止和减少生产安全事故", ["保障人民群众生命和财产安全", "促进经济社会高质量发展"], (some "根据《中华人民共和国安全生产法》《辽宁省安全生产条例》等法律法规"), (some "结合本市实际")⟩
theorem rule_65ffe5cd980a_1 (e : Evidence) :
    review check_65ffe5cd980a_1 e = .allSupported ↔ aligned check_65ffe5cd980a_1 e :=
  allSupported_iff check_65ffe5cd980a_1 e
example : tests check_65ffe5cd980a_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《本溪市就业促进条例》
https://flk.npc.gov.cn/detail?id=ff8080816f65c379016f7a07e772240e
原文节选
第一条（节选）　为了促进就业，实现经济发展与扩大就业相协调，促进社会和谐稳定，根据《中华人民共和国就业促进法》等法律、法规，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_95bc22e31300_1 : Rule :=
  ⟨"促进就业", "实现经济发展与扩大就业相协调", ["促进社会和谐稳定"], (some "根据《中华人民共和国就业促进法》等法律、法规"), (some "结合本市实际")⟩
theorem rule_95bc22e31300_1 (e : Evidence) :
    review check_95bc22e31300_1 e = .allSupported ↔ aligned check_95bc22e31300_1 e :=
  allSupported_iff check_95bc22e31300_1 e
example : tests check_95bc22e31300_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《本溪市市政设施管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280319db44c0
原文节选
第一条（节选）　为了加强市政设施管理，充分发挥市政设施保障城市生产生活需要的基础功能，促进经济和社会的发展，根据有关法律、法规的规定，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_e302e78354fc_1 : Rule :=
  ⟨"加强市政设施管理", "充分发挥市政设施保障城市生产生活需要的基础功能", ["促进经济和社会的发展"], (some "根据有关法律、法规的规定"), (some "结合本市实际")⟩
theorem rule_e302e78354fc_1 (e : Evidence) :
    review check_e302e78354fc_1 e = .allSupported ↔ aligned check_e302e78354fc_1 e :=
  allSupported_iff check_e302e78354fc_1 e
example : tests check_e302e78354fc_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《本溪市殡葬管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127fb2eab3c1d
原文节选
第一条（节选）　为了加强殡葬管理，深化殡葬改革，促进社会主义精神文明建设，根据国务院《殡葬管理条例》，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_8e4aec44149c_1 : Rule :=
  ⟨"加强殡葬管理", "深化殡葬改革", ["促进社会主义精神文明建设"], (some "根据国务院《殡葬管理条例》"), (some "结合本市实际")⟩
theorem rule_8e4aec44149c_1 (e : Evidence) :
    review check_8e4aec44149c_1 e = .allSupported ↔ aligned check_8e4aec44149c_1 e :=
  allSupported_iff check_8e4aec44149c_1 e
example : tests check_8e4aec44149c_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《本溪市气象灾害防御条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c10170ecd2ae2c4b38
原文节选
第一条（节选）　为了防御气象灾害，保障人民生命和财产安全，促进社会经济发展，根据《中华人民共和国气象法》、《气象灾害防御条例》、《辽宁省气象灾害防御条例》等有关法律法规，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_85c3ef75d930_1 : Rule :=
  ⟨"防御气象灾害", "保障人民生命和财产安全", ["促进社会经济发展"], (some "根据《中华人民共和国气象法》、《气象灾害防御条例》、《辽宁省气象灾害防御条例》等有关法律法规"), (some "结合本市实际")⟩
theorem rule_85c3ef75d930_1 (e : Evidence) :
    review check_85c3ef75d930_1 e = .allSupported ↔ aligned check_85c3ef75d930_1 e :=
  allSupported_iff check_85c3ef75d930_1 e
example : tests check_85c3ef75d930_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《本溪市水利工程管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b493019e4d7f1b7011cd
原文节选
第一条（节选）　为了加强水利工程管理，保障水利工程安全运行，发挥水利工程效益，促进生态文明建设，根据《中华人民共和国水法》《辽宁省水利工程管理条例》等有关法律法规，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_7c9f19a6f197_1 : Rule :=
  ⟨"加强水利工程管理", "保障水利工程安全运行", ["发挥水利工程效益", "促进生态文明建设"], (some "根据《中华人民共和国水法》《辽宁省水利工程管理条例》等有关法律法规"), (some "结合本市实际")⟩
theorem rule_7c9f19a6f197_1 (e : Evidence) :
    review check_7c9f19a6f197_1 e = .allSupported ↔ aligned check_7c9f19a6f197_1 e :=
  allSupported_iff check_7c9f19a6f197_1 e
example : tests check_7c9f19a6f197_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《本溪市水污染防治条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128023f6143d8
原文节选
第一条（节选）　为了防治水污染，保护和改善水环境，保障生产和生活用水安全，促进经济社会和生态环境全面协调可持续发展，根据《中华人民共和国水污染防治法》等法律、法规规定，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_cc71a3922a2c_1 : Rule :=
  ⟨"防治水污染", "保护和改善水环境", ["保障生产和生活用水安全", "促进经济社会和生态环境全面协调可持续发展"], (some "根据《中华人民共和国水污染防治法》等法律、法规规定"), (some "结合本市实际")⟩
theorem rule_cc71a3922a2c_1 (e : Evidence) :
    review check_cc71a3922a2c_1 e = .allSupported ↔ aligned check_cc71a3922a2c_1 e :=
  allSupported_iff check_cc71a3922a2c_1 e
example : tests check_cc71a3922a2c_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《本溪市法治宣传教育条例》
https://flk.npc.gov.cn/detail?id=ff8081818f958fb8018fa5a2111c6d80
原文节选
第一条（节选）　为了加强法治宣传教育，弘扬社会主义法治精神，增强全民法治观念，提升社会治理法治化水平，建设社会主义法治文化，全面推进法治本溪建设，根据有关法律法规，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_8e2d0f0f9375_1 : Rule :=
  ⟨"加强法治宣传教育", "弘扬社会主义法治精神", ["增强全民法治观念", "提升社会治理法治化水平", "建设社会主义法治文化", "全面推进法治本溪建设"], (some "根据有关法律法规"), (some "结合本市实际")⟩
theorem rule_8e2d0f0f9375_1 (e : Evidence) :
    review check_8e2d0f0f9375_1 e = .allSupported ↔ aligned check_8e2d0f0f9375_1 e :=
  allSupported_iff check_8e2d0f0f9375_1 e
example : tests check_8e2d0f0f9375_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《本溪市物业管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612859090b1868
原文节选
第一条（节选）　为了规范物业管理活动，维护业主、物业使用人、物业服务企业及其他管理人的合法权益，营造良好的生活和工作环境，根据《中华人民共和国物权法》、《物业管理条例》和《辽宁省物业管理条例》等法律、法规，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_aebbb4524b01_1 : Rule :=
  ⟨"规范物业管理活动", "维护业主、物业使用人、物业服务企业及其他管理人的合法权益", ["营造良好的生活和工作环境"], (some "根据《中华人民共和国物权法》、《物业管理条例》和《辽宁省物业管理条例》等法律、法规"), (some "结合本市实际")⟩
theorem rule_aebbb4524b01_1 (e : Evidence) :
    review check_aebbb4524b01_1 e = .allSupported ↔ aligned check_aebbb4524b01_1 e :=
  allSupported_iff check_aebbb4524b01_1 e
example : tests check_aebbb4524b01_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《本溪市生态立市条例》
https://flk.npc.gov.cn/detail?id=ff80808171ba0ccc0171c8d9b7590e07
原文节选
第一条（节选）　为全面贯彻习近平生态文明思想，发挥本溪良好生态对地方经济发展的支撑作用，实现绿色发展、高质量发展，根据相关法律法规，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_bc8565d3c73d_1 : Rule :=
  ⟨"全面贯彻习近平生态文明思想", "发挥本溪良好生态对地方经济发展的支撑作用", ["实现绿色发展、高质量发展"], (some "根据相关法律法规"), (some "结合本市实际")⟩
theorem rule_bc8565d3c73d_1 (e : Evidence) :
    review check_bc8565d3c73d_1 e = .allSupported ↔ aligned check_bc8565d3c73d_1 e :=
  allSupported_iff check_bc8565d3c73d_1 e
example : tests check_bc8565d3c73d_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《本溪市生活垃圾分类管理条例》
https://flk.npc.gov.cn/detail?id=ff80818180e0a6130181145476af196a
原文节选
第一条（节选）　为了加强生活垃圾分类管理，促进生态文明建设，根据《中华人民共和国固体废物污染环境防治法》和《城市市容和环境卫生管理条例》等法律法规，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_b347e2929cd9_1 : Rule :=
  ⟨"加强生活垃圾分类管理", "促进生态文明建设", [], (some "根据《中华人民共和国固体废物污染环境防治法》和《城市市容和环境卫生管理条例》等法律法规"), (some "结合本市实际")⟩
theorem rule_b347e2929cd9_1 (e : Evidence) :
    review check_b347e2929cd9_1 e = .allSupported ↔ aligned check_b347e2929cd9_1 e :=
  allSupported_iff check_b347e2929cd9_1 e
example : tests check_b347e2929cd9_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《本溪市电力设施保护条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d4301759756dc0e67a8
原文节选
第一条（节选）　为加强电力设施保护，维护用电秩序，保障电力生产安全运行，根据《中华人民共和国电力法》《辽宁省电力设施保护条例》及有关法律、法规，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_fd4160b97f50_1 : Rule :=
  ⟨"加强电力设施保护", "维护用电秩序", ["保障电力生产安全运行"], (some "根据《中华人民共和国电力法》《辽宁省电力设施保护条例》及有关法律、法规"), (some "结合本市实际")⟩
theorem rule_fd4160b97f50_1 (e : Evidence) :
    review check_fd4160b97f50_1 e = .allSupported ↔ aligned check_fd4160b97f50_1 e :=
  allSupported_iff check_fd4160b97f50_1 e
example : tests check_fd4160b97f50_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《本溪市科学技术进步条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ec0682c757b55
原文节选
第一条（节选）　为推动我市科学技术进步，发挥科学技术第一生产力的作用，促进国民经济和社会事业的发展，根据《中华人民共和国科学技术进步法》和《辽宁省实施〈中华人民共和国科学技术进步法〉办法》及有关法律、法规，结合实际，制定本条例。
并列立法目的与制定依据
-/
def check_01507dc4aa16_1 : Rule :=
  ⟨"推动我市科学技术进步", "发挥科学技术第一生产力的作用", ["促进国民经济和社会事业的发展"], (some "根据《中华人民共和国科学技术进步法》和《辽宁省实施〈中华人民共和国科学技术进步法〉办法》及有关法律、法规"), (some "结合实际")⟩
theorem rule_01507dc4aa16_1 (e : Evidence) :
    review check_01507dc4aa16_1 e = .allSupported ↔ aligned check_01507dc4aa16_1 e :=
  allSupported_iff check_01507dc4aa16_1 e
example : tests check_01507dc4aa16_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《本溪市观音阁水库饮用水水源保护条例》
https://flk.npc.gov.cn/detail?id=ff808081729d1acb0172a0f5c2600205
原文节选
第一条（节选）　为了加强观音阁水库饮用水水源保护，保障饮用水安全，维护公众健康，推进生态文明建设，促进经济社会可持续发展，根据《中华人民共和国水污染防治法》、《中华人民共和国水法》和《辽宁省水污染防治条例》、《辽宁省东水济辽工程管理条例》等法律、法规，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_ddc9b75de941_1 : Rule :=
  ⟨"加强观音阁水库饮用水水源保护", "保障饮用水安全", ["维护公众健康", "推进生态文明建设", "促进经济社会可持续发展"], (some "根据《中华人民共和国水污染防治法》、《中华人民共和国水法》和《辽宁省水污染防治条例》、《辽宁省东水济辽工程管理条例》等法律、法规"), (some "结合本市实际")⟩
theorem rule_ddc9b75de941_1 (e : Evidence) :
    review check_ddc9b75de941_1 e = .allSupported ↔ aligned check_ddc9b75de941_1 e :=
  allSupported_iff check_ddc9b75de941_1 e
example : tests check_ddc9b75de941_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《本溪市非税收入管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ec04f56bf76d2
原文节选
第一条（节选）　为加强非税收入管理，规范财政收入分配秩序，增强政府调控和公共服务能力，根据有关法律、法规，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_2626df5d829c_1 : Rule :=
  ⟨"加强非税收入管理", "规范财政收入分配秩序", ["增强政府调控和公共服务能力"], (some "根据有关法律、法规"), (some "结合本市实际")⟩
theorem rule_2626df5d829c_1 (e : Evidence) :
    review check_2626df5d829c_1 e = .allSupported ↔ aligned check_2626df5d829c_1 e :=
  allSupported_iff check_2626df5d829c_1 e
example : tests check_2626df5d829c_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《本溪环城国家森林公园管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161285fa19d1ecf
原文节选
第一条（节选）　为了加强本溪环城国家森林公园的建设、保护和管理，改善城市生态环境，依据《中华人民共和国森林法》和有关法律、法规的规定，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_98ce71ba8d75_1 : Rule :=
  ⟨"加强本溪环城国家森林公园的建设、保护和管理", "改善城市生态环境", [], (some "依据《中华人民共和国森林法》和有关法律、法规的规定"), (some "结合本市实际")⟩
theorem rule_98ce71ba8d75_1 (e : Evidence) :
    review check_98ce71ba8d75_1 e = .allSupported ↔ aligned check_98ce71ba8d75_1 e :=
  allSupported_iff check_98ce71ba8d75_1 e
example : tests check_98ce71ba8d75_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

end LocalLaw.Supplement

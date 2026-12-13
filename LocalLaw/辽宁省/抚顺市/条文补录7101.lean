import LocalLaw.StatedAims

/- 第一条的立法目的按并列短语分项建模，不给目的排序或赋权。
制定依据和地方实际另列为背景。给定同一方案对各目的的影响，区分支持、冲突和证据不足。
这只是目的对照，不由此认定具体义务、效力或方案合法性。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.StatedAims

/- 《抚顺市促进旅游产业发展条例》
https://flk.npc.gov.cn/detail?id=ff80808174681d4a01747be4430e142c
原文节选
第一条（节选）　为促进旅游产业的发展，有效保护、合理开发利用旅游资源，规范旅游市场秩序，保障旅游者和旅游经营者的合法权益，根据有关法律、法规，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_81282ad65c31_1 : Rule :=
  ⟨"促进旅游产业的发展", "有效保护、合理开发利用旅游资源", ["规范旅游市场秩序", "保障旅游者和旅游经营者的合法权益"], (some "根据有关法律、法规"), (some "结合本市实际")⟩
theorem rule_81282ad65c31_1 (e : Evidence) :
    review check_81282ad65c31_1 e = .allSupported ↔ aligned check_81282ad65c31_1 e :=
  allSupported_iff check_81282ad65c31_1 e
example : tests check_81282ad65c31_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《抚顺市促进民营经济发展条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c101710f5488430ff9
原文节选
第一条（节选）　为保护民营经济组织合法权益，严格依法保护民营经济组织经营者的人身安全和财产安全，促进民营经济健康、可持续和创新发展，优化民营经济发展环境，根据有关法律、法规，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_80aaaaa7d9dc_1 : Rule :=
  ⟨"保护民营经济组织合法权益", "严格依法保护民营经济组织经营者的人身安全和财产安全", ["促进民营经济健康、可持续和创新发展", "优化民营经济发展环境"], (some "根据有关法律、法规"), (some "结合本市实际")⟩
theorem rule_80aaaaa7d9dc_1 (e : Evidence) :
    review check_80aaaaa7d9dc_1 e = .allSupported ↔ aligned check_80aaaaa7d9dc_1 e :=
  allSupported_iff check_80aaaaa7d9dc_1 e
example : tests check_80aaaaa7d9dc_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《抚顺市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb681ce128016884039c5e1b1a
原文节选
第一条（节选）　为了规范地方立法活动，健全地方立法制度，提高地方性法规质量，发挥立法的引领和推动作用，根据《中华人民共和国地方各级人民代表大会和地方各级人民政府组织法》《中华人民共和国立法法》以及《辽宁省人民代表大会及其常务委员会立法条例》，结合本市实际情况，制定本条例。
并列立法目的与制定依据
-/
def check_b5313527971d_1 : Rule :=
  ⟨"规范地方立法活动", "健全地方立法制度", ["提高地方性法规质量", "发挥立法的引领和推动作用"], (some "根据《中华人民共和国地方各级人民代表大会和地方各级人民政府组织法》《中华人民共和国立法法》以及《辽宁省人民代表大会及其常务委员会立法条例》"), (some "结合本市实际情况")⟩
theorem rule_b5313527971d_1 (e : Evidence) :
    review check_b5313527971d_1 e = .allSupported ↔ aligned check_b5313527971d_1 e :=
  allSupported_iff check_b5313527971d_1 e
example : tests check_b5313527971d_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《抚顺市噪声污染防治条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b019469d156f16d6e
原文节选
第一条（节选）　为了防治噪声污染，保障公众健康，保护和改善生活环境，维护社会和谐，推进生态文明建设，促进经济社会高质量发展，根据《中华人民共和国噪声污染防治法》《辽宁省环境保护条例》等法律、法规，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_eddb072bf372_1 : Rule :=
  ⟨"防治噪声污染", "保障公众健康", ["保护和改善生活环境", "维护社会和谐", "推进生态文明建设", "促进经济社会高质量发展"], (some "根据《中华人民共和国噪声污染防治法》《辽宁省环境保护条例》等法律、法规"), (some "结合本市实际")⟩
theorem rule_eddb072bf372_1 (e : Evidence) :
    review check_eddb072bf372_1 e = .allSupported ↔ aligned check_eddb072bf372_1 e :=
  allSupported_iff check_eddb072bf372_1 e
example : tests check_eddb072bf372_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《抚顺市地方铁路管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128617aec2097
原文节选
第一条（节选）　为加强地方铁路管理，发展地方铁路事业，促进地方经济发展，根据《中华人民共和国铁路法》《铁路安全管理条例》等法律、法规，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_970e82d344b8_1 : Rule :=
  ⟨"加强地方铁路管理", "发展地方铁路事业", ["促进地方经济发展"], (some "根据《中华人民共和国铁路法》《铁路安全管理条例》等法律、法规"), (some "结合本市实际")⟩
theorem rule_970e82d344b8_1 (e : Evidence) :
    review check_970e82d344b8_1 e = .allSupported ↔ aligned check_970e82d344b8_1 e :=
  allSupported_iff check_970e82d344b8_1 e
example : tests check_970e82d344b8_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《抚顺市城市供热条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127fbedd93ce3
原文节选
第一条（节选）　为加强城市供热管理，维护供热用热双方合法权益，促进供热用热市场有序发展，依据《辽宁省城市供热条例》等相关法律法规，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_8169b94bbb00_1 : Rule :=
  ⟨"加强城市供热管理", "维护供热用热双方合法权益", ["促进供热用热市场有序发展"], (some "依据《辽宁省城市供热条例》等相关法律法规"), (some "结合本市实际")⟩
theorem rule_8169b94bbb00_1 (e : Evidence) :
    review check_8169b94bbb00_1 e = .allSupported ↔ aligned check_8169b94bbb00_1 e :=
  allSupported_iff check_8169b94bbb00_1 e
example : tests check_8169b94bbb00_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《抚顺市城市公共汽车客运管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d612018fa58e34593538
原文节选
第一条（节选）　为了促进城市公共汽车客运事业健康有序发展，规范城市公共汽车客运活动，保障运营安全，提高服务质量，根据有关法律、法规，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_3b5b6e0a5ba0_1 : Rule :=
  ⟨"促进城市公共汽车客运事业健康有序发展", "规范城市公共汽车客运活动", ["保障运营安全", "提高服务质量"], (some "根据有关法律、法规"), (some "结合本市实际")⟩
theorem rule_3b5b6e0a5ba0_1 (e : Evidence) :
    review check_3b5b6e0a5ba0_1 e = .allSupported ↔ aligned check_3b5b6e0a5ba0_1 e :=
  allSupported_iff check_3b5b6e0a5ba0_1 e
example : tests check_3b5b6e0a5ba0_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《抚顺市城市市容管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f8d1c33978
原文节选
第一条（节选）　为加强城市市容管理，创造整洁、文明、和谐、宜居的城市环境，根据国务院《城市市容和环境卫生管理条例》以及有关法律、法规的规定，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_f03b27fc5762_1 : Rule :=
  ⟨"加强城市市容管理", "创造整洁、文明、和谐、宜居的城市环境", [], (some "根据国务院《城市市容和环境卫生管理条例》以及有关法律、法规的规定"), (some "结合本市实际")⟩
theorem rule_f03b27fc5762_1 (e : Evidence) :
    review check_f03b27fc5762_1 e = .allSupported ↔ aligned check_f03b27fc5762_1 e :=
  allSupported_iff check_f03b27fc5762_1 e
example : tests check_f03b27fc5762_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《抚顺市城市道路管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a0d85a65e5120a
原文节选
第一条（节选）　为加强城市道路管理，保障城市道路完好，促进城市经济和社会发展，根据国务院《城市道路管理条例》和有关法律、法规的规定，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_2a502540e6cd_1 : Rule :=
  ⟨"加强城市道路管理", "保障城市道路完好", ["促进城市经济和社会发展"], (some "根据国务院《城市道路管理条例》和有关法律、法规的规定"), (some "结合本市实际")⟩
theorem rule_2a502540e6cd_1 (e : Evidence) :
    review check_2a502540e6cd_1 e = .allSupported ↔ aligned check_2a502540e6cd_1 e :=
  allSupported_iff check_2a502540e6cd_1 e
example : tests check_2a502540e6cd_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《抚顺市堆场扬尘污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819bdff260019bf81c76f27e20
原文节选
第一条（节选）　为防治堆场扬尘污染，保护和改善大气环境，根据有关法律、法规，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_b6e44c453ae2_1 : Rule :=
  ⟨"防治堆场扬尘污染", "保护和改善大气环境", [], (some "根据有关法律、法规"), (some "结合本市实际")⟩
theorem rule_b6e44c453ae2_1 (e : Evidence) :
    review check_b6e44c453ae2_1 e = .allSupported ↔ aligned check_b6e44c453ae2_1 e :=
  allSupported_iff check_b6e44c453ae2_1 e
example : tests check_b6e44c453ae2_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《抚顺市客运出租汽车管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f6d6283741
原文节选
第一条（节选）　为了规范客运出租汽车市场营运秩序，维护乘客、经营者和从业人员的合法权益，促进客运出租汽车行业健康稳定发展，根据有关法律、法规的规定，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_b84f5c8a54a7_1 : Rule :=
  ⟨"规范客运出租汽车市场营运秩序", "维护乘客、经营者和从业人员的合法权益", ["促进客运出租汽车行业健康稳定发展"], (some "根据有关法律、法规的规定"), (some "结合本市实际")⟩
theorem rule_b84f5c8a54a7_1 (e : Evidence) :
    review check_b84f5c8a54a7_1 e = .allSupported ↔ aligned check_b84f5c8a54a7_1 e :=
  allSupported_iff check_b84f5c8a54a7_1 e
example : tests check_b84f5c8a54a7_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《抚顺市居家养老服务条例》
https://flk.npc.gov.cn/detail?id=ff808181927f1276019469d68b4577d5
原文节选
第一条（节选）　为了满足老年人居家养老服务需求，提高老年人生活质量，促进和规范居家养老服务健康发展，根据《中华人民共和国老年人权益保障法》《辽宁省老年人权益保障条例》等有关法律、法规，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_2adb98857260_1 : Rule :=
  ⟨"满足老年人居家养老服务需求", "提高老年人生活质量", ["促进和规范居家养老服务健康发展"], (some "根据《中华人民共和国老年人权益保障法》《辽宁省老年人权益保障条例》等有关法律、法规"), (some "结合本市实际")⟩
theorem rule_2adb98857260_1 (e : Evidence) :
    review check_2adb98857260_1 e = .allSupported ↔ aligned check_2adb98857260_1 e :=
  allSupported_iff check_2adb98857260_1 e
example : tests check_2adb98857260_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《抚顺市志愿服务条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128191b8259e8
原文节选
第一条（节选）　为弘扬奉献、友爱、互助、进步的志愿服务精神，鼓励和规范志愿服务活动，推动志愿服务事业健康发展，根据有关法律、法规，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_50f6d1ab0b4c_1 : Rule :=
  ⟨"弘扬奉献、友爱、互助、进步的志愿服务精神", "鼓励和规范志愿服务活动", ["推动志愿服务事业健康发展"], (some "根据有关法律、法规"), (some "结合本市实际")⟩
theorem rule_50f6d1ab0b4c_1 (e : Evidence) :
    review check_50f6d1ab0b4c_1 e = .allSupported ↔ aligned check_50f6d1ab0b4c_1 e :=
  allSupported_iff check_50f6d1ab0b4c_1 e
example : tests check_50f6d1ab0b4c_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《抚顺市技术市场管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f645763698
原文节选
第一条（节选）　为促进技术交易，维护技术市场秩序，保障技术交易当事人的合法权益，推动技术进步和经济发展，根据有关法律、法规，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_c890c1d4b3fe_1 : Rule :=
  ⟨"促进技术交易", "维护技术市场秩序", ["保障技术交易当事人的合法权益", "推动技术进步和经济发展"], (some "根据有关法律、法规"), (some "结合本市实际")⟩
theorem rule_c890c1d4b3fe_1 (e : Evidence) :
    review check_c890c1d4b3fe_1 e = .allSupported ↔ aligned check_c890c1d4b3fe_1 e :=
  allSupported_iff check_c890c1d4b3fe_1 e
example : tests check_c890c1d4b3fe_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《抚顺市排水管理条例》
https://flk.npc.gov.cn/detail?id=ff80808176d83e4a0176dfaa79ca0a57
原文节选
第一条（节选）　为了加强排水管理，确保排水设施完好和正常安全运行，保护和改善水环境，促进经济和社会发展，根据国务院《城镇排水与污水处理条例》，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_dab99ad0a425_1 : Rule :=
  ⟨"加强排水管理", "确保排水设施完好和正常安全运行", ["保护和改善水环境", "促进经济和社会发展"], (some "根据国务院《城镇排水与污水处理条例》"), (some "结合本市实际")⟩
theorem rule_dab99ad0a425_1 (e : Evidence) :
    review check_dab99ad0a425_1 e = .allSupported ↔ aligned check_dab99ad0a425_1 e :=
  allSupported_iff check_dab99ad0a425_1 e
example : tests check_dab99ad0a425_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《抚顺市政务数据资源共享开放条例》
https://flk.npc.gov.cn/detail?id=ff808181857bc62f018591b6d68826db
原文节选
第一条（节选）　为了推动政务数据资源优化配置和有效利用，加强政务数据资源共享开放及其相关管理工作，促进数字经济发展和城乡建设与管理现代化，提高社会治理能力和服务水平，根据《中华人民共和国数据安全法》《辽宁省大数据发展条例》等有关法律、法规的规定，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_8ba5de0378f8_1 : Rule :=
  ⟨"推动政务数据资源优化配置和有效利用", "加强政务数据资源共享开放及其相关管理工作", ["促进数字经济发展和城乡建设与管理现代化", "提高社会治理能力和服务水平"], (some "根据《中华人民共和国数据安全法》《辽宁省大数据发展条例》等有关法律、法规的规定"), (some "结合本市实际")⟩
theorem rule_8ba5de0378f8_1 (e : Evidence) :
    review check_8ba5de0378f8_1 e = .allSupported ↔ aligned check_8ba5de0378f8_1 e :=
  allSupported_iff check_8ba5de0378f8_1 e
example : tests check_8ba5de0378f8_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《抚顺市未成年人保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f6e5f43754
原文节选
第一条（节选）　为了保护未成年人的身心健康，保障未成年人的合法权益，促进未成年人在品德、智力、体质等方面全面发展，根据《中华人民共和国未成年人保护法》《辽宁省实施（中华人民共和国未成年人保护法）规定》等法律、法规的相关规定，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_010531181eae_1 : Rule :=
  ⟨"保护未成年人的身心健康", "保障未成年人的合法权益", ["促进未成年人在品德、智力、体质等方面全面发展"], (some "根据《中华人民共和国未成年人保护法》《辽宁省实施（中华人民共和国未成年人保护法）规定》等法律、法规的相关规定"), (some "结合本市实际")⟩
theorem rule_010531181eae_1 (e : Evidence) :
    review check_010531181eae_1 e = .allSupported ↔ aligned check_010531181eae_1 e :=
  allSupported_iff check_010531181eae_1 e
example : tests check_010531181eae_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《抚顺市殡葬管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612865ecf524c3
原文节选
第一条（节选）　为深化殡葬改革，加强殡葬管理，保护土地资源，促进社会主义精神文明建设，根据国家有关法律、法规，结合本市实际情况，制定本条例。
并列立法目的与制定依据
-/
def check_7540a8dd8169_1 : Rule :=
  ⟨"深化殡葬改革", "加强殡葬管理", ["保护土地资源", "促进社会主义精神文明建设"], (some "根据国家有关法律、法规"), (some "结合本市实际情况")⟩
theorem rule_7540a8dd8169_1 (e : Evidence) :
    review check_7540a8dd8169_1 e = .allSupported ↔ aligned check_7540a8dd8169_1 e :=
  allSupported_iff check_7540a8dd8169_1 e
example : tests check_7540a8dd8169_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《抚顺市水土保持条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281dc2105f0d
原文节选
第一条（节选）　为了预防和治理水土流失，保护和合理利用水土资源，改善生态环境，促进生态文明建设，保障经济社会可持续发展，根据《中华人民共和国水土保持法》、《辽宁省水土保持条例》等法律、法规，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_6a6006ead327_1 : Rule :=
  ⟨"预防和治理水土流失", "保护和合理利用水土资源", ["改善生态环境", "促进生态文明建设", "保障经济社会可持续发展"], (some "根据《中华人民共和国水土保持法》、《辽宁省水土保持条例》等法律、法规"), (some "结合本市实际")⟩
theorem rule_6a6006ead327_1 (e : Evidence) :
    review check_6a6006ead327_1 e = .allSupported ↔ aligned check_6a6006ead327_1 e :=
  allSupported_iff check_6a6006ead327_1 e
example : tests check_6a6006ead327_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《抚顺市法治宣传教育条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282feaf67370
原文节选
第一条（节选）　为做好法治宣传教育工作，增强全民法治观念，推进依法治市进程，促进我市经济和社会发展，根据有关法律、法规，结合我市实际，制定本条例。
并列立法目的与制定依据
-/
def check_f7b888c6c7c2_1 : Rule :=
  ⟨"做好法治宣传教育工作", "增强全民法治观念", ["推进依法治市进程", "促进我市经济和社会发展"], (some "根据有关法律、法规"), (some "结合我市实际")⟩
theorem rule_f7b888c6c7c2_1 (e : Evidence) :
    review check_f7b888c6c7c2_1 e = .allSupported ↔ aligned check_f7b888c6c7c2_1 e :=
  allSupported_iff check_f7b888c6c7c2_1 e
example : tests check_f7b888c6c7c2_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《抚顺市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0931019351a1ddce1514
原文节选
第一条（节选）　为规范物业管理活动，维护物业管理各方的合法权益，促进物业管理行业发展，改善人民群众的生活和工作环境，根据《中华人民共和国民法典》、国务院《物业管理条例》和《辽宁省物业管理条例》等法律、法规，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_59f22f234ef8_1 : Rule :=
  ⟨"规范物业管理活动", "维护物业管理各方的合法权益", ["促进物业管理行业发展", "改善人民群众的生活和工作环境"], (some "根据《中华人民共和国民法典》、国务院《物业管理条例》和《辽宁省物业管理条例》等法律、法规"), (some "结合本市实际")⟩
theorem rule_59f22f234ef8_1 (e : Evidence) :
    review check_59f22f234ef8_1 e = .allSupported ↔ aligned check_59f22f234ef8_1 e :=
  allSupported_iff check_59f22f234ef8_1 e
example : tests check_59f22f234ef8_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《抚顺市生活垃圾分类管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817f0c5d3c017f205f67746612
原文节选
第一条（节选）　为了加强城乡生活垃圾分类管理，保护和改善人居环境，推进生态文明建设，根据有关法律、法规，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_5bd3e7a2b4f3_1 : Rule :=
  ⟨"加强城乡生活垃圾分类管理", "保护和改善人居环境", ["推进生态文明建设"], (some "根据有关法律、法规"), (some "结合本市实际")⟩
theorem rule_5bd3e7a2b4f3_1 (e : Evidence) :
    review check_5bd3e7a2b4f3_1 e = .allSupported ↔ aligned check_5bd3e7a2b4f3_1 e :=
  allSupported_iff check_5bd3e7a2b4f3_1 e
example : tests check_5bd3e7a2b4f3_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《抚顺市矿山地质环境保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127fe511c3f73
原文节选
第一条（节选）　为保护和改善矿山地质环境，防治地质灾害，保护公共财产和公民生命财产安全，促进经济和社会可持续发展，根据有关法律法规，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_c77d50ab62f6_1 : Rule :=
  ⟨"保护和改善矿山地质环境", "防治地质灾害", ["保护公共财产和公民生命财产安全", "促进经济和社会可持续发展"], (some "根据有关法律法规"), (some "结合本市实际")⟩
theorem rule_c77d50ab62f6_1 (e : Evidence) :
    review check_c77d50ab62f6_1 e = .allSupported ↔ aligned check_c77d50ab62f6_1 e :=
  allSupported_iff check_c77d50ab62f6_1 e
example : tests check_c77d50ab62f6_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《抚顺市红色资源保护利用条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24e05b018cae709f7226e1
原文节选
第一条（节选）　为了加强对红色资源的保护利用，弘扬雷锋精神和东北抗联精神，充分发挥红色资源在开展爱国主义教育、传承红色基因、培育和践行社会主义核心价值观的重要作用，根据有关法律法规，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_b828ce1a951d_1 : Rule :=
  ⟨"加强对红色资源的保护利用", "弘扬雷锋精神和东北抗联精神", ["充分发挥红色资源在开展爱国主义教育、传承红色基因、培育和践行社会主义核心价值观的重要作用"], (some "根据有关法律法规"), (some "结合本市实际")⟩
theorem rule_b828ce1a951d_1 (e : Evidence) :
    review check_b828ce1a951d_1 e = .allSupported ↔ aligned check_b828ce1a951d_1 e :=
  allSupported_iff check_b828ce1a951d_1 e
example : tests check_b828ce1a951d_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《抚顺市老年人权益保障条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f9408739f1
原文节选
第一条（节选）　为保障老年人的合法权益，发展老龄事业，根据《中华人民共和国老年人权益保障法》等法律法规，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_1d737ae02982_1 : Rule :=
  ⟨"保障老年人的合法权益", "发展老龄事业", [], (some "根据《中华人民共和国老年人权益保障法》等法律法规"), (some "结合本市实际")⟩
theorem rule_1d737ae02982_1 (e : Evidence) :
    review check_1d737ae02982_1 e = .allSupported ↔ aligned check_1d737ae02982_1 e :=
  allSupported_iff check_1d737ae02982_1 e
example : tests check_1d737ae02982_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《抚顺市职工劳动权益保障条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24df58018cae74387a7c91
原文节选
第一条（节选）　为保障职工的合法权益，构建和维护和谐稳定的劳动关系，促进经济发展和社会进步，根据《中华人民共和国劳动法》《中华人民共和国劳动合同法》《中华人民共和国工会法》等有关法律、法规，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_429bfc4bafa0_1 : Rule :=
  ⟨"保障职工的合法权益", "构建和维护和谐稳定的劳动关系", ["促进经济发展和社会进步"], (some "根据《中华人民共和国劳动法》《中华人民共和国劳动合同法》《中华人民共和国工会法》等有关法律、法规"), (some "结合本市实际")⟩
theorem rule_429bfc4bafa0_1 (e : Evidence) :
    review check_429bfc4bafa0_1 e = .allSupported ↔ aligned check_429bfc4bafa0_1 e :=
  allSupported_iff check_429bfc4bafa0_1 e
example : tests check_429bfc4bafa0_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《抚顺市自主创新促进条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128190ec159dc
原文节选
第一条（节选）　为了实施创新驱动发展战略，提高自主创新能力，促进科学技术成果向现实生产力转化，建设创新型城市，根据《中华人民共和国科学技术进步法》和《辽宁省自主创新促进条例》等有关法律、法规，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_a3d245287a44_1 : Rule :=
  ⟨"实施创新驱动发展战略", "提高自主创新能力", ["促进科学技术成果向现实生产力转化", "建设创新型城市"], (some "根据《中华人民共和国科学技术进步法》和《辽宁省自主创新促进条例》等有关法律、法规"), (some "结合本市实际")⟩
theorem rule_a3d245287a44_1 (e : Evidence) :
    review check_a3d245287a44_1 e = .allSupported ↔ aligned check_a3d245287a44_1 e :=
  allSupported_iff check_a3d245287a44_1 e
example : tests check_a3d245287a44_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《抚顺市节约能源条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612800a6c84207
原文节选
第一条（节选）　为提高能源利用效率，节约使用能源，保护资源和环境，根据《中华人民共和国节约能源法》和有关法律、法规，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_8cf206011961_1 : Rule :=
  ⟨"提高能源利用效率", "节约使用能源", ["保护资源和环境"], (some "根据《中华人民共和国节约能源法》和有关法律、法规"), (some "结合本市实际")⟩
theorem rule_8cf206011961_1 (e : Evidence) :
    review check_8cf206011961_1 e = .allSupported ↔ aligned check_8cf206011961_1 e :=
  allSupported_iff check_8cf206011961_1 e
example : tests check_8cf206011961_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《抚顺市非税收入管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612801566342d1
原文节选
第一条（节选）　为了规范非税收入管理，健全公共财政职能，促进经济社会健康发展，保护缴款人的合法权益，根据有关法律、法规，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_4b58b5f2d0f0_1 : Rule :=
  ⟨"规范非税收入管理", "健全公共财政职能", ["促进经济社会健康发展", "保护缴款人的合法权益"], (some "根据有关法律、法规"), (some "结合本市实际")⟩
theorem rule_4b58b5f2d0f0_1 (e : Evidence) :
    review check_4b58b5f2d0f0_1 e = .allSupported ↔ aligned check_4b58b5f2d0f0_1 e :=
  allSupported_iff check_4b58b5f2d0f0_1 e
example : tests check_4b58b5f2d0f0_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

end LocalLaw.Supplement

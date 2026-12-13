import LocalLaw.StatedAims

/- 第一条的立法目的按并列短语分项建模，不给目的排序或赋权。
制定依据和地方实际另列为背景。给定同一方案对各目的的影响，区分支持、冲突和证据不足。
这只是目的对照，不由此认定具体义务、效力或方案合法性。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.StatedAims

/- 《钦州市中心城区绿化条例》
https://flk.npc.gov.cn/detail?id=ff8081817dfa0ec0017dfb08c3d204e4
原文节选
第一条（节选）　为了保障绿化事业可持续发展，改善城市人居环境，建设生态园林城市，提升城市品质，根据《城市绿化条例》等有关法律、法规，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_e36e2f459f74_1 : Rule :=
  ⟨"保障绿化事业可持续发展", "改善城市人居环境", ["建设生态园林城市", "提升城市品质"], (some "根据《城市绿化条例》等有关法律、法规"), (some "结合本市实际")⟩
theorem rule_e36e2f459f74_1 (e : Evidence) :
    review check_e36e2f459f74_1 e = .allSupported ↔ aligned check_e36e2f459f74_1 e :=
  allSupported_iff check_e36e2f459f74_1 e
example : tests check_e36e2f459f74_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《钦州市传统村落保护与利用条例》
https://flk.npc.gov.cn/detail?id=ff8081817a8ab219017a8e672e130431
原文节选
第一条（节选）　为了加强传统村落的保护，传承优秀历史文化遗产，合理利用传统村落资源，根据有关法律法规的规定，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_7e4f1afb9755_1 : Rule :=
  ⟨"加强传统村落的保护", "传承优秀历史文化遗产", ["合理利用传统村落资源"], (some "根据有关法律法规的规定"), (some "结合本市实际")⟩
theorem rule_7e4f1afb9755_1 (e : Evidence) :
    review check_7e4f1afb9755_1 e = .allSupported ↔ aligned check_7e4f1afb9755_1 e :=
  allSupported_iff check_7e4f1afb9755_1 e
example : tests check_7e4f1afb9755_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《钦州市停车场建设和管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818ada9fbf018b0826802d2ae3
原文节选
第一条（节选）　为了加强停车场的规划、建设，规范停车场的使用和管理，改善停车环境和道路交通状况，提升城市品质，根据《中华人民共和国道路交通安全法》《中华人民共和国城乡规划法》等法律法规，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_4110ab6fce75_1 : Rule :=
  ⟨"加强停车场的规划、建设", "规范停车场的使用和管理", ["改善停车环境和道路交通状况", "提升城市品质"], (some "根据《中华人民共和国道路交通安全法》《中华人民共和国城乡规划法》等法律法规"), (some "结合本市实际")⟩
theorem rule_4110ab6fce75_1 (e : Evidence) :
    review check_4110ab6fce75_1 e = .allSupported ↔ aligned check_4110ab6fce75_1 e :=
  allSupported_iff check_4110ab6fce75_1 e
example : tests check_4110ab6fce75_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《钦州市农贸市场管理条例》
https://flk.npc.gov.cn/detail?id=ff808181842c261c01847a78233f3683
原文节选
第一条（节选）　为了加强农贸市场建设和管理，规范经营秩序，维护开办者、经营者与消费者的合法权益，根据有关法律、法规，结合实际，制定本条例。
并列立法目的与制定依据
-/
def check_9e8259f8f749_1 : Rule :=
  ⟨"加强农贸市场建设和管理", "规范经营秩序", ["维护开办者、经营者与消费者的合法权益"], (some "根据有关法律、法规"), (some "结合实际")⟩
theorem rule_9e8259f8f749_1 (e : Evidence) :
    review check_9e8259f8f749_1 e = .allSupported ↔ aligned check_9e8259f8f749_1 e :=
  allSupported_iff check_9e8259f8f749_1 e
example : tests check_9e8259f8f749_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《钦州市坭兴陶土资源保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612824dc52672c
原文节选
第一条（节选）　为了加强坭兴陶土资源保护，规范坭兴陶土资源的开采利用，根据《中华人民共和国矿产资源法》《广西壮族自治区矿产资源管理条例》等法律、法规的规定，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_5dae1cc927b7_1 : Rule :=
  ⟨"加强坭兴陶土资源保护", "规范坭兴陶土资源的开采利用", [], (some "根据《中华人民共和国矿产资源法》《广西壮族自治区矿产资源管理条例》等法律、法规的规定"), (some "结合本市实际")⟩
theorem rule_5dae1cc927b7_1 (e : Evidence) :
    review check_5dae1cc927b7_1 e = .allSupported ↔ aligned check_5dae1cc927b7_1 e :=
  allSupported_iff check_5dae1cc927b7_1 e
example : tests check_5dae1cc927b7_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《钦州市城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb6a291f86016ade82b44f0ef9
原文节选
第一条（节选）　为了加强城市市容和环境卫生管理，创造和维护整洁、优美、文明、宜居的城市环境，根据《城市市容和环境卫生管理条例》以及有关法律、法规的规定，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_b837ab368e97_1 : Rule :=
  ⟨"加强城市市容和环境卫生管理", "创造和维护整洁、优美、文明、宜居的城市环境", [], (some "根据《城市市容和环境卫生管理条例》以及有关法律、法规的规定"), (some "结合本市实际")⟩
theorem rule_b837ab368e97_1 (e : Evidence) :
    review check_b837ab368e97_1 e = .allSupported ↔ aligned check_b837ab368e97_1 e :=
  allSupported_iff check_b837ab368e97_1 e
example : tests check_b837ab368e97_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《钦州市立法条例》
https://flk.npc.gov.cn/detail?id=ff8081819dba0be4019dbdb700850c5b
原文节选
第一条（节选）　为了规范本市立法活动，提高立法质量和效率，发挥立法的引领和推动作用，全面推进法治钦州建设，根据《中华人民共和国地方各级人民代表大会和地方各级人民政府组织法》、《中华人民共和国立法法》、《广西壮族自治区立法条例》等有关法律、法规的规定，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_43791976b6d3_1 : Rule :=
  ⟨"规范本市立法活动", "提高立法质量和效率", ["发挥立法的引领和推动作用", "全面推进法治钦州建设"], (some "根据《中华人民共和国地方各级人民代表大会和地方各级人民政府组织法》、《中华人民共和国立法法》、《广西壮族自治区立法条例》等有关法律、法规的规定"), (some "结合本市实际")⟩
theorem rule_43791976b6d3_1 (e : Evidence) :
    review check_43791976b6d3_1 e = .allSupported ↔ aligned check_43791976b6d3_1 e :=
  allSupported_iff check_43791976b6d3_1 e
example : tests check_43791976b6d3_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《钦州市绩效管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24da9e018c475dd18c0d2e
原文节选
第一条（节选）　为了规范和加强绩效管理，提升公共管理和服务水平，推进治理现代化，促进经济社会高质量发展，根据有关法律法规，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_92d9d18e5196_1 : Rule :=
  ⟨"规范和加强绩效管理", "提升公共管理和服务水平", ["推进治理现代化", "促进经济社会高质量发展"], (some "根据有关法律法规"), (some "结合本市实际")⟩
theorem rule_92d9d18e5196_1 (e : Evidence) :
    review check_92d9d18e5196_1 e = .allSupported ↔ aligned check_92d9d18e5196_1 e :=
  allSupported_iff check_92d9d18e5196_1 e
example : tests check_92d9d18e5196_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《钦州市青年水闸东西干渠管理利用条例》
https://flk.npc.gov.cn/detail?id=ff80808176f4de080176fa05f7a10697
原文节选
第一条（节选）　为了加强钦州市青年水闸东西干渠的管理利用，改善青年水闸东西干渠及其周边生态环境，保障青年水闸东西干渠的生态景观、休闲、补水、灌溉、排涝等功能，促进城市品质提升，根据《中华人民共和国水法》《广西壮族自治区水利工程管理条例》等有关法律、法规，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_47ceeebc13d5_1 : Rule :=
  ⟨"加强钦州市青年水闸东西干渠的管理利用", "改善青年水闸东西干渠及其周边生态环境", ["保障青年水闸东西干渠的生态景观、休闲、补水、灌溉、排涝等功能", "促进城市品质提升"], (some "根据《中华人民共和国水法》《广西壮族自治区水利工程管理条例》等有关法律、法规"), (some "结合本市实际")⟩
theorem rule_47ceeebc13d5_1 (e : Evidence) :
    review check_47ceeebc13d5_1 e = .allSupported ↔ aligned check_47ceeebc13d5_1 e :=
  allSupported_iff check_47ceeebc13d5_1 e
example : tests check_47ceeebc13d5_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《钦州市饮用水水源保护条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb65c68cfd0166536c692d03e3
原文节选
第一条（节选）　为了加强饮用水水源保护，保障饮用水安全，维护人民群众生命安全和身体健康，根据《中华人民共和国水法》《中华人民共和国水污染防治法》《广西壮族自治区饮用水水源保护条例》等法律、法规的规定，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_6f5d7de4f754_1 : Rule :=
  ⟨"加强饮用水水源保护", "保障饮用水安全", ["维护人民群众生命安全和身体健康"], (some "根据《中华人民共和国水法》《中华人民共和国水污染防治法》《广西壮族自治区饮用水水源保护条例》等法律、法规的规定"), (some "结合本市实际")⟩
theorem rule_6f5d7de4f754_1 (e : Evidence) :
    review check_6f5d7de4f754_1 e = .allSupported ↔ aligned check_6f5d7de4f754_1 e :=
  allSupported_iff check_6f5d7de4f754_1 e
example : tests check_6f5d7de4f754_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

end LocalLaw.Supplement

import LocalLaw.StatedAims

/- 第一条的立法目的按并列短语分项建模，不给目的排序或赋权。
制定依据和地方实际另列为背景。给定同一方案对各目的的影响，区分支持、冲突和证据不足。
这只是目的对照，不由此认定具体义务、效力或方案合法性。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.StatedAims

/- 《苏州国家历史文化名城保护条例》
https://flk.npc.gov.cn/detail?id=2c90e5b9617a3e4901618cd8f4470312
原文节选
第一条（节选）　为了加强苏州国家历史文化名城保护，继承和弘扬优秀传统文化，根据《中华人民共和国城乡规划法》《中华人民共和国文物保护法》《中华人民共和国非物质文化遗产法》和国务院《历史文化名城名镇名村保护条例》等法律、法规，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_f0485f73fb01_1 : Rule :=
  ⟨"加强苏州国家历史文化名城保护", "继承和弘扬优秀传统文化", [], (some "根据《中华人民共和国城乡规划法》《中华人民共和国文物保护法》《中华人民共和国非物质文化遗产法》和国务院《历史文化名城名镇名村保护条例》等法律、法规"), (some "结合本市实际")⟩
theorem rule_f0485f73fb01_1 (e : Evidence) :
    review check_f0485f73fb01_1 e = .allSupported ↔ aligned check_f0485f73fb01_1 e :=
  allSupported_iff check_f0485f73fb01_1 e
example : tests check_f0485f73fb01_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《苏州市专业技术人员继续教育条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c4c1ca0597
原文节选
第一条（节选）　为了提高专业技术人员素质，适应科技、经济、社会发展的需要，根据国家有关法律、法规，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_2a212e78adea_1 : Rule :=
  ⟨"提高专业技术人员素质", "适应科技、经济、社会发展的需要", [], (some "根据国家有关法律、法规"), (some "结合本市实际")⟩
theorem rule_2a212e78adea_1 (e : Evidence) :
    review check_2a212e78adea_1 e = .allSupported ↔ aligned check_2a212e78adea_1 e :=
  allSupported_iff check_2a212e78adea_1 e
example : tests check_2a212e78adea_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《苏州市乡村建设条例》
https://flk.npc.gov.cn/detail?id=ff8081818d736dae018dc53651ce6eb0
原文节选
第一条（节选）　为了加强乡村建设管理，改善乡村人居环境，建设宜居宜业和美乡村，全面推进乡村振兴，根据《中华人民共和国土地管理法》《中华人民共和国城乡规划法》《中华人民共和国建筑法》《中华人民共和国乡村振兴促进法》等法律、法规，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_c2dd2bc45fb5_1 : Rule :=
  ⟨"加强乡村建设管理", "改善乡村人居环境", ["建设宜居宜业和美乡村", "全面推进乡村振兴"], (some "根据《中华人民共和国土地管理法》《中华人民共和国城乡规划法》《中华人民共和国建筑法》《中华人民共和国乡村振兴促进法》等法律、法规"), (some "结合本市实际")⟩
theorem rule_c2dd2bc45fb5_1 (e : Evidence) :
    review check_c2dd2bc45fb5_1 e = .allSupported ↔ aligned check_c2dd2bc45fb5_1 e :=
  allSupported_iff check_c2dd2bc45fb5_1 e
example : tests check_c2dd2bc45fb5_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《苏州市人民代表大会代表议案工作条例》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f6cf019db8646f5e77f4
原文节选
第一条（节选）　为了保障市人民代表大会代表（以下简称代表）依法行使提出议案的权利，规范代表议案处理，提高代表议案工作质量，发展全过程人民民主，根据《中华人民共和国地方各级人民代表大会和地方各级人民政府组织法》、《中华人民共和国全国人民代表大会和地方各级人民代表大会代表法》等法律、法规，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_7041f0cb600a_1 : Rule :=
  ⟨"保障市人民代表大会代表（以下简称代表）依法行使提出议案的权利", "规范代表议案处理", ["提高代表议案工作质量", "发展全过程人民民主"], (some "根据《中华人民共和国地方各级人民代表大会和地方各级人民政府组织法》、《中华人民共和国全国人民代表大会和地方各级人民代表大会代表法》等法律、法规"), (some "结合本市实际")⟩
theorem rule_7041f0cb600a_1 (e : Evidence) :
    review check_7041f0cb600a_1 e = .allSupported ↔ aligned check_7041f0cb600a_1 e :=
  allSupported_iff check_7041f0cb600a_1 e
example : tests check_7041f0cb600a_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《苏州市人民代表大会常务委员会关于执法检查的规定》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612837fe9e7778
原文节选
第一条（节选）　为了加强执法监督，规范执法检查，保证宪法和法律、法规在本行政区域内的实施，根据《中华人民共和国各级人民代表大会常务委员会监督法》等有关法律、法规，结合本市实际，制定本规定。
并列立法目的与制定依据
-/
def check_b3983d5759e7_1 : Rule :=
  ⟨"加强执法监督", "规范执法检查", ["保证宪法和法律、法规在本行政区域内的实施"], (some "根据《中华人民共和国各级人民代表大会常务委员会监督法》等有关法律、法规"), (some "结合本市实际")⟩
theorem rule_b3983d5759e7_1 (e : Evidence) :
    review check_b3983d5759e7_1 e = .allSupported ↔ aligned check_b3983d5759e7_1 e :=
  allSupported_iff check_b3983d5759e7_1 e
example : tests check_b3983d5759e7_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《苏州市住宅区物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817e008eb5017e0a87150e287d
原文节选
第一条（节选）　为了规范住宅区物业管理活动，维护物业管理各方的合法权益，营造良好的居住环境，促进和谐社区建设，弘扬社会主义核心价值观，根据《中华人民共和国民法典》、国务院《物业管理条例》《江苏省物业管理条例》等法律、法规，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_fe2ad679a073_1 : Rule :=
  ⟨"规范住宅区物业管理活动", "维护物业管理各方的合法权益", ["营造良好的居住环境", "促进和谐社区建设", "弘扬社会主义核心价值观"], (some "根据《中华人民共和国民法典》、国务院《物业管理条例》《江苏省物业管理条例》等法律、法规"), (some "结合本市实际")⟩
theorem rule_fe2ad679a073_1 (e : Evidence) :
    review check_fe2ad679a073_1 e = .allSupported ↔ aligned check_fe2ad679a073_1 e :=
  allSupported_iff check_fe2ad679a073_1 e
example : tests check_fe2ad679a073_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《苏州市公共汽车客运管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818b6b5560018b6f020bb10f6b
原文节选
第一条（节选）　为了规范公共汽车客运管理，保障运营安全，提高服务质量，引导绿色出行，保护乘客、经营者和从业人员的合法权益，促进公共汽车客运事业健康有序发展，根据《江苏省道路运输条例》和有关法律、法规，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_b348a4d7de94_1 : Rule :=
  ⟨"规范公共汽车客运管理", "保障运营安全", ["提高服务质量", "引导绿色出行", "保护乘客、经营者和从业人员的合法权益", "促进公共汽车客运事业健康有序发展"], (some "根据《江苏省道路运输条例》和有关法律、法规"), (some "结合本市实际")⟩
theorem rule_b348a4d7de94_1 (e : Evidence) :
    review check_b348a4d7de94_1 e = .allSupported ↔ aligned check_b348a4d7de94_1 e :=
  allSupported_iff check_b348a4d7de94_1 e
example : tests check_b348a4d7de94_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《苏州市公路条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161283a69fd79e4
原文节选
第一条（节选）　为了加强公路的建设与管理，促进公路事业发展，适应经济建设和人民生活需要，根据《中华人民共和国公路法》、国务院《公路安全保护条例》、《江苏省公路条例》等法律、法规，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_730129860432_1 : Rule :=
  ⟨"加强公路的建设与管理", "促进公路事业发展", ["适应经济建设和人民生活需要"], (some "根据《中华人民共和国公路法》、国务院《公路安全保护条例》、《江苏省公路条例》等法律、法规"), (some "结合本市实际")⟩
theorem rule_730129860432_1 (e : Evidence) :
    review check_730129860432_1 e = .allSupported ↔ aligned check_730129860432_1 e :=
  allSupported_iff check_730129860432_1 e
example : tests check_730129860432_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《苏州市内河交通安全管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba617a3f5b0161c5d8c06805e2
原文节选
第一条（节选）　为了加强内河交通安全管理，维护内河交通秩序，防治船舶污染，保障人民群众生命、财产安全，根据《中华人民共和国内河交通安全管理条例》、《江苏省内河交通管理条例》等有关法律、法规，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_633b3e8c3d07_1 : Rule :=
  ⟨"加强内河交通安全管理", "维护内河交通秩序", ["防治船舶污染", "保障人民群众生命、财产安全"], (some "根据《中华人民共和国内河交通安全管理条例》、《江苏省内河交通管理条例》等有关法律、法规"), (some "结合本市实际")⟩
theorem rule_633b3e8c3d07_1 (e : Evidence) :
    review check_633b3e8c3d07_1 e = .allSupported ↔ aligned check_633b3e8c3d07_1 e :=
  allSupported_iff check_633b3e8c3d07_1 e
example : tests check_633b3e8c3d07_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《苏州市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d612018f61c176012cb5
原文节选
第一条（节选）　为了规范制定地方性法规活动，提高立法质量，发挥立法的引领和推动作用，全面推进依法治市，根据《中华人民共和国地方各级人民代表大会和地方各级人民政府组织法》《中华人民共和国立法法》《江苏省制定和批准地方性法规条例》等法律、法规的规定，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_7b2fa61a8f39_1 : Rule :=
  ⟨"规范制定地方性法规活动", "提高立法质量", ["发挥立法的引领和推动作用", "全面推进依法治市"], (some "根据《中华人民共和国地方各级人民代表大会和地方各级人民政府组织法》《中华人民共和国立法法》《江苏省制定和批准地方性法规条例》等法律、法规的规定"), (some "结合本市实际")⟩
theorem rule_7b2fa61a8f39_1 (e : Evidence) :
    review check_7b2fa61a8f39_1 e = .allSupported ↔ aligned check_7b2fa61a8f39_1 e :=
  allSupported_iff check_7b2fa61a8f39_1 e
example : tests check_7b2fa61a8f39_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《苏州市古城墙保护条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba617a3f5b01618cdc58f30310
原文节选
第一条（节选）　为了加强古城墙的保护，维护城市历史风貌，根据《中华人民共和国文物保护法》、国务院《历史文化名城名镇名村保护条例》等法律、法规，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_1c723a84d3c9_1 : Rule :=
  ⟨"加强古城墙的保护", "维护城市历史风貌", [], (some "根据《中华人民共和国文物保护法》、国务院《历史文化名城名镇名村保护条例》等法律、法规"), (some "结合本市实际")⟩
theorem rule_1c723a84d3c9_1 (e : Evidence) :
    review check_1c723a84d3c9_1 e = .allSupported ↔ aligned check_1c723a84d3c9_1 e :=
  allSupported_iff check_1c723a84d3c9_1 e
example : tests check_1c723a84d3c9_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《苏州市古建筑保护条例》
https://flk.npc.gov.cn/detail?id=ff808181842c261c018435dc71fa1905
原文节选
第一条（节选）　为了加强对古建筑的保护，维护历史文化名城、名镇风貌，继承优秀历史文化遗产，根据有关法律、法规的规定，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_f7da12695197_1 : Rule :=
  ⟨"加强对古建筑的保护", "维护历史文化名城、名镇风貌", ["继承优秀历史文化遗产"], (some "根据有关法律、法规的规定"), (some "结合本市实际")⟩
theorem rule_f7da12695197_1 (e : Evidence) :
    review check_f7da12695197_1 e = .allSupported ↔ aligned check_f7da12695197_1 e :=
  allSupported_iff check_f7da12695197_1 e
example : tests check_f7da12695197_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《苏州市古村落保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d08fed104b
原文节选
第一条（节选）　为了加强古村落保护，维护古村落传统风貌，传承优秀历史文化遗产，根据《中华人民共和国城乡规划法》、《中华人民共和国文物保护法》等有关法律、法规的规定，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_4b4dd3722bfd_1 : Rule :=
  ⟨"加强古村落保护", "维护古村落传统风貌", ["传承优秀历史文化遗产"], (some "根据《中华人民共和国城乡规划法》、《中华人民共和国文物保护法》等有关法律、法规的规定"), (some "结合本市实际")⟩
theorem rule_4b4dd3722bfd_1 (e : Evidence) :
    review check_4b4dd3722bfd_1 e = .allSupported ↔ aligned check_4b4dd3722bfd_1 e :=
  allSupported_iff check_4b4dd3722bfd_1 e
example : tests check_4b4dd3722bfd_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《苏州市古树名木保护管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127cc08030c54
原文节选
第一条（节选）　为了加强古树名木的保护管理，维护苏州历史文化名城风貌，根据有关法律、法规，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_1df5fb211bee_1 : Rule :=
  ⟨"加强古树名木的保护管理", "维护苏州历史文化名城风貌", [], (some "根据有关法律、法规"), (some "结合本市实际")⟩
theorem rule_1df5fb211bee_1 (e : Evidence) :
    review check_1df5fb211bee_1 e = .allSupported ↔ aligned check_1df5fb211bee_1 e :=
  allSupported_iff check_1df5fb211bee_1 e
example : tests check_1df5fb211bee_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《苏州市地名管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161283c3c5a7bac
原文节选
第一条（节选）　为了加强地名管理，适应经济社会发展、人民生活和历史文化传承需要，实现地名标准化、规范化，根据国务院《地名管理条例》等法律、法规，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_6990b51241d3_1 : Rule :=
  ⟨"加强地名管理", "适应经济社会发展、人民生活和历史文化传承需要", ["实现地名标准化、规范化"], (some "根据国务院《地名管理条例》等法律、法规"), (some "结合本市实际")⟩
theorem rule_6990b51241d3_1 (e : Evidence) :
    review check_6990b51241d3_1 e = .allSupported ↔ aligned check_6990b51241d3_1 e :=
  allSupported_iff check_6990b51241d3_1 e
example : tests check_6990b51241d3_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《苏州市城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24da9e018ca420dd965682
原文节选
第一条（节选）　为了加强城市市容和环境卫生管理，创造和维护整洁、有序、安全、优美的人居环境，根据《中华人民共和国固体废物污染环境防治法》、国务院《城市市容和环境卫生管理条例》和《江苏省城市市容和环境卫生管理条例》等法律、法规，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_de15729894bf_1 : Rule :=
  ⟨"加强城市市容和环境卫生管理", "创造和维护整洁、有序、安全、优美的人居环境", [], (some "根据《中华人民共和国固体废物污染环境防治法》、国务院《城市市容和环境卫生管理条例》和《江苏省城市市容和环境卫生管理条例》等法律、法规"), (some "结合本市实际")⟩
theorem rule_de15729894bf_1 (e : Evidence) :
    review check_de15729894bf_1 e = .allSupported ↔ aligned check_de15729894bf_1 e :=
  allSupported_iff check_de15729894bf_1 e
example : tests check_de15729894bf_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《苏州市城市更新条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601967bbd20661b9c
原文节选
第一条（节选）　为了规范和促进城市更新活动，推动城市高质量发展，建设宜居、宜业、韧性、智慧城市，根据有关法律、法规，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_58fa8103b34b_1 : Rule :=
  ⟨"规范和促进城市更新活动", "推动城市高质量发展", ["建设宜居、宜业、韧性、智慧城市"], (some "根据有关法律、法规"), (some "结合本市实际")⟩
theorem rule_58fa8103b34b_1 (e : Evidence) :
    review check_58fa8103b34b_1 e = .allSupported ↔ aligned check_58fa8103b34b_1 e :=
  allSupported_iff check_58fa8103b34b_1 e
example : tests check_58fa8103b34b_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《苏州市基层法治建设条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01967bc331e64b75
原文节选
第一条（节选）　为了推进基层法治建设，服务和保障经济社会发展，促进社会公平正义，推动高水平法治成为苏州发展核心竞争力的重要标志，根据有关法律、法规，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_e1b40d7d1d8a_1 : Rule :=
  ⟨"推进基层法治建设", "服务和保障经济社会发展", ["促进社会公平正义", "推动高水平法治成为苏州发展核心竞争力的重要标志"], (some "根据有关法律、法规"), (some "结合本市实际")⟩
theorem rule_e1b40d7d1d8a_1 (e : Evidence) :
    review check_e1b40d7d1d8a_1 e = .allSupported ↔ aligned check_e1b40d7d1d8a_1 e :=
  allSupported_iff check_e1b40d7d1d8a_1 e
example : tests check_e1b40d7d1d8a_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《苏州市大运河文化保护传承利用条例》
https://flk.npc.gov.cn/detail?id=ff80818186548a900186582004a068ff
原文节选
第一条（节选）　为了加强大运河文化遗产保护，推动大运河文化带建设，促进大运河文化保护传承利用，推进区域经济社会高质量发展，根据《中华人民共和国文物保护法》《中华人民共和国非物质文化遗产法》《江苏省人民代表大会常务委员会关于促进大运河文化带建设的决定》等法律、法规，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_f080900bd144_1 : Rule :=
  ⟨"加强大运河文化遗产保护", "推动大运河文化带建设", ["促进大运河文化保护传承利用", "推进区域经济社会高质量发展"], (some "根据《中华人民共和国文物保护法》《中华人民共和国非物质文化遗产法》《江苏省人民代表大会常务委员会关于促进大运河文化带建设的决定》等法律、法规"), (some "结合本市实际")⟩
theorem rule_f080900bd144_1 (e : Evidence) :
    review check_f080900bd144_1 e = .allSupported ↔ aligned check_f080900bd144_1 e :=
  allSupported_iff check_f080900bd144_1 e
example : tests check_f080900bd144_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《苏州市妇女权益保障条例》
https://flk.npc.gov.cn/detail?id=ff80808174a08f0e0174a0ca8d500150
原文节选
第一条（节选）　为了保障妇女的合法权益，促进男女平等，推动妇女全面发展，根据《中华人民共和国妇女权益保障法》《江苏省妇女权益保障条例》等法律、法规，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_d1d6580b7926_1 : Rule :=
  ⟨"保障妇女的合法权益", "促进男女平等", ["推动妇女全面发展"], (some "根据《中华人民共和国妇女权益保障法》《江苏省妇女权益保障条例》等法律、法规"), (some "结合本市实际")⟩
theorem rule_d1d6580b7926_1 (e : Evidence) :
    review check_d1d6580b7926_1 e = .allSupported ↔ aligned check_d1d6580b7926_1 e :=
  allSupported_iff check_d1d6580b7926_1 e
example : tests check_d1d6580b7926_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《苏州市安全生产条例》
https://flk.npc.gov.cn/detail?id=ff80818194a5cf290195414601162524
原文节选
第一条（节选）　为了加强安全生产工作，防止和减少生产安全事故，保障人民群众生命和财产安全，促进经济社会高质量发展，根据《中华人民共和国安全生产法》、《江苏省安全生产条例》、《江苏省生产经营单位安全风险管理条例》等法律、法规，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_a9176b608e05_1 : Rule :=
  ⟨"加强安全生产工作", "防止和减少生产安全事故", ["保障人民群众生命和财产安全", "促进经济社会高质量发展"], (some "根据《中华人民共和国安全生产法》、《江苏省安全生产条例》、《江苏省生产经营单位安全风险管理条例》等法律、法规"), (some "结合本市实际")⟩
theorem rule_a9176b608e05_1 (e : Evidence) :
    review check_a9176b608e05_1 e = .allSupported ↔ aligned check_a9176b608e05_1 e :=
  allSupported_iff check_a9176b608e05_1 e
example : tests check_a9176b608e05_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《苏州市实施《中华人民共和国文物保护法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161283de2a97d60
原文节选
第一条（节选）　为了加强对文物的保护和管理，继承优秀历史文化遗产，根据《中华人民共和国文物保护法》、《江苏省文物保护条例》等法律、法规，结合本市实际，制定本办法。
并列立法目的与制定依据
-/
def check_2e2051e25932_1 : Rule :=
  ⟨"加强对文物的保护和管理", "继承优秀历史文化遗产", [], (some "根据《中华人民共和国文物保护法》、《江苏省文物保护条例》等法律、法规"), (some "结合本市实际")⟩
theorem rule_2e2051e25932_1 (e : Evidence) :
    review check_2e2051e25932_1 e = .allSupported ↔ aligned check_2e2051e25932_1 e :=
  allSupported_iff check_2e2051e25932_1 e
example : tests check_2e2051e25932_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《苏州市客运出租汽车管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819c46fdc3019c9410fdf0377d
原文节选
第一条（节选）　为了加强客运出租汽车管理，提升服务水平，保障乘客、驾驶员、经营者的合法权益，促进客运出租汽车行业高质量发展，根据有关法律、法规，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_b777bb285ffe_1 : Rule :=
  ⟨"加强客运出租汽车管理", "提升服务水平", ["保障乘客、驾驶员、经营者的合法权益", "促进客运出租汽车行业高质量发展"], (some "根据有关法律、法规"), (some "结合本市实际")⟩
theorem rule_b777bb285ffe_1 (e : Evidence) :
    review check_b777bb285ffe_1 e = .allSupported ↔ aligned check_b777bb285ffe_1 e :=
  allSupported_iff check_b777bb285ffe_1 e
example : tests check_b777bb285ffe_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《苏州市居家养老服务条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c8cb4b09a3
原文节选
第一条（节选）　为了促进居家养老服务社会化发展，满足居家老年人的养老服务需求，根据《中华人民共和国老年人权益保障法》等法律、法规，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_1eea07e43284_1 : Rule :=
  ⟨"促进居家养老服务社会化发展", "满足居家老年人的养老服务需求", [], (some "根据《中华人民共和国老年人权益保障法》等法律、法规"), (some "结合本市实际")⟩
theorem rule_1eea07e43284_1 (e : Evidence) :
    review check_1eea07e43284_1 e = .allSupported ↔ aligned check_1eea07e43284_1 e :=
  allSupported_iff check_1eea07e43284_1 e
example : tests check_1eea07e43284_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《苏州市市民体育健身条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128873fb93eb0
原文节选
第一条（节选）　为了促进市民体育健身活动的开展，保障市民体育健身的权益，增强市民体质，根据《中华人民共和国体育法》等有关法律、法规，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_36d476ebea05_1 : Rule :=
  ⟨"促进市民体育健身活动的开展", "保障市民体育健身的权益", ["增强市民体质"], (some "根据《中华人民共和国体育法》等有关法律、法规"), (some "结合本市实际")⟩
theorem rule_36d476ebea05_1 (e : Evidence) :
    review check_36d476ebea05_1 e = .allSupported ↔ aligned check_36d476ebea05_1 e :=
  allSupported_iff check_36d476ebea05_1 e
example : tests check_36d476ebea05_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《苏州市平安建设条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601967bd5774f1ca4
原文节选
第一条（节选）　为了有效防范社会风险和化解社会矛盾，构建共建共治共享的社会治理格局，营造和谐稳定的社会环境，根据有关法律、法规，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_9dab65973c46_1 : Rule :=
  ⟨"有效防范社会风险和化解社会矛盾", "构建共建共治共享的社会治理格局", ["营造和谐稳定的社会环境"], (some "根据有关法律、法规"), (some "结合本市实际")⟩
theorem rule_9dab65973c46_1 (e : Evidence) :
    review check_9dab65973c46_1 e = .allSupported ↔ aligned check_9dab65973c46_1 e :=
  allSupported_iff check_9dab65973c46_1 e
example : tests check_9dab65973c46_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《苏州市慈善促进条例》
https://flk.npc.gov.cn/detail?id=ff808181905e6917019072afef173c3f
原文节选
第一条（节选）　为了促进慈善事业发展，弘扬慈善文化，规范慈善活动，保护慈善活动参与者的合法权益，发挥慈善事业在第三次分配中的作用，根据《中华人民共和国慈善法》《江苏省慈善条例》等法律、法规，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_e5161a844eab_1 : Rule :=
  ⟨"促进慈善事业发展", "弘扬慈善文化", ["规范慈善活动", "保护慈善活动参与者的合法权益", "发挥慈善事业在第三次分配中的作用"], (some "根据《中华人民共和国慈善法》《江苏省慈善条例》等法律、法规"), (some "结合本市实际")⟩
theorem rule_e5161a844eab_1 (e : Evidence) :
    review check_e5161a844eab_1 e = .allSupported ↔ aligned check_e5161a844eab_1 e :=
  allSupported_iff check_e5161a844eab_1 e
example : tests check_e5161a844eab_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《苏州市房屋使用安全管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba64fa820601658a512b0b0e90
原文节选
第一条（节选）　为了规范房屋使用安全管理，保障公民、法人和其他组织的人身、财产安全，维护公共安全，根据有关法律、法规，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_5d58f81c4c83_1 : Rule :=
  ⟨"规范房屋使用安全管理", "保障公民、法人和其他组织的人身、财产安全", ["维护公共安全"], (some "根据有关法律、法规"), (some "结合本市实际")⟩
theorem rule_5d58f81c4c83_1 (e : Evidence) :
    review check_5d58f81c4c83_1 e = .allSupported ↔ aligned check_5d58f81c4c83_1 e :=
  allSupported_iff check_5d58f81c4c83_1 e
example : tests check_5d58f81c4c83_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《苏州市排水管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c657b30728
原文节选
第一条（节选）　为了加强城乡排水管理，保障排水设施安全运行，防治水污染和内涝灾害，改善城乡水环境，促进经济和社会可持续发展，根据《中华人民共和国水污染防治法》、国务院《城镇排水与污水处理条例》等法律、法规，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_6104692c48a8_1 : Rule :=
  ⟨"加强城乡排水管理", "保障排水设施安全运行", ["防治水污染和内涝灾害", "改善城乡水环境", "促进经济和社会可持续发展"], (some "根据《中华人民共和国水污染防治法》、国务院《城镇排水与污水处理条例》等法律、法规"), (some "结合本市实际")⟩
theorem rule_6104692c48a8_1 (e : Evidence) :
    review check_6104692c48a8_1 e = .allSupported ↔ aligned check_6104692c48a8_1 e :=
  allSupported_iff check_6104692c48a8_1 e
example : tests check_6104692c48a8_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《苏州市教育督导条例》
https://flk.npc.gov.cn/detail?id=ff8081818a1cb709018a251b1fac225b
原文节选
第一条（节选）　为了健全教育督导制度，保证教育法律、法规和国家教育方针、政策的贯彻执行，发展素质教育，促进教育公平，推进教育优先发展和高质量发展，根据《中华人民共和国教育法》、国务院《教育督导条例》和《江苏省教育督导条例》等法律、法规，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_841d0bc83b42_1 : Rule :=
  ⟨"健全教育督导制度", "保证教育法律、法规和国家教育方针、政策的贯彻执行", ["发展素质教育", "促进教育公平", "推进教育优先发展和高质量发展"], (some "根据《中华人民共和国教育法》、国务院《教育督导条例》和《江苏省教育督导条例》等法律、法规"), (some "结合本市实际")⟩
theorem rule_841d0bc83b42_1 (e : Evidence) :
    review check_841d0bc83b42_1 e = .allSupported ↔ aligned check_841d0bc83b42_1 e :=
  allSupported_iff check_841d0bc83b42_1 e
example : tests check_841d0bc83b42_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《苏州市数据条例》
https://flk.npc.gov.cn/detail?id=ff808181857bbb76018584f63d76114b
原文节选
第一条（节选）　为了规范数据处理活动，保障数据安全，保护合法数据权益，实现数据要素价值，推动全国数字化发展标杆城市建设，根据《中华人民共和国数据安全法》《中华人民共和国个人信息保护法》《江苏省数字经济促进条例》等法律、法规，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_d4fabcc0b2f3_1 : Rule :=
  ⟨"规范数据处理活动", "保障数据安全", ["保护合法数据权益", "实现数据要素价值", "推动全国数字化发展标杆城市建设"], (some "根据《中华人民共和国数据安全法》《中华人民共和国个人信息保护法》《江苏省数字经济促进条例》等法律、法规"), (some "结合本市实际")⟩
theorem rule_d4fabcc0b2f3_1 (e : Evidence) :
    review check_d4fabcc0b2f3_1 e = .allSupported ↔ aligned check_d4fabcc0b2f3_1 e :=
  allSupported_iff check_d4fabcc0b2f3_1 e
example : tests check_d4fabcc0b2f3_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《苏州市旅游条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb65c68cfd0167dfc281ab433b
原文节选
第一条（节选）　为了维护旅游者、旅游经营者和旅游从业人员的合法权益，规范旅游市场秩序，保护和合理开发利用旅游资源，促进旅游业持续健康发展，根据《中华人民共和国旅游法》《江苏省旅游条例》等有关法律、法规，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_9154d71e5356_1 : Rule :=
  ⟨"维护旅游者、旅游经营者和旅游从业人员的合法权益", "规范旅游市场秩序", ["保护和合理开发利用旅游资源", "促进旅游业持续健康发展"], (some "根据《中华人民共和国旅游法》《江苏省旅游条例》等有关法律、法规"), (some "结合本市实际")⟩
theorem rule_9154d71e5356_1 (e : Evidence) :
    review check_9154d71e5356_1 e = .allSupported ↔ aligned check_9154d71e5356_1 e :=
  allSupported_iff check_9154d71e5356_1 e
example : tests check_9154d71e5356_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《苏州市昆曲保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c5eab406ba
原文节选
第一条（节选）　为了保护人类非物质文化遗产代表作昆曲，继承和弘扬优秀文化传统，根据有关法律、法规，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_32129975602c_1 : Rule :=
  ⟨"保护人类非物质文化遗产代表作昆曲", "继承和弘扬优秀文化传统", [], (some "根据有关法律、法规"), (some "结合本市实际")⟩
theorem rule_32129975602c_1 (e : Evidence) :
    review check_32129975602c_1 e = .allSupported ↔ aligned check_32129975602c_1 e :=
  allSupported_iff check_32129975602c_1 e
example : tests check_32129975602c_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《苏州市智能车联网发展促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818b6b80c1018b6efdf11a0aef
原文节选
第一条（节选）　为了促进智能车联网产业高质量发展，提升智能交通水平，培育壮大经济发展新动能，根据有关法律、法规，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_e722230d3549_1 : Rule :=
  ⟨"促进智能车联网产业高质量发展", "提升智能交通水平", ["培育壮大经济发展新动能"], (some "根据有关法律、法规"), (some "结合本市实际")⟩
theorem rule_e722230d3549_1 (e : Evidence) :
    review check_e722230d3549_1 e = .allSupported ↔ aligned check_e722230d3549_1 e :=
  allSupported_iff check_e722230d3549_1 e
example : tests check_e722230d3549_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《苏州市洞庭山碧螺春茶保护条例》
https://flk.npc.gov.cn/detail?id=ff8081818d736ac1018dc53b8f163023
原文节选
第一条（节选）　为了传承洞庭山碧螺春茶文化，加强洞庭山碧螺春茶品牌保护，保障和提升洞庭山碧螺春茶的品质，促进洞庭山碧螺春茶产业持续健康发展，根据有关法律、法规，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_00c0b51e63f3_1 : Rule :=
  ⟨"传承洞庭山碧螺春茶文化", "加强洞庭山碧螺春茶品牌保护", ["保障和提升洞庭山碧螺春茶的品质", "促进洞庭山碧螺春茶产业持续健康发展"], (some "根据有关法律、法规"), (some "结合本市实际")⟩
theorem rule_00c0b51e63f3_1 (e : Evidence) :
    review check_00c0b51e63f3_1 e = .allSupported ↔ aligned check_00c0b51e63f3_1 e :=
  allSupported_iff check_00c0b51e63f3_1 e
example : tests check_00c0b51e63f3_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《苏州市消防条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612834e46a74ef
原文节选
第一条（节选）　为了预防火灾和减少火灾危害，加强应急救援工作，保障人身、财产安全，维护公共安全，根据《中华人民共和国消防法》、《江苏省消防条例》等法律、法规，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_cc9c866624d6_1 : Rule :=
  ⟨"预防火灾和减少火灾危害", "加强应急救援工作", ["保障人身、财产安全", "维护公共安全"], (some "根据《中华人民共和国消防法》、《江苏省消防条例》等法律、法规"), (some "结合本市实际")⟩
theorem rule_cc9c866624d6_1 (e : Evidence) :
    review check_cc9c866624d6_1 e = .allSupported ↔ aligned check_cc9c866624d6_1 e :=
  allSupported_iff check_cc9c866624d6_1 e
example : tests check_cc9c866624d6_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《苏州市生态补偿条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c66013072c
原文节选
第一条（节选）　为了完善生态补偿机制，促进生态环境保护，提升生态文明建设水平，根据有关法律、法规，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_e4caa582a66f_1 : Rule :=
  ⟨"完善生态补偿机制", "促进生态环境保护", ["提升生态文明建设水平"], (some "根据有关法律、法规"), (some "结合本市实际")⟩
theorem rule_e4caa582a66f_1 (e : Evidence) :
    review check_e4caa582a66f_1 e = .allSupported ↔ aligned check_e4caa582a66f_1 e :=
  allSupported_iff check_e4caa582a66f_1 e
example : tests check_e4caa582a66f_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《苏州市生活垃圾分类管理条例》
https://flk.npc.gov.cn/detail?id=ff80818182ee3ce70182f186651205b6
原文节选
第一条（节选）　为了加强生活垃圾分类管理，改善人居环境，实现生活垃圾减量化、资源化和无害化处置，促进生态文明建设和经济社会可持续发展，根据《中华人民共和国固体废物污染环境防治法》《中华人民共和国循环经济促进法》《江苏省城市市容和环境卫生管理条例》等法律、法规，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_bf401be61809_1 : Rule :=
  ⟨"加强生活垃圾分类管理", "改善人居环境", ["实现生活垃圾减量化、资源化和无害化处置", "促进生态文明建设和经济社会可持续发展"], (some "根据《中华人民共和国固体废物污染环境防治法》《中华人民共和国循环经济促进法》《江苏省城市市容和环境卫生管理条例》等法律、法规"), (some "结合本市实际")⟩
theorem rule_bf401be61809_1 (e : Evidence) :
    review check_bf401be61809_1 e = .allSupported ↔ aligned check_bf401be61809_1 e :=
  allSupported_iff check_bf401be61809_1 e
example : tests check_bf401be61809_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《苏州市电梯安全条例》
https://flk.npc.gov.cn/detail?id=ff8081817cbae136017cc618642139e0
原文节选
第一条（节选）　为了加强电梯安全工作，预防和减少事故，保障人身和财产安全，根据《中华人民共和国特种设备安全法》、国务院《特种设备安全监察条例》和《江苏省特种设备安全条例》等法律、法规，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_e4260a4354b5_1 : Rule :=
  ⟨"加强电梯安全工作", "预防和减少事故", ["保障人身和财产安全"], (some "根据《中华人民共和国特种设备安全法》、国务院《特种设备安全监察条例》和《江苏省特种设备安全条例》等法律、法规"), (some "结合本市实际")⟩
theorem rule_e4260a4354b5_1 (e : Evidence) :
    review check_e4260a4354b5_1 e = .allSupported ↔ aligned check_e4260a4354b5_1 e :=
  allSupported_iff check_e4260a4354b5_1 e
example : tests check_e4260a4354b5_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《苏州市知识产权保护与促进条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0192b3131d0d747a
原文节选
第一条（节选）　为了加强知识产权保护，促进知识产权创造与运用，激发全社会创新活力，推动新质生产力发展，推进知识产权强市建设，根据《中华人民共和国专利法》、《中华人民共和国商标法》、《中华人民共和国著作权法》、《江苏省知识产权促进和保护条例》等法律、法规，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_8b84fdd07b63_1 : Rule :=
  ⟨"加强知识产权保护", "促进知识产权创造与运用", ["激发全社会创新活力", "推动新质生产力发展", "推进知识产权强市建设"], (some "根据《中华人民共和国专利法》、《中华人民共和国商标法》、《中华人民共和国著作权法》、《江苏省知识产权促进和保护条例》等法律、法规"), (some "结合本市实际")⟩
theorem rule_8b84fdd07b63_1 (e : Evidence) :
    review check_8b84fdd07b63_1 e = .allSupported ↔ aligned check_8b84fdd07b63_1 e :=
  allSupported_iff check_8b84fdd07b63_1 e
example : tests check_8b84fdd07b63_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《苏州市禁止猎捕陆生野生动物条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd40175884f2c1551e5
原文节选
第一条（节选）　为了保护陆生野生动物资源，切实保障人民群众生命健康安全，促进生态文明建设，根据《中华人民共和国野生动物保护法》《全国人民代表大会常务委员会关于全面禁止非法野生动物交易、革除滥食野生动物陋习、切实保障人民群众生命健康安全的决定》《江苏省野生动物保护条例》等有关法律、法规，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_106e6fd3205b_1 : Rule :=
  ⟨"保护陆生野生动物资源", "切实保障人民群众生命健康安全", ["促进生态文明建设"], (some "根据《中华人民共和国野生动物保护法》《全国人民代表大会常务委员会关于全面禁止非法野生动物交易、革除滥食野生动物陋习、切实保障人民群众生命健康安全的决定》《江苏省野生动物保护条例》等有关法律、法规"), (some "结合本市实际")⟩
theorem rule_106e6fd3205b_1 (e : Evidence) :
    review check_106e6fd3205b_1 e = .allSupported ↔ aligned check_106e6fd3205b_1 e :=
  allSupported_iff check_106e6fd3205b_1 e
example : tests check_106e6fd3205b_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《苏州市科技创新促进条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601967bd5cdcd1ca7
原文节选
第一条（节选）　为了深入实施科教兴市战略、人才强市战略、创新驱动发展战略，发挥科技第一生产力、人才第一资源、创新第一动力的作用，加快高水平创新型城市建设，根据《中华人民共和国科学技术进步法》《江苏省科学技术进步条例》等有关法律、法规，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_89dce6e46fe9_1 : Rule :=
  ⟨"深入实施科教兴市战略、人才强市战略、创新驱动发展战略", "发挥科技第一生产力、人才第一资源、创新第一动力的作用", ["加快高水平创新型城市建设"], (some "根据《中华人民共和国科学技术进步法》《江苏省科学技术进步条例》等有关法律、法规"), (some "结合本市实际")⟩
theorem rule_89dce6e46fe9_1 (e : Evidence) :
    review check_89dce6e46fe9_1 e = .allSupported ↔ aligned check_89dce6e46fe9_1 e :=
  allSupported_iff check_89dce6e46fe9_1 e
example : tests check_89dce6e46fe9_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《苏州市精神卫生条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c101703cc78828558f
原文节选
第一条（节选）　为了发展精神卫生事业，规范精神卫生服务，保障精神障碍患者的合法权益，促进全民心理健康，根据《中华人民共和国精神卫生法》和有关法律、法规，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_d5bf01dbb330_1 : Rule :=
  ⟨"发展精神卫生事业", "规范精神卫生服务", ["保障精神障碍患者的合法权益", "促进全民心理健康"], (some "根据《中华人民共和国精神卫生法》和有关法律、法规"), (some "结合本市实际")⟩
theorem rule_d5bf01dbb330_1 (e : Evidence) :
    review check_d5bf01dbb330_1 e = .allSupported ↔ aligned check_d5bf01dbb330_1 e :=
  allSupported_iff check_d5bf01dbb330_1 e
example : tests check_d5bf01dbb330_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《苏州市终身学习促进条例》
https://flk.npc.gov.cn/detail?id=ff80818186548a9001865814381968a8
原文节选
第一条（节选）　为了构建服务全民的终身学习体系，保障市民终身学习的权利，推动市民终身学习，促进人的全面发展，推进学习型社会建设，根据《中华人民共和国教育法》等法律、法规，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_20e22f94e454_1 : Rule :=
  ⟨"构建服务全民的终身学习体系", "保障市民终身学习的权利", ["推动市民终身学习", "促进人的全面发展", "推进学习型社会建设"], (some "根据《中华人民共和国教育法》等法律、法规"), (some "结合本市实际")⟩
theorem rule_20e22f94e454_1 (e : Evidence) :
    review check_20e22f94e454_1 e = .allSupported ↔ aligned check_20e22f94e454_1 e :=
  allSupported_iff check_20e22f94e454_1 e
example : tests check_20e22f94e454_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《苏州市节约用水条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a083ffb4012c00
原文节选
第一条（节选）　为了促进节约用水，提高水资源利用效率，保护生态环境，促进经济社会可持续发展，根据《中华人民共和国生态环境法典》、《中华人民共和国水法》、《中华人民共和国循环经济促进法》、《江苏省节约用水条例》等法律、法规，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_768ada05973f_1 : Rule :=
  ⟨"促进节约用水", "提高水资源利用效率", ["保护生态环境", "促进经济社会可持续发展"], (some "根据《中华人民共和国生态环境法典》、《中华人民共和国水法》、《中华人民共和国循环经济促进法》、《江苏省节约用水条例》等法律、法规"), (some "结合本市实际")⟩
theorem rule_768ada05973f_1 (e : Evidence) :
    review check_768ada05973f_1 e = .allSupported ↔ aligned check_768ada05973f_1 e :=
  allSupported_iff check_768ada05973f_1 e
example : tests check_768ada05973f_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《苏州市轨道交通条例》
https://flk.npc.gov.cn/detail?id=ff808181842c261c018435dcdbde1907
原文节选
第一条（节选）　为了促进轨道交通事业发展，规范轨道交通管理，保障轨道交通安全，维护轨道交通各方主体的合法权益，根据有关法律、法规，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_b805f67a0e0e_1 : Rule :=
  ⟨"促进轨道交通事业发展", "规范轨道交通管理", ["保障轨道交通安全", "维护轨道交通各方主体的合法权益"], (some "根据有关法律、法规"), (some "结合本市实际")⟩
theorem rule_b805f67a0e0e_1 (e : Evidence) :
    review check_b805f67a0e0e_1 e = .allSupported ↔ aligned check_b805f67a0e0e_1 e :=
  allSupported_iff check_b805f67a0e0e_1 e
example : tests check_b805f67a0e0e_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《苏州市道路交通安全条例》
https://flk.npc.gov.cn/detail?id=ff80818182ee363f0182f1861af20604
原文节选
第一条（节选）　为了保障道路交通安全、有序、畅通，保护人身安全，维护公民、法人和其他组织的财产安全及其他合法权益，根据《中华人民共和国道路交通安全法》《中华人民共和国道路交通安全法实施条例》《江苏省道路交通安全条例》等法律、法规，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_8c99fac24514_1 : Rule :=
  ⟨"保障道路交通安全、有序、畅通", "保护人身安全", ["维护公民、法人和其他组织的财产安全及其他合法权益"], (some "根据《中华人民共和国道路交通安全法》《中华人民共和国道路交通安全法实施条例》《江苏省道路交通安全条例》等法律、法规"), (some "结合本市实际")⟩
theorem rule_8c99fac24514_1 (e : Evidence) :
    review check_8c99fac24514_1 e = .allSupported ↔ aligned check_8c99fac24514_1 e :=
  allSupported_iff check_8c99fac24514_1 e
example : tests check_8c99fac24514_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《苏州市道路运输条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb617a3f0f0161c6564c4d05e9
原文节选
第一条（节选）　为了规范道路运输市场，保障道路运输安全，维护道路运输经营者和有关当事人的合法权益，促进道路运输业健康发展，根据《中华人民共和国道路运输条例》、《江苏省道路运输条例》等法律、法规，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_03489d847355_1 : Rule :=
  ⟨"规范道路运输市场", "保障道路运输安全", ["维护道路运输经营者和有关当事人的合法权益", "促进道路运输业健康发展"], (some "根据《中华人民共和国道路运输条例》、《江苏省道路运输条例》等法律、法规"), (some "结合本市实际")⟩
theorem rule_03489d847355_1 (e : Evidence) :
    review check_03489d847355_1 e = .allSupported ↔ aligned check_03489d847355_1 e :=
  allSupported_iff check_03489d847355_1 e
example : tests check_03489d847355_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《苏州市阳澄湖水源水质保护条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440bbc01a19a1ce82f7c95
原文节选
第一条（节选）　为了保护阳澄湖水源水质，防治水污染，改善水生态环境，保障饮用水水源安全、公众健康和生态环境权益，推动绿色低碳发展，根据《中华人民共和国生态环境法典》等法律、法规，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_82c769c05924_1 : Rule :=
  ⟨"保护阳澄湖水源水质", "防治水污染", ["改善水生态环境", "保障饮用水水源安全、公众健康和生态环境权益", "推动绿色低碳发展"], (some "根据《中华人民共和国生态环境法典》等法律、法规"), (some "结合本市实际")⟩
theorem rule_82c769c05924_1 (e : Evidence) :
    review check_82c769c05924_1 e = .allSupported ↔ aligned check_82c769c05924_1 e :=
  allSupported_iff check_82c769c05924_1 e
example : tests check_82c769c05924_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《苏州市非物质文化遗产保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c8c229099a
原文节选
第一条（节选）　为了保护非物质文化遗产，继承和弘扬优秀传统文化，根据《中华人民共和国非物质文化遗产法》、《江苏省非物质文化遗产保护条例》等法律、法规，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_188240b1d970_1 : Rule :=
  ⟨"保护非物质文化遗产", "继承和弘扬优秀传统文化", [], (some "根据《中华人民共和国非物质文化遗产法》、《江苏省非物质文化遗产保护条例》等法律、法规"), (some "结合本市实际")⟩
theorem rule_188240b1d970_1 (e : Evidence) :
    review check_188240b1d970_1 e = .allSupported ↔ aligned check_188240b1d970_1 e :=
  allSupported_iff check_188240b1d970_1 e
example : tests check_188240b1d970_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

end LocalLaw.Supplement

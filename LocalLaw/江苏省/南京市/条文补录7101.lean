import LocalLaw.StatedAims

/- 第一条的立法目的按并列短语分项建模，不给目的排序或赋权。
制定依据和地方实际另列为背景。给定同一方案对各目的的影响，区分支持、冲突和证据不足。
这只是目的对照，不由此认定具体义务、效力或方案合法性。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.StatedAims

/- 《南京历史文化名城保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f396019db841c818642f
原文节选
第一条（节选）　为了加强南京历史文化名城保护，传承和弘扬中华优秀传统文化，统筹协调历史文化保护利用与经济社会发展，根据《中华人民共和国城乡规划法》、《中华人民共和国文物保护法》和国务院《历史文化名城名镇名村保护条例》等法律、法规，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_9c6f3c48c5e0_1 : Rule :=
  ⟨"加强南京历史文化名城保护", "传承和弘扬中华优秀传统文化", ["统筹协调历史文化保护利用与经济社会发展"], (some "根据《中华人民共和国城乡规划法》、《中华人民共和国文物保护法》和国务院《历史文化名城名镇名村保护条例》等法律、法规"), (some "结合本市实际")⟩
theorem rule_9c6f3c48c5e0_1 (e : Evidence) :
    review check_9c6f3c48c5e0_1 e = .allSupported ↔ aligned check_9c6f3c48c5e0_1 e :=
  allSupported_iff check_9c6f3c48c5e0_1 e
example : tests check_9c6f3c48c5e0_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《南京市人民代表大会关于审查批准和监督国民经济和社会发展计划及财政预算、决算的规定》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127daacda1991
原文节选
第一条（节选）　为了保障南京市人民代表大会及其常务委员会正确行使宪法和法律赋予的职权，规范市国民经济和社会发展计划（以下简称计划）和财政预算、决算（以下简称预算、决算）以及其执行情况报告的审查批准和监督的程序，提高审查质量和效果，根据《中华人民共和国宪法》、《中华人民共和国地方各级人民代表大会和地方各级人民政府组织法》、《中华人民共和国预算法》及有关法律、法规，结合本市实际，制定本规定。
并列立法目的与制定依据
-/
def check_553514854e2c_1 : Rule :=
  ⟨"保障南京市人民代表大会及其常务委员会正确行使宪法和法律赋予的职权", "规范市国民经济和社会发展计划（以下简称计划）和财政预算、决算（以下简称预算、决算）以及其执行情况报告的审查批准和监督的程序", ["提高审查质量和效果"], (some "根据《中华人民共和国宪法》、《中华人民共和国地方各级人民代表大会和地方各级人民政府组织法》、《中华人民共和国预算法》及有关法律、法规"), (some "结合本市实际")⟩
theorem rule_553514854e2c_1 (e : Evidence) :
    review check_553514854e2c_1 e = .allSupported ↔ aligned check_553514854e2c_1 e :=
  allSupported_iff check_553514854e2c_1 e
example : tests check_553514854e2c_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《南京市人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=ff8081818f19d70e018f613c3d365380
原文节选
第一条（节选）　为了保障市人民代表大会依法有序行使职权，提高议事质量和效率，根据《中华人民共和国宪法》《中华人民共和国地方各级人民代表大会和地方各级人民政府组织法》《中华人民共和国全国人民代表大会和地方各级人民代表大会选举法》《中华人民共和国全国人民代表大会和地方各级人民代表大会代表法》等法律规定，结合本市实际，制定本规则。
并列立法目的与制定依据
-/
def check_7790d977aa8b_1 : Rule :=
  ⟨"保障市人民代表大会依法有序行使职权", "提高议事质量和效率", [], (some "根据《中华人民共和国宪法》《中华人民共和国地方各级人民代表大会和地方各级人民政府组织法》《中华人民共和国全国人民代表大会和地方各级人民代表大会选举法》《中华人民共和国全国人民代表大会和地方各级人民代表大会代表法》等法律规定"), (some "结合本市实际")⟩
theorem rule_7790d977aa8b_1 (e : Evidence) :
    review check_7790d977aa8b_1 e = .allSupported ↔ aligned check_7790d977aa8b_1 e :=
  allSupported_iff check_7790d977aa8b_1 e
example : tests check_7790d977aa8b_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《南京市企业国有资产监督管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c4c59d059b
原文节选
第一条（节选）　为了加强企业国有资产监督管理，提高国有资本运营效率，实现国有资产保值增值，增强国有经济活力和抗风险能力，根据《中华人民共和国企业国有资产法》、《中华人民共和国公司法》等法律、法规，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_7eb19cb50f17_1 : Rule :=
  ⟨"加强企业国有资产监督管理", "提高国有资本运营效率", ["实现国有资产保值增值", "增强国有经济活力和抗风险能力"], (some "根据《中华人民共和国企业国有资产法》、《中华人民共和国公司法》等法律、法规"), (some "结合本市实际")⟩
theorem rule_7eb19cb50f17_1 (e : Evidence) :
    review check_7eb19cb50f17_1 e = .allSupported ↔ aligned check_7eb19cb50f17_1 e :=
  allSupported_iff check_7eb19cb50f17_1 e
example : tests check_7eb19cb50f17_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《南京市住宅物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819150415e01919d5ba4fb6f37
原文节选
第一条（节选）　为了规范住宅物业管理活动，维护物业管理各方的合法权益，营造良好的居住环境，促进和谐社区建设，根据《中华人民共和国民法典》、国务院《物业管理条例》《江苏省物业管理条例》等法律、法规，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_0d36b2fd5de1_1 : Rule :=
  ⟨"规范住宅物业管理活动", "维护物业管理各方的合法权益", ["营造良好的居住环境", "促进和谐社区建设"], (some "根据《中华人民共和国民法典》、国务院《物业管理条例》《江苏省物业管理条例》等法律、法规"), (some "结合本市实际")⟩
theorem rule_0d36b2fd5de1_1 (e : Evidence) :
    review check_0d36b2fd5de1_1 e = .allSupported ↔ aligned check_0d36b2fd5de1_1 e :=
  allSupported_iff check_0d36b2fd5de1_1 e
example : tests check_0d36b2fd5de1_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《南京市住房公积金管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127dac31419a5
原文节选
第一条（节选）　为了加强住房公积金管理，维护住房公积金所有者的合法权益，促进城镇住房建设，提高居民居住水平，根据国务院《住房公积金管理条例》及有关法律、法规，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_3bb4f3e4859a_1 : Rule :=
  ⟨"加强住房公积金管理", "维护住房公积金所有者的合法权益", ["促进城镇住房建设", "提高居民居住水平"], (some "根据国务院《住房公积金管理条例》及有关法律、法规"), (some "结合本市实际")⟩
theorem rule_3bb4f3e4859a_1 (e : Evidence) :
    review check_3bb4f3e4859a_1 e = .allSupported ↔ aligned check_3bb4f3e4859a_1 e :=
  allSupported_iff check_3bb4f3e4859a_1 e
example : tests check_3bb4f3e4859a_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《南京市体育经营活动管理条例》
https://flk.npc.gov.cn/detail?id=ff80818198a7ecd40198f37e1a100afe
原文节选
第一条（节选）　为了规范体育经营活动，保护体育消费者、体育经营者的合法权益，促进体育消费，推动体育事业发展，根据《中华人民共和国体育法》、国务院《全民健身条例》等有关法律、法规，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_74cb355ed501_1 : Rule :=
  ⟨"规范体育经营活动", "保护体育消费者、体育经营者的合法权益", ["促进体育消费", "推动体育事业发展"], (some "根据《中华人民共和国体育法》、国务院《全民健身条例》等有关法律、法规"), (some "结合本市实际")⟩
theorem rule_74cb355ed501_1 (e : Evidence) :
    review check_74cb355ed501_1 e = .allSupported ↔ aligned check_74cb355ed501_1 e :=
  allSupported_iff check_74cb355ed501_1 e
example : tests check_74cb355ed501_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《南京市供水和节约用水管理条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd4017588060bbd50cd
原文节选
第一条（节选）　为了加强供水和节约用水（以下称供节水）管理，保障供水用水安全和质量，建设节水型社会，根据《中华人民共和国水法》、国务院《城市供水条例》《江苏省城乡供水管理条例》《江苏省节约用水条例》等有关法律、法规，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_489c86034bc0_1 : Rule :=
  ⟨"加强供水和节约用水（以下称供节水）管理", "保障供水用水安全和质量", ["建设节水型社会"], (some "根据《中华人民共和国水法》、国务院《城市供水条例》《江苏省城乡供水管理条例》《江苏省节约用水条例》等有关法律、法规"), (some "结合本市实际")⟩
theorem rule_489c86034bc0_1 (e : Evidence) :
    review check_489c86034bc0_1 e = .allSupported ↔ aligned check_489c86034bc0_1 e :=
  allSupported_iff check_489c86034bc0_1 e
example : tests check_489c86034bc0_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《南京市公共客运管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c3c5b204a9
原文节选
第一条（节选）　为了加强公共客运管理，规范公共客运市场秩序，提高服务质量，保障乘客、经营者及其从业人员的合法权益，促进公共客运城乡一体化发展，根据有关法律、法规，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_ea838167428b_1 : Rule :=
  ⟨"加强公共客运管理", "规范公共客运市场秩序", ["提高服务质量", "保障乘客、经营者及其从业人员的合法权益", "促进公共客运城乡一体化发展"], (some "根据有关法律、法规"), (some "结合本市实际")⟩
theorem rule_ea838167428b_1 (e : Evidence) :
    review check_ea838167428b_1 e = .allSupported ↔ aligned check_ea838167428b_1 e :=
  allSupported_iff check_ea838167428b_1 e
example : tests check_ea838167428b_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《南京市公路路政管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128927102490f
原文节选
第一条（节选）　为了加强公路路政管理，保障公路完好、安全、畅通，适应经济和社会发展的需要，根据国家有关法律、法规，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_62b28c224f87_1 : Rule :=
  ⟨"加强公路路政管理", "保障公路完好、安全、畅通", ["适应经济和社会发展的需要"], (some "根据国家有关法律、法规"), (some "结合本市实际")⟩
theorem rule_62b28c224f87_1 (e : Evidence) :
    review check_62b28c224f87_1 e = .allSupported ↔ aligned check_62b28c224f87_1 e :=
  allSupported_iff check_62b28c224f87_1 e
example : tests check_62b28c224f87_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《南京市养老服务条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c101703c85a6495499
原文节选
第一条（节选）　为了应对人口老龄化，规范养老服务工作，提升养老服务质量，保障老年人合法权益，根据《中华人民共和国老年人权益保障法》《江苏省养老服务条例》等法律、法规，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_bec7f38206cb_1 : Rule :=
  ⟨"应对人口老龄化", "规范养老服务工作", ["提升养老服务质量", "保障老年人合法权益"], (some "根据《中华人民共和国老年人权益保障法》《江苏省养老服务条例》等法律、法规"), (some "结合本市实际")⟩
theorem rule_bec7f38206cb_1 (e : Evidence) :
    review check_bec7f38206cb_1 e = .allSupported ↔ aligned check_bec7f38206cb_1 e :=
  allSupported_iff check_bec7f38206cb_1 e
example : tests check_bec7f38206cb_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《南京市农村公路条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127cf2f770f11
原文节选
第一条（节选）　为加强农村公路规划、建设、养护和管理，促进农村公路持续健康发展，加快城乡统筹发展进程，根据《中华人民共和国公路法》、《江苏省公路条例》等法律、法规，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_a7603b28a18e_1 : Rule :=
  ⟨"加强农村公路规划、建设、养护和管理", "促进农村公路持续健康发展", ["加快城乡统筹发展进程"], (some "根据《中华人民共和国公路法》、《江苏省公路条例》等法律、法规"), (some "结合本市实际")⟩
theorem rule_a7603b28a18e_1 (e : Evidence) :
    review check_a7603b28a18e_1 e = .allSupported ↔ aligned check_a7603b28a18e_1 e :=
  allSupported_iff check_a7603b28a18e_1 e
example : tests check_a7603b28a18e_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《南京市农田水利条例》
https://flk.npc.gov.cn/detail?id=ff80818182ee363f0182f16c306f04e7
原文节选
第一条（节选）　为了加强农田水利建设和管理，提高农业综合生产能力，促进农业可持续发展，根据《中华人民共和国水法》等有关法律、法规，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_48671c1c494c_1 : Rule :=
  ⟨"加强农田水利建设和管理", "提高农业综合生产能力", ["促进农业可持续发展"], (some "根据《中华人民共和国水法》等有关法律、法规"), (some "结合本市实际")⟩
theorem rule_48671c1c494c_1 (e : Evidence) :
    review check_48671c1c494c_1 e = .allSupported ↔ aligned check_48671c1c494c_1 e :=
  allSupported_iff check_48671c1c494c_1 e
example : tests check_48671c1c494c_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《南京市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d3bc018f613329eb54f3
原文节选
第一条（节选）　为了规范制定地方性法规活动，提高立法质量，发挥立法的引领和推动作用，全面推进依法治市，根据《中华人民共和国地方各级人民代表大会和地方各级人民政府组织法》《中华人民共和国立法法》和《江苏省制定和批准地方性法规条例》等法律、法规的规定，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_6e31a4b6b7a9_1 : Rule :=
  ⟨"规范制定地方性法规活动", "提高立法质量", ["发挥立法的引领和推动作用", "全面推进依法治市"], (some "根据《中华人民共和国地方各级人民代表大会和地方各级人民政府组织法》《中华人民共和国立法法》和《江苏省制定和批准地方性法规条例》等法律、法规的规定"), (some "结合本市实际")⟩
theorem rule_6e31a4b6b7a9_1 (e : Evidence) :
    review check_6e31a4b6b7a9_1 e = .allSupported ↔ aligned check_6e31a4b6b7a9_1 e :=
  allSupported_iff check_6e31a4b6b7a9_1 e
example : tests check_6e31a4b6b7a9_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《南京市商品交易市场管理条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d430176d1db74e65971
原文节选
第一条（节选）　为了加强商品交易市场规划、建设和管理，规范商品交易市场秩序，保护经营者和消费者的合法权益，促进商品交易市场健康发展，根据有关法律、法规，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_6b0c94a089c5_1 : Rule :=
  ⟨"加强商品交易市场规划、建设和管理", "规范商品交易市场秩序", ["保护经营者和消费者的合法权益", "促进商品交易市场健康发展"], (some "根据有关法律、法规"), (some "结合本市实际")⟩
theorem rule_6b0c94a089c5_1 (e : Evidence) :
    review check_6b0c94a089c5_1 e = .allSupported ↔ aligned check_6b0c94a089c5_1 e :=
  allSupported_iff check_6b0c94a089c5_1 e
example : tests check_6b0c94a089c5_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《南京市固体废物污染环境防治条例》
https://flk.npc.gov.cn/detail?id=ff8081818a1cb709018a24ff766d20df
原文节选
第一条（节选）　为了保护和改善生态环境，合理利用资源，防治固体废物污染环境，保障公众健康，维护生态安全，推进生态文明建设，促进经济社会可持续发展，根据《中华人民共和国固体废物污染环境防治法》《江苏省固体废物污染环境防治条例》等法律、法规，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_121b064c85d5_1 : Rule :=
  ⟨"保护和改善生态环境", "合理利用资源", ["防治固体废物污染环境", "保障公众健康", "维护生态安全", "推进生态文明建设", "促进经济社会可持续发展"], (some "根据《中华人民共和国固体废物污染环境防治法》《江苏省固体废物污染环境防治条例》等法律、法规"), (some "结合本市实际")⟩
theorem rule_121b064c85d5_1 (e : Evidence) :
    review check_121b064c85d5_1 e = .allSupported ↔ aligned check_121b064c85d5_1 e :=
  allSupported_iff check_121b064c85d5_1 e
example : tests check_121b064c85d5_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《南京市国土空间规划条例》
https://flk.npc.gov.cn/detail?id=ff808181857bbb76018584cb00a0100d
原文节选
第一条（节选）　为了建立和完善本市国土空间规划体系，实现国土空间有效保护和合理利用，提升国土空间治理体系和治理能力现代化水平，促进经济社会可持续发展，根据有关法律、法规和国家规定，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_569a40208a01_1 : Rule :=
  ⟨"建立和完善本市国土空间规划体系", "实现国土空间有效保护和合理利用", ["提升国土空间治理体系和治理能力现代化水平", "促进经济社会可持续发展"], (some "根据有关法律、法规和国家规定"), (some "结合本市实际")⟩
theorem rule_569a40208a01_1 (e : Evidence) :
    review check_569a40208a01_1 e = .allSupported ↔ aligned check_569a40208a01_1 e :=
  allSupported_iff check_569a40208a01_1 e
example : tests check_569a40208a01_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《南京市地下文物保护条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb65c68cfd0167df8725834289
原文节选
第一条（节选）　为了加强地下文物的保护和管理，促进文物保护和城市建设协调发展，根据《中华人民共和国文物保护法》《江苏省文物保护条例》等有关法律、法规，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_e5fb432bb24b_1 : Rule :=
  ⟨"加强地下文物的保护和管理", "促进文物保护和城市建设协调发展", [], (some "根据《中华人民共和国文物保护法》《江苏省文物保护条例》等有关法律、法规"), (some "结合本市实际")⟩
theorem rule_e5fb432bb24b_1 (e : Evidence) :
    review check_e5fb432bb24b_1 e = .allSupported ↔ aligned check_e5fb432bb24b_1 e :=
  allSupported_iff check_e5fb432bb24b_1 e
example : tests check_e5fb432bb24b_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《南京市地名管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128739641318a
原文节选
第一条（节选）　为加强地名管理，实现地名标准化、规范化，适应经济社会发展、人民生活和文化传承需要，根据《地名管理条例》等法律、法规，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_607306b04582_1 : Rule :=
  ⟨"加强地名管理", "实现地名标准化、规范化", ["适应经济社会发展、人民生活和文化传承需要"], (some "根据《地名管理条例》等法律、法规"), (some "结合本市实际")⟩
theorem rule_607306b04582_1 (e : Evidence) :
    review check_607306b04582_1 e = .allSupported ↔ aligned check_607306b04582_1 e :=
  allSupported_iff check_607306b04582_1 e
example : tests check_607306b04582_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《南京市城乡居民最低生活保障条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612885a51d3d77
原文节选
第一条（节选）　为了保障城乡居民的基本生活，规范和完善最低生活保障制度，根据有关法律、法规的规定，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_70a9780dd790_1 : Rule :=
  ⟨"保障城乡居民的基本生活", "规范和完善最低生活保障制度", [], (some "根据有关法律、法规的规定"), (some "结合本市实际")⟩
theorem rule_70a9780dd790_1 (e : Evidence) :
    review check_70a9780dd790_1 e = .allSupported ↔ aligned check_70a9780dd790_1 e :=
  allSupported_iff check_70a9780dd790_1 e
example : tests check_70a9780dd790_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《南京市城市数字治理若干规定》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b019540ec4ffc0475
原文节选
第一条（节选）　为提升城市数字治理水平，优化公共服务效能，推动城市治理体系和治理能力现代化，根据有关法律、法规，结合本市实际，制定本规定。
并列立法目的与制定依据
-/
def check_b209d5eb9e30_1 : Rule :=
  ⟨"提升城市数字治理水平", "优化公共服务效能", ["推动城市治理体系和治理能力现代化"], (some "根据有关法律、法规"), (some "结合本市实际")⟩
theorem rule_b209d5eb9e30_1 (e : Evidence) :
    review check_b209d5eb9e30_1 e = .allSupported ↔ aligned check_b209d5eb9e30_1 e :=
  allSupported_iff check_b209d5eb9e30_1 e
example : tests check_b209d5eb9e30_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《南京市城市治理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c3d42d04b9
原文节选
第一条（节选）　为了推动公众参与城市治理，提高城市管理和服务水平，建设宜居城市和幸福城市，根据有关法律、法规，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_d8a6dd6de064_1 : Rule :=
  ⟨"推动公众参与城市治理", "提高城市管理和服务水平", ["建设宜居城市和幸福城市"], (some "根据有关法律、法规"), (some "结合本市实际")⟩
theorem rule_d8a6dd6de064_1 (e : Evidence) :
    review check_d8a6dd6de064_1 e = .allSupported ↔ aligned check_d8a6dd6de064_1 e :=
  allSupported_iff check_d8a6dd6de064_1 e
example : tests check_d8a6dd6de064_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《南京市城市道路设施管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161288dfc9a4456
原文节选
第一条（节选）　为加强城市道路设施的管理，充分发挥其使用功能，促进经济和社会发展，根据有关法律、法规规定，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_bb4c8abab332_1 : Rule :=
  ⟨"加强城市道路设施的管理", "充分发挥其使用功能", ["促进经济和社会发展"], (some "根据有关法律、法规规定"), (some "结合本市实际")⟩
theorem rule_bb4c8abab332_1 (e : Evidence) :
    review check_bb4c8abab332_1 e = .allSupported ↔ aligned check_bb4c8abab332_1 e :=
  allSupported_iff check_bb4c8abab332_1 e
example : tests check_bb4c8abab332_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《南京市大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a0803b50c419e6
原文节选
第一条（节选）　为了防治大气污染和生态破坏，保护和改善环境，保障公众健康，推进生态文明建设，推动绿色低碳发展，根据《中华人民共和国生态环境法典》、《江苏省大气污染防治条例》等法律、法规，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_7be9f2a3a457_1 : Rule :=
  ⟨"防治大气污染和生态破坏", "保护和改善环境", ["保障公众健康", "推进生态文明建设", "推动绿色低碳发展"], (some "根据《中华人民共和国生态环境法典》、《江苏省大气污染防治条例》等法律、法规"), (some "结合本市实际")⟩
theorem rule_7be9f2a3a457_1 (e : Evidence) :
    review check_7be9f2a3a457_1 e = .allSupported ↔ aligned check_7be9f2a3a457_1 e :=
  allSupported_iff check_7be9f2a3a457_1 e
example : tests check_7be9f2a3a457_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《南京市夫子庙秦淮风光带风景名胜区条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d430176d1bc4957593a
原文节选
第一条（节选）　为了加强夫子庙秦淮风光带风景名胜区的保护和管理，合理利用风景名胜资源，根据国务院《风景名胜区条例》《江苏省风景名胜区管理条例》等法规，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_76c6519fcf02_1 : Rule :=
  ⟨"加强夫子庙秦淮风光带风景名胜区的保护和管理", "合理利用风景名胜资源", [], (some "根据国务院《风景名胜区条例》《江苏省风景名胜区管理条例》等法规"), (some "结合本市实际")⟩
theorem rule_76c6519fcf02_1 (e : Evidence) :
    review check_76c6519fcf02_1 e = .allSupported ↔ aligned check_76c6519fcf02_1 e :=
  allSupported_iff check_76c6519fcf02_1 e
example : tests check_76c6519fcf02_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《南京市奖励和保护见义勇为人员条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c4b8ae058f
原文节选
第一条（节选）　为了弘扬社会正气，保障见义勇为人员的合法权益，规范见义勇为人员的奖励和保护工作，根据《江苏省奖励和保护见义勇为人员条例》等有关法律、法规，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_7f7dfbdd987e_1 : Rule :=
  ⟨"弘扬社会正气", "保障见义勇为人员的合法权益", ["规范见义勇为人员的奖励和保护工作"], (some "根据《江苏省奖励和保护见义勇为人员条例》等有关法律、法规"), (some "结合本市实际")⟩
theorem rule_7f7dfbdd987e_1 (e : Evidence) :
    review check_7f7dfbdd987e_1 e = .allSupported ↔ aligned check_7f7dfbdd987e_1 e :=
  allSupported_iff check_7f7dfbdd987e_1 e
example : tests check_7f7dfbdd987e_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《南京市妇女权益保障条例》
https://flk.npc.gov.cn/detail?id=ff808181927f093101941699661159d1
原文节选
第一条（节选）　为了保障妇女合法权益，促进男女平等和妇女全面发展，根据《中华人民共和国妇女权益保障法》、《江苏省妇女权益保障条例》等法律、法规，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_b4f23f7b5c93_1 : Rule :=
  ⟨"保障妇女合法权益", "促进男女平等和妇女全面发展", [], (some "根据《中华人民共和国妇女权益保障法》、《江苏省妇女权益保障条例》等法律、法规"), (some "结合本市实际")⟩
theorem rule_b4f23f7b5c93_1 (e : Evidence) :
    review check_b4f23f7b5c93_1 e = .allSupported ↔ aligned check_b4f23f7b5c93_1 e :=
  allSupported_iff check_b4f23f7b5c93_1 e
example : tests check_b4f23f7b5c93_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《南京市安全生产条例》
https://flk.npc.gov.cn/detail?id=ff80818188c8b06b018929165ced45c4
原文节选
第一条（节选）　为了加强安全生产工作，防止和减少生产安全事故，保障人民群众生命、财产安全，促进经济社会持续健康发展，根据《中华人民共和国安全生产法》《江苏省安全生产条例》等有关法律、法规，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_6ccc1caf355f_1 : Rule :=
  ⟨"加强安全生产工作", "防止和减少生产安全事故", ["保障人民群众生命、财产安全", "促进经济社会持续健康发展"], (some "根据《中华人民共和国安全生产法》《江苏省安全生产条例》等有关法律、法规"), (some "结合本市实际")⟩
theorem rule_6ccc1caf355f_1 (e : Evidence) :
    review check_6ccc1caf355f_1 e = .allSupported ↔ aligned check_6ccc1caf355f_1 e :=
  allSupported_iff check_6ccc1caf355f_1 e
example : tests check_6ccc1caf355f_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《南京市家政服务条例》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f396019db84b59d364cb
原文节选
第一条（节选）　为了规范家政服务活动，维护家政服务各方的合法权益，促进家政服务业高质量发展，根据有关法律、法规，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_592ed8f3fb06_1 : Rule :=
  ⟨"规范家政服务活动", "维护家政服务各方的合法权益", ["促进家政服务业高质量发展"], (some "根据有关法律、法规"), (some "结合本市实际")⟩
theorem rule_592ed8f3fb06_1 (e : Evidence) :
    review check_592ed8f3fb06_1 e = .allSupported ↔ aligned check_592ed8f3fb06_1 e :=
  allSupported_iff check_592ed8f3fb06_1 e
example : tests check_592ed8f3fb06_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《南京市律师社会责任与执业保障条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0192b2fc16647365
原文节选
第一条（节选）　为了促进和规范律师履行社会责任，依法保障律师执业权利，根据《中华人民共和国律师法》等法律、法规，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_b837f99564d0_1 : Rule :=
  ⟨"促进和规范律师履行社会责任", "依法保障律师执业权利", [], (some "根据《中华人民共和国律师法》等法律、法规"), (some "结合本市实际")⟩
theorem rule_b837f99564d0_1 (e : Evidence) :
    review check_b837f99564d0_1 e = .allSupported ↔ aligned check_b837f99564d0_1 e :=
  allSupported_iff check_b837f99564d0_1 e
example : tests check_b837f99564d0_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《南京市志愿服务条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127cf32f80f15
原文节选
第一条（节选）　为了规范志愿服务活动，保障志愿者、志愿者组织和志愿服务对象的合法权益，促进志愿服务事业发展，推动和谐社会建设，根据宪法和有关法律、法规，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_da3237635d9a_1 : Rule :=
  ⟨"规范志愿服务活动", "保障志愿者、志愿者组织和志愿服务对象的合法权益", ["促进志愿服务事业发展", "推动和谐社会建设"], (some "根据宪法和有关法律、法规"), (some "结合本市实际")⟩
theorem rule_da3237635d9a_1 (e : Evidence) :
    review check_da3237635d9a_1 e = .allSupported ↔ aligned check_da3237635d9a_1 e :=
  allSupported_iff check_da3237635d9a_1 e
example : tests check_da3237635d9a_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《南京市房屋使用安全管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282f1183727f
原文节选
第一条（节选）　为了加强房屋安全管理，保障房屋使用安全，维护公共安全和公众利益，根据国家有关法律、法规，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_6d2f56e34b06_1 : Rule :=
  ⟨"加强房屋安全管理", "保障房屋使用安全", ["维护公共安全和公众利益"], (some "根据国家有关法律、法规"), (some "结合本市实际")⟩
theorem rule_6d2f56e34b06_1 (e : Evidence) :
    review check_6d2f56e34b06_1 e = .allSupported ↔ aligned check_6d2f56e34b06_1 e :=
  allSupported_iff check_6d2f56e34b06_1 e
example : tests check_6d2f56e34b06_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《南京市技术市场促进条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612826e6e6698c
原文节选
第一条（节选）　为了繁荣技术市场，促进科技成果转化，推动经济建设和社会发展，保障当事人的合法权益，根据《中华人民共和国科学技术进步法》、《中华人民共和国合同法》、《中华人民共和国促进科技成果转化法》等法律、法规的规定，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_6746d94ace10_1 : Rule :=
  ⟨"繁荣技术市场", "促进科技成果转化", ["推动经济建设和社会发展", "保障当事人的合法权益"], (some "根据《中华人民共和国科学技术进步法》、《中华人民共和国合同法》、《中华人民共和国促进科技成果转化法》等法律、法规的规定"), (some "结合本市实际")⟩
theorem rule_6746d94ace10_1 (e : Evidence) :
    review check_6746d94ace10_1 e = .allSupported ↔ aligned check_6746d94ace10_1 e :=
  allSupported_iff check_6746d94ace10_1 e
example : tests check_6746d94ace10_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《南京市排水条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb617a3f0f01618cc9bd0a029e
原文节选
第一条（节选）　为了规范排水，保障排水设施完好和安全运行，防治水污染和内涝灾害，保障公民生命财产安全，促进经济社会可持续协调发展，根据《中华人民共和国水污染防治法》、国务院《城镇排水与污水处理条例》等有关法律、法规，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_6c0d80ebec7c_1 : Rule :=
  ⟨"规范排水", "保障排水设施完好和安全运行", ["防治水污染和内涝灾害", "保障公民生命财产安全", "促进经济社会可持续协调发展"], (some "根据《中华人民共和国水污染防治法》、国务院《城镇排水与污水处理条例》等有关法律、法规"), (some "结合本市实际")⟩
theorem rule_6c0d80ebec7c_1 (e : Evidence) :
    review check_6c0d80ebec7c_1 e = .allSupported ↔ aligned check_6c0d80ebec7c_1 e :=
  allSupported_iff check_6c0d80ebec7c_1 e
example : tests check_6c0d80ebec7c_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《南京市教育督导条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb6a291f86016bb718ffca2d22
原文节选
第一条（节选）　为了加强教育督导工作，保证教育法律、法规和国家教育方针、政策的贯彻执行，发展素质教育，提高教育质量，促进教育公平，推进教育治理体系和治理能力建设，根据《中华人民共和国教育法》、国务院《教育督导条例》等法律、法规，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_b2eec7f81bf0_1 : Rule :=
  ⟨"加强教育督导工作", "保证教育法律、法规和国家教育方针、政策的贯彻执行", ["发展素质教育", "提高教育质量", "促进教育公平", "推进教育治理体系和治理能力建设"], (some "根据《中华人民共和国教育法》、国务院《教育督导条例》等法律、法规"), (some "结合本市实际")⟩
theorem rule_b2eec7f81bf0_1 (e : Evidence) :
    review check_b2eec7f81bf0_1 e = .allSupported ↔ aligned check_b2eec7f81bf0_1 e :=
  allSupported_iff check_b2eec7f81bf0_1 e
example : tests check_b2eec7f81bf0_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《南京市旅游市场管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612871c7852fd6
原文节选
第一条（节选）　为了规范旅游市场秩序，维护旅游者和旅游经营者的合法权益，促进旅游业的健康发展，根据有关法律、法规，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_8467310cf4b0_1 : Rule :=
  ⟨"规范旅游市场秩序", "维护旅游者和旅游经营者的合法权益", ["促进旅游业的健康发展"], (some "根据有关法律、法规"), (some "结合本市实际")⟩
theorem rule_8467310cf4b0_1 (e : Evidence) :
    review check_8467310cf4b0_1 e = .allSupported ↔ aligned check_8467310cf4b0_1 e :=
  allSupported_iff check_8467310cf4b0_1 e
example : tests check_8467310cf4b0_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《南京市旅游条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282b3f286e38
原文节选
第一条（节选）　为了保障旅游者、旅游经营者和旅游从业人员的合法权益，规范旅游市场秩序，依法保护、合理开发和综合利用旅游资源，促进旅游业持续健康发展，根据《中华人民共和国旅游法》、《江苏省旅游条例》等有关法律、法规，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_f4392cc579cb_1 : Rule :=
  ⟨"保障旅游者、旅游经营者和旅游从业人员的合法权益", "规范旅游市场秩序", ["依法保护、合理开发和综合利用旅游资源", "促进旅游业持续健康发展"], (some "根据《中华人民共和国旅游法》、《江苏省旅游条例》等有关法律、法规"), (some "结合本市实际")⟩
theorem rule_f4392cc579cb_1 (e : Evidence) :
    review check_f4392cc579cb_1 e = .allSupported ↔ aligned check_f4392cc579cb_1 e :=
  allSupported_iff check_f4392cc579cb_1 e
example : tests check_f4392cc579cb_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《南京市未成年人保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127cb6a4c0bc0
原文节选
第一条（节选）　为了保护未成年人的身心健康，保障未成年人的合法权益，根据《中华人民共和国未成年人保护法》、《江苏省未成年人保护条例》等法律、法规，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_5e2eff7eb2ce_1 : Rule :=
  ⟨"保护未成年人的身心健康", "保障未成年人的合法权益", [], (some "根据《中华人民共和国未成年人保护法》、《江苏省未成年人保护条例》等法律、法规"), (some "结合本市实际")⟩
theorem rule_5e2eff7eb2ce_1 (e : Evidence) :
    review check_5e2eff7eb2ce_1 e = .allSupported ↔ aligned check_5e2eff7eb2ce_1 e :=
  allSupported_iff check_5e2eff7eb2ce_1 e
example : tests check_5e2eff7eb2ce_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《南京市森林消防条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e456512358
原文节选
第一条（节选）　为了预防和扑救森林火灾，保护森林资源，维护公共安全，根据《中华人民共和国森林法》、国务院《森林防火条例》等法律、法规的规定，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_70f6535ed6b5_1 : Rule :=
  ⟨"预防和扑救森林火灾", "保护森林资源", ["维护公共安全"], (some "根据《中华人民共和国森林法》、国务院《森林防火条例》等法律、法规的规定"), (some "结合本市实际")⟩
theorem rule_70f6535ed6b5_1 (e : Evidence) :
    review check_70f6535ed6b5_1 e = .allSupported ↔ aligned check_70f6535ed6b5_1 e :=
  allSupported_iff check_70f6535ed6b5_1 e
example : tests check_70f6535ed6b5_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《南京市水环境保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a0803ac8bc6ec2
原文节选
第一条（节选）　为保护和改善水环境，促进经济社会与环境全面协调可持续发展，根据《中华人民共和国生态环境法典》、《中华人民共和国水法》等法律、法规，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_ef787242ea2c_1 : Rule :=
  ⟨"保护和改善水环境", "促进经济社会与环境全面协调可持续发展", [], (some "根据《中华人民共和国生态环境法典》、《中华人民共和国水法》等法律、法规"), (some "结合本市实际")⟩
theorem rule_ef787242ea2c_1 (e : Evidence) :
    review check_ef787242ea2c_1 e = .allSupported ↔ aligned check_ef787242ea2c_1 e :=
  allSupported_iff check_ef787242ea2c_1 e
example : tests check_ef787242ea2c_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《南京市汤山旅游资源保护条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebff7f51165b7
原文节选
第一条（节选）　为了保护和合理开发利用汤山旅游资源，促进旅游业可持续发展，根据有关法律、法规，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_4e05b612cca1_1 : Rule :=
  ⟨"保护和合理开发利用汤山旅游资源", "促进旅游业可持续发展", [], (some "根据有关法律、法规"), (some "结合本市实际")⟩
theorem rule_4e05b612cca1_1 (e : Evidence) :
    review check_4e05b612cca1_1 e = .allSupported ↔ aligned check_4e05b612cca1_1 e :=
  allSupported_iff check_4e05b612cca1_1 e
example : tests check_4e05b612cca1_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《南京市流动人口服务管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817e008c43017e0a2df870238f
原文节选
第一条（节选）　为了保障本市流动人口合法权益，规范流动人口服务管理，促进经济社会协调发展，推进市域社会治理现代化，根据有关法律、法规和国家有关规定，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_7554387f4172_1 : Rule :=
  ⟨"保障本市流动人口合法权益", "规范流动人口服务管理", ["促进经济社会协调发展", "推进市域社会治理现代化"], (some "根据有关法律、法规和国家有关规定"), (some "结合本市实际")⟩
theorem rule_7554387f4172_1 (e : Evidence) :
    review check_7554387f4172_1 e = .allSupported ↔ aligned check_7554387f4172_1 e :=
  allSupported_iff check_7554387f4172_1 e
example : tests check_7554387f4172_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《南京市消防条例》
https://flk.npc.gov.cn/detail?id=ff80818194a5cf29019541042f6d1cdc
原文节选
第一条（节选）　为了预防火灾和减少火灾危害，加强应急救援工作，保护人身、财产安全，维护公共安全，根据《中华人民共和国消防法》、《江苏省消防条例》等法律、法规，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_46663b52e1c9_1 : Rule :=
  ⟨"预防火灾和减少火灾危害", "加强应急救援工作", ["保护人身、财产安全", "维护公共安全"], (some "根据《中华人民共和国消防法》、《江苏省消防条例》等法律、法规"), (some "结合本市实际")⟩
theorem rule_46663b52e1c9_1 (e : Evidence) :
    review check_46663b52e1c9_1 e = .allSupported ↔ aligned check_46663b52e1c9_1 e :=
  allSupported_iff check_46663b52e1c9_1 e
example : tests check_46663b52e1c9_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《南京市燃气管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818d736dae018dc443f7023098
原文节选
第一条（节选）　为了加强燃气管理，保障燃气供应，防止和减少燃气安全事故，保障公众生命财产安全和公共安全，维护燃气用户和燃气经营者的合法权益，促进燃气事业健康发展，根据国务院《城镇燃气管理条例》《江苏省燃气管理条例》等法律、法规，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_13a148e8e314_1 : Rule :=
  ⟨"加强燃气管理", "保障燃气供应", ["防止和减少燃气安全事故", "保障公众生命财产安全和公共安全", "维护燃气用户和燃气经营者的合法权益", "促进燃气事业健康发展"], (some "根据国务院《城镇燃气管理条例》《江苏省燃气管理条例》等法律、法规"), (some "结合本市实际")⟩
theorem rule_13a148e8e314_1 (e : Evidence) :
    review check_13a148e8e314_1 e = .allSupported ↔ aligned check_13a148e8e314_1 e :=
  allSupported_iff check_13a148e8e314_1 e
example : tests check_13a148e8e314_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《南京市玄武湖景区保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d1013e10ac
原文节选
第一条（节选）　为了加强玄武湖景区的保护和管理，合理开发和永续利用景区资源，根据国务院《风景名胜区条例》以及有关法律、法规，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_9cf3b30dee67_1 : Rule :=
  ⟨"加强玄武湖景区的保护和管理", "合理开发和永续利用景区资源", [], (some "根据国务院《风景名胜区条例》以及有关法律、法规"), (some "结合本市实际")⟩
theorem rule_9cf3b30dee67_1 (e : Evidence) :
    review check_9cf3b30dee67_1 e = .allSupported ↔ aligned check_9cf3b30dee67_1 e :=
  allSupported_iff check_9cf3b30dee67_1 e
example : tests check_9cf3b30dee67_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《南京市生活垃圾管理条例》
https://flk.npc.gov.cn/detail?id=ff80808174a08f0e0174a0b3aa23007d
原文节选
第一条（节选）　为了加强生活垃圾管理，改善城乡人居环境，促进生态文明建设和经济社会可持续发展，根据《中华人民共和国固体废物污染环境防治法》《中华人民共和国循环经济促进法》《城市市容和环境卫生管理条例》等法律、法规，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_ed9d801dc2e4_1 : Rule :=
  ⟨"加强生活垃圾管理", "改善城乡人居环境", ["促进生态文明建设和经济社会可持续发展"], (some "根据《中华人民共和国固体废物污染环境防治法》《中华人民共和国循环经济促进法》《城市市容和环境卫生管理条例》等法律、法规"), (some "结合本市实际")⟩
theorem rule_ed9d801dc2e4_1 (e : Evidence) :
    review check_ed9d801dc2e4_1 e = .allSupported ↔ aligned check_ed9d801dc2e4_1 e :=
  allSupported_iff check_ed9d801dc2e4_1 e
example : tests check_ed9d801dc2e4_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《南京市电梯安全条例》
https://flk.npc.gov.cn/detail?id=ff8081817cbae136017cc5d46020369c
原文节选
第一条（节选）　为了加强电梯安全管理，预防和减少电梯安全事故，保障人身和财产安全，根据《中华人民共和国特种设备安全法》、国务院《特种设备安全监察条例》和《江苏省特种设备安全条例》等法律、法规，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_f55a0c3ff2b0_1 : Rule :=
  ⟨"加强电梯安全管理", "预防和减少电梯安全事故", ["保障人身和财产安全"], (some "根据《中华人民共和国特种设备安全法》、国务院《特种设备安全监察条例》和《江苏省特种设备安全条例》等法律、法规"), (some "结合本市实际")⟩
theorem rule_f55a0c3ff2b0_1 (e : Evidence) :
    review check_f55a0c3ff2b0_1 e = .allSupported ↔ aligned check_f55a0c3ff2b0_1 e :=
  allSupported_iff check_f55a0c3ff2b0_1 e
example : tests check_f55a0c3ff2b0_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《南京市知识产权促进和保护条例》
https://flk.npc.gov.cn/detail?id=ff80818198a7eafa0198f38646956767
原文节选
第一条（节选）　为了全面加强知识产权保护，促进科技创新与产业创新融合发展，激发全社会创新活力，推动知识产权强市建设，加快发展新质生产力，促进经济社会高质量发展，根据相关法律、法规，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_719bc0378481_1 : Rule :=
  ⟨"全面加强知识产权保护", "促进科技创新与产业创新融合发展", ["激发全社会创新活力", "推动知识产权强市建设", "加快发展新质生产力", "促进经济社会高质量发展"], (some "根据相关法律、法规"), (some "结合本市实际")⟩
theorem rule_719bc0378481_1 (e : Evidence) :
    review check_719bc0378481_1 e = .allSupported ↔ aligned check_719bc0378481_1 e :=
  allSupported_iff check_719bc0378481_1 e
example : tests check_719bc0378481_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《南京市社会治理促进条例》
https://flk.npc.gov.cn/detail?id=ff808081777d07c501777f7c8d6e02db
原文节选
第一条（节选）　为了加强和创新社会治理工作，完善社会治理体系，加快推进市域社会治理现代化，实现社会平安和谐，根据有关法律、法规，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_5567adcc145b_1 : Rule :=
  ⟨"加强和创新社会治理工作", "完善社会治理体系", ["加快推进市域社会治理现代化", "实现社会平安和谐"], (some "根据有关法律、法规"), (some "结合本市实际")⟩
theorem rule_5567adcc145b_1 (e : Evidence) :
    review check_5567adcc145b_1 e = .allSupported ↔ aligned check_5567adcc145b_1 e :=
  allSupported_iff check_5567adcc145b_1 e
example : tests check_5567adcc145b_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《南京市科学技术协会条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127dab13c1995
原文节选
第一条（节选）　为了发挥各级科学技术协会（以下简称科协）和广大科学技术工作者在社会主义现代化建设中的作用，推进科学技术进步和科教兴市战略的实施，根据《中华人民共和国宪法》、《中华人民共和国科学技术进步法》和有关法律、法规，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_eadd4a8c392f_1 : Rule :=
  ⟨"发挥各级科学技术协会（以下简称科协）和广大科学技术工作者在社会主义现代化建设中的作用", "推进科学技术进步和科教兴市战略的实施", [], (some "根据《中华人民共和国宪法》、《中华人民共和国科学技术进步法》和有关法律、法规"), (some "结合本市实际")⟩
theorem rule_eadd4a8c392f_1 (e : Evidence) :
    review check_eadd4a8c392f_1 e = .allSupported ↔ aligned check_eadd4a8c392f_1 e :=
  allSupported_iff check_eadd4a8c392f_1 e
example : tests check_eadd4a8c392f_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《南京市科学技术普及条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d2ce81120c
原文节选
第一条（节选）　为加强科学技术普及工作，提高公民科学文化素质，推动经济和社会发展，根据《中华人民共和国科学技术普及法》、《江苏省科学技术普及条例》等法律、法规，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_f49981c16bb1_1 : Rule :=
  ⟨"加强科学技术普及工作", "提高公民科学文化素质", ["推动经济和社会发展"], (some "根据《中华人民共和国科学技术普及法》、《江苏省科学技术普及条例》等法律、法规"), (some "结合本市实际")⟩
theorem rule_f49981c16bb1_1 (e : Evidence) :
    review check_f49981c16bb1_1 e = .allSupported ↔ aligned check_f49981c16bb1_1 e :=
  allSupported_iff check_f49981c16bb1_1 e
example : tests check_f49981c16bb1_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《南京市管线管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb65c68cfd0167cea4cdc33a83
原文节选
第一条（节选）　为了加强本市管线管理，合理利用城乡空间，规范管线有序建设，保障安全运行，根据《中华人民共和国城乡规划法》《中华人民共和国建筑法》《江苏省城乡规划条例》等法律、法规，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_6713cf1183f8_1 : Rule :=
  ⟨"加强本市管线管理", "合理利用城乡空间", ["规范管线有序建设", "保障安全运行"], (some "根据《中华人民共和国城乡规划法》《中华人民共和国建筑法》《江苏省城乡规划条例》等法律、法规"), (some "结合本市实际")⟩
theorem rule_6713cf1183f8_1 (e : Evidence) :
    review check_6713cf1183f8_1 e = .allSupported ↔ aligned check_6713cf1183f8_1 e :=
  allSupported_iff check_6713cf1183f8_1 e
example : tests check_6713cf1183f8_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《南京市红色文化资源保护利用条例》
https://flk.npc.gov.cn/detail?id=ff8081817a333243017a37b5f57c0590
原文节选
第一条（节选）　为了加强红色文化资源的保护利用，发扬革命传统，传承红色基因，培育和践行社会主义核心价值观，根据《中华人民共和国文物保护法》《中华人民共和国英雄烈士保护法》等有关法律、法规，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_95c5d8b0a110_1 : Rule :=
  ⟨"加强红色文化资源的保护利用", "发扬革命传统", ["传承红色基因", "培育和践行社会主义核心价值观"], (some "根据《中华人民共和国文物保护法》《中华人民共和国英雄烈士保护法》等有关法律、法规"), (some "结合本市实际")⟩
theorem rule_95c5d8b0a110_1 (e : Evidence) :
    review check_95c5d8b0a110_1 e = .allSupported ↔ aligned check_95c5d8b0a110_1 e :=
  allSupported_iff check_95c5d8b0a110_1 e
example : tests check_95c5d8b0a110_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《南京市老山景区保护条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96a292396016b0660333f153b
原文节选
第一条（节选）　为了保护老山景区生态环境、自然景观和人文资源，加强老山景区管理，根据《中华人民共和国森林法》等有关法律、法规，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_f727755933b9_1 : Rule :=
  ⟨"保护老山景区生态环境、自然景观和人文资源", "加强老山景区管理", [], (some "根据《中华人民共和国森林法》等有关法律、法规"), (some "结合本市实际")⟩
theorem rule_f727755933b9_1 (e : Evidence) :
    review check_f727755933b9_1 e = .allSupported ↔ aligned check_f727755933b9_1 e :=
  allSupported_iff check_f727755933b9_1 e
example : tests check_f727755933b9_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《南京市航道管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c78cd00866
原文节选
第一条（节选）　为了保护和合理利用水运资源，加强航道管理，保障航道安全畅通，发挥航道在综合运输和社会发展中的重要作用，根据有关法律、法规，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_24d951f38b16_1 : Rule :=
  ⟨"保护和合理利用水运资源", "加强航道管理", ["保障航道安全畅通", "发挥航道在综合运输和社会发展中的重要作用"], (some "根据有关法律、法规"), (some "结合本市实际")⟩
theorem rule_24d951f38b16_1 (e : Evidence) :
    review check_24d951f38b16_1 e = .allSupported ↔ aligned check_24d951f38b16_1 e :=
  allSupported_iff check_24d951f38b16_1 e
example : tests check_24d951f38b16_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《南京市道路交通安全条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb688822730168ac0a22b60abc
原文节选
第一条（节选）　为了加强道路交通安全管理，维护道路交通秩序，保护人身和财产安全，提高通行效率，根据《中华人民共和国道路交通安全法》《中华人民共和国道路交通安全法实施条例》和《江苏省道路交通安全条例》等法律、法规，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_e3b6f3942ad4_1 : Rule :=
  ⟨"加强道路交通安全管理", "维护道路交通秩序", ["保护人身和财产安全", "提高通行效率"], (some "根据《中华人民共和国道路交通安全法》《中华人民共和国道路交通安全法实施条例》和《江苏省道路交通安全条例》等法律、法规"), (some "结合本市实际")⟩
theorem rule_e3b6f3942ad4_1 (e : Evidence) :
    review check_e3b6f3942ad4_1 e = .allSupported ↔ aligned check_e3b6f3942ad4_1 e :=
  allSupported_iff check_e3b6f3942ad4_1 e
example : tests check_e3b6f3942ad4_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《南京市邮政条例》
https://flk.npc.gov.cn/detail?id=ff8081817b63b935017b761ea7281b95
原文节选
第一条（节选）　为了保障邮政普遍服务，加强对邮政市场的监督管理，维护用户合法权益，促进邮政业健康发展，根据《中华人民共和国邮政法》《江苏省邮政条例》等法律、法规，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_263f170233a2_1 : Rule :=
  ⟨"保障邮政普遍服务", "加强对邮政市场的监督管理", ["维护用户合法权益", "促进邮政业健康发展"], (some "根据《中华人民共和国邮政法》《江苏省邮政条例》等法律、法规"), (some "结合本市实际")⟩
theorem rule_263f170233a2_1 (e : Evidence) :
    review check_263f170233a2_1 e = .allSupported ↔ aligned check_263f170233a2_1 e :=
  allSupported_iff check_263f170233a2_1 e
example : tests check_263f170233a2_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《南京市长江岸线保护条例》
https://flk.npc.gov.cn/detail?id=ff808181842c261c018431fb83b31226
原文节选
第一条（节选）　为了加强长江岸线生态环境的保护和修复，促进长江岸线资源合理高效利用，根据《中华人民共和国长江保护法》等有关法律、法规，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_44474dc3f795_1 : Rule :=
  ⟨"加强长江岸线生态环境的保护和修复", "促进长江岸线资源合理高效利用", [], (some "根据《中华人民共和国长江保护法》等有关法律、法规"), (some "结合本市实际")⟩
theorem rule_44474dc3f795_1 (e : Evidence) :
    review check_44474dc3f795_1 e = .allSupported ↔ aligned check_44474dc3f795_1 e :=
  allSupported_iff check_44474dc3f795_1 e
example : tests check_44474dc3f795_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《南京市长江桥梁隧道条例》
https://flk.npc.gov.cn/detail?id=ff8081818b6b80c1018b6ecf5d8208ec
原文节选
第一条（节选）　为了加强长江桥梁隧道的规划、建设和管理，保障长江桥梁隧道完好、安全和畅通，根据《中华人民共和国公路法》《中华人民共和国道路交通安全法》和国务院《公路安全保护条例》等法律、法规，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_0bd80b8b2bd0_1 : Rule :=
  ⟨"加强长江桥梁隧道的规划、建设和管理", "保障长江桥梁隧道完好、安全和畅通", [], (some "根据《中华人民共和国公路法》《中华人民共和国道路交通安全法》和国务院《公路安全保护条例》等法律、法规"), (some "结合本市实际")⟩
theorem rule_0bd80b8b2bd0_1 (e : Evidence) :
    review check_0bd80b8b2bd0_1 e = .allSupported ↔ aligned check_0bd80b8b2bd0_1 e :=
  allSupported_iff check_0bd80b8b2bd0_1 e
example : tests check_0bd80b8b2bd0_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《南京市非物质文化遗产保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127db37e21a19
原文节选
第一条（节选）　为了加强非物质文化遗产保护，继承和弘扬优秀传统文化，根据《中华人民共和国非物质文化遗产法》、《江苏省非物质文化遗产保护条例》等法律、法规，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_d17ffa001aa2_1 : Rule :=
  ⟨"加强非物质文化遗产保护", "继承和弘扬优秀传统文化", [], (some "根据《中华人民共和国非物质文化遗产法》、《江苏省非物质文化遗产保护条例》等法律、法规"), (some "结合本市实际")⟩
theorem rule_d17ffa001aa2_1 (e : Evidence) :
    review check_d17ffa001aa2_1 e = .allSupported ↔ aligned check_d17ffa001aa2_1 e :=
  allSupported_iff check_d17ffa001aa2_1 e
example : tests check_d17ffa001aa2_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《南京市预防职务犯罪条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d3718812a3
原文节选
第一条（节选）　为规范和加强预防职务犯罪工作，有效防范职务犯罪，保证职务行为的廉洁性，根据宪法和有关法律、法规，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_05ec6cf29c2d_1 : Rule :=
  ⟨"规范和加强预防职务犯罪工作", "有效防范职务犯罪", ["保证职务行为的廉洁性"], (some "根据宪法和有关法律、法规"), (some "结合本市实际")⟩
theorem rule_05ec6cf29c2d_1 (e : Evidence) :
    review check_05ec6cf29c2d_1 e = .allSupported ↔ aligned check_05ec6cf29c2d_1 e :=
  allSupported_iff check_05ec6cf29c2d_1 e
example : tests check_05ec6cf29c2d_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《南京市鼓励和保护台湾同胞投资条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127df0b4a1de0
原文节选
第一条（节选）　为了鼓励台湾同胞在本市投资，保护台湾同胞投资者合法权益，发展本市与台湾地区的经济合作和技术交流，根据《中华人民共和国台湾同胞投资保护法》和《国务院关于鼓励台湾同胞投资的规定》等有关法律、法规，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_d2c817345546_1 : Rule :=
  ⟨"鼓励台湾同胞在本市投资", "保护台湾同胞投资者合法权益", ["发展本市与台湾地区的经济合作和技术交流"], (some "根据《中华人民共和国台湾同胞投资保护法》和《国务院关于鼓励台湾同胞投资的规定》等有关法律、法规"), (some "结合本市实际")⟩
theorem rule_d2c817345546_1 (e : Evidence) :
    review check_d2c817345546_1 e = .allSupported ↔ aligned check_d2c817345546_1 e :=
  allSupported_iff check_d2c817345546_1 e
example : tests check_d2c817345546_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

end LocalLaw.Supplement

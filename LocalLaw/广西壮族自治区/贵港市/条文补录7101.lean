import LocalLaw.StatedAims

/- 第一条的立法目的按并列短语分项建模，不给目的排序或赋权。
制定依据和地方实际另列为背景。给定同一方案对各目的的影响，区分支持、冲突和证据不足。
这只是目的对照，不由此认定具体义务、效力或方案合法性。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.StatedAims

/- 《贵港市停车管理条例》
https://flk.npc.gov.cn/detail?id=ff808181968021090196b2a821d7208f
原文节选
第一条（节选）　为了优化停车供给结构，规范停车秩序，保障城市交通安全、有序、畅通，提高城市治理水平，根据有关法律、法规，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_7701f799edc0_1 : Rule :=
  ⟨"优化停车供给结构", "规范停车秩序", ["保障城市交通安全、有序、畅通", "提高城市治理水平"], (some "根据有关法律、法规"), (some "结合本市实际")⟩
theorem rule_7701f799edc0_1 (e : Evidence) :
    review check_7701f799edc0_1 e = .allSupported ↔ aligned check_7701f799edc0_1 e :=
  allSupported_iff check_7701f799edc0_1 e
example : tests check_7701f799edc0_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《贵港市古码头保护利用条例》
https://flk.npc.gov.cn/detail?id=ff80818187c296200187f0934c5f7983
原文节选
第一条（节选）　为了加强对古码头的保护和管理，规范古码头合理利用，传承优秀历史文化，根据《中华人民共和国文物保护法》等法律、法规，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_1956de628438_1 : Rule :=
  ⟨"加强对古码头的保护和管理", "规范古码头合理利用", ["传承优秀历史文化"], (some "根据《中华人民共和国文物保护法》等法律、法规"), (some "结合本市实际")⟩
theorem rule_1956de628438_1 (e : Evidence) :
    review check_1956de628438_1 e = .allSupported ↔ aligned check_1956de628438_1 e :=
  allSupported_iff check_1956de628438_1 e
example : tests check_1956de628438_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《贵港市城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff80808176f4de080176fa0f054e06d4
原文节选
第一条（节选）　为了加强和规范城市市容和环境卫生管理，创造和维护整洁、优美、文明、宜居的城市环境，根据国务院《城市市容和环境卫生管理条例》和有关法律、法规的规定，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_cb7414ef6d48_1 : Rule :=
  ⟨"加强和规范城市市容和环境卫生管理", "创造和维护整洁、优美、文明、宜居的城市环境", [], (some "根据国务院《城市市容和环境卫生管理条例》和有关法律、法规的规定"), (some "结合本市实际")⟩
theorem rule_cb7414ef6d48_1 (e : Evidence) :
    review check_cb7414ef6d48_1 e = .allSupported ↔ aligned check_cb7414ef6d48_1 e :=
  allSupported_iff check_cb7414ef6d48_1 e
example : tests check_cb7414ef6d48_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《贵港市城市道路管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816f8ed853016f8f410ea40154
原文节选
第一条（节选）　为了加强城市道路管理，保障城市道路完好，充分发挥城市道路功能，促进城市经济和社会发展，根据《城市道路管理条例》等有关法律、法规，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_64044345efd6_1 : Rule :=
  ⟨"加强城市道路管理", "保障城市道路完好", ["充分发挥城市道路功能", "促进城市经济和社会发展"], (some "根据《城市道路管理条例》等有关法律、法规"), (some "结合本市实际")⟩
theorem rule_64044345efd6_1 (e : Evidence) :
    review check_64044345efd6_1 e = .allSupported ↔ aligned check_64044345efd6_1 e :=
  allSupported_iff check_64044345efd6_1 e
example : tests check_64044345efd6_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《贵港市太平天国金田起义遗址保护条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6200715a01638b2084a54ce4
原文节选
第一条（节选）　为了加强对太平天国金田起义遗址（以下简称金田起义遗址）的有效保护和合理利用，继承和弘扬优秀的历史文化，根据《中华人民共和国文物保护法》和《广西壮族自治区文物保护条例》等有关法律法规，制定本条例。
并列立法目的与制定依据
-/
def check_39860db91a69_1 : Rule :=
  ⟨"加强对太平天国金田起义遗址（以下简称金田起义遗址）的有效保护和合理利用", "继承和弘扬优秀的历史文化", [], (some "根据《中华人民共和国文物保护法》和《广西壮族自治区文物保护条例》等有关法律法规"), none⟩
theorem rule_39860db91a69_1 (e : Evidence) :
    review check_39860db91a69_1 e = .allSupported ↔ aligned check_39860db91a69_1 e :=
  allSupported_iff check_39860db91a69_1 e
example : tests check_39860db91a69_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .allSupported, .allSupported] := by rfl

/- 《贵港市平南龚州生态园保护条例》
https://flk.npc.gov.cn/detail?id=ff8081817e008c43017e03bf4723053a
原文节选
第一条（节选）　为了加强平南龚州生态园的保护和管理，改善生态环境，促进人与自然的和谐发展，根据有关法律、法规的规定，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_75bb43cd6416_1 : Rule :=
  ⟨"加强平南龚州生态园的保护和管理", "改善生态环境", ["促进人与自然的和谐发展"], (some "根据有关法律、法规的规定"), (some "结合本市实际")⟩
theorem rule_75bb43cd6416_1 (e : Evidence) :
    review check_75bb43cd6416_1 e = .allSupported ↔ aligned check_75bb43cd6416_1 e :=
  allSupported_iff check_75bb43cd6416_1 e
example : tests check_75bb43cd6416_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《贵港市户外广告和招牌设置管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817f3b9178017f530e8f510b0f
原文节选
第一条（节选）　为了规范户外广告和招牌的设置及管理，合理利用城乡空间资源，创造整洁、优美、安全的环境，根据《中华人民共和国广告法》《城市市容和环境卫生管理条例》等法律、法规，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_25818a237a10_1 : Rule :=
  ⟨"规范户外广告和招牌的设置及管理", "合理利用城乡空间资源", ["创造整洁、优美、安全的环境"], (some "根据《中华人民共和国广告法》《城市市容和环境卫生管理条例》等法律、法规"), (some "结合本市实际")⟩
theorem rule_25818a237a10_1 (e : Evidence) :
    review check_25818a237a10_1 e = .allSupported ↔ aligned check_25818a237a10_1 e :=
  allSupported_iff check_25818a237a10_1 e
example : tests check_25818a237a10_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《贵港市扬尘污染防治规定》
https://flk.npc.gov.cn/detail?id=ff8081819b5e239c019b683d03a42a2d
原文节选
第一条（节选）　为了防治扬尘污染，保护和改善环境，保障公众健康，推进生态文明建设，根据《中华人民共和国环境保护法》、《中华人民共和国大气污染防治法》、《广西壮族自治区大气污染防治条例》等法律、法规，结合本市实际，制定本规定。
并列立法目的与制定依据
-/
def check_796a87682c36_1 : Rule :=
  ⟨"防治扬尘污染", "保护和改善环境", ["保障公众健康", "推进生态文明建设"], (some "根据《中华人民共和国环境保护法》、《中华人民共和国大气污染防治法》、《广西壮族自治区大气污染防治条例》等法律、法规"), (some "结合本市实际")⟩
theorem rule_796a87682c36_1 (e : Evidence) :
    review check_796a87682c36_1 e = .allSupported ↔ aligned check_796a87682c36_1 e :=
  allSupported_iff check_796a87682c36_1 e
example : tests check_796a87682c36_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《贵港市畜禽养殖污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24e05b018ccd48f6a6799f
原文节选
第一条（节选）　为了防治畜禽养殖污染，保护和改善环境，促进畜禽养殖业绿色发展，保障公众身体健康，根据《中华人民共和国环境保护法》《中华人民共和国畜牧法》等法律、法规，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_f912e94e4d4f_1 : Rule :=
  ⟨"防治畜禽养殖污染", "保护和改善环境", ["促进畜禽养殖业绿色发展", "保障公众身体健康"], (some "根据《中华人民共和国环境保护法》《中华人民共和国畜牧法》等法律、法规"), (some "结合本市实际")⟩
theorem rule_f912e94e4d4f_1 (e : Evidence) :
    review check_f912e94e4d4f_1 e = .allSupported ↔ aligned check_f912e94e4d4f_1 e :=
  allSupported_iff check_f912e94e4d4f_1 e
example : tests check_f912e94e4d4f_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《贵港市立法条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72d6e019a252011d65cf7
原文节选
第一条（节选）　为了规范本市的立法活动，提高立法质量，发挥立法的引领和推动作用，全面推进法治贵港建设，根据宪法和《中华人民共和国地方各级人民代表大会和地方各级人民政府组织法》、《中华人民共和国立法法》、《广西壮族自治区立法条例》等法律、法规，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_220289818c48_1 : Rule :=
  ⟨"规范本市的立法活动", "提高立法质量", ["发挥立法的引领和推动作用", "全面推进法治贵港建设"], (some "根据宪法和《中华人民共和国地方各级人民代表大会和地方各级人民政府组织法》、《中华人民共和国立法法》、《广西壮族自治区立法条例》等法律、法规"), (some "结合本市实际")⟩
theorem rule_220289818c48_1 (e : Evidence) :
    review check_220289818c48_1 e = .allSupported ↔ aligned check_220289818c48_1 e :=
  allSupported_iff check_220289818c48_1 e
example : tests check_220289818c48_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《贵港市鹏山保护条例》
https://flk.npc.gov.cn/detail?id=ff808181862ee2eb01863a56049d4ddb
原文节选
第一条（节选）　为了加强鹏山资源保护，规范鹏山资源开发利用，推进生态文明建设，根据《中华人民共和国环境保护法》《中华人民共和国森林法》等有关法律法规，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_9010004980d3_1 : Rule :=
  ⟨"加强鹏山资源保护", "规范鹏山资源开发利用", ["推进生态文明建设"], (some "根据《中华人民共和国环境保护法》《中华人民共和国森林法》等有关法律法规"), (some "结合本市实际")⟩
theorem rule_9010004980d3_1 (e : Evidence) :
    review check_9010004980d3_1 e = .allSupported ↔ aligned check_9010004980d3_1 e :=
  allSupported_iff check_9010004980d3_1 e
example : tests check_9010004980d3_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

end LocalLaw.Supplement

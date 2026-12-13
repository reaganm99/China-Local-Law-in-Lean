import LocalLaw.StatedAims

/- 第一条的立法目的按并列短语分项建模，不给目的排序或赋权。
制定依据和地方实际另列为背景。给定同一方案对各目的的影响，区分支持、冲突和证据不足。
这只是目的对照，不由此认定具体义务、效力或方案合法性。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.StatedAims

/- 《大庆市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff808181968021090196a34f25aa49c6
原文节选
第一条（节选）　为了规范地方立法活动，提高立法质量，发挥立法的引领、推动和保障作用，全面推进依法治市，根据《中华人民共和国立法法》、《中华人民共和国地方各级人民代表大会和地方各级人民政府组织法》和《黑龙江省人民代表大会及其常务委员会立法条例》等法律、法规，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_11d725c005da_1 : Rule :=
  ⟨"规范地方立法活动", "提高立法质量", ["发挥立法的引领、推动和保障作用", "全面推进依法治市"], (some "根据《中华人民共和国立法法》、《中华人民共和国地方各级人民代表大会和地方各级人民政府组织法》和《黑龙江省人民代表大会及其常务委员会立法条例》等法律、法规"), (some "结合本市实际")⟩
theorem rule_11d725c005da_1 (e : Evidence) :
    review check_11d725c005da_1 e = .allSupported ↔ aligned check_11d725c005da_1 e :=
  allSupported_iff check_11d725c005da_1 e
example : tests check_11d725c005da_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《大庆市安肇新河流域水污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b3aa019e873012194cc7
原文节选
第一条（节选）　为了保护和改善安肇新河流域水环境，防治水污染，保护水生态，推进生态文明建设，促进经济社会可持续发展，根据《中华人民共和国生态环境法典》等法律、法规，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_f29a83a2fd30_1 : Rule :=
  ⟨"保护和改善安肇新河流域水环境", "防治水污染", ["保护水生态", "推进生态文明建设", "促进经济社会可持续发展"], (some "根据《中华人民共和国生态环境法典》等法律、法规"), (some "结合本市实际")⟩
theorem rule_f29a83a2fd30_1 (e : Evidence) :
    review check_f29a83a2fd30_1 e = .allSupported ↔ aligned check_f29a83a2fd30_1 e :=
  allSupported_iff check_f29a83a2fd30_1 e
example : tests check_f29a83a2fd30_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《大庆市数据条例》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f6cf019d85d128b87aca
原文节选
第一条（节选）　为了加强数据资源管理，规范数据处理活动，保护数据权益，保障数据安全，促进数据流通和应用，推动数据要素赋能新质生产力，全面服务经济社会高质量发展，根据《中华人民共和国数据安全法》、《中华人民共和国个人信息保护法》、《网络数据安全管理条例》、《黑龙江省促进大数据发展应用条例》等有关法律、法规，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_b7eb3b047e78_1 : Rule :=
  ⟨"加强数据资源管理", "规范数据处理活动", ["保护数据权益", "保障数据安全", "促进数据流通和应用", "推动数据要素赋能新质生产力", "全面服务经济社会高质量发展"], (some "根据《中华人民共和国数据安全法》、《中华人民共和国个人信息保护法》、《网络数据安全管理条例》、《黑龙江省促进大数据发展应用条例》等有关法律、法规"), (some "结合本市实际")⟩
theorem rule_b7eb3b047e78_1 (e : Evidence) :
    review check_b7eb3b047e78_1 e = .allSupported ↔ aligned check_b7eb3b047e78_1 e :=
  allSupported_iff check_b7eb3b047e78_1 e
example : tests check_b7eb3b047e78_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《大庆市机动车停车场管理条例》
https://flk.npc.gov.cn/detail?id=ff8080817703add2017705119d8b05be
原文节选
第一条（节选）　为了加强机动车停车场的规划和建设，规范机动车停车场的经营和管理，保护机动车停车场经营者、管理者和停车者的合法权益，改善城市停车环境和道路交通状况，根据《中华人民共和国道路交通安全法》《中华人民共和国城乡规划法》《黑龙江省道路交通安全条例》等法律、法规，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_ca3aba27e2bb_1 : Rule :=
  ⟨"加强机动车停车场的规划和建设", "规范机动车停车场的经营和管理", ["保护机动车停车场经营者、管理者和停车者的合法权益", "改善城市停车环境和道路交通状况"], (some "根据《中华人民共和国道路交通安全法》《中华人民共和国城乡规划法》《黑龙江省道路交通安全条例》等法律、法规"), (some "结合本市实际")⟩
theorem rule_ca3aba27e2bb_1 (e : Evidence) :
    review check_ca3aba27e2bb_1 e = .allSupported ↔ aligned check_ca3aba27e2bb_1 e :=
  allSupported_iff check_ca3aba27e2bb_1 e
example : tests check_ca3aba27e2bb_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《大庆市海绵城市建设管理条例》
https://flk.npc.gov.cn/detail?id=ff80818191d6169401920e266d0918e4
原文节选
第一条（节选）　为了规范海绵城市建设管理，修复城市水生态、涵养水资源，增强城市防洪排涝能力，保护和改善城市生态环境，促进人与自然和谐发展，根据有关法律、法规，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_bf5663d9e07e_1 : Rule :=
  ⟨"规范海绵城市建设管理", "修复城市水生态、涵养水资源", ["增强城市防洪排涝能力", "保护和改善城市生态环境", "促进人与自然和谐发展"], (some "根据有关法律、法规"), (some "结合本市实际")⟩
theorem rule_bf5663d9e07e_1 (e : Evidence) :
    review check_bf5663d9e07e_1 e = .allSupported ↔ aligned check_bf5663d9e07e_1 e :=
  allSupported_iff check_bf5663d9e07e_1 e
example : tests check_bf5663d9e07e_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《大庆市物业服务和管理条例》
https://flk.npc.gov.cn/detail?id=ff80818198a7eafa0198dfe8468c0477
原文节选
第一条（节选）　为了规范物业管理活动，维护物业管理相关主体的合法权益，营造良好的生活和工作环境，根据《中华人民共和国民法典》、《物业管理条例》、《黑龙江省住宅物业管理条例》等法律、法规，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_cbae8a51b995_1 : Rule :=
  ⟨"规范物业管理活动", "维护物业管理相关主体的合法权益", ["营造良好的生活和工作环境"], (some "根据《中华人民共和国民法典》、《物业管理条例》、《黑龙江省住宅物业管理条例》等法律、法规"), (some "结合本市实际")⟩
theorem rule_cbae8a51b995_1 (e : Evidence) :
    review check_cbae8a51b995_1 e = .allSupported ↔ aligned check_cbae8a51b995_1 e :=
  allSupported_iff check_cbae8a51b995_1 e
example : tests check_cbae8a51b995_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《大庆市露天市场管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb6a291f86016b214a995119bc
原文节选
第一条（节选）　为了规范露天市场管理，维护露天市场秩序，保护经营者和消费者的合法权益，根据有关法律、法规，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_c74c73cc40bd_1 : Rule :=
  ⟨"规范露天市场管理", "维护露天市场秩序", ["保护经营者和消费者的合法权益"], (some "根据有关法律、法规"), (some "结合本市实际")⟩
theorem rule_c74c73cc40bd_1 (e : Evidence) :
    review check_c74c73cc40bd_1 e = .allSupported ↔ aligned check_c74c73cc40bd_1 e :=
  allSupported_iff check_c74c73cc40bd_1 e
example : tests check_c74c73cc40bd_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

end LocalLaw.Supplement

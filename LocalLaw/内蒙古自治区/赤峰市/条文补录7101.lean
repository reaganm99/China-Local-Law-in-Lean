import LocalLaw.StatedAims

/- 第一条的立法目的按并列短语分项建模，不给目的排序或赋权。
制定依据和地方实际另列为背景。给定同一方案对各目的的影响，区分支持、冲突和证据不足。
这只是目的对照，不由此认定具体义务、效力或方案合法性。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.StatedAims

/- 《赤峰市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff808181907351a501909538ab4b0b22
原文节选
第一条（节选）　为了规范市人民代表大会及其常务委员会的立法活动，完善立法程序，提高立法质量，发挥立法的引领和推动作用，全面推进依法治市，根据《中华人民共和国立法法》等有关法律、法规的规定，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_68191288a642_1 : Rule :=
  ⟨"规范市人民代表大会及其常务委员会的立法活动", "完善立法程序", ["提高立法质量", "发挥立法的引领和推动作用", "全面推进依法治市"], (some "根据《中华人民共和国立法法》等有关法律、法规的规定"), (some "结合本市实际")⟩
theorem rule_68191288a642_1 (e : Evidence) :
    review check_68191288a642_1 e = .allSupported ↔ aligned check_68191288a642_1 e :=
  allSupported_iff check_68191288a642_1 e
example : tests check_68191288a642_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《赤峰市优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff80818198a7ecd40198cf4ff72365a0
原文节选
第一条（节选）　为了持续优化营商环境，维护市场主体合法权益，激发市场活力，推动经济高质量发展，根据国务院《优化营商环境条例》和有关法律、法规，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_f5e52353b555_1 : Rule :=
  ⟨"持续优化营商环境", "维护市场主体合法权益", ["激发市场活力", "推动经济高质量发展"], (some "根据国务院《优化营商环境条例》和有关法律、法规"), (some "结合本市实际")⟩
theorem rule_f5e52353b555_1 (e : Evidence) :
    review check_f5e52353b555_1 e = .allSupported ↔ aligned check_f5e52353b555_1 e :=
  allSupported_iff check_f5e52353b555_1 e
example : tests check_f5e52353b555_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《赤峰市促进小米产业发展条例》
https://flk.npc.gov.cn/detail?id=ff8081819150458d019192d58dfa18eb
原文节选
第一条（节选）　为了促进小米产业高质量发展，推动建设国家重要农畜产品生产基地，推进乡村振兴，根据《中华人民共和国农产品质量安全法》《中华人民共和国乡村振兴促进法》等有关法律、法规，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_d2e50ce4c58f_1 : Rule :=
  ⟨"促进小米产业高质量发展", "推动建设国家重要农畜产品生产基地", ["推进乡村振兴"], (some "根据《中华人民共和国农产品质量安全法》《中华人民共和国乡村振兴促进法》等有关法律、法规"), (some "结合本市实际")⟩
theorem rule_d2e50ce4c58f_1 (e : Evidence) :
    review check_d2e50ce4c58f_1 e = .allSupported ↔ aligned check_d2e50ce4c58f_1 e :=
  allSupported_iff check_d2e50ce4c58f_1 e
example : tests check_d2e50ce4c58f_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《赤峰市农村牧区人居环境治理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a07aafcd0e7725
原文节选
第一条（节选）　为了保护和改善农村牧区人居环境，推进美丽宜居乡村建设，根据《中华人民共和国生态环境法典》和有关法律、法规，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_8447f03c27c9_1 : Rule :=
  ⟨"保护和改善农村牧区人居环境", "推进美丽宜居乡村建设", [], (some "根据《中华人民共和国生态环境法典》和有关法律、法规"), (some "结合本市实际")⟩
theorem rule_8447f03c27c9_1 (e : Evidence) :
    review check_8447f03c27c9_1 e = .allSupported ↔ aligned check_8447f03c27c9_1 e :=
  allSupported_iff check_8447f03c27c9_1 e
example : tests check_8447f03c27c9_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《赤峰市地下水保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a0570db7097b79
原文节选
第一条（节选）　为了加强对地下水的保护管理，促进地下水可持续利用和经济社会可持续发展，根据《中华人民共和国水法》、国务院《地下水管理条例》、《内蒙古自治区地下水保护和管理条例》等有关法律、法规，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_793c0398bb33_1 : Rule :=
  ⟨"加强对地下水的保护管理", "促进地下水可持续利用和经济社会可持续发展", [], (some "根据《中华人民共和国水法》、国务院《地下水管理条例》、《内蒙古自治区地下水保护和管理条例》等有关法律、法规"), (some "结合本市实际")⟩
theorem rule_793c0398bb33_1 (e : Evidence) :
    review check_793c0398bb33_1 e = .allSupported ↔ aligned check_793c0398bb33_1 e :=
  allSupported_iff check_793c0398bb33_1 e
example : tests check_793c0398bb33_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《赤峰市城镇供热条例》
https://flk.npc.gov.cn/detail?id=ff8081818b2884d0018b5105eae01e57
原文节选
第一条（节选）　为了加强城镇供热管理，维护供用热双方合法权益，促进供热事业健康发展，根据《内蒙古自治区城镇供热条例》等有关法律法规，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_8cfeb20a30c7_1 : Rule :=
  ⟨"加强城镇供热管理", "维护供用热双方合法权益", ["促进供热事业健康发展"], (some "根据《内蒙古自治区城镇供热条例》等有关法律法规"), (some "结合本市实际")⟩
theorem rule_8cfeb20a30c7_1 (e : Evidence) :
    review check_8cfeb20a30c7_1 e = .allSupported ↔ aligned check_8cfeb20a30c7_1 e :=
  allSupported_iff check_8cfeb20a30c7_1 e
example : tests check_8cfeb20a30c7_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《赤峰市扬尘污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a0570cdf083894
原文节选
第一条（节选）　为了防治扬尘污染，保护大气环境，保障公众健康，推进生态文明建设，根据《中华人民共和国生态环境法典》、《内蒙古自治区大气污染防治条例》等有关法律、法规，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_ae57c8ed8677_1 : Rule :=
  ⟨"防治扬尘污染", "保护大气环境", ["保障公众健康", "推进生态文明建设"], (some "根据《中华人民共和国生态环境法典》、《内蒙古自治区大气污染防治条例》等有关法律、法规"), (some "结合本市实际")⟩
theorem rule_ae57c8ed8677_1 (e : Evidence) :
    review check_ae57c8ed8677_1 e = .allSupported ↔ aligned check_ae57c8ed8677_1 e :=
  allSupported_iff check_ae57c8ed8677_1 e
example : tests check_ae57c8ed8677_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《赤峰市旅游市场管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b493019ed97dec0e2686
原文节选
第一条（节选）　为了加强旅游市场管理，规范旅游市场秩序，保障旅游者、旅游经营者和旅游从业人员的合法权益，促进旅游业高质量发展，根据《中华人民共和国旅游法》、《内蒙古自治区旅游条例》等有关法律、法规，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_d778c271d5ab_1 : Rule :=
  ⟨"加强旅游市场管理", "规范旅游市场秩序", ["保障旅游者、旅游经营者和旅游从业人员的合法权益", "促进旅游业高质量发展"], (some "根据《中华人民共和国旅游法》、《内蒙古自治区旅游条例》等有关法律、法规"), (some "结合本市实际")⟩
theorem rule_d778c271d5ab_1 (e : Evidence) :
    review check_d778c271d5ab_1 e = .allSupported ↔ aligned check_d778c271d5ab_1 e :=
  allSupported_iff check_d778c271d5ab_1 e
example : tests check_d778c271d5ab_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《赤峰市电动车管理条例》
https://flk.npc.gov.cn/detail?id=ff80818188d322d5018923b498f4324a
原文节选
第一条（节选）　为了加强电动车管理，保障道路交通有序、安全、畅通，维护公民、法人和非法人组织的合法权益，根据《中华人民共和国道路交通安全法》《中华人民共和国产品质量法》《中华人民共和国道路交通安全法实施条例》《中华人民共和国认证认可条例》等有关法律、法规，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_0519e3739ad1_1 : Rule :=
  ⟨"加强电动车管理", "保障道路交通有序、安全、畅通", ["维护公民、法人和非法人组织的合法权益"], (some "根据《中华人民共和国道路交通安全法》《中华人民共和国产品质量法》《中华人民共和国道路交通安全法实施条例》《中华人民共和国认证认可条例》等有关法律、法规"), (some "结合本市实际")⟩
theorem rule_0519e3739ad1_1 (e : Evidence) :
    review check_0519e3739ad1_1 e = .allSupported ↔ aligned check_0519e3739ad1_1 e :=
  allSupported_iff check_0519e3739ad1_1 e
example : tests check_0519e3739ad1_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《赤峰市禁牧休牧和草畜平衡条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a0570d50147b6e
原文节选
第一条（节选）　为了保护生态环境，维护生态安全，实现经济社会的可持续发展，根据《中华人民共和国生态环境法典》、《中华人民共和国草原法》、《中华人民共和国森林法》、《内蒙古自治区草畜平衡和禁牧休牧条例》等有关法律、法规的规定，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_eb9d6bd10dd5_1 : Rule :=
  ⟨"保护生态环境", "维护生态安全", ["实现经济社会的可持续发展"], (some "根据《中华人民共和国生态环境法典》、《中华人民共和国草原法》、《中华人民共和国森林法》、《内蒙古自治区草畜平衡和禁牧休牧条例》等有关法律、法规的规定"), (some "结合本市实际")⟩
theorem rule_eb9d6bd10dd5_1 (e : Evidence) :
    review check_eb9d6bd10dd5_1 e = .allSupported ↔ aligned check_eb9d6bd10dd5_1 e :=
  allSupported_iff check_eb9d6bd10dd5_1 e
example : tests check_eb9d6bd10dd5_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《赤峰市红山文化遗址群保护条例》
https://flk.npc.gov.cn/detail?id=ff808181844232f701853f3818c40bdd
原文节选
第一条（节选）　为了加强对红山文化遗址群的保护和管理，传承人类文明，根据《中华人民共和国文物保护法》《内蒙古自治区文物保护条例》等有关法律、法规，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_5bf3dd6a2f04_1 : Rule :=
  ⟨"加强对红山文化遗址群的保护和管理", "传承人类文明", [], (some "根据《中华人民共和国文物保护法》《内蒙古自治区文物保护条例》等有关法律、法规"), (some "结合本市实际")⟩
theorem rule_5bf3dd6a2f04_1 (e : Evidence) :
    review check_5bf3dd6a2f04_1 e = .allSupported ↔ aligned check_5bf3dd6a2f04_1 e :=
  allSupported_iff check_5bf3dd6a2f04_1 e
example : tests check_5bf3dd6a2f04_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《赤峰市辽代都城州城帝陵遗址保护条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c10170d2adec267e3b
原文节选
第一条（节选）　为了加强辽代都城州城帝陵遗址的保护，传承人类文明，根据《中华人民共和国文物保护法》《内蒙古自治区文物保护条例》等有关法律法规，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_f4b4f5e90d3d_1 : Rule :=
  ⟨"加强辽代都城州城帝陵遗址的保护", "传承人类文明", [], (some "根据《中华人民共和国文物保护法》《内蒙古自治区文物保护条例》等有关法律法规"), (some "结合本市实际")⟩
theorem rule_f4b4f5e90d3d_1 (e : Evidence) :
    review check_f4b4f5e90d3d_1 e = .allSupported ↔ aligned check_f4b4f5e90d3d_1 e :=
  allSupported_iff check_f4b4f5e90d3d_1 e
example : tests check_f4b4f5e90d3d_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《赤峰市野外防火条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a0570e7b0738b6
原文节选
第一条（节选）　为了有效预防森林草原火灾，保障人民生命财产安全，保护森林草原资源，推动建设我国北方重要生态安全屏障，根据国务院《森林草原防灭火条例》、《内蒙古自治区森林草原防火条例》等有关法律、法规，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_467676a4929c_1 : Rule :=
  ⟨"有效预防森林草原火灾", "保障人民生命财产安全", ["保护森林草原资源", "推动建设我国北方重要生态安全屏障"], (some "根据国务院《森林草原防灭火条例》、《内蒙古自治区森林草原防火条例》等有关法律、法规"), (some "结合本市实际")⟩
theorem rule_467676a4929c_1 (e : Evidence) :
    review check_467676a4929c_1 e = .allSupported ↔ aligned check_467676a4929c_1 e :=
  allSupported_iff check_467676a4929c_1 e
example : tests check_467676a4929c_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

end LocalLaw.Supplement

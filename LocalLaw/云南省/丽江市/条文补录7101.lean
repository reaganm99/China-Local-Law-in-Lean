import LocalLaw.StatedAims

/- 第一条的立法目的按并列短语分项建模，不给目的排序或赋权。
制定依据和地方实际另列为背景。给定同一方案对各目的的影响，区分支持、冲突和证据不足。
这只是目的对照，不由此认定具体义务、效力或方案合法性。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.StatedAims

/- 《丽江市乡村清洁条例》
https://flk.npc.gov.cn/detail?id=ff8081817d9e2664017dc163a17f5a72
原文节选
第一条（节选）　为了提升乡村人居环境，建设美丽宜居乡村，促进乡村振兴，根据有关法律法规，结合丽江市实际，制定本条例。
并列立法目的与制定依据
-/
def check_7f8750089561_1 : Rule :=
  ⟨"提升乡村人居环境", "建设美丽宜居乡村", ["促进乡村振兴"], (some "根据有关法律法规"), (some "结合丽江市实际")⟩
theorem rule_7f8750089561_1 (e : Evidence) :
    review check_7f8750089561_1 e = .allSupported ↔ aligned check_7f8750089561_1 e :=
  allSupported_iff check_7f8750089561_1 e
example : tests check_7f8750089561_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《丽江市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760196604083d133da
原文节选
第一条（节选）　为了规范丽江市人民代表大会及其常务委员会的立法活动，提高立法质量，发挥立法的引领和推动作用，根据《中华人民共和国立法法》和《中华人民共和国地方各级人民代表大会和地方各级人民政府组织法》的有关规定，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_ce7feb9a3e25_1 : Rule :=
  ⟨"规范丽江市人民代表大会及其常务委员会的立法活动", "提高立法质量", ["发挥立法的引领和推动作用"], (some "根据《中华人民共和国立法法》和《中华人民共和国地方各级人民代表大会和地方各级人民政府组织法》的有关规定"), (some "结合本市实际")⟩
theorem rule_ce7feb9a3e25_1 (e : Evidence) :
    review check_ce7feb9a3e25_1 e = .allSupported ↔ aligned check_ce7feb9a3e25_1 e :=
  allSupported_iff check_ce7feb9a3e25_1 e
example : tests check_ce7feb9a3e25_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《丽江市城市管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282e865c71ea
原文节选
第一条（节选）　为了规范城市管理，提高城市公共服务水平，营造文明和谐、生态宜居、安全有序的城市环境，根据相关法律法规，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_66e083786c55_1 : Rule :=
  ⟨"规范城市管理", "提高城市公共服务水平", ["营造文明和谐、生态宜居、安全有序的城市环境"], (some "根据相关法律法规"), (some "结合本市实际")⟩
theorem rule_66e083786c55_1 (e : Evidence) :
    review check_66e083786c55_1 e = .allSupported ↔ aligned check_66e083786c55_1 e :=
  allSupported_iff check_66e083786c55_1 e
example : tests check_66e083786c55_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《丽江市旅游条例》
https://flk.npc.gov.cn/detail?id=ff8081817e9b2546017ea530a5577ea3
原文节选
第一条（节选）　为了保障旅游者、旅游经营者和旅游从业人员的合法权益，规范旅游市场秩序，有效保护和合理开发利用旅游资源，促进旅游业持续健康发展，根据《中华人民共和国旅游法》《云南省旅游条例》等法律、法规，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_d62a4ddcdbe3_1 : Rule :=
  ⟨"保障旅游者、旅游经营者和旅游从业人员的合法权益", "规范旅游市场秩序", ["有效保护和合理开发利用旅游资源", "促进旅游业持续健康发展"], (some "根据《中华人民共和国旅游法》《云南省旅游条例》等法律、法规"), (some "结合本市实际")⟩
theorem rule_d62a4ddcdbe3_1 (e : Evidence) :
    review check_d62a4ddcdbe3_1 e = .allSupported ↔ aligned check_d62a4ddcdbe3_1 e :=
  allSupported_iff check_d62a4ddcdbe3_1 e
example : tests check_d62a4ddcdbe3_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《丽江市漾弓江流域水生态环境保护条例》
https://flk.npc.gov.cn/detail?id=ff808181987f0d790198981dfd7b0bdc
原文节选
第一条（节选）　为了保护和改善漾弓江流域水生态环境，防治污染，推进生态文明建设，促进经济社会可持续发展，根据《中华人民共和国环境保护法》、《中华人民共和国水污染防治法》、《中华人民共和国长江保护法》等有关法律、法规，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_05e1837b6982_1 : Rule :=
  ⟨"保护和改善漾弓江流域水生态环境", "防治污染", ["推进生态文明建设", "促进经济社会可持续发展"], (some "根据《中华人民共和国环境保护法》、《中华人民共和国水污染防治法》、《中华人民共和国长江保护法》等有关法律、法规"), (some "结合本市实际")⟩
theorem rule_05e1837b6982_1 (e : Evidence) :
    review check_05e1837b6982_1 e = .allSupported ↔ aligned check_05e1837b6982_1 e :=
  allSupported_iff check_05e1837b6982_1 e
example : tests check_05e1837b6982_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《丽江市集中式饮用水水源地保护条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd40176641d07c16d70
原文节选
第一条（节选）　为了加强饮用水水源保护，保障饮用水安全，维护公众健康，促进经济社会可持续发展，根据《中华人民共和国水污染防治法》《中华人民共和国水法》等法律、法规，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_c3ea6ddcb00c_1 : Rule :=
  ⟨"加强饮用水水源保护", "保障饮用水安全", ["维护公众健康", "促进经济社会可持续发展"], (some "根据《中华人民共和国水污染防治法》《中华人民共和国水法》等法律、法规"), (some "结合本市实际")⟩
theorem rule_c3ea6ddcb00c_1 (e : Evidence) :
    review check_c3ea6ddcb00c_1 e = .allSupported ↔ aligned check_c3ea6ddcb00c_1 e :=
  allSupported_iff check_c3ea6ddcb00c_1 e
example : tests check_c3ea6ddcb00c_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

end LocalLaw.Supplement

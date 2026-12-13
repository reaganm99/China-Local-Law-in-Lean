import LocalLaw.StatedAims

/- 第一条的立法目的按并列短语分项建模，不给目的排序或赋权。
制定依据和地方实际另列为背景。给定同一方案对各目的的影响，区分支持、冲突和证据不足。
这只是目的对照，不由此认定具体义务、效力或方案合法性。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.StatedAims

/- 《白银市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff8081819150458d0191c6807d951d6b
原文节选
第一条（节选）　为了规范市人民代表大会及其常务委员会立法活动，提高立法质量，根据《中华人民共和国地方各级人民代表大会和地方各级人民政府组织法》《中华人民共和国立法法》等有关法律、法规规定，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_e4ca6d605263_1 : Rule :=
  ⟨"规范市人民代表大会及其常务委员会立法活动", "提高立法质量", [], (some "根据《中华人民共和国地方各级人民代表大会和地方各级人民政府组织法》《中华人民共和国立法法》等有关法律、法规规定"), (some "结合本市实际")⟩
theorem rule_e4ca6d605263_1 (e : Evidence) :
    review check_e4ca6d605263_1 e = .allSupported ↔ aligned check_e4ca6d605263_1 e :=
  allSupported_iff check_e4ca6d605263_1 e
example : tests check_e4ca6d605263_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《白银市农作物秸秆露天禁烧和利用条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a0426428225f9f
原文节选
第一条（节选）　为了加强农作物秸秆露天禁烧和利用，防治大气污染，保护生态环境，根据《中华人民共和国生态环境法典》等法律法规，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_16ae6e7e3757_1 : Rule :=
  ⟨"加强农作物秸秆露天禁烧和利用", "防治大气污染", ["保护生态环境"], (some "根据《中华人民共和国生态环境法典》等法律法规"), (some "结合本市实际")⟩
theorem rule_16ae6e7e3757_1 (e : Evidence) :
    review check_16ae6e7e3757_1 e = .allSupported ↔ aligned check_16ae6e7e3757_1 e :=
  allSupported_iff check_16ae6e7e3757_1 e
example : tests check_16ae6e7e3757_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《白银市城市绿地管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818ba41cb4018bd220154b5d2f
原文节选
第一条（节选）　为了加强城市绿地管理，巩固城市绿地建设成果，创造良好的城市生态环境，推进生态文明建设，根据《中华人民共和国城乡规划法》和国务院《城市绿化条例》等法律、法规，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_096385870b5a_1 : Rule :=
  ⟨"加强城市绿地管理", "巩固城市绿地建设成果", ["创造良好的城市生态环境", "推进生态文明建设"], (some "根据《中华人民共和国城乡规划法》和国务院《城市绿化条例》等法律、法规"), (some "结合本市实际")⟩
theorem rule_096385870b5a_1 (e : Evidence) :
    review check_096385870b5a_1 e = .allSupported ↔ aligned check_096385870b5a_1 e :=
  allSupported_iff check_096385870b5a_1 e
example : tests check_096385870b5a_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《白银市城镇再生水利用管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd759019b3453d0da1d79
原文节选
第一条（节选）　为了促进城镇再生水利用，提高水资源保障能力，推动黄河流域生态保护和高质量发展，根据国务院《节约用水条例》、《城镇排水与污水处理条例》等法律、法规，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_fb37517ae2c8_1 : Rule :=
  ⟨"促进城镇再生水利用", "提高水资源保障能力", ["推动黄河流域生态保护和高质量发展"], (some "根据国务院《节约用水条例》、《城镇排水与污水处理条例》等法律、法规"), (some "结合本市实际")⟩
theorem rule_fb37517ae2c8_1 (e : Evidence) :
    review check_fb37517ae2c8_1 e = .allSupported ↔ aligned check_fb37517ae2c8_1 e :=
  allSupported_iff check_fb37517ae2c8_1 e
example : tests check_fb37517ae2c8_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《白银市民情直通平台诉求办理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760193dc87da6e6098
原文节选
第一条（节选）　为了规范本市民情直通平台诉求办理活动，提升政务服务和社会治理水平，根据有关法律、法规，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_6a8630801f77_1 : Rule :=
  ⟨"规范本市民情直通平台诉求办理活动", "提升政务服务和社会治理水平", [], (some "根据有关法律、法规"), (some "结合本市实际")⟩
theorem rule_6a8630801f77_1 (e : Evidence) :
    review check_6a8630801f77_1 e = .allSupported ↔ aligned check_6a8630801f77_1 e :=
  allSupported_iff check_6a8630801f77_1 e
example : tests check_6a8630801f77_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《白银市永泰城址保护条例》
https://flk.npc.gov.cn/detail?id=ff8081817b63b679017b70e2af6606cc
原文节选
第一条（节选）　为了加强永泰城址保护，传承和弘扬优秀历史文化，根据《中华人民共和国文物保护法》和有关法律法规，结合永泰城址保护实际，制定本条例。
并列立法目的与制定依据
-/
def check_375f46d7720c_1 : Rule :=
  ⟨"加强永泰城址保护", "传承和弘扬优秀历史文化", [], (some "根据《中华人民共和国文物保护法》和有关法律法规"), (some "结合永泰城址保护实际")⟩
theorem rule_375f46d7720c_1 (e : Evidence) :
    review check_375f46d7720c_1 e = .allSupported ↔ aligned check_375f46d7720c_1 e :=
  allSupported_iff check_375f46d7720c_1 e
example : tests check_375f46d7720c_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《白银市祖厉河流域水环境保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a04262b67d0d76
原文节选
第一条（节选）　为了加强祖厉河流域水环境保护，保障流域生态安全，促进流域经济社会高质量发展，根据《中华人民共和国黄河保护法》等法律、法规，结合祖厉河流域水环境实际，制定本条例。
并列立法目的与制定依据
-/
def check_0dfddc58cb18_1 : Rule :=
  ⟨"加强祖厉河流域水环境保护", "保障流域生态安全", ["促进流域经济社会高质量发展"], (some "根据《中华人民共和国黄河保护法》等法律、法规"), (some "结合祖厉河流域水环境实际")⟩
theorem rule_0dfddc58cb18_1 (e : Evidence) :
    review check_0dfddc58cb18_1 e = .allSupported ↔ aligned check_0dfddc58cb18_1 e :=
  allSupported_iff check_0dfddc58cb18_1 e
example : tests check_0dfddc58cb18_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

end LocalLaw.Supplement

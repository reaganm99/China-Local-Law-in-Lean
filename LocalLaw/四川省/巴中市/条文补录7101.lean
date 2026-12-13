import LocalLaw.StatedAims

/- 第一条的立法目的按并列短语分项建模，不给目的排序或赋权。
制定依据和地方实际另列为背景。给定同一方案对各目的的影响，区分支持、冲突和证据不足。
这只是目的对照，不由此认定具体义务、效力或方案合法性。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.StatedAims

/- 《巴中市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601965cc4e9402124
原文节选
第一条（节选）　为了规范巴中市人民代表大会及其常务委员会的立法活动，提高立法质量，发挥立法的引领和推动作用，全面推进依法治市，根据宪法和《中华人民共和国地方各级人民代表大会和地方各级人民政府组织法》、《中华人民共和国立法法》、《四川省人民代表大会及其常务委员会立法条例》等法律法规的规定，结合巴中市实际，制定本条例。
并列立法目的与制定依据
-/
def check_a86a5b2b49ea_1 : Rule :=
  ⟨"规范巴中市人民代表大会及其常务委员会的立法活动", "提高立法质量", ["发挥立法的引领和推动作用", "全面推进依法治市"], (some "根据宪法和《中华人民共和国地方各级人民代表大会和地方各级人民政府组织法》、《中华人民共和国立法法》、《四川省人民代表大会及其常务委员会立法条例》等法律法规的规定"), (some "结合巴中市实际")⟩
theorem rule_a86a5b2b49ea_1 (e : Evidence) :
    review check_a86a5b2b49ea_1 e = .allSupported ↔ aligned check_a86a5b2b49ea_1 e :=
  allSupported_iff check_a86a5b2b49ea_1 e
example : tests check_a86a5b2b49ea_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《巴中市优化涉企服务若干规定》
https://flk.npc.gov.cn/detail?id=ff80818199e72aa4019a245872d27402
原文节选
第一条（节选）　为了优化涉企服务，维护企业合法权益，营造市场化、法治化、国际化的营商环境，促进经济高质量发展，根据《中华人民共和国民营经济促进法》、国务院《优化营商环境条例》、《四川省优化营商环境条例》等法律法规，结合巴中市实际，制定本规定。
并列立法目的与制定依据
-/
def check_d43d648e1cc1_1 : Rule :=
  ⟨"优化涉企服务", "维护企业合法权益", ["营造市场化、法治化、国际化的营商环境", "促进经济高质量发展"], (some "根据《中华人民共和国民营经济促进法》、国务院《优化营商环境条例》、《四川省优化营商环境条例》等法律法规"), (some "结合巴中市实际")⟩
theorem rule_d43d648e1cc1_1 (e : Evidence) :
    review check_d43d648e1cc1_1 e = .allSupported ↔ aligned check_d43d648e1cc1_1 e :=
  allSupported_iff check_d43d648e1cc1_1 e
example : tests check_d43d648e1cc1_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《巴中市城乡污水处理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a0477fdc287797
原文节选
第一条（节选）　为了加强城乡污水处理，防治环境污染，改善人居环境，推进生态文明建设，根据《中华人民共和国生态环境法典》、《城镇排水与污水处理条例》等法律法规，结合巴中市实际，制定本条例。
并列立法目的与制定依据
-/
def check_fde7b61664bb_1 : Rule :=
  ⟨"加强城乡污水处理", "防治环境污染", ["改善人居环境", "推进生态文明建设"], (some "根据《中华人民共和国生态环境法典》、《城镇排水与污水处理条例》等法律法规"), (some "结合巴中市实际")⟩
theorem rule_fde7b61664bb_1 (e : Evidence) :
    review check_fde7b61664bb_1 e = .allSupported ↔ aligned check_fde7b61664bb_1 e :=
  allSupported_iff check_fde7b61664bb_1 e
example : tests check_fde7b61664bb_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《巴中市城市道路交通秩序管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebf662e624f07
原文节选
第一条（节选）　为了维护城市道路交通秩序，保障道路交通安全、文明、有序、畅通，根据《中华人民共和国道路交通安全法》《城市道路管理条例》等法律、法规，结合巴中市实际，制定本条例。
并列立法目的与制定依据
-/
def check_489506208185_1 : Rule :=
  ⟨"维护城市道路交通秩序", "保障道路交通安全、文明、有序、畅通", [], (some "根据《中华人民共和国道路交通安全法》《城市道路管理条例》等法律、法规"), (some "结合巴中市实际")⟩
theorem rule_489506208185_1 (e : Evidence) :
    review check_489506208185_1 e = .allSupported ↔ aligned check_489506208185_1 e :=
  allSupported_iff check_489506208185_1 e
example : tests check_489506208185_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《巴中市城市饮用水水源保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a13ec712d16ca3
原文节选
第一条（节选）　为了加强城市饮用水水源保护，保障饮用水水源安全，根据《中华人民共和国生态环境法典》、《四川省饮用水水源保护管理条例》等法律、法规，结合巴中市实际，制定本条例。
并列立法目的与制定依据
-/
def check_c5f5dd99b720_1 : Rule :=
  ⟨"加强城市饮用水水源保护", "保障饮用水水源安全", [], (some "根据《中华人民共和国生态环境法典》、《四川省饮用水水源保护管理条例》等法律、法规"), (some "结合巴中市实际")⟩
theorem rule_c5f5dd99b720_1 (e : Evidence) :
    review check_c5f5dd99b720_1 e = .allSupported ↔ aligned check_c5f5dd99b720_1 e :=
  allSupported_iff check_c5f5dd99b720_1 e
example : tests check_c5f5dd99b720_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《巴中市扬尘污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a0478162833729
原文节选
第一条（节选）　为了有效防治扬尘污染，改善大气环境质量，保障公众健康，推进生态文明建设，根据《中华人民共和国生态环境法典》等法律法规，结合巴中市实际，制定本条例。
并列立法目的与制定依据
-/
def check_8e7a61b3b04c_1 : Rule :=
  ⟨"有效防治扬尘污染", "改善大气环境质量", ["保障公众健康", "推进生态文明建设"], (some "根据《中华人民共和国生态环境法典》等法律法规"), (some "结合巴中市实际")⟩
theorem rule_8e7a61b3b04c_1 (e : Evidence) :
    review check_8e7a61b3b04c_1 e = .allSupported ↔ aligned check_8e7a61b3b04c_1 e :=
  allSupported_iff check_8e7a61b3b04c_1 e
example : tests check_8e7a61b3b04c_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《巴中市石窟保护条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebf5e79aa4e0f
原文节选
第一条（节选）　为了加强石窟保护，促进研究利用，传承优秀历史文化，根据《中华人民共和国文物保护法》《中华人民共和国文物保护法实施条例》《四川省〈中华人民共和国文物保护法〉实施办法》等法律法规，结合巴中市实际，制定本条例。
并列立法目的与制定依据
-/
def check_8a715ae5fc2c_1 : Rule :=
  ⟨"加强石窟保护", "促进研究利用", ["传承优秀历史文化"], (some "根据《中华人民共和国文物保护法》《中华人民共和国文物保护法实施条例》《四川省〈中华人民共和国文物保护法〉实施办法》等法律法规"), (some "结合巴中市实际")⟩
theorem rule_8a715ae5fc2c_1 (e : Evidence) :
    review check_8a715ae5fc2c_1 e = .allSupported ↔ aligned check_8a715ae5fc2c_1 e :=
  allSupported_iff check_8a715ae5fc2c_1 e
example : tests check_8a715ae5fc2c_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

end LocalLaw.Supplement

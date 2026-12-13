import LocalLaw.StatedAims

/- 第一条的立法目的按并列短语分项建模，不给目的排序或赋权。
制定依据和地方实际另列为背景。给定同一方案对各目的的影响，区分支持、冲突和证据不足。
这只是目的对照，不由此认定具体义务、效力或方案合法性。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.StatedAims

/- 《吐鲁番市人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=ff80818189b5c5ae0189bacd0867119d
原文节选
第一条（节选）　为了规范市人民代表大会会议程序，提高议事质量和效率，根据宪法、《中华人民共和国地方各级人民代表大会和地方各级人民政府组织法》等法律规定，结合本市实际，制定本规则。
并列立法目的与制定依据
-/
def check_e0cec71978f7_1 : Rule :=
  ⟨"规范市人民代表大会会议程序", "提高议事质量和效率", [], (some "根据宪法、《中华人民共和国地方各级人民代表大会和地方各级人民政府组织法》等法律规定"), (some "结合本市实际")⟩
theorem rule_e0cec71978f7_1 (e : Evidence) :
    review check_e0cec71978f7_1 e = .allSupported ↔ aligned check_e0cec71978f7_1 e :=
  allSupported_iff check_e0cec71978f7_1 e
example : tests check_e0cec71978f7_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《吐鲁番市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760192aebce7660c8a
原文节选
第一条（节选）　为了规范市人民代表大会及其常务委员会立法活动，提高立法质量，发挥立法的引领和推动作用，保障和发展社会主义民主，全面推进依法治市，建设法治吐鲁番，根据宪法、《中华人民共和国立法法》《新疆维吾尔自治区人民代表大会及其常务委员会立法条例》的规定，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_6a70113aa015_1 : Rule :=
  ⟨"规范市人民代表大会及其常务委员会立法活动", "提高立法质量", ["发挥立法的引领和推动作用", "保障和发展社会主义民主", "全面推进依法治市", "建设法治吐鲁番"], (some "根据宪法、《中华人民共和国立法法》《新疆维吾尔自治区人民代表大会及其常务委员会立法条例》的规定"), (some "结合本市实际")⟩
theorem rule_6a70113aa015_1 (e : Evidence) :
    review check_6a70113aa015_1 e = .allSupported ↔ aligned check_6a70113aa015_1 e :=
  allSupported_iff check_6a70113aa015_1 e
example : tests check_6a70113aa015_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《吐鲁番市城乡环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817e00906b017e009d41420062
原文节选
第一条（节选）　为了加强吐鲁番市城乡环境卫生管理，创造整洁、优美、文明的人居环境，根据有关法律、法规，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_e4f296a0cd49_1 : Rule :=
  ⟨"加强吐鲁番市城乡环境卫生管理", "创造整洁、优美、文明的人居环境", [], (some "根据有关法律、法规"), (some "结合本市实际")⟩
theorem rule_e4f296a0cd49_1 (e : Evidence) :
    review check_e4f296a0cd49_1 e = .allSupported ↔ aligned check_e4f296a0cd49_1 e :=
  allSupported_iff check_e4f296a0cd49_1 e
example : tests check_e4f296a0cd49_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《吐鲁番市林木保护管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816eea6bee016f0de1547a64fa
原文节选
第一条（节选）　为加强吐鲁番市行政区域内林木资源的保护管理，促进林业发展，加快生态文明建设，改善生态环境，根据《中华人民共和国森林法》、《中华人民共和国森林法实施条例》、《新疆维吾尔自治区实施森林法办法》等国家、自治区法律法规，结合我市实际，制定本条例。
并列立法目的与制定依据
-/
def check_25ff0a544b86_1 : Rule :=
  ⟨"加强吐鲁番市行政区域内林木资源的保护管理", "促进林业发展", ["加快生态文明建设", "改善生态环境"], (some "根据《中华人民共和国森林法》、《中华人民共和国森林法实施条例》、《新疆维吾尔自治区实施森林法办法》等国家、自治区法律法规"), (some "结合我市实际")⟩
theorem rule_25ff0a544b86_1 (e : Evidence) :
    review check_25ff0a544b86_1 e = .allSupported ↔ aligned check_25ff0a544b86_1 e :=
  allSupported_iff check_25ff0a544b86_1 e
example : tests check_25ff0a544b86_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《吐鲁番市百里风区公路极端天气防范应对规定》
https://flk.npc.gov.cn/detail?id=ff8081819a7c97b2019ab8e813ca4c64
原文节选
第一条（节选）　为了加强百里风区公路极端天气防范应对工作，保障人民生命财产安全，根据《中华人民共和国突发事件应对法》、国务院《气象灾害防御条例》等法律、法规，结合吐鲁番市实际，制定本规定。
并列立法目的与制定依据
-/
def check_7881e297d18d_1 : Rule :=
  ⟨"加强百里风区公路极端天气防范应对工作", "保障人民生命财产安全", [], (some "根据《中华人民共和国突发事件应对法》、国务院《气象灾害防御条例》等法律、法规"), (some "结合吐鲁番市实际")⟩
theorem rule_7881e297d18d_1 (e : Evidence) :
    review check_7881e297d18d_1 e = .allSupported ↔ aligned check_7881e297d18d_1 e :=
  allSupported_iff check_7881e297d18d_1 e
example : tests check_7881e297d18d_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《吐鲁番市葡萄干质量管理条例》
https://flk.npc.gov.cn/detail?id=ff808181971b86bf0197ceefa3264774
原文节选
第一条（节选）　为了加强吐鲁番市葡萄种植、葡萄干加工和经营管理，保障葡萄干质量，促进葡萄干产业发展，保护消费者和生产经营者的合法权益，根据有关法律、法规，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_c22d4a6dd07b_1 : Rule :=
  ⟨"加强吐鲁番市葡萄种植、葡萄干加工和经营管理", "保障葡萄干质量", ["促进葡萄干产业发展", "保护消费者和生产经营者的合法权益"], (some "根据有关法律、法规"), (some "结合本市实际")⟩
theorem rule_c22d4a6dd07b_1 (e : Evidence) :
    review check_c22d4a6dd07b_1 e = .allSupported ↔ aligned check_c22d4a6dd07b_1 e :=
  allSupported_iff check_c22d4a6dd07b_1 e
example : tests check_c22d4a6dd07b_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

end LocalLaw.Supplement

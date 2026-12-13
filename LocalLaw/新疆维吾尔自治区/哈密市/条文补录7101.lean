import LocalLaw.StatedAims

/- 第一条的立法目的按并列短语分项建模，不给目的排序或赋权。
制定依据和地方实际另列为背景。给定同一方案对各目的的影响，区分支持、冲突和证据不足。
这只是目的对照，不由此认定具体义务、效力或方案合法性。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.StatedAims

/- 《哈密市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff808181971b89730197cef50f9f411c
原文节选
第一条（节选）　为了规范市人民代表大会及其常务委员会立法活动，完善立法程序，提高立法质量和效率，发挥立法的引领和推动作用，全面推进依法治市，建设法治哈密，根据宪法、《中华人民共和国立法法》、《中华人民共和国地方各级人民代表大会和地方各级人民政府组织法》等有关法律、法规的规定，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_0e16491dc8bb_1 : Rule :=
  ⟨"规范市人民代表大会及其常务委员会立法活动", "完善立法程序", ["提高立法质量和效率", "发挥立法的引领和推动作用", "全面推进依法治市", "建设法治哈密"], (some "根据宪法、《中华人民共和国立法法》、《中华人民共和国地方各级人民代表大会和地方各级人民政府组织法》等有关法律、法规的规定"), (some "结合本市实际")⟩
theorem rule_0e16491dc8bb_1 (e : Evidence) :
    review check_0e16491dc8bb_1 e = .allSupported ↔ aligned check_0e16491dc8bb_1 e :=
  allSupported_iff check_0e16491dc8bb_1 e
example : tests check_0e16491dc8bb_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《哈密市城市更新条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd759019b538aa92d6dd6
原文节选
第一条（节选）　为了规范和促进城市更新活动，推动城市高质量发展，建设创新、宜居、美丽、韧性、文明、智慧的现代化人民城市，根据有关法律、法规，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_cf8fad24ff9a_1 : Rule :=
  ⟨"规范和促进城市更新活动", "推动城市高质量发展", ["建设创新、宜居、美丽、韧性、文明、智慧的现代化人民城市"], (some "根据有关法律、法规"), (some "结合本市实际")⟩
theorem rule_cf8fad24ff9a_1 (e : Evidence) :
    review check_cf8fad24ff9a_1 e = .allSupported ↔ aligned check_cf8fad24ff9a_1 e :=
  allSupported_iff check_cf8fad24ff9a_1 e
example : tests check_cf8fad24ff9a_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《哈密市居家养老服务条例》
https://flk.npc.gov.cn/detail?id=ff80818187c29b1401881ed3dac149a9
原文节选
第一条（节选）　为了满足老年人居家养老服务需求，规范居家养老服务工作，提高老年人生活质量，根据《中华人民共和国老年人权益保障法》等有关法律、法规，结合实际，制定本条例。
并列立法目的与制定依据
-/
def check_794d13e6434f_1 : Rule :=
  ⟨"满足老年人居家养老服务需求", "规范居家养老服务工作", ["提高老年人生活质量"], (some "根据《中华人民共和国老年人权益保障法》等有关法律、法规"), (some "结合实际")⟩
theorem rule_794d13e6434f_1 (e : Evidence) :
    review check_794d13e6434f_1 e = .allSupported ↔ aligned check_794d13e6434f_1 e :=
  allSupported_iff check_794d13e6434f_1 e
example : tests check_794d13e6434f_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《哈密市水资源保护条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c1016fcc63b68d20c6
原文节选
第一条（节选）　为加强水资源保护和管理，推进水生态文明建设，促进经济社会发展与水资源水环境承载力相协调，根据《中华人民共和国水法》《中华人民共和国水污染防治法》《新疆维吾尔自治区地下水资源管理条例》等有关法律法规，结合实际，制定本条例。
并列立法目的与制定依据
-/
def check_e74a124d20f1_1 : Rule :=
  ⟨"加强水资源保护和管理", "推进水生态文明建设", ["促进经济社会发展与水资源水环境承载力相协调"], (some "根据《中华人民共和国水法》《中华人民共和国水污染防治法》《新疆维吾尔自治区地下水资源管理条例》等有关法律法规"), (some "结合实际")⟩
theorem rule_e74a124d20f1_1 (e : Evidence) :
    review check_e74a124d20f1_1 e = .allSupported ↔ aligned check_e74a124d20f1_1 e :=
  allSupported_iff check_e74a124d20f1_1 e
example : tests check_e74a124d20f1_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《哈密市百里风区公路极端天气防范应对规定》
https://flk.npc.gov.cn/detail?id=ff8081819a7c996b019ab8eca74c60d6
原文节选
第一条（节选）　为了加强百里风区公路极端天气防范应对工作，保障人民生命财产安全，根据《中华人民共和国突发事件应对法》、国务院《气象灾害防御条例》等法律、法规，结合哈密市实际，制定本规定。
并列立法目的与制定依据
-/
def check_e9ba955037ec_1 : Rule :=
  ⟨"加强百里风区公路极端天气防范应对工作", "保障人民生命财产安全", [], (some "根据《中华人民共和国突发事件应对法》、国务院《气象灾害防御条例》等法律、法规"), (some "结合哈密市实际")⟩
theorem rule_e9ba955037ec_1 (e : Evidence) :
    review check_e9ba955037ec_1 e = .allSupported ↔ aligned check_e9ba955037ec_1 e :=
  allSupported_iff check_e9ba955037ec_1 e
example : tests check_e9ba955037ec_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《哈密市经营主体政务服务条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24e05b018cec764fba6dd9
原文节选
第一条（节选）　为了保护经营主体合法权益，提升经营主体政务服务的能力和水平，提高行政效能，优化营商环境，推动经济社会高质量发展，根据国务院《优化营商环境条例》等有关法律、法规，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_b0f68332bc60_1 : Rule :=
  ⟨"保护经营主体合法权益", "提升经营主体政务服务的能力和水平", ["提高行政效能", "优化营商环境", "推动经济社会高质量发展"], (some "根据国务院《优化营商环境条例》等有关法律、法规"), (some "结合本市实际")⟩
theorem rule_b0f68332bc60_1 (e : Evidence) :
    review check_b0f68332bc60_1 e = .allSupported ↔ aligned check_b0f68332bc60_1 e :=
  allSupported_iff check_b0f68332bc60_1 e
example : tests check_b0f68332bc60_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

end LocalLaw.Supplement

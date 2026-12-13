import LocalLaw.StatedAims

/- 第一条的立法目的按并列短语分项建模，不给目的排序或赋权。
制定依据和地方实际另列为背景。给定同一方案对各目的的影响，区分支持、冲突和证据不足。
这只是目的对照，不由此认定具体义务、效力或方案合法性。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.StatedAims

/- 《乐山大佛世界文化和自然遗产保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a13ea019c2449e
原文节选
第一条（节选）　为了加强对乐山大佛世界文化和自然遗产的保护和管理，确保世界遗产的原真性和完整性，推进生态文明建设，促进经济社会可持续发展，根据《保护世界文化和自然遗产公约》、《中华人民共和国生态环境法典》、《中华人民共和国文物保护法》、《四川省世界遗产保护条例》等有关法律、法规，结合乐山实际，制定本条例。
并列立法目的与制定依据
-/
def check_97f6520b1cbd_1 : Rule :=
  ⟨"加强对乐山大佛世界文化和自然遗产的保护和管理", "确保世界遗产的原真性和完整性", ["推进生态文明建设", "促进经济社会可持续发展"], (some "根据《保护世界文化和自然遗产公约》、《中华人民共和国生态环境法典》、《中华人民共和国文物保护法》、《四川省世界遗产保护条例》等有关法律、法规"), (some "结合乐山实际")⟩
theorem rule_97f6520b1cbd_1 (e : Evidence) :
    review check_97f6520b1cbd_1 e = .allSupported ↔ aligned check_97f6520b1cbd_1 e :=
  allSupported_iff check_97f6520b1cbd_1 e
example : tests check_97f6520b1cbd_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《乐山市中心城区绿心保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a13e9edda26980
原文节选
第一条（节选）　为了加强乐山市中心城区绿心生态保护，发挥绿心的生态屏障和生态服务功能，根据有关法律法规，结合乐山市实际，制定本条例。
并列立法目的与制定依据
-/
def check_d878293bde03_1 : Rule :=
  ⟨"加强乐山市中心城区绿心生态保护", "发挥绿心的生态屏障和生态服务功能", [], (some "根据有关法律法规"), (some "结合乐山市实际")⟩
theorem rule_d878293bde03_1 (e : Evidence) :
    review check_d878293bde03_1 e = .allSupported ↔ aligned check_d878293bde03_1 e :=
  allSupported_iff check_d878293bde03_1 e
example : tests check_d878293bde03_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《乐山市主城区规划建设管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd759019b2b81ffe25866
原文节选
第一条（节选）　为了提高乐山市主城区的规划建设管理水平，建设创新、宜居、美丽、韧性、文明、智慧的现代化人民城市，推动城市高质量发展，根据《中华人民共和国城乡规划法》、《四川省城乡规划条例》等有关法律、法规，结合乐山市实际，制定本条例。
并列立法目的与制定依据
-/
def check_df4e2491fc71_1 : Rule :=
  ⟨"提高乐山市主城区的规划建设管理水平", "建设创新、宜居、美丽、韧性、文明、智慧的现代化人民城市", ["推动城市高质量发展"], (some "根据《中华人民共和国城乡规划法》、《四川省城乡规划条例》等有关法律、法规"), (some "结合乐山市实际")⟩
theorem rule_df4e2491fc71_1 (e : Evidence) :
    review check_df4e2491fc71_1 e = .allSupported ↔ aligned check_df4e2491fc71_1 e :=
  allSupported_iff check_df4e2491fc71_1 e
example : tests check_df4e2491fc71_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《乐山市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612825638567c3
原文节选
第一条（节选）　为了规范乐山市人民代表大会及其常务委员会的立法活动，提高立法质量，发挥地方立法的引领和推动作用，推进依法治市，根据《中华人民共和国地方各级人民代表大会和地方各级人民政府组织法》《中华人民共和国立法法》《四川省人民代表大会及其常务委员会立法条例》的规定，结合乐山市实际，制定本条例。
并列立法目的与制定依据
-/
def check_30daabc5cd8f_1 : Rule :=
  ⟨"规范乐山市人民代表大会及其常务委员会的立法活动", "提高立法质量", ["发挥地方立法的引领和推动作用", "推进依法治市"], (some "根据《中华人民共和国地方各级人民代表大会和地方各级人民政府组织法》《中华人民共和国立法法》《四川省人民代表大会及其常务委员会立法条例》的规定"), (some "结合乐山市实际")⟩
theorem rule_30daabc5cd8f_1 (e : Evidence) :
    review check_30daabc5cd8f_1 e = .allSupported ↔ aligned check_30daabc5cd8f_1 e :=
  allSupported_iff check_30daabc5cd8f_1 e
example : tests check_30daabc5cd8f_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《乐山市城市管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a13eae9e456aec
原文节选
第一条（节选）　为规范城市管理，提高城市公共服务水平，建设宜业、宜居、宜乐、宜游的世界重要旅游目的地和四川省区域中心城市，推进城市治理体系和治理能力现代化，根据有关法律法规，结合乐山市实际，制定本条例。
并列立法目的与制定依据
-/
def check_2aaf9b5d74ea_1 : Rule :=
  ⟨"规范城市管理", "提高城市公共服务水平", ["建设宜业、宜居、宜乐、宜游的世界重要旅游目的地和四川省区域中心城市", "推进城市治理体系和治理能力现代化"], (some "根据有关法律法规"), (some "结合乐山市实际")⟩
theorem rule_2aaf9b5d74ea_1 (e : Evidence) :
    review check_2aaf9b5d74ea_1 e = .allSupported ↔ aligned check_2aaf9b5d74ea_1 e :=
  allSupported_iff check_2aaf9b5d74ea_1 e
example : tests check_2aaf9b5d74ea_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《乐山市扬尘污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a13eaca929456b
原文节选
第一条（节选）　为了防治扬尘污染，保护和改善大气环境，保障公众健康，推进生态文明建设，促进经济社会可持续发展，根据《中华人民共和国生态环境法典》等法律、法规，结合乐山市实际，制定本条例。
并列立法目的与制定依据
-/
def check_cedce146adaa_1 : Rule :=
  ⟨"防治扬尘污染", "保护和改善大气环境", ["保障公众健康", "推进生态文明建设", "促进经济社会可持续发展"], (some "根据《中华人民共和国生态环境法典》等法律、法规"), (some "结合乐山市实际")⟩
theorem rule_cedce146adaa_1 (e : Evidence) :
    review check_cedce146adaa_1 e = .allSupported ↔ aligned check_cedce146adaa_1 e :=
  allSupported_iff check_cedce146adaa_1 e
example : tests check_cedce146adaa_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《乐山市海绵城市建设管理条例》
https://flk.npc.gov.cn/detail?id=ff808181971b86bf0197c007dbaf0212
原文节选
第一条（节选）　为了规范海绵城市建设管理，增强城市防洪排涝减灾能力，保护和改善城市生态环境，提升城市安全韧性，推动城市高质量发展，根据有关法律法规，结合乐山市实际，制定本条例。
并列立法目的与制定依据
-/
def check_0388459e1c40_1 : Rule :=
  ⟨"规范海绵城市建设管理", "增强城市防洪排涝减灾能力", ["保护和改善城市生态环境", "提升城市安全韧性", "推动城市高质量发展"], (some "根据有关法律法规"), (some "结合乐山市实际")⟩
theorem rule_0388459e1c40_1 (e : Evidence) :
    review check_0388459e1c40_1 e = .allSupported ↔ aligned check_0388459e1c40_1 e :=
  allSupported_iff check_0388459e1c40_1 e
example : tests check_0388459e1c40_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《乐山市畜禽水产养殖污染防治条例》
https://flk.npc.gov.cn/detail?id=ff808181a0bc9b0a01a13e9bdcde3cf4
原文节选
第一条（节选）　为了防治畜禽、水产养殖污染，统筹推进养殖业高质量发展和生态环境高水平保护，促进乡村振兴，根据《中华人民共和国生态环境法典》、《中华人民共和国乡村振兴促进法》等有关法律法规，结合乐山实际，制定本条例。
并列立法目的与制定依据
-/
def check_5e7772b01814_1 : Rule :=
  ⟨"防治畜禽、水产养殖污染", "统筹推进养殖业高质量发展和生态环境高水平保护", ["促进乡村振兴"], (some "根据《中华人民共和国生态环境法典》、《中华人民共和国乡村振兴促进法》等有关法律法规"), (some "结合乐山实际")⟩
theorem rule_5e7772b01814_1 (e : Evidence) :
    review check_5e7772b01814_1 e = .allSupported ↔ aligned check_5e7772b01814_1 e :=
  allSupported_iff check_5e7772b01814_1 e
example : tests check_5e7772b01814_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《乐山市集中式饮用水水源保护管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a13e9dac2f696a
原文节选
第一条（节选）　为了加强集中式饮用水水源保护和管理，保障集中式饮用水水源安全，维护公众健康，根据《中华人民共和国生态环境法典》、《中华人民共和国水法》、《四川省饮用水水源保护管理条例》等法律、法规的规定，结合乐山市实际，制定本条例。
并列立法目的与制定依据
-/
def check_ee8a81935659_1 : Rule :=
  ⟨"加强集中式饮用水水源保护和管理", "保障集中式饮用水水源安全", ["维护公众健康"], (some "根据《中华人民共和国生态环境法典》、《中华人民共和国水法》、《四川省饮用水水源保护管理条例》等法律、法规的规定"), (some "结合乐山市实际")⟩
theorem rule_ee8a81935659_1 (e : Evidence) :
    review check_ee8a81935659_1 e = .allSupported ↔ aligned check_ee8a81935659_1 e :=
  allSupported_iff check_ee8a81935659_1 e
example : tests check_ee8a81935659_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《峨眉山世界文化和自然遗产保护条例》
https://flk.npc.gov.cn/detail?id=ff808181a0bc9b0a01a13ea1fe383d8c
原文节选
第一条（节选）　为了加强对峨眉山世界文化和自然遗产的保护和管理，确保世界遗产的原真性和完整性，推进生态文明建设，促进经济社会可持续发展，根据《保护世界文化和自然遗产公约》、《中华人民共和国生态环境法典》、《中华人民共和国文物保护法》、《四川省世界遗产保护条例》等有关法律、法规，结合乐山实际，制定本条例。
并列立法目的与制定依据
-/
def check_6ddf28d3f5e0_1 : Rule :=
  ⟨"加强对峨眉山世界文化和自然遗产的保护和管理", "确保世界遗产的原真性和完整性", ["推进生态文明建设", "促进经济社会可持续发展"], (some "根据《保护世界文化和自然遗产公约》、《中华人民共和国生态环境法典》、《中华人民共和国文物保护法》、《四川省世界遗产保护条例》等有关法律、法规"), (some "结合乐山实际")⟩
theorem rule_6ddf28d3f5e0_1 (e : Evidence) :
    review check_6ddf28d3f5e0_1 e = .allSupported ↔ aligned check_6ddf28d3f5e0_1 e :=
  allSupported_iff check_6ddf28d3f5e0_1 e
example : tests check_6ddf28d3f5e0_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

end LocalLaw.Supplement

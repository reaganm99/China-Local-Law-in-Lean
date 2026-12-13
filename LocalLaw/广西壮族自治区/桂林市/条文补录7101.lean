import LocalLaw.StatedAims

/- 第一条的立法目的按并列短语分项建模，不给目的排序或赋权。
制定依据和地方实际另列为背景。给定同一方案对各目的的影响，区分支持、冲突和证据不足。
这只是目的对照，不由此认定具体义务、效力或方案合法性。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.StatedAims

/- 《桂林市喀斯特景观资源可持续利用条例》
https://flk.npc.gov.cn/detail?id=ff8081817ddb1774017df0fb7bfe2a92
原文节选
第一条（节选）　为了加强本市喀斯特景观资源保护，实现景观资源可持续利用，促进经济社会可持续发展，根据《中华人民共和国环境保护法》《中华人民共和国城乡规划法》等法律法规，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_1b515a7a18f3_1 : Rule :=
  ⟨"加强本市喀斯特景观资源保护", "实现景观资源可持续利用", ["促进经济社会可持续发展"], (some "根据《中华人民共和国环境保护法》《中华人民共和国城乡规划法》等法律法规"), (some "结合本市实际")⟩
theorem rule_1b515a7a18f3_1 (e : Evidence) :
    review check_1b515a7a18f3_1 e = .allSupported ↔ aligned check_1b515a7a18f3_1 e :=
  allSupported_iff check_1b515a7a18f3_1 e
example : tests check_1b515a7a18f3_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《桂林市地方性法规制定条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72c4f019a2563fe3c7502
原文节选
第一条（节选）　为了规范本市制定地方性法规的活动，提高立法质量，发挥立法的引领和推动作用，全面推进法治桂林建设，根据《中华人民共和国地方各级人民代表大会和地方各级人民政府组织法》、《中华人民共和国立法法》、《广西壮族自治区立法条例》等有关法律法规的规定，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_fdd75db03942_1 : Rule :=
  ⟨"规范本市制定地方性法规的活动", "提高立法质量", ["发挥立法的引领和推动作用", "全面推进法治桂林建设"], (some "根据《中华人民共和国地方各级人民代表大会和地方各级人民政府组织法》、《中华人民共和国立法法》、《广西壮族自治区立法条例》等有关法律法规的规定"), (some "结合本市实际")⟩
theorem rule_fdd75db03942_1 (e : Evidence) :
    review check_fdd75db03942_1 e = .allSupported ↔ aligned check_fdd75db03942_1 e :=
  allSupported_iff check_fdd75db03942_1 e
example : tests check_fdd75db03942_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《桂林市城乡规划管理条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d430176abf1c6033687
原文节选
第一条（节选）　为了加强城乡规划管理，协调国土空间规划，改善人居环境，促进城乡经济社会全面协调可持续发展，根据《中华人民共和国城乡规划法》《广西壮族自治区实施〈中华人民共和国城乡规划法〉办法》《广西壮族自治区乡村规划建设管理条例》等法律、法规，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_086cb1fe16be_1 : Rule :=
  ⟨"加强城乡规划管理", "协调国土空间规划", ["改善人居环境", "促进城乡经济社会全面协调可持续发展"], (some "根据《中华人民共和国城乡规划法》《广西壮族自治区实施〈中华人民共和国城乡规划法〉办法》《广西壮族自治区乡村规划建设管理条例》等法律、法规"), (some "结合本市实际")⟩
theorem rule_086cb1fe16be_1 (e : Evidence) :
    review check_086cb1fe16be_1 e = .allSupported ↔ aligned check_086cb1fe16be_1 e :=
  allSupported_iff check_086cb1fe16be_1 e
example : tests check_086cb1fe16be_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《桂林市城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb6200722a01638aad0ce04bde
原文节选
第一条（节选）　为了加强和规范本市市容和环境卫生管理，创造整洁、优美、文明的城市环境，促进经济发展和社会进步，根据国务院《城市市容和环境卫生管理条例》和有关法律法规的规定，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_ce749d8b58c7_1 : Rule :=
  ⟨"加强和规范本市市容和环境卫生管理", "创造整洁、优美、文明的城市环境", ["促进经济发展和社会进步"], (some "根据国务院《城市市容和环境卫生管理条例》和有关法律法规的规定"), (some "结合本市实际")⟩
theorem rule_ce749d8b58c7_1 (e : Evidence) :
    review check_ce749d8b58c7_1 e = .allSupported ↔ aligned check_ce749d8b58c7_1 e :=
  allSupported_iff check_ce749d8b58c7_1 e
example : tests check_ce749d8b58c7_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《桂林市机动车船和非道路移动机械排气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d430175d0ad846306e1
原文节选
第一条（节选）　为了防治机动车船和非道路移动机械排气污染，保护和改善大气环境，保障公众健康，推进生态文明建设，促进经济社会可持续发展，根据《中华人民共和国大气污染防治法》《广西壮族自治区大气污染防治条例》等法律、法规，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_8c644459e7ab_1 : Rule :=
  ⟨"防治机动车船和非道路移动机械排气污染", "保护和改善大气环境", ["保障公众健康", "推进生态文明建设", "促进经济社会可持续发展"], (some "根据《中华人民共和国大气污染防治法》《广西壮族自治区大气污染防治条例》等法律、法规"), (some "结合本市实际")⟩
theorem rule_8c644459e7ab_1 (e : Evidence) :
    review check_8c644459e7ab_1 e = .allSupported ↔ aligned check_8c644459e7ab_1 e :=
  allSupported_iff check_8c644459e7ab_1 e
example : tests check_8c644459e7ab_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《桂林市海绵城市建设管理条例》
https://flk.npc.gov.cn/detail?id=ff808181971b83ab0197bfe391652b76
原文节选
第一条（节选）　为了规范海绵城市建设管理，增强城市防洪排涝能力，保护和改善城市生态环境，提升城市公共空间品质，根据有关法律、法规，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_a67b02c10b18_1 : Rule :=
  ⟨"规范海绵城市建设管理", "增强城市防洪排涝能力", ["保护和改善城市生态环境", "提升城市公共空间品质"], (some "根据有关法律、法规"), (some "结合本市实际")⟩
theorem rule_a67b02c10b18_1 (e : Evidence) :
    review check_a67b02c10b18_1 e = .allSupported ↔ aligned check_a67b02c10b18_1 e :=
  allSupported_iff check_a67b02c10b18_1 e
example : tests check_a67b02c10b18_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《桂林市漓江洲岛滩涂保护规定》
https://flk.npc.gov.cn/detail?id=ff808181927f127601943ed0a7515e4d
原文节选
第一条（节选）　为了加强漓江洲岛、滩涂保护利用，保护漓江生态环境，提升漓江生态功能，合理利用漓江景观资源，促进人与自然和谐共生，根据有关法律、法规的规定，结合本市实际，制定本规定。
并列立法目的与制定依据
-/
def check_72284afa040c_1 : Rule :=
  ⟨"加强漓江洲岛、滩涂保护利用", "保护漓江生态环境", ["提升漓江生态功能", "合理利用漓江景观资源", "促进人与自然和谐共生"], (some "根据有关法律、法规的规定"), (some "结合本市实际")⟩
theorem rule_72284afa040c_1 (e : Evidence) :
    review check_72284afa040c_1 e = .allSupported ↔ aligned check_72284afa040c_1 e :=
  allSupported_iff check_72284afa040c_1 e
example : tests check_72284afa040c_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《桂林市漓江风景名胜区管理条例》
https://flk.npc.gov.cn/detail?id=ff80808172b5fee80172faaffc241d6b
原文节选
第一条（节选）　为了加强对漓江风景名胜区的管理，有效保护和合理利用漓江风景名胜区资源，根据国务院《风景名胜区条例》《广西壮族自治区风景名胜区管理条例》《广西壮族自治区漓江流域生态环境保护条例》等有关法律、法规，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_fdd725fcc9f1_1 : Rule :=
  ⟨"加强对漓江风景名胜区的管理", "有效保护和合理利用漓江风景名胜区资源", [], (some "根据国务院《风景名胜区条例》《广西壮族自治区风景名胜区管理条例》《广西壮族自治区漓江流域生态环境保护条例》等有关法律、法规"), (some "结合本市实际")⟩
theorem rule_fdd725fcc9f1_1 (e : Evidence) :
    review check_fdd725fcc9f1_1 e = .allSupported ↔ aligned check_fdd725fcc9f1_1 e :=
  allSupported_iff check_fdd725fcc9f1_1 e
example : tests check_fdd725fcc9f1_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《桂林市灵渠保护条例》
https://flk.npc.gov.cn/detail?id=ff8081817ddb134a017df0ee84ab2cfe
原文节选
第一条（节选）　为了加强灵渠保护，继承中华民族优秀的历史文化遗产，根据《中华人民共和国文物保护法》《广西壮族自治区文物保护条例》等相关法律法规，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_7d08e748f54f_1 : Rule :=
  ⟨"加强灵渠保护", "继承中华民族优秀的历史文化遗产", [], (some "根据《中华人民共和国文物保护法》《广西壮族自治区文物保护条例》等相关法律法规"), (some "结合本市实际")⟩
theorem rule_7d08e748f54f_1 (e : Evidence) :
    review check_7d08e748f54f_1 e = .allSupported ↔ aligned check_7d08e748f54f_1 e :=
  allSupported_iff check_7d08e748f54f_1 e
example : tests check_7d08e748f54f_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《桂林市石刻保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612824f4e2674c
原文节选
第一条（节选）　为了加强本市石刻保护和管理，继承和发扬本市石刻的历史、文化、艺术、科学价值，根据《中华人民共和国文物保护法》《广西壮族自治区文物保护条例》以及相关法律法规，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_3054a57c1cae_1 : Rule :=
  ⟨"加强本市石刻保护和管理", "继承和发扬本市石刻的历史、文化、艺术、科学价值", [], (some "根据《中华人民共和国文物保护法》《广西壮族自治区文物保护条例》以及相关法律法规"), (some "结合本市实际")⟩
theorem rule_3054a57c1cae_1 (e : Evidence) :
    review check_3054a57c1cae_1 e = .allSupported ↔ aligned check_3054a57c1cae_1 e :=
  allSupported_iff check_3054a57c1cae_1 e
example : tests check_3054a57c1cae_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《桂林市禁止乱挖滥采砂石土矿产资源规定》
https://flk.npc.gov.cn/detail?id=ff8081818c24e05b018c474528a762a3
原文节选
第一条（节选）　为了规范砂石土矿产资源管理，保护山体地形地貌和生态环境，实现景观资源可持续利用，促进桂林世界级旅游城市建设，根据有关法律、法规的规定，结合本市实际，制定本规定。
并列立法目的与制定依据
-/
def check_0e38b0e07293_1 : Rule :=
  ⟨"规范砂石土矿产资源管理", "保护山体地形地貌和生态环境", ["实现景观资源可持续利用", "促进桂林世界级旅游城市建设"], (some "根据有关法律、法规的规定"), (some "结合本市实际")⟩
theorem rule_0e38b0e07293_1 (e : Evidence) :
    review check_0e38b0e07293_1 e = .allSupported ↔ aligned check_0e38b0e07293_1 e :=
  allSupported_iff check_0e38b0e07293_1 e
example : tests check_0e38b0e07293_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《桂林市青狮潭水库饮用水水源保护管理规定》
https://flk.npc.gov.cn/detail?id=ff808181862ee2eb01863ab490ce55d7
原文节选
第一条（节选）　为了加强青狮潭水库饮用水水源保护，保障饮用水安全，维护人民群众生命安全和身体健康，推进生态文明建设，根据《中华人民共和国水污染防治法》《广西壮族自治区饮用水水源保护条例》等有关法律法规的规定，结合本市实际，制定本规定。
并列立法目的与制定依据
-/
def check_d6a1c16629ae_1 : Rule :=
  ⟨"加强青狮潭水库饮用水水源保护", "保障饮用水安全", ["维护人民群众生命安全和身体健康", "推进生态文明建设"], (some "根据《中华人民共和国水污染防治法》《广西壮族自治区饮用水水源保护条例》等有关法律法规的规定"), (some "结合本市实际")⟩
theorem rule_d6a1c16629ae_1 (e : Evidence) :
    review check_d6a1c16629ae_1 e = .allSupported ↔ aligned check_d6a1c16629ae_1 e :=
  allSupported_iff check_d6a1c16629ae_1 e
example : tests check_d6a1c16629ae_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

end LocalLaw.Supplement

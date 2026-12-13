import LocalLaw.StatedAims

/- 第一条的立法目的按并列短语分项建模，不给目的排序或赋权。
制定依据和地方实际另列为背景。给定同一方案对各目的的影响，区分支持、冲突和证据不足。
这只是目的对照，不由此认定具体义务、效力或方案合法性。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.StatedAims

/- 《河源市人才发展促进条例》
https://flk.npc.gov.cn/detail?id=ff808181927f093101930471609c7163
原文节选
第一条（节选）　为了加强战略人才力量建设，激发人才创新创业活力，发挥人才效能，优化人才发展环境，推进新时代人才强市建设，加快实现绿色崛起，根据有关法律法规，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_f33efc3ecf96_1 : Rule :=
  ⟨"加强战略人才力量建设", "激发人才创新创业活力", ["发挥人才效能", "优化人才发展环境", "推进新时代人才强市建设", "加快实现绿色崛起"], (some "根据有关法律法规"), (some "结合本市实际")⟩
theorem rule_f33efc3ecf96_1 (e : Evidence) :
    review check_f33efc3ecf96_1 e = .allSupported ↔ aligned check_f33efc3ecf96_1 e :=
  allSupported_iff check_f33efc3ecf96_1 e
example : tests check_f33efc3ecf96_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《河源市农业气候资源保护和开发利用条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72d6e019a77286d002370
原文节选
第一条（节选）　为了保护农业气候资源，提高农业气候资源开发利用的整体效益，促进农业高质量发展，根据《中华人民共和国气象法》、《中华人民共和国农业法》、《中华人民共和国可再生能源法》等法律法规，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_efb98bcf45d6_1 : Rule :=
  ⟨"保护农业气候资源", "提高农业气候资源开发利用的整体效益", ["促进农业高质量发展"], (some "根据《中华人民共和国气象法》、《中华人民共和国农业法》、《中华人民共和国可再生能源法》等法律法规"), (some "结合本市实际")⟩
theorem rule_efb98bcf45d6_1 (e : Evidence) :
    review check_efb98bcf45d6_1 e = .allSupported ↔ aligned check_efb98bcf45d6_1 e :=
  allSupported_iff check_efb98bcf45d6_1 e
example : tests check_efb98bcf45d6_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《河源市农村生活垃圾治理条例》
https://flk.npc.gov.cn/detail?id=ff808181a1cf000801a2105befa43574
原文节选
第一条（节选）　为了加强农村生活垃圾治理，防治污染，保护农村生态环境，推进美丽宜居乡村建设，根据《中华人民共和国生态环境法典》等法律法规，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_c1ef0ed3419a_1 : Rule :=
  ⟨"加强农村生活垃圾治理", "防治污染", ["保护农村生态环境", "推进美丽宜居乡村建设"], (some "根据《中华人民共和国生态环境法典》等法律法规"), (some "结合本市实际")⟩
theorem rule_c1ef0ed3419a_1 (e : Evidence) :
    review check_c1ef0ed3419a_1 e = .allSupported ↔ aligned check_c1ef0ed3419a_1 e :=
  allSupported_iff check_c1ef0ed3419a_1 e
example : tests check_c1ef0ed3419a_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《河源市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff80818198a7ecd40199083cbef04f34
原文节选
第一条（节选）　为了规范地方立法活动，健全本市立法制度，提高立法质量，发挥立法的引领和推动作用，保障和发展社会主义民主，根据宪法和《中华人民共和国地方各级人民代表大会和地方各级人民政府组织法》《中华人民共和国立法法》等法律法规，结合本市实际情况，制定本条例。
并列立法目的与制定依据
-/
def check_e7f25b64f67b_1 : Rule :=
  ⟨"规范地方立法活动", "健全本市立法制度", ["提高立法质量", "发挥立法的引领和推动作用", "保障和发展社会主义民主"], (some "根据宪法和《中华人民共和国地方各级人民代表大会和地方各级人民政府组织法》《中华人民共和国立法法》等法律法规"), (some "结合本市实际情况")⟩
theorem rule_e7f25b64f67b_1 (e : Evidence) :
    review check_e7f25b64f67b_1 e = .allSupported ↔ aligned check_e7f25b64f67b_1 e :=
  allSupported_iff check_e7f25b64f67b_1 e
example : tests check_e7f25b64f67b_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《河源市扬尘污染防治条例》
https://flk.npc.gov.cn/detail?id=ff808181a1cf000801a210679fd9369b
原文节选
第一条（节选）　为了有效防治扬尘污染，保护和改善大气环境，保障公众健康，推进生态文明建设，根据《中华人民共和国生态环境法典》等法律法规，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_e5f345f5d0d8_1 : Rule :=
  ⟨"有效防治扬尘污染", "保护和改善大气环境", ["保障公众健康", "推进生态文明建设"], (some "根据《中华人民共和国生态环境法典》等法律法规"), (some "结合本市实际")⟩
theorem rule_e5f345f5d0d8_1 (e : Evidence) :
    review check_e5f345f5d0d8_1 e = .allSupported ↔ aligned check_e5f345f5d0d8_1 e :=
  allSupported_iff check_e5f345f5d0d8_1 e
example : tests check_e5f345f5d0d8_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《河源市新丰江水库水质保护条例》
https://flk.npc.gov.cn/detail?id=ff808181a1cf000801a210638a63363d
原文节选
第一条（节选）　为了保护新丰江水库水质，防治水污染，保护水生态，保障饮用水安全，推进生态文明建设，促进东江流域经济社会可持续发展，根据《中华人民共和国生态环境法典》等法律法规，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_55b6f8f85cc9_1 : Rule :=
  ⟨"保护新丰江水库水质", "防治水污染", ["保护水生态", "保障饮用水安全", "推进生态文明建设", "促进东江流域经济社会可持续发展"], (some "根据《中华人民共和国生态环境法典》等法律法规"), (some "结合本市实际")⟩
theorem rule_55b6f8f85cc9_1 (e : Evidence) :
    review check_55b6f8f85cc9_1 e = .allSupported ↔ aligned check_55b6f8f85cc9_1 e :=
  allSupported_iff check_55b6f8f85cc9_1 e
example : tests check_55b6f8f85cc9_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《河源市电网建设和供电服务条例》
https://flk.npc.gov.cn/detail?id=ff808181a1cf04ce01a21057543005e7
原文节选
第一条（节选）　为了促进本市电网建设，提升供电服务水平，保障供用电安全和社会公共利益，优化电力营商环境，促进经济社会绿色低碳转型，根据《中华人民共和国电力法》、《电力设施保护条例》、《电力供应与使用条例》等法律法规，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_b7c49c099cb0_1 : Rule :=
  ⟨"促进本市电网建设", "提升供电服务水平", ["保障供用电安全和社会公共利益", "优化电力营商环境", "促进经济社会绿色低碳转型"], (some "根据《中华人民共和国电力法》、《电力设施保护条例》、《电力供应与使用条例》等法律法规"), (some "结合本市实际")⟩
theorem rule_b7c49c099cb0_1 (e : Evidence) :
    review check_b7c49c099cb0_1 e = .allSupported ↔ aligned check_b7c49c099cb0_1 e :=
  allSupported_iff check_b7c49c099cb0_1 e
example : tests check_b7c49c099cb0_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《河源市革命旧址保护条例》
https://flk.npc.gov.cn/detail?id=ff80808176f4de080176f675243a0325
原文节选
第一条（节选）　为了加强对革命旧址的保护，发挥革命旧址的爱国主义和革命传统教育作用，弘扬革命精神，传承红色文化，培育和践行社会主义核心价值观，根据《中华人民共和国文物保护法》《中华人民共和国英雄烈士保护法》《历史文化名城名镇名村保护条例》等法律法规，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_3639ae57cd04_1 : Rule :=
  ⟨"加强对革命旧址的保护", "发挥革命旧址的爱国主义和革命传统教育作用", ["弘扬革命精神", "传承红色文化", "培育和践行社会主义核心价值观"], (some "根据《中华人民共和国文物保护法》《中华人民共和国英雄烈士保护法》《历史文化名城名镇名村保护条例》等法律法规"), (some "结合本市实际")⟩
theorem rule_3639ae57cd04_1 (e : Evidence) :
    review check_3639ae57cd04_1 e = .allSupported ↔ aligned check_3639ae57cd04_1 e :=
  allSupported_iff check_3639ae57cd04_1 e
example : tests check_3639ae57cd04_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

end LocalLaw.Supplement

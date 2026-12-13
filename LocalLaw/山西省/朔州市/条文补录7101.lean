import LocalLaw.StatedAims

/- 第一条的立法目的按并列短语分项建模，不给目的排序或赋权。
制定依据和地方实际另列为背景。给定同一方案对各目的的影响，区分支持、冲突和证据不足。
这只是目的对照，不由此认定具体义务、效力或方案合法性。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.StatedAims

/- 《朔州市人民代表大会常务委员会议事规则》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a1384c81ce2c04
原文节选
第一条（节选）　为了健全市人民代表大会常务委员会（以下简称常务委员会）的议事程序，保障和规范其行使职权，根据宪法和《中华人民共和国地方各级人民代表大会和地方各级人民政府组织法》等法律，结合工作实际，制定本规则。
并列立法目的与制定依据
-/
def check_75b84e53d7f9_1 : Rule :=
  ⟨"健全市人民代表大会常务委员会（以下简称常务委员会）的议事程序", "保障和规范其行使职权", [], (some "根据宪法和《中华人民共和国地方各级人民代表大会和地方各级人民政府组织法》等法律"), (some "结合工作实际")⟩
theorem rule_75b84e53d7f9_1 (e : Evidence) :
    review check_75b84e53d7f9_1 e = .allSupported ↔ aligned check_75b84e53d7f9_1 e :=
  allSupported_iff check_75b84e53d7f9_1 e
example : tests check_75b84e53d7f9_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《朔州市人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282d11d77042
原文节选
第一条（节选）　为了规范市人民代表大会议事活动，保障其依法行使职权，根据《中华人民共和国宪法》、《中华人民共和国地方各级人民代表大会和地方各级人民政府组织法》、《中华人民共和国全国人民代表大会和地方各级人民代表大会选举法》、《中华人民共和国全国人民代表大会和地方各级人民代表大会代表法》、《中华人民共和国立法法》的有关规定，结合实际，制定本规则。
并列立法目的与制定依据
-/
def check_6dfd6f3d15ff_1 : Rule :=
  ⟨"规范市人民代表大会议事活动", "保障其依法行使职权", [], (some "根据《中华人民共和国宪法》、《中华人民共和国地方各级人民代表大会和地方各级人民政府组织法》、《中华人民共和国全国人民代表大会和地方各级人民代表大会选举法》、《中华人民共和国全国人民代表大会和地方各级人民代表大会代表法》、《中华人民共和国立法法》的有关规定"), (some "结合实际")⟩
theorem rule_6dfd6f3d15ff_1 (e : Evidence) :
    review check_6dfd6f3d15ff_1 e = .allSupported ↔ aligned check_6dfd6f3d15ff_1 e :=
  allSupported_iff check_6dfd6f3d15ff_1 e
example : tests check_6dfd6f3d15ff_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《朔州市住宅小区物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818a22132f018a83910f6671aa
原文节选
第一条（节选）　为了规范住宅小区物业管理活动，维护业主和物业服务人等相关主体的合法权益，营造良好的居住、生活环境，根据《中华人民共和国民法典》《物业管理条例》和《山西省物业管理条例》等法律法规，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_038f39fadb8d_1 : Rule :=
  ⟨"规范住宅小区物业管理活动", "维护业主和物业服务人等相关主体的合法权益", ["营造良好的居住、生活环境"], (some "根据《中华人民共和国民法典》《物业管理条例》和《山西省物业管理条例》等法律法规"), (some "结合本市实际")⟩
theorem rule_038f39fadb8d_1 (e : Evidence) :
    review check_038f39fadb8d_1 e = .allSupported ↔ aligned check_038f39fadb8d_1 e :=
  allSupported_iff check_038f39fadb8d_1 e
example : tests check_038f39fadb8d_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《朔州市农村自建房管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817fc0f3b7017fd8b6e2971b3e
原文节选
第一条（节选）　为了规范农村自建房管理，保障农村自建房质量和安全，促进美丽乡村建设和乡村振兴，根据《中华人民共和国乡村振兴促进法》《中华人民共和国城乡规划法》《中华人民共和国土地管理法》等有关法律、法规，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_32cec86be6e9_1 : Rule :=
  ⟨"规范农村自建房管理", "保障农村自建房质量和安全", ["促进美丽乡村建设和乡村振兴"], (some "根据《中华人民共和国乡村振兴促进法》《中华人民共和国城乡规划法》《中华人民共和国土地管理法》等有关法律、法规"), (some "结合本市实际")⟩
theorem rule_32cec86be6e9_1 (e : Evidence) :
    review check_32cec86be6e9_1 e = .allSupported ↔ aligned check_32cec86be6e9_1 e :=
  allSupported_iff check_32cec86be6e9_1 e
example : tests check_32cec86be6e9_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《朔州市固体废物污染环境防治条例》
https://flk.npc.gov.cn/detail?id=ff8081817fd98625018046207c743594
原文节选
第一条（节选）　为了保护和改善生态环境，防治固体废物污染环境，保障公众健康，维护生态安全，推进生态文明建设，促进经济社会可持续发展，根据《中华人民共和国固体废物污染环境防治法》《山西省固体废物污染环境防治条例》等有关法律法规，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_ed87aab0dcb2_1 : Rule :=
  ⟨"保护和改善生态环境", "防治固体废物污染环境", ["保障公众健康", "维护生态安全", "推进生态文明建设", "促进经济社会可持续发展"], (some "根据《中华人民共和国固体废物污染环境防治法》《山西省固体废物污染环境防治条例》等有关法律法规"), (some "结合本市实际")⟩
theorem rule_ed87aab0dcb2_1 (e : Evidence) :
    review check_ed87aab0dcb2_1 e = .allSupported ↔ aligned check_ed87aab0dcb2_1 e :=
  allSupported_iff check_ed87aab0dcb2_1 e
example : tests check_ed87aab0dcb2_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《朔州市地方立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0931019305a3e2707810
原文节选
第一条（节选）　为了规范地方立法活动，完善地方立法程序，提高立法质量，发挥立法的引领和推动作用，根据《中华人民共和国立法法》等有关法律、法规的规定，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_c616770fb9e7_1 : Rule :=
  ⟨"规范地方立法活动", "完善地方立法程序", ["提高立法质量", "发挥立法的引领和推动作用"], (some "根据《中华人民共和国立法法》等有关法律、法规的规定"), (some "结合本市实际")⟩
theorem rule_c616770fb9e7_1 (e : Evidence) :
    review check_c616770fb9e7_1 e = .allSupported ↔ aligned check_c616770fb9e7_1 e :=
  allSupported_iff check_c616770fb9e7_1 e
example : tests check_c616770fb9e7_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《朔州市城市垃圾管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601941aaebdf474a9
原文节选
第一条（节选）　为了加强城市垃圾管理，改善城市市容和环境卫生，创造优美人居环境，根据《中华人民共和国固体废物污染环境防治法》《城市市容和环境卫生管理条例》等法律、法规，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_266a91480f88_1 : Rule :=
  ⟨"加强城市垃圾管理", "改善城市市容和环境卫生", ["创造优美人居环境"], (some "根据《中华人民共和国固体废物污染环境防治法》《城市市容和环境卫生管理条例》等法律、法规"), (some "结合本市实际")⟩
theorem rule_266a91480f88_1 (e : Evidence) :
    review check_266a91480f88_1 e = .allSupported ↔ aligned check_266a91480f88_1 e :=
  allSupported_iff check_266a91480f88_1 e
example : tests check_266a91480f88_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《朔州市大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff80808174681d4a01747ad8ed8b1278
原文节选
第一条（节选）　为了保护和改善环境，防治大气污染，保障公众健康，推进生态文明建设，促进经济社会可持续发展，根据《中华人民共和国大气污染防治法》《山西省大气污染防治条例》等有关法律法规的规定，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_65fbfef5b1cd_1 : Rule :=
  ⟨"保护和改善环境", "防治大气污染", ["保障公众健康", "推进生态文明建设", "促进经济社会可持续发展"], (some "根据《中华人民共和国大气污染防治法》《山西省大气污染防治条例》等有关法律法规的规定"), (some "结合本市实际")⟩
theorem rule_65fbfef5b1cd_1 (e : Evidence) :
    review check_65fbfef5b1cd_1 e = .allSupported ↔ aligned check_65fbfef5b1cd_1 e :=
  allSupported_iff check_65fbfef5b1cd_1 e
example : tests check_65fbfef5b1cd_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《朔州市扬尘污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b3aa019e821f3e022115
原文节选
第一条（节选）　为了防治扬尘污染，保护和改善大气环境，保障公众健康，推进生态文明建设，促进经济社会可持续发展，根据有关法律、法规，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_3aa44e4adc25_1 : Rule :=
  ⟨"防治扬尘污染", "保护和改善大气环境", ["保障公众健康", "推进生态文明建设", "促进经济社会可持续发展"], (some "根据有关法律、法规"), (some "结合本市实际")⟩
theorem rule_3aa44e4adc25_1 (e : Evidence) :
    review check_3aa44e4adc25_1 e = .allSupported ↔ aligned check_3aa44e4adc25_1 e :=
  allSupported_iff check_3aa44e4adc25_1 e
example : tests check_3aa44e4adc25_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《朔州市桑干河流域生态修复与保护条例》
https://flk.npc.gov.cn/detail?id=ff80818187c29b5001882ca856da3bc5
原文节选
第一条（节选）　为了加强对桑干河流域生态的修复与保护，保障流域生态安全，推动流域生态文明建设和高质量发展，根据有关法律、法规，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_adbd0f335c7d_1 : Rule :=
  ⟨"加强对桑干河流域生态的修复与保护", "保障流域生态安全", ["推动流域生态文明建设和高质量发展"], (some "根据有关法律、法规"), (some "结合本市实际")⟩
theorem rule_adbd0f335c7d_1 (e : Evidence) :
    review check_adbd0f335c7d_1 e = .allSupported ↔ aligned check_adbd0f335c7d_1 e :=
  allSupported_iff check_adbd0f335c7d_1 e
example : tests check_adbd0f335c7d_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《朔州市森林资源管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d3bc018f93adeb636d5e
原文节选
第一条（节选）　为了保护、培育和合理利用森林资源，保障森林生态安全，根据《中华人民共和国森林法》《中华人民共和国森林法实施条例》《山西省实施〈中华人民共和国森林法〉办法》等法律、法规，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_dc6d3b0dbf17_1 : Rule :=
  ⟨"保护、培育和合理利用森林资源", "保障森林生态安全", [], (some "根据《中华人民共和国森林法》《中华人民共和国森林法实施条例》《山西省实施〈中华人民共和国森林法〉办法》等法律、法规"), (some "结合本市实际")⟩
theorem rule_dc6d3b0dbf17_1 (e : Evidence) :
    review check_dc6d3b0dbf17_1 e = .allSupported ↔ aligned check_dc6d3b0dbf17_1 e :=
  allSupported_iff check_dc6d3b0dbf17_1 e
example : tests check_dc6d3b0dbf17_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《朔州市电动自行车管理条例》
https://flk.npc.gov.cn/detail?id=ff80808177e757ac01781b0c8c8e35cf
原文节选
第一条（节选）　为了加强电动自行车管理，引导文明出行，维护道路交通秩序，预防和减少交通事故、火灾事故，保障人民群众生命财产安全，根据《中华人民共和国道路交通安全法》《中华人民共和国消费者权益保护法》《中华人民共和国道路交通安全法实施条例》等法律、法规，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_1ccf96265737_1 : Rule :=
  ⟨"加强电动自行车管理", "引导文明出行", ["维护道路交通秩序", "预防和减少交通事故、火灾事故", "保障人民群众生命财产安全"], (some "根据《中华人民共和国道路交通安全法》《中华人民共和国消费者权益保护法》《中华人民共和国道路交通安全法实施条例》等法律、法规"), (some "结合本市实际")⟩
theorem rule_1ccf96265737_1 (e : Evidence) :
    review check_1ccf96265737_1 e = .allSupported ↔ aligned check_1ccf96265737_1 e :=
  allSupported_iff check_1ccf96265737_1 e
example : tests check_1ccf96265737_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《朔州市神头泉域水资源保护条例》
https://flk.npc.gov.cn/detail?id=ff80818199614c1a01997fdb1299598e
原文节选
第一条（节选）　为了加强神头泉域水资源保护和管理，合理开发利用泉域水资源，改善水生态环境，推进水生态文明建设，根据《中华人民共和国水法》《中华人民共和国水污染防治法》《山西省泉域水资源保护条例》等有关法律、法规，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_06ea2ab4fc2d_1 : Rule :=
  ⟨"加强神头泉域水资源保护和管理", "合理开发利用泉域水资源", ["改善水生态环境", "推进水生态文明建设"], (some "根据《中华人民共和国水法》《中华人民共和国水污染防治法》《山西省泉域水资源保护条例》等有关法律、法规"), (some "结合本市实际")⟩
theorem rule_06ea2ab4fc2d_1 (e : Evidence) :
    review check_06ea2ab4fc2d_1 e = .allSupported ↔ aligned check_06ea2ab4fc2d_1 e :=
  allSupported_iff check_06ea2ab4fc2d_1 e
example : tests check_06ea2ab4fc2d_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《朔州市饮用水水源地保护条例》
https://flk.npc.gov.cn/detail?id=ff80808174686e4f01747206ae5f047d
原文节选
第一条（节选）　为了加强饮用水水源地的保护，防止饮用水污染，保证饮用水安全，根据《中华人民共和国环境保护法》《中华人民共和国水法》《中华人民共和国水污染防治法》等有关法律、法规的规定，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_98f323d8612d_1 : Rule :=
  ⟨"加强饮用水水源地的保护", "防止饮用水污染", ["保证饮用水安全"], (some "根据《中华人民共和国环境保护法》《中华人民共和国水法》《中华人民共和国水污染防治法》等有关法律、法规的规定"), (some "结合本市实际")⟩
theorem rule_98f323d8612d_1 (e : Evidence) :
    review check_98f323d8612d_1 e = .allSupported ↔ aligned check_98f323d8612d_1 e :=
  allSupported_iff check_98f323d8612d_1 e
example : tests check_98f323d8612d_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

end LocalLaw.Supplement

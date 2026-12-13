import LocalLaw.StatedAims

/- 第一条的立法目的按并列短语分项建模，不给目的排序或赋权。
制定依据和地方实际另列为背景。给定同一方案对各目的的影响，区分支持、冲突和证据不足。
这只是目的对照，不由此认定具体义务、效力或方案合法性。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.StatedAims

/- 《白山市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282bcc2d6ed4
原文节选
第一条（节选）　为了规范地方立法活动，发挥立法的引领和推动作用，根据《中华人民共和国地方各级人民代表大会和地方各级人民政府组织法》《中华人民共和国立法法》的有关规定，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_443cceb2e3e1_1 : Rule :=
  ⟨"规范地方立法活动", "发挥立法的引领和推动作用", [], (some "根据《中华人民共和国地方各级人民代表大会和地方各级人民政府组织法》《中华人民共和国立法法》的有关规定"), (some "结合本市实际")⟩
theorem rule_443cceb2e3e1_1 (e : Evidence) :
    review check_443cceb2e3e1_1 e = .allSupported ↔ aligned check_443cceb2e3e1_1 e :=
  allSupported_iff check_443cceb2e3e1_1 e
example : tests check_443cceb2e3e1_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《白山市农村人居环境治理条例》
https://flk.npc.gov.cn/detail?id=ff8081818a1cb546018a2bbe53af3a18
原文节选
第一条（节选）　为了改善农村人居环境，建设美丽宜居乡村，推进乡村振兴，根据《中华人民共和国乡村振兴促进法》等法律法规，结合实际，制定本条例。
并列立法目的与制定依据
-/
def check_1b4b68a579c9_1 : Rule :=
  ⟨"改善农村人居环境", "建设美丽宜居乡村", ["推进乡村振兴"], (some "根据《中华人民共和国乡村振兴促进法》等法律法规"), (some "结合实际")⟩
theorem rule_1b4b68a579c9_1 (e : Evidence) :
    review check_1b4b68a579c9_1 e = .allSupported ↔ aligned check_1b4b68a579c9_1 e :=
  allSupported_iff check_1b4b68a579c9_1 e
example : tests check_1b4b68a579c9_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《白山市城市供水管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96c128b4c016c6b127885057a
原文节选
第一条（节选）　为了加强城市供水管理，合理利用水资源，保障城市生活、生产用水和其他各项建设用水，根据国务院《城市供水条例》等规定，结合实际，制定本条例。
并列立法目的与制定依据
-/
def check_7c72b167ed04_1 : Rule :=
  ⟨"加强城市供水管理", "合理利用水资源", ["保障城市生活、生产用水和其他各项建设用水"], (some "根据国务院《城市供水条例》等规定"), (some "结合实际")⟩
theorem rule_7c72b167ed04_1 (e : Evidence) :
    review check_7c72b167ed04_1 e = .allSupported ↔ aligned check_7c72b167ed04_1 e :=
  allSupported_iff check_7c72b167ed04_1 e
example : tests check_7c72b167ed04_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《白山市城市绿化管理条例》
https://flk.npc.gov.cn/detail?id=ff80818198a7eafa0198f067e32c5f2b
原文节选
第一条（节选）　为了促进城市绿化事业的发展，改善城市生态环境，提升城市生活品质，推进绿色宜居园林城建设，根据有关法律法规，结合实际，制定本条例。
并列立法目的与制定依据
-/
def check_a3f9aa505df8_1 : Rule :=
  ⟨"促进城市绿化事业的发展", "改善城市生态环境", ["提升城市生活品质", "推进绿色宜居园林城建设"], (some "根据有关法律法规"), (some "结合实际")⟩
theorem rule_a3f9aa505df8_1 (e : Evidence) :
    review check_a3f9aa505df8_1 e = .allSupported ↔ aligned check_a3f9aa505df8_1 e :=
  allSupported_iff check_a3f9aa505df8_1 e
example : tests check_a3f9aa505df8_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《白山市室外公共体育设施管理条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72c4f019a04656f015af0
原文节选
第一条（节选）　为了加强室外公共体育设施管理，保障城乡居民开展体育健身活动，根据《中华人民共和国体育法》、国务院《全民健身条例》等法律法规，结合实际，制定本条例。
并列立法目的与制定依据
-/
def check_c542d4b2f023_1 : Rule :=
  ⟨"加强室外公共体育设施管理", "保障城乡居民开展体育健身活动", [], (some "根据《中华人民共和国体育法》、国务院《全民健身条例》等法律法规"), (some "结合实际")⟩
theorem rule_c542d4b2f023_1 (e : Evidence) :
    review check_c542d4b2f023_1 e = .allSupported ↔ aligned check_c542d4b2f023_1 e :=
  allSupported_iff check_c542d4b2f023_1 e
example : tests check_c542d4b2f023_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《白山市居民住宅区消防安全管理条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440cda01a175b18f12515a
原文节选
第一条（节选）　为了规范居民住宅区消防安全管理，预防火灾和减少火灾危害，保护人身和财产安全，根据《中华人民共和国消防法》等法律法规，结合实际，制定本条例。
并列立法目的与制定依据
-/
def check_2fd8bc6eea64_1 : Rule :=
  ⟨"规范居民住宅区消防安全管理", "预防火灾和减少火灾危害", ["保护人身和财产安全"], (some "根据《中华人民共和国消防法》等法律法规"), (some "结合实际")⟩
theorem rule_2fd8bc6eea64_1 (e : Evidence) :
    review check_2fd8bc6eea64_1 e = .allSupported ↔ aligned check_2fd8bc6eea64_1 e :=
  allSupported_iff check_2fd8bc6eea64_1 e
example : tests check_2fd8bc6eea64_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《白山市市政设施管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb681ce12801684b2abbfa0ae9
原文节选
第一条（节选）　为了加强市政设施保护和管理，充分发挥市政设施在交通安全、防洪排涝、环境保护和促进城市生态文明建设中的重要作用，根据国务院《城市道路管理条例》和《吉林省市政公用设施管理条例》等规定，结合实际，制定本条例。
并列立法目的与制定依据
-/
def check_d42ab9f75bbe_1 : Rule :=
  ⟨"加强市政设施保护和管理", "充分发挥市政设施在交通安全、防洪排涝、环境保护和促进城市生态文明建设中的重要作用", [], (some "根据国务院《城市道路管理条例》和《吉林省市政公用设施管理条例》等规定"), (some "结合实际")⟩
theorem rule_d42ab9f75bbe_1 (e : Evidence) :
    review check_d42ab9f75bbe_1 e = .allSupported ↔ aligned check_d42ab9f75bbe_1 e :=
  allSupported_iff check_d42ab9f75bbe_1 e
example : tests check_d42ab9f75bbe_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《白山市杨靖宇将军殉国地保护条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d43017688b1ff6b15b6
原文节选
第一条（节选）　为了加强杨靖宇将军殉国地保护，传承和弘扬东北抗联精神，培育和践行社会主义核心价值观，根据《中华人民共和国文物保护法》《中华人民共和国英雄烈士保护法》等法律法规，结合实际，制定本条例。
并列立法目的与制定依据
-/
def check_a37af1cb31b6_1 : Rule :=
  ⟨"加强杨靖宇将军殉国地保护", "传承和弘扬东北抗联精神", ["培育和践行社会主义核心价值观"], (some "根据《中华人民共和国文物保护法》《中华人民共和国英雄烈士保护法》等法律法规"), (some "结合实际")⟩
theorem rule_a37af1cb31b6_1 (e : Evidence) :
    review check_a37af1cb31b6_1 e = .allSupported ↔ aligned check_a37af1cb31b6_1 e :=
  allSupported_iff check_a37af1cb31b6_1 e
example : tests check_a37af1cb31b6_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《白山市浑江流域水环境保护条例》
https://flk.npc.gov.cn/detail?id=ff80818180adc6080180d0a190bf62ee
原文节选
第一条（节选）　为了保护浑江流域水环境，推进生态文明建设，促进经济社会可持续发展，根据《中华人民共和国环境保护法》《中华人民共和国水污染防治法》等法律法规，结合实际，制定本条例。
并列立法目的与制定依据
-/
def check_d69535dbb2d1_1 : Rule :=
  ⟨"保护浑江流域水环境", "推进生态文明建设", ["促进经济社会可持续发展"], (some "根据《中华人民共和国环境保护法》《中华人民共和国水污染防治法》等法律法规"), (some "结合实际")⟩
theorem rule_d69535dbb2d1_1 (e : Evidence) :
    review check_d69535dbb2d1_1 e = .allSupported ↔ aligned check_d69535dbb2d1_1 e :=
  allSupported_iff check_d69535dbb2d1_1 e
example : tests check_d69535dbb2d1_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《白山市海绵城市建设管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b019410be5239486d
原文节选
第一条（节选）　为了推进海绵城市建设管理，保护和改善城市生态环境，促进人与自然和谐发展，根据有关法律法规，结合实际，制定本条例。
并列立法目的与制定依据
-/
def check_521d6bdf6a3e_1 : Rule :=
  ⟨"推进海绵城市建设管理", "保护和改善城市生态环境", ["促进人与自然和谐发展"], (some "根据有关法律法规"), (some "结合实际")⟩
theorem rule_521d6bdf6a3e_1 (e : Evidence) :
    review check_521d6bdf6a3e_1 e = .allSupported ↔ aligned check_521d6bdf6a3e_1 e :=
  allSupported_iff check_521d6bdf6a3e_1 e
example : tests check_521d6bdf6a3e_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《白山市生态文明建设促进条例》
https://flk.npc.gov.cn/detail?id=ff8080816f3cbb3c016f4594d9f42747
原文节选
第一条（节选）　为了加强生态文明建设，促进人与自然和谐共生,推动经济社会可持续发展，建设美丽白山，根据有关法律法规，结合实际，制定本条例。
并列立法目的与制定依据
-/
def check_5aec7c0eed10_1 : Rule :=
  ⟨"加强生态文明建设", "促进人与自然和谐共生,推动经济社会可持续发展", ["建设美丽白山"], (some "根据有关法律法规"), (some "结合实际")⟩
theorem rule_5aec7c0eed10_1 (e : Evidence) :
    review check_5aec7c0eed10_1 e = .allSupported ↔ aligned check_5aec7c0eed10_1 e :=
  allSupported_iff check_5aec7c0eed10_1 e
example : tests check_5aec7c0eed10_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《白山市石人血泪山保护条例》
https://flk.npc.gov.cn/detail?id=ff8081818e750883018ef46272986d20
原文节选
第一条（节选）　为了加强石人血泪山遗址遗迹保护，激发广大群众爱国热情，培育和践行社会主义核心价值观，根据《中华人民共和国文物保护法》等法律法规，结合实际，制定本条例。
并列立法目的与制定依据
-/
def check_97fb5d52596e_1 : Rule :=
  ⟨"加强石人血泪山遗址遗迹保护", "激发广大群众爱国热情", ["培育和践行社会主义核心价值观"], (some "根据《中华人民共和国文物保护法》等法律法规"), (some "结合实际")⟩
theorem rule_97fb5d52596e_1 (e : Evidence) :
    review check_97fb5d52596e_1 e = .allSupported ↔ aligned check_97fb5d52596e_1 e :=
  allSupported_iff check_97fb5d52596e_1 e
example : tests check_97fb5d52596e_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《白山市西北岔水库饮用水水源保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282dcd13711f
原文节选
第一条（节选）　为了保护西北岔水库饮用水水源，保障居民饮用水安全，根据《中华人民共和国水法》《中华人民共和国水污染防治法》和《吉林省城镇饮用水水源保护条例》等法律法规，结合实际，制定本条例。
并列立法目的与制定依据
-/
def check_4c3cfbd4396d_1 : Rule :=
  ⟨"保护西北岔水库饮用水水源", "保障居民饮用水安全", [], (some "根据《中华人民共和国水法》《中华人民共和国水污染防治法》和《吉林省城镇饮用水水源保护条例》等法律法规"), (some "结合实际")⟩
theorem rule_4c3cfbd4396d_1 (e : Evidence) :
    review check_4c3cfbd4396d_1 e = .allSupported ↔ aligned check_4c3cfbd4396d_1 e :=
  allSupported_iff check_4c3cfbd4396d_1 e
example : tests check_4c3cfbd4396d_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《白山市餐厨垃圾管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817e7ac344017e7b7478740816
原文节选
第一条（节选）　为了加强城市餐厨垃圾管理，促进餐厨垃圾无害化处理，根据《中华人民共和国固体废物污染环境防治法》《城市市容和环境卫生管理条例》等法律法规，结合实际，制定本条例。
并列立法目的与制定依据
-/
def check_807655db570e_1 : Rule :=
  ⟨"加强城市餐厨垃圾管理", "促进餐厨垃圾无害化处理", [], (some "根据《中华人民共和国固体废物污染环境防治法》《城市市容和环境卫生管理条例》等法律法规"), (some "结合实际")⟩
theorem rule_807655db570e_1 (e : Evidence) :
    review check_807655db570e_1 e = .allSupported ↔ aligned check_807655db570e_1 e :=
  allSupported_iff check_807655db570e_1 e
example : tests check_807655db570e_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

end LocalLaw.Supplement

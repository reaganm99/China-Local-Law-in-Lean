import LocalLaw.StatedAims

/- 第一条的立法目的按并列短语分项建模，不给目的排序或赋权。
制定依据和地方实际另列为背景。给定同一方案对各目的的影响，区分支持、冲突和证据不足。
这只是目的对照，不由此认定具体义务、效力或方案合法性。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.StatedAims

/- 《临沧市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff808181968021090196cd9be2fb1005
原文节选
第一条（节选）　为了规范临沧市人民代表大会及其常务委员会的立法活动，提高立法质量，发挥立法的引领和推动作用，根据《中华人民共和国立法法》、《中华人民共和国地方各级人民代表大会和地方各级人民政府组织法》的有关规定，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_fa6f03e0910b_1 : Rule :=
  ⟨"规范临沧市人民代表大会及其常务委员会的立法活动", "提高立法质量", ["发挥立法的引领和推动作用"], (some "根据《中华人民共和国立法法》、《中华人民共和国地方各级人民代表大会和地方各级人民政府组织法》的有关规定"), (some "结合本市实际")⟩
theorem rule_fa6f03e0910b_1 (e : Evidence) :
    review check_fa6f03e0910b_1 e = .allSupported ↔ aligned check_fa6f03e0910b_1 e :=
  allSupported_iff check_fa6f03e0910b_1 e
example : tests check_fa6f03e0910b_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《临沧市南汀河保护管理条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d430175733573ad446e
原文节选
第一条（节选）　为了加强南汀河的保护和管理，改善流域生态环境，规范开发、利用、治理等活动，推进生态文明建设，促进经济社会可持续发展，根据《中华人民共和国环境保护法》《中华人民共和国水法》《中华人民共和国水污染防治法》等有关法律法规，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_48c4a5102875_1 : Rule :=
  ⟨"加强南汀河的保护和管理", "改善流域生态环境", ["规范开发、利用、治理等活动", "推进生态文明建设", "促进经济社会可持续发展"], (some "根据《中华人民共和国环境保护法》《中华人民共和国水法》《中华人民共和国水污染防治法》等有关法律法规"), (some "结合本市实际")⟩
theorem rule_48c4a5102875_1 (e : Evidence) :
    review check_48c4a5102875_1 e = .allSupported ↔ aligned check_48c4a5102875_1 e :=
  allSupported_iff check_48c4a5102875_1 e
example : tests check_48c4a5102875_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《临沧市古茶树保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d2e6591221
原文节选
第一条（节选）　为了有效保护古茶树资源，规范古茶树的管理活动，促进古茶树资源持续利用，根据有关法律、法规，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_b9e8f28ef4ae_1 : Rule :=
  ⟨"有效保护古茶树资源", "规范古茶树的管理活动", ["促进古茶树资源持续利用"], (some "根据有关法律、法规"), (some "结合本市实际")⟩
theorem rule_b9e8f28ef4ae_1 (e : Evidence) :
    review check_b9e8f28ef4ae_1 e = .allSupported ↔ aligned check_b9e8f28ef4ae_1 e :=
  allSupported_iff check_b9e8f28ef4ae_1 e
example : tests check_b9e8f28ef4ae_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《临沧市城市绿化管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816e4e1a67016e5abc07f5349c
原文节选
第一条（节选）　为了保护和改善城市生态环境，建设生态宜居美丽临沧，根据《中华人民共和国城乡规划法》、国务院《城市绿化条例》等有关法律法规，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_977cd93c1be2_1 : Rule :=
  ⟨"保护和改善城市生态环境", "建设生态宜居美丽临沧", [], (some "根据《中华人民共和国城乡规划法》、国务院《城市绿化条例》等有关法律法规"), (some "结合本市实际")⟩
theorem rule_977cd93c1be2_1 (e : Evidence) :
    review check_977cd93c1be2_1 e = .allSupported ↔ aligned check_977cd93c1be2_1 e :=
  allSupported_iff check_977cd93c1be2_1 e
example : tests check_977cd93c1be2_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《临沧市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff808181999a5c1a0199c7b693e03766
原文节选
第一条（节选）　为了培育和践行社会主义核心价值观，引导和促进文明行为养成，提升公民文明素养和社会文明程度，建设文明临沧，根据有关法律、法规，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_3a5fdf284e94_1 : Rule :=
  ⟨"培育和践行社会主义核心价值观", "引导和促进文明行为养成", ["提升公民文明素养和社会文明程度", "建设文明临沧"], (some "根据有关法律、法规"), (some "结合本市实际")⟩
theorem rule_3a5fdf284e94_1 (e : Evidence) :
    review check_3a5fdf284e94_1 e = .allSupported ↔ aligned check_3a5fdf284e94_1 e :=
  allSupported_iff check_3a5fdf284e94_1 e
example : tests check_3a5fdf284e94_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《临沧市集中式饮用水水源地保护条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d43017664625348789a
原文节选
第一条（节选）　为了加强集中式饮用水水源地保护和管理，保障饮用水安全，维护公众的生命安全和身体健康，根据《中华人民共和国水污染防治法》《中华人民共和国水法》等法律、法规，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_4911e91e39dc_1 : Rule :=
  ⟨"加强集中式饮用水水源地保护和管理", "保障饮用水安全", ["维护公众的生命安全和身体健康"], (some "根据《中华人民共和国水污染防治法》《中华人民共和国水法》等法律、法规"), (some "结合本市实际")⟩
theorem rule_4911e91e39dc_1 (e : Evidence) :
    review check_4911e91e39dc_1 e = .allSupported ↔ aligned check_4911e91e39dc_1 e :=
  allSupported_iff check_4911e91e39dc_1 e
example : tests check_4911e91e39dc_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《临沧市鲁史古镇保护条例》
https://flk.npc.gov.cn/detail?id=ff808181844232f701857a806bb665c1
原文节选
第一条（节选）　为了加强鲁史古镇的保护和管理，传承优秀历史文化，根据《中华人民共和国城乡规划法》《历史文化名城名镇名村保护条例》等法律法规，结合实际，制定本条例。
并列立法目的与制定依据
-/
def check_eee20221e20c_1 : Rule :=
  ⟨"加强鲁史古镇的保护和管理", "传承优秀历史文化", [], (some "根据《中华人民共和国城乡规划法》《历史文化名城名镇名村保护条例》等法律法规"), (some "结合实际")⟩
theorem rule_eee20221e20c_1 (e : Evidence) :
    review check_eee20221e20c_1 e = .allSupported ↔ aligned check_eee20221e20c_1 e :=
  allSupported_iff check_eee20221e20c_1 e
example : tests check_eee20221e20c_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

end LocalLaw.Supplement

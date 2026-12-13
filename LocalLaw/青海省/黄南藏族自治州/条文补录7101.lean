import LocalLaw.StatedAims

/- 第一条的立法目的按并列短语分项建模，不给目的排序或赋权。
制定依据和地方实际另列为背景。给定同一方案对各目的的影响，区分支持、冲突和证据不足。
这只是目的对照，不由此认定具体义务、效力或方案合法性。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.StatedAims

/- 《黄南藏族自治州不可降解一次性塑料制品管理条例》
https://flk.npc.gov.cn/detail?id=ff80818188c8adb80189438497ca3005
原文节选
第一条（节选）　为了防治不可降解一次性塑料制品污染，保护和改善环境，促进生态文明建设，根据《中华人民共和国固体废物污染环境防治法》《中华人民共和国产品质量法》《青海省循环经济促进条例》等法律法规，结合本州实际，制定本条例。
并列立法目的与制定依据
-/
def check_1eb94c265baf_1 : Rule :=
  ⟨"防治不可降解一次性塑料制品污染", "保护和改善环境", ["促进生态文明建设"], (some "根据《中华人民共和国固体废物污染环境防治法》《中华人民共和国产品质量法》《青海省循环经济促进条例》等法律法规"), (some "结合本州实际")⟩
theorem rule_1eb94c265baf_1 (e : Evidence) :
    review check_1eb94c265baf_1 e = .allSupported ↔ aligned check_1eb94c265baf_1 e :=
  allSupported_iff check_1eb94c265baf_1 e
example : tests check_1eb94c265baf_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《黄南藏族自治州人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff8081819150415e0191b56bd8a126a6
原文节选
第一条（节选）　为了规范自治州人民代表大会及其常务委员会的立法活动，提高立法质量，发挥立法的引领和推动作用，全面推进依法治州，根据《中华人民共和国地方各级人民代表大会和地方各级人民政府组织法》《中华人民共和国民族区域自治法》和《中华人民共和国立法法》等有关规定，结合本州实际，制定本条例。
并列立法目的与制定依据
-/
def check_79f67560119f_1 : Rule :=
  ⟨"规范自治州人民代表大会及其常务委员会的立法活动", "提高立法质量", ["发挥立法的引领和推动作用", "全面推进依法治州"], (some "根据《中华人民共和国地方各级人民代表大会和地方各级人民政府组织法》《中华人民共和国民族区域自治法》和《中华人民共和国立法法》等有关规定"), (some "结合本州实际")⟩
theorem rule_79f67560119f_1 (e : Evidence) :
    review check_79f67560119f_1 e = .allSupported ↔ aligned check_79f67560119f_1 e :=
  allSupported_iff check_79f67560119f_1 e
example : tests check_79f67560119f_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《黄南藏族自治州城乡社区治理促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818345fada0183595a37ca2f84
原文节选
第一条（节选）　为了提升城乡社区治理水平，健全完善城乡社区治理体系，促进城乡社区治理能力现代化，根据《中华人民共和国城市居民委员会组织法》《中华人民共和国村民委员会组织法》等有关法律法规，结合本州实际，制定本条例。
并列立法目的与制定依据
-/
def check_d296dc6e4d52_1 : Rule :=
  ⟨"提升城乡社区治理水平", "健全完善城乡社区治理体系", ["促进城乡社区治理能力现代化"], (some "根据《中华人民共和国城市居民委员会组织法》《中华人民共和国村民委员会组织法》等有关法律法规"), (some "结合本州实际")⟩
theorem rule_d296dc6e4d52_1 (e : Evidence) :
    review check_d296dc6e4d52_1 e = .allSupported ↔ aligned check_d296dc6e4d52_1 e :=
  allSupported_iff check_d296dc6e4d52_1 e
example : tests check_d296dc6e4d52_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

end LocalLaw.Supplement

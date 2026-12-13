import LocalLaw.StatedAims

/- 第一条的立法目的按并列短语分项建模，不给目的排序或赋权。
制定依据和地方实际另列为背景。给定同一方案对各目的的影响，区分支持、冲突和证据不足。
这只是目的对照，不由此认定具体义务、效力或方案合法性。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.StatedAims

/- 《榆林市地方立法条例》
https://flk.npc.gov.cn/detail?id=ff808181907351a501914eebb1892743
原文节选
第一条（节选）　为了规范地方立法活动，提高立法质量，发挥立法的引领和推动作用，保证宪法、法律、行政法规和省地方性法规的实施，根据《中华人民共和国地方各级人民代表大会和地方各级人民政府组织法》、《中华人民共和国立法法》、《陕西省地方立法条例》和有关法律、法规，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_ddab9aed31ca_1 : Rule :=
  ⟨"规范地方立法活动", "提高立法质量", ["发挥立法的引领和推动作用", "保证宪法、法律、行政法规和省地方性法规的实施"], (some "根据《中华人民共和国地方各级人民代表大会和地方各级人民政府组织法》、《中华人民共和国立法法》、《陕西省地方立法条例》和有关法律、法规"), (some "结合本市实际")⟩
theorem rule_ddab9aed31ca_1 (e : Evidence) :
    review check_ddab9aed31ca_1 e = .allSupported ↔ aligned check_ddab9aed31ca_1 e :=
  allSupported_iff check_ddab9aed31ca_1 e
example : tests check_ddab9aed31ca_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《榆林市城镇环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819fad4019019feb0e03131bda
原文节选
第一条（节选）　为了加强城镇环境卫生管理，创造整洁、优美、宜居、文明的人居环境，推动绿色低碳发展，促进经济社会可持续发展，根据《中华人民共和国生态环境法典》等法律法规，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_58291c31fa99_1 : Rule :=
  ⟨"加强城镇环境卫生管理", "创造整洁、优美、宜居、文明的人居环境", ["推动绿色低碳发展", "促进经济社会可持续发展"], (some "根据《中华人民共和国生态环境法典》等法律法规"), (some "结合本市实际")⟩
theorem rule_58291c31fa99_1 (e : Evidence) :
    review check_58291c31fa99_1 e = .allSupported ↔ aligned check_58291c31fa99_1 e :=
  allSupported_iff check_58291c31fa99_1 e
example : tests check_58291c31fa99_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《榆林市城镇生活饮用水二次供水管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818d1708e0018d1b5175f11303
原文节选
第一条（节选）　为了规范和加强城镇居民住宅生活饮用水二次供水管理，保障供水质量和安全，根据国务院《城市供水条例》《陕西省城乡供水用水条例》和有关法律、法规，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_294fc514050a_1 : Rule :=
  ⟨"规范和加强城镇居民住宅生活饮用水二次供水管理", "保障供水质量和安全", [], (some "根据国务院《城市供水条例》《陕西省城乡供水用水条例》和有关法律、法规"), (some "结合本市实际")⟩
theorem rule_294fc514050a_1 (e : Evidence) :
    review check_294fc514050a_1 e = .allSupported ↔ aligned check_294fc514050a_1 e :=
  allSupported_iff check_294fc514050a_1 e
example : tests check_294fc514050a_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《榆林市扬尘污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081817f420ac8017f7a18601a08a9
原文节选
第一条（节选）　为了防治扬尘污染，保护和改善大气环境，保障公众健康，推进生态文明建设，根据《中华人民共和国大气污染防治法》《陕西省大气污染防治条例》和有关法律、法规，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_c17c298c4dee_1 : Rule :=
  ⟨"防治扬尘污染", "保护和改善大气环境", ["保障公众健康", "推进生态文明建设"], (some "根据《中华人民共和国大气污染防治法》《陕西省大气污染防治条例》和有关法律、法规"), (some "结合本市实际")⟩
theorem rule_c17c298c4dee_1 (e : Evidence) :
    review check_c17c298c4dee_1 e = .allSupported ↔ aligned check_c17c298c4dee_1 e :=
  allSupported_iff check_c17c298c4dee_1 e
example : tests check_c17c298c4dee_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《榆林市无定河流域水污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819fad4019019feb10df111be7
原文节选
第一条（节选）　为了加强无定河流域水污染和其他公害防治，保护水环境，改善水生态，保障饮用水安全，维护公众健康，推进生态文明建设，促进经济社会高质量发展，根据《中华人民共和国生态环境法典》、《中华人民共和国黄河保护法》等法律法规，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_4454751c6179_1 : Rule :=
  ⟨"加强无定河流域水污染和其他公害防治", "保护水环境", ["改善水生态", "保障饮用水安全", "维护公众健康", "推进生态文明建设", "促进经济社会高质量发展"], (some "根据《中华人民共和国生态环境法典》、《中华人民共和国黄河保护法》等法律法规"), (some "结合本市实际")⟩
theorem rule_4454751c6179_1 (e : Evidence) :
    review check_4454751c6179_1 e = .allSupported ↔ aligned check_4454751c6179_1 e :=
  allSupported_iff check_4454751c6179_1 e
example : tests check_4454751c6179_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《榆林市生活垃圾分类管理办法》
https://flk.npc.gov.cn/detail?id=ff8081819aedd759019b214fec60034e
原文节选
第一条（节选）　为了加强生活垃圾分类管理，改善人居环境，推进生态文明建设，促进经济社会可持续发展，根据《中华人民共和国固体废物污染环境防治法》、《中华人民共和国循环经济促进法》等法律法规，结合本市实际，制定本办法。
并列立法目的与制定依据
-/
def check_470d261d03ac_1 : Rule :=
  ⟨"加强生活垃圾分类管理", "改善人居环境", ["推进生态文明建设", "促进经济社会可持续发展"], (some "根据《中华人民共和国固体废物污染环境防治法》、《中华人民共和国循环经济促进法》等法律法规"), (some "结合本市实际")⟩
theorem rule_470d261d03ac_1 (e : Evidence) :
    review check_470d261d03ac_1 e = .allSupported ↔ aligned check_470d261d03ac_1 e :=
  allSupported_iff check_470d261d03ac_1 e
example : tests check_470d261d03ac_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《榆林市节约用水条例》
https://flk.npc.gov.cn/detail?id=ff808081736ba7420173c35985072957
原文节选
第一条（节选）　为了促进全社会节约用水，提高水资源利用效率，保护和改善生态环境，保障经济社会可持续发展，根据《中华人民共和国水法》和有关法律、法规，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_749cf656eb43_1 : Rule :=
  ⟨"促进全社会节约用水", "提高水资源利用效率", ["保护和改善生态环境", "保障经济社会可持续发展"], (some "根据《中华人民共和国水法》和有关法律、法规"), (some "结合本市实际")⟩
theorem rule_749cf656eb43_1 (e : Evidence) :
    review check_749cf656eb43_1 e = .allSupported ↔ aligned check_749cf656eb43_1 e :=
  allSupported_iff check_749cf656eb43_1 e
example : tests check_749cf656eb43_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《榆林市陕北民歌保护传承发展条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd63e019b2151ec72646d
原文节选
第一条（节选）　为了加强陕北民歌的保护传承发展，弘扬中华优秀传统文化，传承红色基因，坚定文化自信，根据《中华人民共和国非物质文化遗产法》、《中华人民共和国公共文化服务保障法》等法律法规，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_ec45eede29ec_1 : Rule :=
  ⟨"加强陕北民歌的保护传承发展", "弘扬中华优秀传统文化", ["传承红色基因", "坚定文化自信"], (some "根据《中华人民共和国非物质文化遗产法》、《中华人民共和国公共文化服务保障法》等法律法规"), (some "结合本市实际")⟩
theorem rule_ec45eede29ec_1 (e : Evidence) :
    review check_ec45eede29ec_1 e = .allSupported ↔ aligned check_ec45eede29ec_1 e :=
  allSupported_iff check_ec45eede29ec_1 e
example : tests check_ec45eede29ec_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

end LocalLaw.Supplement

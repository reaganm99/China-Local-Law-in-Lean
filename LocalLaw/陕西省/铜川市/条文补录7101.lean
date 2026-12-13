import LocalLaw.StatedAims

/- 第一条的立法目的按并列短语分项建模，不给目的排序或赋权。
制定依据和地方实际另列为背景。给定同一方案对各目的的影响，区分支持、冲突和证据不足。
这只是目的对照，不由此认定具体义务、效力或方案合法性。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.StatedAims

/- 《铜川市地方立法条例》
https://flk.npc.gov.cn/detail?id=ff8081819150444501919713659a1a8e
原文节选
第一条（节选）　为了规范地方立法活动，提高立法质量，发挥立法的引领和推动作用，保证宪法、法律、行政法规和省地方性法规的实施，根据《中华人民共和国地方各级人民代表大会和地方各级人民政府组织法》《中华人民共和国立法法》《陕西省地方立法条例》和有关法律法规，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_75f8636c416e_1 : Rule :=
  ⟨"规范地方立法活动", "提高立法质量", ["发挥立法的引领和推动作用", "保证宪法、法律、行政法规和省地方性法规的实施"], (some "根据《中华人民共和国地方各级人民代表大会和地方各级人民政府组织法》《中华人民共和国立法法》《陕西省地方立法条例》和有关法律法规"), (some "结合本市实际")⟩
theorem rule_75f8636c416e_1 (e : Evidence) :
    review check_75f8636c416e_1 e = .allSupported ↔ aligned check_75f8636c416e_1 e :=
  allSupported_iff check_75f8636c416e_1 e
example : tests check_75f8636c416e_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《铜川市城市生活饮用水二次供水管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5b9681cdbbd01684f532ed70bde
原文节选
第一条（节选）　为了规范和加强城市生活饮用水二次供水管理，保障生活饮用水安全，根据国务院《城市供水条例》和《陕西省城乡供水用水条例》，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_08fe3243240e_1 : Rule :=
  ⟨"规范和加强城市生活饮用水二次供水管理", "保障生活饮用水安全", [], (some "根据国务院《城市供水条例》和《陕西省城乡供水用水条例》"), (some "结合本市实际")⟩
theorem rule_08fe3243240e_1 (e : Evidence) :
    review check_08fe3243240e_1 e = .allSupported ↔ aligned check_08fe3243240e_1 e :=
  allSupported_iff check_08fe3243240e_1 e
example : tests check_08fe3243240e_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《铜川市大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819fad31e2019fd656c2a13830
原文节选
第一条（节选）　为了保护和改善环境，防治大气污染，保障公众健康，推进生态文明建设，促进经济社会可持续发展，根据《中华人民共和国生态环境法典》等法律法规，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_4b13ea9cd0e2_1 : Rule :=
  ⟨"保护和改善环境", "防治大气污染", ["保障公众健康", "推进生态文明建设", "促进经济社会可持续发展"], (some "根据《中华人民共和国生态环境法典》等法律法规"), (some "结合本市实际")⟩
theorem rule_4b13ea9cd0e2_1 (e : Evidence) :
    review check_4b13ea9cd0e2_1 e = .allSupported ↔ aligned check_4b13ea9cd0e2_1 e :=
  allSupported_iff check_4b13ea9cd0e2_1 e
example : tests check_4b13ea9cd0e2_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《铜川市生活垃圾分类管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819fad3f6e019fd656d4923479
原文节选
第一条（节选）　为了加强生活垃圾分类管理，推进生活垃圾减量化、资源化、无害化，根据《中华人民共和国生态环境法典》等法律法规，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_b3e9e3a88205_1 : Rule :=
  ⟨"加强生活垃圾分类管理", "推进生活垃圾减量化、资源化、无害化", [], (some "根据《中华人民共和国生态环境法典》等法律法规"), (some "结合本市实际")⟩
theorem rule_b3e9e3a88205_1 (e : Evidence) :
    review check_b3e9e3a88205_1 e = .allSupported ↔ aligned check_b3e9e3a88205_1 e :=
  allSupported_iff check_b3e9e3a88205_1 e
example : tests check_b3e9e3a88205_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《铜川市耀州窑陶瓷发展促进条例》
https://flk.npc.gov.cn/detail?id=ff808181a144173201a16154000d23ad
原文节选
第一条（节选）　为了加强耀州窑陶瓷文化保护传承，培育发展耀州窑陶瓷品牌，促进陶瓷产业高质量发展，根据有关法律法规，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_5f837c21fe33_1 : Rule :=
  ⟨"加强耀州窑陶瓷文化保护传承", "培育发展耀州窑陶瓷品牌", ["促进陶瓷产业高质量发展"], (some "根据有关法律法规"), (some "结合本市实际")⟩
theorem rule_5f837c21fe33_1 (e : Evidence) :
    review check_5f837c21fe33_1 e = .allSupported ↔ aligned check_5f837c21fe33_1 e :=
  allSupported_iff check_5f837c21fe33_1 e
example : tests check_5f837c21fe33_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《铜川市饮用水水源地保护条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72aa4019a28ea00490d39
原文节选
第一条（节选）　为了加强饮用水水源地保护，保障城乡居民饮用水安全，根据有关法律法规，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_7cbd50ff406f_1 : Rule :=
  ⟨"加强饮用水水源地保护", "保障城乡居民饮用水安全", [], (some "根据有关法律法规"), (some "结合本市实际")⟩
theorem rule_7cbd50ff406f_1 (e : Evidence) :
    review check_7cbd50ff406f_1 e = .allSupported ↔ aligned check_7cbd50ff406f_1 e :=
  allSupported_iff check_7cbd50ff406f_1 e
example : tests check_7cbd50ff406f_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

end LocalLaw.Supplement

import LocalLaw.StatedAims

/- 第一条的立法目的按并列短语分项建模，不给目的排序或赋权。
制定依据和地方实际另列为背景。给定同一方案对各目的的影响，区分支持、冲突和证据不足。
这只是目的对照，不由此认定具体义务、效力或方案合法性。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.StatedAims

/- 《攀枝花市噪声污染防治条例》
https://flk.npc.gov.cn/detail?id=ff808181989c88400198a79b34dd05a2
原文节选
第一条（节选）　为了加强对噪声污染的预防和治理，保障公众健康，保护和改善生活环境，维护社会和谐，推进生态文明建设，促进经济社会高质量发展，建设美丽攀枝花，根据《中华人民共和国噪声污染防治法》等法律、法规，结合攀枝花市实际，制定本条例。
并列立法目的与制定依据
-/
def check_c131f019448e_1 : Rule :=
  ⟨"加强对噪声污染的预防和治理", "保障公众健康", ["保护和改善生活环境", "维护社会和谐", "推进生态文明建设", "促进经济社会高质量发展", "建设美丽攀枝花"], (some "根据《中华人民共和国噪声污染防治法》等法律、法规"), (some "结合攀枝花市实际")⟩
theorem rule_c131f019448e_1 (e : Evidence) :
    review check_c131f019448e_1 e = .allSupported ↔ aligned check_c131f019448e_1 e :=
  allSupported_iff check_c131f019448e_1 e
example : tests check_c131f019448e_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《攀枝花市地方立法条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612823bc8665de
原文节选
第一条（节选）　为了规范攀枝花市人民代表大会及其常务委员会的立法活动，提高立法质量，发挥立法的引领和推动作用，全面推进依法治市，根据《中华人民共和国地方各级人民代表大会和地方各级人民政府组织法》《中华人民共和国立法法》和《四川省人民代表大会及其常务委员会立法条例》的规定，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_9f0735402250_1 : Rule :=
  ⟨"规范攀枝花市人民代表大会及其常务委员会的立法活动", "提高立法质量", ["发挥立法的引领和推动作用", "全面推进依法治市"], (some "根据《中华人民共和国地方各级人民代表大会和地方各级人民政府组织法》《中华人民共和国立法法》和《四川省人民代表大会及其常务委员会立法条例》的规定"), (some "结合本市实际")⟩
theorem rule_9f0735402250_1 (e : Evidence) :
    review check_9f0735402250_1 e = .allSupported ↔ aligned check_9f0735402250_1 e :=
  allSupported_iff check_9f0735402250_1 e
example : tests check_9f0735402250_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《攀枝花市城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a0423da4dd5e16
原文节选
第一条（节选）　为了加强城市市容和环境卫生管理，创造和维护整洁、宜居、绿色、美丽、文明的城市环境，促进城市生态文明建设和高质量发展，根据《中华人民共和国生态环境法典》、国务院《城市市容和环境卫生管理条例》、《四川省城乡环境综合治理条例》等有关法律法规，结合攀枝花市实际，制定本条例。
并列立法目的与制定依据
-/
def check_f6dbdcda5567_1 : Rule :=
  ⟨"加强城市市容和环境卫生管理", "创造和维护整洁、宜居、绿色、美丽、文明的城市环境", ["促进城市生态文明建设和高质量发展"], (some "根据《中华人民共和国生态环境法典》、国务院《城市市容和环境卫生管理条例》、《四川省城乡环境综合治理条例》等有关法律法规"), (some "结合攀枝花市实际")⟩
theorem rule_f6dbdcda5567_1 (e : Evidence) :
    review check_f6dbdcda5567_1 e = .allSupported ↔ aligned check_f6dbdcda5567_1 e :=
  allSupported_iff check_f6dbdcda5567_1 e
example : tests check_f6dbdcda5567_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《攀枝花市森林草原防灭火条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d430176928d1edb2149
原文节选
第一条（节选）　为科学预防和扑救森林草原火灾，保障人民生命财产安全，保护森林草原资源，维护生态安全，建设生态文明，根据《中华人民共和国森林法》《中华人民共和国草原法》《中华人民共和国消防法》等有关法律法规的规定，结合攀枝花市实际，制定本条例。
并列立法目的与制定依据
-/
def check_c23d817f35af_1 : Rule :=
  ⟨"科学预防和扑救森林草原火灾", "保障人民生命财产安全", ["保护森林草原资源", "维护生态安全", "建设生态文明"], (some "根据《中华人民共和国森林法》《中华人民共和国草原法》《中华人民共和国消防法》等有关法律法规的规定"), (some "结合攀枝花市实际")⟩
theorem rule_c23d817f35af_1 (e : Evidence) :
    review check_c23d817f35af_1 e = .allSupported ↔ aligned check_c23d817f35af_1 e :=
  allSupported_iff check_c23d817f35af_1 e
example : tests check_c23d817f35af_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《攀枝花市观音岩引水工程管理规定》
https://flk.npc.gov.cn/detail?id=ff8081817bdd7f8c017be8dd8fdd4895
原文节选
第一条（节选）　为了加强观音岩引水工程的管理和保护，确保人民生活、生产用水安全，促进山水宜居公园城市建设，根据《中华人民共和国水法》《中华人民共和国长江保护法》《四川省水利工程管理条例》等法律法规，结合本市实际，制定本规定。
并列立法目的与制定依据
-/
def check_db7acd05272a_1 : Rule :=
  ⟨"加强观音岩引水工程的管理和保护", "确保人民生活、生产用水安全", ["促进山水宜居公园城市建设"], (some "根据《中华人民共和国水法》《中华人民共和国长江保护法》《四川省水利工程管理条例》等法律法规"), (some "结合本市实际")⟩
theorem rule_db7acd05272a_1 (e : Evidence) :
    review check_db7acd05272a_1 e = .allSupported ↔ aligned check_db7acd05272a_1 e :=
  allSupported_iff check_db7acd05272a_1 e
example : tests check_db7acd05272a_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

end LocalLaw.Supplement

import LocalLaw.StatedAims

/- 第一条的立法目的按并列短语分项建模，不给目的排序或赋权。
制定依据和地方实际另列为背景。给定同一方案对各目的的影响，区分支持、冲突和证据不足。
这只是目的对照，不由此认定具体义务、效力或方案合法性。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.StatedAims

/- 《锦州市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d612018fa5a5e62435a7
原文节选
第一条（节选）　为了规范市人民代表大会及其常务委员会的立法活动，健全地方立法制度，提高立法质量，发挥立法的引领和推动作用，根据宪法和《中华人民共和国地方各级人民代表大会和地方各级人民政府组织法》《中华人民共和国立法法》，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_66e50e816a9c_1 : Rule :=
  ⟨"规范市人民代表大会及其常务委员会的立法活动", "健全地方立法制度", ["提高立法质量", "发挥立法的引领和推动作用"], (some "根据宪法和《中华人民共和国地方各级人民代表大会和地方各级人民政府组织法》《中华人民共和国立法法》"), (some "结合本市实际")⟩
theorem rule_66e50e816a9c_1 (e : Evidence) :
    review check_66e50e816a9c_1 e = .allSupported ↔ aligned check_66e50e816a9c_1 e :=
  allSupported_iff check_66e50e816a9c_1 e
example : tests check_66e50e816a9c_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《锦州市城市公园管理条例》
https://flk.npc.gov.cn/detail?id=ff80808176d83e4a0176dfb65b890af9
原文节选
第一条（节选）　为了加强城市公园管理，改善城市生态环境和人居环境，根据有关法律、法规，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_d9fef56c45ff_1 : Rule :=
  ⟨"加强城市公园管理", "改善城市生态环境和人居环境", [], (some "根据有关法律、法规"), (some "结合本市实际")⟩
theorem rule_d9fef56c45ff_1 (e : Evidence) :
    review check_d9fef56c45ff_1 e = .allSupported ↔ aligned check_d9fef56c45ff_1 e :=
  allSupported_iff check_d9fef56c45ff_1 e
example : tests check_d9fef56c45ff_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《锦州市城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff808181857bbb76018591bad9452697
原文节选
第一条（节选）　为了加强城市市容和环境卫生管理，创造整洁、优美的城市环境，根据有关法律、法规，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_4ca2e7861668_1 : Rule :=
  ⟨"加强城市市容和环境卫生管理", "创造整洁、优美的城市环境", [], (some "根据有关法律、法规"), (some "结合本市实际")⟩
theorem rule_4ca2e7861668_1 (e : Evidence) :
    review check_4ca2e7861668_1 e = .allSupported ↔ aligned check_4ca2e7861668_1 e :=
  allSupported_iff check_4ca2e7861668_1 e
example : tests check_4ca2e7861668_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《锦州市大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a0bd9e01a779cb
原文节选
第一条（节选）　为了防治大气污染，保护和改善环境，保障公众健康，推进生态文明建设，促进经济社会可持续发展，根据《中华人民共和国生态环境法典》等法律、法规，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_a29ee4c416a5_1 : Rule :=
  ⟨"防治大气污染", "保护和改善环境", ["保障公众健康", "推进生态文明建设", "促进经济社会可持续发展"], (some "根据《中华人民共和国生态环境法典》等法律、法规"), (some "结合本市实际")⟩
theorem rule_a29ee4c416a5_1 (e : Evidence) :
    review check_a29ee4c416a5_1 e = .allSupported ↔ aligned check_a29ee4c416a5_1 e :=
  allSupported_iff check_a29ee4c416a5_1 e
example : tests check_a29ee4c416a5_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《锦州市森林防火条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b019469e09da86dda
原文节选
第一条（节选）　为了有效预防和扑救森林火灾，保障人民生命财产安全，保护森林资源，维护生态安全，根据《中华人民共和国森林法》、《森林防火条例》等法律、法规，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_05dff3cf953a_1 : Rule :=
  ⟨"有效预防和扑救森林火灾", "保障人民生命财产安全", ["保护森林资源", "维护生态安全"], (some "根据《中华人民共和国森林法》、《森林防火条例》等法律、法规"), (some "结合本市实际")⟩
theorem rule_05dff3cf953a_1 (e : Evidence) :
    review check_05dff3cf953a_1 e = .allSupported ↔ aligned check_05dff3cf953a_1 e :=
  allSupported_iff check_05dff3cf953a_1 e
example : tests check_05dff3cf953a_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《锦州市海岸带保护与利用管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819a7c98d2019abe188ae960db
原文节选
第一条（节选）　为了加强海岸带保护与利用管理，推进生态文明建设，促进经济社会可持续发展，根据有关法律、法规，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_305e53522c2a_1 : Rule :=
  ⟨"加强海岸带保护与利用管理", "推进生态文明建设", ["促进经济社会可持续发展"], (some "根据有关法律、法规"), (some "结合本市实际")⟩
theorem rule_305e53522c2a_1 (e : Evidence) :
    review check_305e53522c2a_1 e = .allSupported ↔ aligned check_305e53522c2a_1 e :=
  allSupported_iff check_305e53522c2a_1 e
example : tests check_305e53522c2a_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《锦州市电动自行车管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0193523d104d7306
原文节选
第一条（节选）　为了加强电动自行车管理，保障道路交通安全、有序和畅通，根据《中华人民共和国道路交通安全法》、《中华人民共和国产品质量法》等法律、法规，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_ffa451c7b02c_1 : Rule :=
  ⟨"加强电动自行车管理", "保障道路交通安全、有序和畅通", [], (some "根据《中华人民共和国道路交通安全法》、《中华人民共和国产品质量法》等法律、法规"), (some "结合本市实际")⟩
theorem rule_ffa451c7b02c_1 (e : Evidence) :
    review check_ffa451c7b02c_1 e = .allSupported ↔ aligned check_ffa451c7b02c_1 e :=
  allSupported_iff check_ffa451c7b02c_1 e
example : tests check_ffa451c7b02c_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《锦州市畜禽养殖污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a0bd9f08dd79dc
原文节选
第一条（节选）　为了防治畜禽养殖污染，保护和改善生态环境，促进畜禽养殖业绿色发展，根据《中华人民共和国生态环境法典》等法律、法规，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_8141e4b42705_1 : Rule :=
  ⟨"防治畜禽养殖污染", "保护和改善生态环境", ["促进畜禽养殖业绿色发展"], (some "根据《中华人民共和国生态环境法典》等法律、法规"), (some "结合本市实际")⟩
theorem rule_8141e4b42705_1 (e : Evidence) :
    review check_8141e4b42705_1 e = .allSupported ↔ aligned check_8141e4b42705_1 e :=
  allSupported_iff check_8141e4b42705_1 e
example : tests check_8141e4b42705_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《锦州市红色资源保护与传承条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24da9e018cf84e93c81f2f
原文节选
第一条（节选）　为了加强红色资源的保护与传承，弘扬红色文化，传承红色基因，培育和践行社会主义核心价值观，根据有关法律、法规，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_5de7790272c4_1 : Rule :=
  ⟨"加强红色资源的保护与传承", "弘扬红色文化", ["传承红色基因", "培育和践行社会主义核心价值观"], (some "根据有关法律、法规"), (some "结合本市实际")⟩
theorem rule_5de7790272c4_1 (e : Evidence) :
    review check_5de7790272c4_1 e = .allSupported ↔ aligned check_5de7790272c4_1 e :=
  allSupported_iff check_5de7790272c4_1 e
example : tests check_5de7790272c4_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《锦州市锦凌水库饮用水水源保护条例》
https://flk.npc.gov.cn/detail?id=ff80808176d83e4a0176dfbc1beb0b2e
原文节选
第一条（节选）　为了加强锦凌水库饮用水水源的保护和管理，防治水污染，保障饮用水安全，根据《中华人民共和国水污染防治法》《辽宁省水污染防治条例》等法律、法规，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_393c663015b8_1 : Rule :=
  ⟨"加强锦凌水库饮用水水源的保护和管理", "防治水污染", ["保障饮用水安全"], (some "根据《中华人民共和国水污染防治法》《辽宁省水污染防治条例》等法律、法规"), (some "结合本市实际")⟩
theorem rule_393c663015b8_1 (e : Evidence) :
    review check_393c663015b8_1 e = .allSupported ↔ aligned check_393c663015b8_1 e :=
  allSupported_iff check_393c663015b8_1 e
example : tests check_393c663015b8_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

end LocalLaw.Supplement

import LocalLaw.StatedAims

/- 第一条的立法目的按并列短语分项建模，不给目的排序或赋权。
制定依据和地方实际另列为背景。给定同一方案对各目的的影响，区分支持、冲突和证据不足。
这只是目的对照，不由此认定具体义务、效力或方案合法性。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.StatedAims

/- 《林芝市人民代表大会常务委员会议事规则》
https://flk.npc.gov.cn/detail?id=ff808181927f09310193c8e130b17756
原文节选
第一条（节选）　为了健全林芝市人民代表大会常务委员会（以下简称常务委员会）议事程序，保障和规范常务委员会行使职权，根据宪法、《中华人民共和国地方各级人民代表大会和地方各级人民政府组织法》、《中华人民共和国各级人民代表大会常务委员会监督法》等法律规定，结合常务委员会工作实际，制定本规则。
并列立法目的与制定依据
-/
def check_31051b4ec6b7_1 : Rule :=
  ⟨"健全林芝市人民代表大会常务委员会（以下简称常务委员会）议事程序", "保障和规范常务委员会行使职权", [], (some "根据宪法、《中华人民共和国地方各级人民代表大会和地方各级人民政府组织法》、《中华人民共和国各级人民代表大会常务委员会监督法》等法律规定"), (some "结合常务委员会工作实际")⟩
theorem rule_31051b4ec6b7_1 (e : Evidence) :
    review check_31051b4ec6b7_1 e = .allSupported ↔ aligned check_31051b4ec6b7_1 e :=
  allSupported_iff check_31051b4ec6b7_1 e
example : tests check_31051b4ec6b7_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《林芝市人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=ff808181971b83ab0197a9dda4595000
原文节选
第一条（节选）　为保障市人民代表大会依法行使职权，规范议事程序，提高议事质量和效率，根据宪法、《中华人民共和国地方各级人民代表大会和地方各级人民政府组织法》、《中华人民共和国全国人民代表大会和地方各级人民代表大会选举法》、《中华人民共和国全国人民代表大会和地方各级人民代表大会代表法》等有关法律法规，结合林芝市人民代表大会工作实际，制定本规则。
并列立法目的与制定依据
-/
def check_bbf407120c28_1 : Rule :=
  ⟨"保障市人民代表大会依法行使职权", "规范议事程序", ["提高议事质量和效率"], (some "根据宪法、《中华人民共和国地方各级人民代表大会和地方各级人民政府组织法》、《中华人民共和国全国人民代表大会和地方各级人民代表大会选举法》、《中华人民共和国全国人民代表大会和地方各级人民代表大会代表法》等有关法律法规"), (some "结合林芝市人民代表大会工作实际")⟩
theorem rule_bbf407120c28_1 (e : Evidence) :
    review check_bbf407120c28_1 e = .allSupported ↔ aligned check_bbf407120c28_1 e :=
  allSupported_iff check_bbf407120c28_1 e
example : tests check_bbf407120c28_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《林芝市地方立法条例》
https://flk.npc.gov.cn/detail?id=ff808181971b8973019787572bb31d5b
原文节选
第一条（节选）　为了规范我市的立法活动，完善立法程序，提高立法质量，发挥立法的引领和推动作用，全面推进依法治市，根据《中华人民共和国宪法》、《中华人民共和国地方各级人民代表大会和地方各级人民政府组织法》、《中华人民共和国立法法》等有关法律的规定，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_50e926db5f3d_1 : Rule :=
  ⟨"规范我市的立法活动", "完善立法程序", ["提高立法质量", "发挥立法的引领和推动作用", "全面推进依法治市"], (some "根据《中华人民共和国宪法》、《中华人民共和国地方各级人民代表大会和地方各级人民政府组织法》、《中华人民共和国立法法》等有关法律的规定"), (some "结合本市实际")⟩
theorem rule_50e926db5f3d_1 (e : Evidence) :
    review check_50e926db5f3d_1 e = .allSupported ↔ aligned check_50e926db5f3d_1 e :=
  allSupported_iff check_50e926db5f3d_1 e
example : tests check_50e926db5f3d_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《林芝市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817fd9859b01804a72a4a52b03
原文节选
第一条（节选）　为了加强市容和环境卫生管理，创造整洁、优美、文明、宜居的生活和工作环境，保障人民身体健康，促进经济社会发展和精神文明建设，根据有关法律法规，结合林芝实际，制定本条例。
并列立法目的与制定依据
-/
def check_c6fdfacb15a4_1 : Rule :=
  ⟨"加强市容和环境卫生管理", "创造整洁、优美、文明、宜居的生活和工作环境", ["保障人民身体健康", "促进经济社会发展和精神文明建设"], (some "根据有关法律法规"), (some "结合林芝实际")⟩
theorem rule_c6fdfacb15a4_1 (e : Evidence) :
    review check_c6fdfacb15a4_1 e = .allSupported ↔ aligned check_c6fdfacb15a4_1 e :=
  allSupported_iff check_c6fdfacb15a4_1 e
example : tests check_c6fdfacb15a4_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《林芝市民宿发展促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd759019b2032c4dc6869
原文节选
第一条（节选）　为了规范民宿经营管理，保障消费者和经营者合法权益，促进民宿高质量发展，根据《中华人民共和国旅游法》等法律法规，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_1a0c1522651b_1 : Rule :=
  ⟨"规范民宿经营管理", "保障消费者和经营者合法权益", ["促进民宿高质量发展"], (some "根据《中华人民共和国旅游法》等法律法规"), (some "结合本市实际")⟩
theorem rule_1a0c1522651b_1 (e : Evidence) :
    review check_1a0c1522651b_1 e = .allSupported ↔ aligned check_1a0c1522651b_1 e :=
  allSupported_iff check_1a0c1522651b_1 e
example : tests check_1a0c1522651b_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《林芝市生态公益林保护条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c101709f938299328e
原文节选
第一条（节选）　为规范生态公益林的保护和管理，改善和优化生态环境，促进林芝经济和社会可持续发展，根据《中华人民共和国森林法》《中华人民共和国森林法实施条例》等法律法规，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_f5e18b26812c_1 : Rule :=
  ⟨"规范生态公益林的保护和管理", "改善和优化生态环境", ["促进林芝经济和社会可持续发展"], (some "根据《中华人民共和国森林法》《中华人民共和国森林法实施条例》等法律法规"), (some "结合本市实际")⟩
theorem rule_f5e18b26812c_1 (e : Evidence) :
    review check_f5e18b26812c_1 e = .allSupported ↔ aligned check_f5e18b26812c_1 e :=
  allSupported_iff check_f5e18b26812c_1 e
example : tests check_f5e18b26812c_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

end LocalLaw.Supplement

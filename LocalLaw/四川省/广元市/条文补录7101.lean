import LocalLaw.StatedAims

/- 第一条的立法目的按并列短语分项建模，不给目的排序或赋权。
制定依据和地方实际另列为背景。给定同一方案对各目的的影响，区分支持、冲突和证据不足。
这只是目的对照，不由此认定具体义务、效力或方案合法性。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.StatedAims

/- 《广元市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01965cf261bb7f52
原文节选
第一条（节选）　为了规范广元市人民代表大会及其常务委员会的立法活动，提高立法质量，发挥立法的引领和推动作用，根据宪法和《中华人民共和国地方各级人民代表大会和地方各级人民政府组织法》、《中华人民共和国立法法》、《四川省人民代表大会及其常务委员会立法条例》等法律法规，结合广元市实际，制定本条例。
并列立法目的与制定依据
-/
def check_b6c931c2d55c_1 : Rule :=
  ⟨"规范广元市人民代表大会及其常务委员会的立法活动", "提高立法质量", ["发挥立法的引领和推动作用"], (some "根据宪法和《中华人民共和国地方各级人民代表大会和地方各级人民政府组织法》、《中华人民共和国立法法》、《四川省人民代表大会及其常务委员会立法条例》等法律法规"), (some "结合广元市实际")⟩
theorem rule_b6c931c2d55c_1 (e : Evidence) :
    review check_b6c931c2d55c_1 e = .allSupported ↔ aligned check_b6c931c2d55c_1 e :=
  allSupported_iff check_b6c931c2d55c_1 e
example : tests check_b6c931c2d55c_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《广元市优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff808181971b89730197c0010d457cc4
原文节选
第一条（节选）　为了持续优化营商环境，维护市场主体合法权益，激发市场主体活力，推动经济社会高质量发展，根据国务院《优化营商环境条例》《四川省优化营商环境条例》和有关法律法规，结合广元市实际，制定本条例。
并列立法目的与制定依据
-/
def check_d8e580e6f49d_1 : Rule :=
  ⟨"持续优化营商环境", "维护市场主体合法权益", ["激发市场主体活力", "推动经济社会高质量发展"], (some "根据国务院《优化营商环境条例》《四川省优化营商环境条例》和有关法律法规"), (some "结合广元市实际")⟩
theorem rule_d8e580e6f49d_1 (e : Evidence) :
    review check_d8e580e6f49d_1 e = .allSupported ↔ aligned check_d8e580e6f49d_1 e :=
  allSupported_iff check_d8e580e6f49d_1 e
example : tests check_d8e580e6f49d_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《广元市剑门蜀道保护条例》
https://flk.npc.gov.cn/detail?id=ff8081817d5567ce017d7555c2661cd3
原文节选
第一条（节选）　为了加强剑门蜀道的保护和利用，传承和弘扬中华民族优秀历史文化，促进人与自然和谐共生，根据《中华人民共和国文物保护法》《中华人民共和国自然保护区条例》《风景名胜区条例》《历史文化名城名镇名村保护条例》《四川省古树名木保护条例》等法律法规，结合广元市实际，制定本条例。
并列立法目的与制定依据
-/
def check_d683bfa29475_1 : Rule :=
  ⟨"加强剑门蜀道的保护和利用", "传承和弘扬中华民族优秀历史文化", ["促进人与自然和谐共生"], (some "根据《中华人民共和国文物保护法》《中华人民共和国自然保护区条例》《风景名胜区条例》《历史文化名城名镇名村保护条例》《四川省古树名木保护条例》等法律法规"), (some "结合广元市实际")⟩
theorem rule_d683bfa29475_1 (e : Evidence) :
    review check_d683bfa29475_1 e = .allSupported ↔ aligned check_d683bfa29475_1 e :=
  allSupported_iff check_d683bfa29475_1 e
example : tests check_d683bfa29475_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《广元市城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a13e6675b93f94
原文节选
第一条（节选）　为了加强城市市容和环境卫生管理，创造整洁、优美、和谐、文明的城市工作和生活环境，根据国务院《城市市容和环境卫生管理条例》《四川省城乡环境综合治理条例》等有关法律法规，结合广元市实际，制定本条例。
并列立法目的与制定依据
-/
def check_76ff025e8a28_1 : Rule :=
  ⟨"加强城市市容和环境卫生管理", "创造整洁、优美、和谐、文明的城市工作和生活环境", [], (some "根据国务院《城市市容和环境卫生管理条例》《四川省城乡环境综合治理条例》等有关法律法规"), (some "结合广元市实际")⟩
theorem rule_76ff025e8a28_1 (e : Evidence) :
    review check_76ff025e8a28_1 e = .allSupported ↔ aligned check_76ff025e8a28_1 e :=
  allSupported_iff check_76ff025e8a28_1 e
example : tests check_76ff025e8a28_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《广元市海绵城市建设管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818ba41cb4018ba77c766f0b1f
原文节选
第一条（节选）　为了规范海绵城市建设管理，保护改善城市生态环境，增强城市防洪排涝减灾能力，提高城市发展质量，促进人与自然和谐发展，根据《中华人民共和国城乡规划法》《中华人民共和国建筑法》等法律法规，结合广元市实际，制定本条例。
并列立法目的与制定依据
-/
def check_f0810309e45a_1 : Rule :=
  ⟨"规范海绵城市建设管理", "保护改善城市生态环境", ["增强城市防洪排涝减灾能力", "提高城市发展质量", "促进人与自然和谐发展"], (some "根据《中华人民共和国城乡规划法》《中华人民共和国建筑法》等法律法规"), (some "结合广元市实际")⟩
theorem rule_f0810309e45a_1 (e : Evidence) :
    review check_f0810309e45a_1 e = .allSupported ↔ aligned check_f0810309e45a_1 e :=
  allSupported_iff check_f0810309e45a_1 e
example : tests check_f0810309e45a_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《广元市白龙湖亭子湖保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a0427203e753e3
原文节选
第一条（节选）　为了加强白龙湖、亭子湖湖区保护范围（以下简称湖区）的生态环境和资源保护，防治环境污染和资源破坏，促进可持续发展，根据《中华人民共和国生态环境法典》《中华人民共和国水法》《风景名胜区条例》《四川省风景名胜区条例》等有关法律法规的规定，结合湖区实际，制定本条例。
并列立法目的与制定依据
-/
def check_4ee2f5f66ba0_1 : Rule :=
  ⟨"加强白龙湖、亭子湖湖区保护范围（以下简称湖区）的生态环境和资源保护", "防治环境污染和资源破坏", ["促进可持续发展"], (some "根据《中华人民共和国生态环境法典》《中华人民共和国水法》《风景名胜区条例》《四川省风景名胜区条例》等有关法律法规的规定"), (some "结合湖区实际")⟩
theorem rule_4ee2f5f66ba0_1 (e : Evidence) :
    review check_4ee2f5f66ba0_1 e = .allSupported ↔ aligned check_4ee2f5f66ba0_1 e :=
  allSupported_iff check_4ee2f5f66ba0_1 e
example : tests check_4ee2f5f66ba0_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《广元市皇泽寺和千佛崖摩崖造像保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd63e019b2b7a338534f2
原文节选
第一条（节选）　为了加强皇泽寺和千佛崖摩崖造像的保护和管理，传承中华民族优秀历史文化遗产，促进科学研究和合理利用，根据《中华人民共和国文物保护法》、国务院《中华人民共和国文物保护法实施条例》等法律法规，结合广元实际，制定本条例。
并列立法目的与制定依据
-/
def check_c754e6bd564d_1 : Rule :=
  ⟨"加强皇泽寺和千佛崖摩崖造像的保护和管理", "传承中华民族优秀历史文化遗产", ["促进科学研究和合理利用"], (some "根据《中华人民共和国文物保护法》、国务院《中华人民共和国文物保护法实施条例》等法律法规"), (some "结合广元实际")⟩
theorem rule_c754e6bd564d_1 (e : Evidence) :
    review check_c754e6bd564d_1 e = .allSupported ↔ aligned check_c754e6bd564d_1 e :=
  allSupported_iff check_c754e6bd564d_1 e
example : tests check_c754e6bd564d_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《广元市饮用水水源地保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a13e6aa760650e
原文节选
第一条（节选）　为了加强饮用水水源地保护，保障饮用水安全，维护公众健康，根据《中华人民共和国生态环境法典》《中华人民共和国水法》《四川省饮用水水源保护管理条例》等法律法规，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_8c227f46cd81_1 : Rule :=
  ⟨"加强饮用水水源地保护", "保障饮用水安全", ["维护公众健康"], (some "根据《中华人民共和国生态环境法典》《中华人民共和国水法》《四川省饮用水水源保护管理条例》等法律法规"), (some "结合本市实际")⟩
theorem rule_8c227f46cd81_1 (e : Evidence) :
    review check_8c227f46cd81_1 e = .allSupported ↔ aligned check_8c227f46cd81_1 e :=
  allSupported_iff check_8c227f46cd81_1 e
example : tests check_8c227f46cd81_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

end LocalLaw.Supplement

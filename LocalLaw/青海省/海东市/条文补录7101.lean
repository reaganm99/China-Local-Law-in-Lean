import LocalLaw.StatedAims

/- 第一条的立法目的按并列短语分项建模，不给目的排序或赋权。
制定依据和地方实际另列为背景。给定同一方案对各目的的影响，区分支持、冲突和证据不足。
这只是目的对照，不由此认定具体义务、效力或方案合法性。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.StatedAims

/- 《海东市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d612018f2d2f96c63583
原文节选
第一条（节选）　为了规范市人民代表大会及其常务委员会立法活动，健全立法制度，提高立法质量，发挥立法的引领和推动作用，根据《中华人民共和国地方各级人民代表大会和地方各级人民政府组织法》《中华人民共和国立法法》等有关规定，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_64a97f9c26ef_1 : Rule :=
  ⟨"规范市人民代表大会及其常务委员会立法活动", "健全立法制度", ["提高立法质量", "发挥立法的引领和推动作用"], (some "根据《中华人民共和国地方各级人民代表大会和地方各级人民政府组织法》《中华人民共和国立法法》等有关规定"), (some "结合本市实际")⟩
theorem rule_64a97f9c26ef_1 (e : Evidence) :
    review check_64a97f9c26ef_1 e = .allSupported ↔ aligned check_64a97f9c26ef_1 e :=
  allSupported_iff check_64a97f9c26ef_1 e
example : tests check_64a97f9c26ef_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《海东市基层社会治理促进条例》
https://flk.npc.gov.cn/detail?id=ff80818185c9665f0185cd726e881d36
原文节选
第一条（节选）　为了提高基层社会治理水平，构建文明和谐、安定有序的基层社会治理格局，推进市域社会治理体系和治理能力现代化，根据有关法律法规，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_f0e6ee2ddbb1_1 : Rule :=
  ⟨"提高基层社会治理水平", "构建文明和谐、安定有序的基层社会治理格局", ["推进市域社会治理体系和治理能力现代化"], (some "根据有关法律法规"), (some "结合本市实际")⟩
theorem rule_f0e6ee2ddbb1_1 (e : Evidence) :
    review check_f0e6ee2ddbb1_1 e = .allSupported ↔ aligned check_f0e6ee2ddbb1_1 e :=
  allSupported_iff check_f0e6ee2ddbb1_1 e
example : tests check_f0e6ee2ddbb1_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《海东市平安建设条例》
https://flk.npc.gov.cn/detail?id=ff808181922891870192702454e37586
原文节选
第一条（节选）　为了推进平安海东建设，构建共建共治共享的社会治理格局，维护社会和谐稳定，保障经济社会高质量发展，根据有关法律、法规，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_f044ec505346_1 : Rule :=
  ⟨"推进平安海东建设", "构建共建共治共享的社会治理格局", ["维护社会和谐稳定", "保障经济社会高质量发展"], (some "根据有关法律、法规"), (some "结合本市实际")⟩
theorem rule_f044ec505346_1 (e : Evidence) :
    review check_f044ec505346_1 e = .allSupported ↔ aligned check_f044ec505346_1 e :=
  allSupported_iff check_f044ec505346_1 e
example : tests check_f044ec505346_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《海东市河湟文化保护条例》
https://flk.npc.gov.cn/detail?id=ff8081817b5e8676017b625be65d084d
原文节选
第一条（节选）　为了加强河湟文化的保护，弘扬优秀传统文化，提升海东文化软实力，促进社会主义精神文明和物质文明建设，根据有关法律和行政法规，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_1d37096abfea_1 : Rule :=
  ⟨"加强河湟文化的保护", "弘扬优秀传统文化", ["提升海东文化软实力", "促进社会主义精神文明和物质文明建设"], (some "根据有关法律和行政法规"), (some "结合本市实际")⟩
theorem rule_1d37096abfea_1 (e : Evidence) :
    review check_1d37096abfea_1 e = .allSupported ↔ aligned check_1d37096abfea_1 e :=
  allSupported_iff check_1d37096abfea_1 e
example : tests check_1d37096abfea_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《海东市爱国卫生工作条例》
https://flk.npc.gov.cn/detail?id=ff8081818ba420dc018bae52c9c438ed
原文节选
第一条（节选）　为了加强爱国卫生工作，提高全民健康素养和健康水平，促进健康海东建设，根据有关法律、法规，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_872408d1a3ee_1 : Rule :=
  ⟨"加强爱国卫生工作", "提高全民健康素养和健康水平", ["促进健康海东建设"], (some "根据有关法律、法规"), (some "结合本市实际")⟩
theorem rule_872408d1a3ee_1 (e : Evidence) :
    review check_872408d1a3ee_1 e = .allSupported ↔ aligned check_872408d1a3ee_1 e :=
  allSupported_iff check_872408d1a3ee_1 e
example : tests check_872408d1a3ee_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《海东市绿色宜居城市建设促进条例》
https://flk.npc.gov.cn/detail?id=ff8080816f21a161016f31aa6dec1609
原文节选
第一条（节选）　为了建设绿色宜居城市，提高城市发展质量和文明程度，构建人与自然和谐发展、适宜生活居住的城市环境，根据《中华人民共和国城乡规划法》《中华人民共和国环境保护法》等法律法规，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_bb8826a2bb84_1 : Rule :=
  ⟨"建设绿色宜居城市", "提高城市发展质量和文明程度", ["构建人与自然和谐发展、适宜生活居住的城市环境"], (some "根据《中华人民共和国城乡规划法》《中华人民共和国环境保护法》等法律法规"), (some "结合本市实际")⟩
theorem rule_bb8826a2bb84_1 (e : Evidence) :
    review check_bb8826a2bb84_1 e = .allSupported ↔ aligned check_bb8826a2bb84_1 e :=
  allSupported_iff check_bb8826a2bb84_1 e
example : tests check_bb8826a2bb84_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

end LocalLaw.Supplement

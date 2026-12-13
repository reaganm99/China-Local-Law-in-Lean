import LocalLaw.StatedAims

/- 第一条的立法目的按并列短语分项建模，不给目的排序或赋权。
制定依据和地方实际另列为背景。给定同一方案对各目的的影响，区分支持、冲突和证据不足。
这只是目的对照，不由此认定具体义务、效力或方案合法性。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.StatedAims

/- 《郴州市人民代表大会及其常务委员会制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd40176a75e7a892565
原文节选
第一条（节选）　为了规范地方立法活动，提高立法质量，维护社会主义法制的统一，发挥立法的引领和推动作用，根据《中华人民共和国地方各级人民代表大会和地方各级人民政府组织法》《中华人民共和国立法法》和《湖南省地方立法条例》的有关规定，结合本地实际，制定本条例。
并列立法目的与制定依据
-/
def check_a4f0c10d137c_1 : Rule :=
  ⟨"规范地方立法活动", "提高立法质量", ["维护社会主义法制的统一", "发挥立法的引领和推动作用"], (some "根据《中华人民共和国地方各级人民代表大会和地方各级人民政府组织法》《中华人民共和国立法法》和《湖南省地方立法条例》的有关规定"), (some "结合本地实际")⟩
theorem rule_a4f0c10d137c_1 (e : Evidence) :
    review check_a4f0c10d137c_1 e = .allSupported ↔ aligned check_a4f0c10d137c_1 e :=
  allSupported_iff check_a4f0c10d137c_1 e
example : tests check_a4f0c10d137c_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《郴州市农村村民住房建设管理条例》
https://flk.npc.gov.cn/detail?id=ff80808176f4df370176f96938740390
原文节选
第一条（节选）　为了规范农村村民住房建设和管理，切实保护耕地，改善农村人居环境，促进乡村振兴，依据有关法律、法规，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_52d8074c8eb8_1 : Rule :=
  ⟨"规范农村村民住房建设和管理", "切实保护耕地", ["改善农村人居环境", "促进乡村振兴"], (some "依据有关法律、法规"), (some "结合本市实际")⟩
theorem rule_52d8074c8eb8_1 (e : Evidence) :
    review check_52d8074c8eb8_1 e = .allSupported ↔ aligned check_52d8074c8eb8_1 e :=
  allSupported_iff check_52d8074c8eb8_1 e
example : tests check_52d8074c8eb8_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《郴州市历史文化名城名镇名村保护条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba681ce0d401685fe704171299
原文节选
第一条（节选）　为了加强历史文化名城、名镇、名村的保护与管理，传承优秀历史文化遗产，促进经济社会与文化协调发展，根据国务院《历史文化名城名镇名村保护条例》和其他有关法律、法规，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_4b5aa0d8d87f_1 : Rule :=
  ⟨"加强历史文化名城、名镇、名村的保护与管理", "传承优秀历史文化遗产", ["促进经济社会与文化协调发展"], (some "根据国务院《历史文化名城名镇名村保护条例》和其他有关法律、法规"), (some "结合本市实际")⟩
theorem rule_4b5aa0d8d87f_1 (e : Evidence) :
    review check_4b5aa0d8d87f_1 e = .allSupported ↔ aligned check_4b5aa0d8d87f_1 e :=
  allSupported_iff check_4b5aa0d8d87f_1 e
example : tests check_4b5aa0d8d87f_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《郴州市城区农贸市场管理条例》
https://flk.npc.gov.cn/detail?id=ff80808172b5f24f0172c083bccd05e0
原文节选
第一条（节选）　为了加强城区农贸市场管理，维护农贸市场秩序，提升农贸市场服务水平，保护公民、法人和其他组织的合法权益，依据有关法律、法规，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_c4557adc36ee_1 : Rule :=
  ⟨"加强城区农贸市场管理", "维护农贸市场秩序", ["提升农贸市场服务水平", "保护公民、法人和其他组织的合法权益"], (some "依据有关法律、法规"), (some "结合本市实际")⟩
theorem rule_c4557adc36ee_1 (e : Evidence) :
    review check_c4557adc36ee_1 e = .allSupported ↔ aligned check_c4557adc36ee_1 e :=
  allSupported_iff check_c4557adc36ee_1 e
example : tests check_c4557adc36ee_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《郴州市城市市容环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff808181a1cf04ce01a1edb0efae7c23
原文节选
第一条（节选）　为了加强城市市容环境卫生管理，创造干净、有序的城市环境，促进文明城市建设，依据《中华人民共和国生态环境法典》和有关法律、法规，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_0b8f22303edb_1 : Rule :=
  ⟨"加强城市市容环境卫生管理", "创造干净、有序的城市环境", ["促进文明城市建设"], (some "依据《中华人民共和国生态环境法典》和有关法律、法规"), (some "结合本市实际")⟩
theorem rule_0b8f22303edb_1 (e : Evidence) :
    review check_0b8f22303edb_1 e = .allSupported ↔ aligned check_0b8f22303edb_1 e :=
  allSupported_iff check_0b8f22303edb_1 e
example : tests check_0b8f22303edb_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《郴州市居家养老服务条例》
https://flk.npc.gov.cn/detail?id=ff808181857bca5e0185864da9391f9b
原文节选
第一条（节选）　为了满足居家老年人养老服务需求，促进和规范居家养老服务事业健康发展，根据《中华人民共和国老年人权益保障法》《湖南省实施〈中华人民共和国老年人权益保障法〉办法》等有关法律法规，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_422c45febc0c_1 : Rule :=
  ⟨"满足居家老年人养老服务需求", "促进和规范居家养老服务事业健康发展", [], (some "根据《中华人民共和国老年人权益保障法》《湖南省实施〈中华人民共和国老年人权益保障法〉办法》等有关法律法规"), (some "结合本市实际")⟩
theorem rule_422c45febc0c_1 (e : Evidence) :
    review check_422c45febc0c_1 e = .allSupported ↔ aligned check_422c45febc0c_1 e :=
  allSupported_iff check_422c45febc0c_1 e
example : tests check_422c45febc0c_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《郴州市房屋安全管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282b34006e2a
原文节选
第一条（节选）　为了加强房屋安全管理，确保房屋的居住安全和使用安全，保障公民、法人和其他组织的人身、财产安全，依据有关法律、法规，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_f75dcba1fc6f_1 : Rule :=
  ⟨"加强房屋安全管理", "确保房屋的居住安全和使用安全", ["保障公民、法人和其他组织的人身、财产安全"], (some "依据有关法律、法规"), (some "结合本市实际")⟩
theorem rule_f75dcba1fc6f_1 (e : Evidence) :
    review check_f75dcba1fc6f_1 e = .allSupported ↔ aligned check_f75dcba1fc6f_1 e :=
  allSupported_iff check_f75dcba1fc6f_1 e
example : tests check_f75dcba1fc6f_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《郴州市翠江保护若干规定》
https://flk.npc.gov.cn/detail?id=ff8081819b697249019b880b4b8c70d7
原文节选
第一条（节选）　为了加强翠江的保护，推动翠江综合治理，促进高质量发展，根据有关法律法规，结合本市实际，制定本规定。
并列立法目的与制定依据
-/
def check_9e0419f1ab68_1 : Rule :=
  ⟨"加强翠江的保护", "推动翠江综合治理", ["促进高质量发展"], (some "根据有关法律法规"), (some "结合本市实际")⟩
theorem rule_9e0419f1ab68_1 (e : Evidence) :
    review check_9e0419f1ab68_1 e = .allSupported ↔ aligned check_9e0419f1ab68_1 e :=
  allSupported_iff check_9e0419f1ab68_1 e
example : tests check_9e0419f1ab68_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《郴州市苏仙岭—万华岩风景名胜区保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612815363b55e8
原文节选
第一条（节选）　为了加强苏仙岭―万华岩风景名胜区的管理，有效保护和合理利用风景名胜资源，根据国务院《风景名胜区条例》《湖南省风景名胜区条例》和其他有关法律、法规，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_2e11101802d3_1 : Rule :=
  ⟨"加强苏仙岭―万华岩风景名胜区的管理", "有效保护和合理利用风景名胜资源", [], (some "根据国务院《风景名胜区条例》《湖南省风景名胜区条例》和其他有关法律、法规"), (some "结合本市实际")⟩
theorem rule_2e11101802d3_1 (e : Evidence) :
    review check_2e11101802d3_1 e = .allSupported ↔ aligned check_2e11101802d3_1 e :=
  allSupported_iff check_2e11101802d3_1 e
example : tests check_2e11101802d3_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

end LocalLaw.Supplement

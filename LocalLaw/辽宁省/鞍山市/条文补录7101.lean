import LocalLaw.StatedAims

/- 第一条的立法目的按并列短语分项建模，不给目的排序或赋权。
制定依据和地方实际另列为背景。给定同一方案对各目的的影响，区分支持、冲突和证据不足。
这只是目的对照，不由此认定具体义务、效力或方案合法性。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.StatedAims

/- 《鞍山市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760196b3fa230b590a
原文节选
第一条（节选）　为了规范市人民代表大会及其常务委员会立法活动，完善立法程序，提高立法质量，发挥立法的引领和推动作用，根据宪法和《中华人民共和国地方各级人民代表大会和地方各级人民政府组织法》、《中华人民共和国立法法》，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_f9df89fcc933_1 : Rule :=
  ⟨"规范市人民代表大会及其常务委员会立法活动", "完善立法程序", ["提高立法质量", "发挥立法的引领和推动作用"], (some "根据宪法和《中华人民共和国地方各级人民代表大会和地方各级人民政府组织法》、《中华人民共和国立法法》"), (some "结合本市实际")⟩
theorem rule_f9df89fcc933_1 (e : Evidence) :
    review check_f9df89fcc933_1 e = .allSupported ↔ aligned check_f9df89fcc933_1 e :=
  allSupported_iff check_f9df89fcc933_1 e
example : tests check_f9df89fcc933_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《鞍山市住房公积金管理条例》
https://flk.npc.gov.cn/detail?id=ff80818185c453880185c8cad0fa12b0
原文节选
第一条（节选）　为了加强对住房公积金的管理，维护住房公积金所有者的合法权益，提高城填居民的居住水平，依据国务院《住房公积金管理条例》，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_ed219cc9e0fa_1 : Rule :=
  ⟨"加强对住房公积金的管理", "维护住房公积金所有者的合法权益", ["提高城填居民的居住水平"], (some "依据国务院《住房公积金管理条例》"), (some "结合本市实际")⟩
theorem rule_ed219cc9e0fa_1 (e : Evidence) :
    review check_ed219cc9e0fa_1 e = .allSupported ↔ aligned check_ed219cc9e0fa_1 e :=
  allSupported_iff check_ed219cc9e0fa_1 e
example : tests check_ed219cc9e0fa_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《鞍山市古树名木保护条例》
https://flk.npc.gov.cn/detail?id=ff80808176d83e4a0176dff0c1b80c31
原文节选
第一条（节选）　为了加强我市古树名木和古树后续资源保护，促进生态文明建设，根据《中华人民共和国森林法》《城市绿化条例》等有关法律、法规，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_9f8125b16bc6_1 : Rule :=
  ⟨"加强我市古树名木和古树后续资源保护", "促进生态文明建设", [], (some "根据《中华人民共和国森林法》《城市绿化条例》等有关法律、法规"), (some "结合本市实际")⟩
theorem rule_9f8125b16bc6_1 (e : Evidence) :
    review check_9f8125b16bc6_1 e = .allSupported ↔ aligned check_9f8125b16bc6_1 e :=
  allSupported_iff check_9f8125b16bc6_1 e
example : tests check_9f8125b16bc6_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《鞍山市地方铁路管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24da9e018cf85926d21f71
原文节选
第一条（节选）　为了加强地方铁路管理，保障运输生产安全和畅通，保护人身安全和财产安全，促进地方经济发展，根据《中华人民共和国铁路法》、《铁路安全管理条例》、《辽宁省铁路安全管理条例》等有关法律、法规，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_cb0a7a86f671_1 : Rule :=
  ⟨"加强地方铁路管理", "保障运输生产安全和畅通", ["保护人身安全和财产安全", "促进地方经济发展"], (some "根据《中华人民共和国铁路法》、《铁路安全管理条例》、《辽宁省铁路安全管理条例》等有关法律、法规"), (some "结合本市实际")⟩
theorem rule_cb0a7a86f671_1 (e : Evidence) :
    review check_cb0a7a86f671_1 e = .allSupported ↔ aligned check_cb0a7a86f671_1 e :=
  allSupported_iff check_cb0a7a86f671_1 e
example : tests check_cb0a7a86f671_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《鞍山市城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff80818185c453880185c8c64af41285
原文节选
第一条（节选）　为加强城市市容和环境卫生管理，建设优美、整洁、文明的现代化城市，根据国务院《城市市容和环境卫生管理条例》和《辽宁省爱国卫生管理条例》，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_04c0d6be4552_1 : Rule :=
  ⟨"加强城市市容和环境卫生管理", "建设优美、整洁、文明的现代化城市", [], (some "根据国务院《城市市容和环境卫生管理条例》和《辽宁省爱国卫生管理条例》"), (some "结合本市实际")⟩
theorem rule_04c0d6be4552_1 (e : Evidence) :
    review check_04c0d6be4552_1 e = .allSupported ↔ aligned check_04c0d6be4552_1 e :=
  allSupported_iff check_04c0d6be4552_1 e
example : tests check_04c0d6be4552_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《鞍山市城市房产管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127fa61f03b2a
原文节选
第一条（节选）　为加强城市房产管理，维护房产市场秩序，保障房产权利人的合法权益，促进房产行业的健康发展，依据《中华人民共和国城市房地产管理法》及有关法律、法规规定，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_0b7d940cc60a_1 : Rule :=
  ⟨"加强城市房产管理", "维护房产市场秩序", ["保障房产权利人的合法权益", "促进房产行业的健康发展"], (some "依据《中华人民共和国城市房地产管理法》及有关法律、法规规定"), (some "结合本市实际")⟩
theorem rule_0b7d940cc60a_1 (e : Evidence) :
    review check_0b7d940cc60a_1 e = .allSupported ↔ aligned check_0b7d940cc60a_1 e :=
  allSupported_iff check_0b7d940cc60a_1 e
example : tests check_0b7d940cc60a_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《鞍山市城镇燃气管理条例》
https://flk.npc.gov.cn/detail?id=ff80818179b2ae250179caf1c98c11b0
原文节选
第一条（节选）　为了加强城镇燃气管理，保障公民生命、财产安全和公共安全，维护燃气市场秩序，促进燃气事业健康发展，根据国务院《城镇燃气管理条例》《辽宁省城镇燃气管理条例》等有关法律、法规，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_8474f0cee302_1 : Rule :=
  ⟨"加强城镇燃气管理", "保障公民生命、财产安全和公共安全", ["维护燃气市场秩序", "促进燃气事业健康发展"], (some "根据国务院《城镇燃气管理条例》《辽宁省城镇燃气管理条例》等有关法律、法规"), (some "结合本市实际")⟩
theorem rule_8474f0cee302_1 (e : Evidence) :
    review check_8474f0cee302_1 e = .allSupported ↔ aligned check_8474f0cee302_1 e :=
  allSupported_iff check_8474f0cee302_1 e
example : tests check_8474f0cee302_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《鞍山市大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff80818180e0a613018114312cf417a8
原文节选
第一条（节选）　为了持续改善我市大气环境质量，防治大气污染，保障公众健康，推进生态文明建设，促进经济社会可持续发展，根据《中华人民共和国大气污染防治法》《辽宁省大气污染防治条例》等有关法律、法规，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_61235a447140_1 : Rule :=
  ⟨"持续改善我市大气环境质量", "防治大气污染", ["保障公众健康", "推进生态文明建设", "促进经济社会可持续发展"], (some "根据《中华人民共和国大气污染防治法》《辽宁省大气污染防治条例》等有关法律、法规"), (some "结合本市实际")⟩
theorem rule_61235a447140_1 (e : Evidence) :
    review check_61235a447140_1 e = .allSupported ↔ aligned check_61235a447140_1 e :=
  allSupported_iff check_61235a447140_1 e
example : tests check_61235a447140_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《鞍山市工业遗产保护条例》
https://flk.npc.gov.cn/detail?id=ff80818179c0e42e0179c55214eb0488
原文节选
第一条（节选）　为了加强对工业遗产的保护和利用，传承和弘扬鞍山工业文化和鞍山工业文明，根据《中华人民共和国文物保护法》《中华人民共和国非物质文化遗产法》《中华人民共和国文物保护法实施条例》等法律、法规，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_217b2e9e0490_1 : Rule :=
  ⟨"加强对工业遗产的保护和利用", "传承和弘扬鞍山工业文化和鞍山工业文明", [], (some "根据《中华人民共和国文物保护法》《中华人民共和国非物质文化遗产法》《中华人民共和国文物保护法实施条例》等法律、法规"), (some "结合本市实际")⟩
theorem rule_217b2e9e0490_1 (e : Evidence) :
    review check_217b2e9e0490_1 e = .allSupported ↔ aligned check_217b2e9e0490_1 e :=
  allSupported_iff check_217b2e9e0490_1 e
example : tests check_217b2e9e0490_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《鞍山市志愿服务条例》
https://flk.npc.gov.cn/detail?id=ff8080817282cc930172980eed381208
原文节选
第一条（节选）　为了倡导奉献、友爱、互助、进步的志愿精神，规范和促进志愿服务工作健康有序开展，保障志愿服务组织、志愿者和志愿服务对象的合法权益，根据有关法律、法规规定，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_984b0df7da74_1 : Rule :=
  ⟨"倡导奉献、友爱、互助、进步的志愿精神", "规范和促进志愿服务工作健康有序开展", ["保障志愿服务组织、志愿者和志愿服务对象的合法权益"], (some "根据有关法律、法规规定"), (some "结合本市实际")⟩
theorem rule_984b0df7da74_1 (e : Evidence) :
    review check_984b0df7da74_1 e = .allSupported ↔ aligned check_984b0df7da74_1 e :=
  allSupported_iff check_984b0df7da74_1 e
example : tests check_984b0df7da74_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《鞍山市扬尘污染防治条例》
https://flk.npc.gov.cn/detail?id=ff808181a0bc9b0a01a0c2bb0fbc1759
原文节选
第一条（节选）　为了防治扬尘污染，保护和改善大气环境，保障公众健康，推进生态文明建设，促进经济社会可持续发展，根据《中华人民共和国生态环境法典》等法律、法规，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_d40a66d9fc36_1 : Rule :=
  ⟨"防治扬尘污染", "保护和改善大气环境", ["保障公众健康", "推进生态文明建设", "促进经济社会可持续发展"], (some "根据《中华人民共和国生态环境法典》等法律、法规"), (some "结合本市实际")⟩
theorem rule_d40a66d9fc36_1 (e : Evidence) :
    review check_d40a66d9fc36_1 e = .allSupported ↔ aligned check_d40a66d9fc36_1 e :=
  allSupported_iff check_d40a66d9fc36_1 e
example : tests check_d40a66d9fc36_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《鞍山市技术市场促进条例》
https://flk.npc.gov.cn/detail?id=ff80818185c453880185c8cce00512d2
原文节选
第一条（节选）　为了鼓励技术创新，促进技术交易，保障技术交易当事人的合法权益，推动技术进步和经济发展，依据《中华人民共和国科学技术进步法》《中华人民共和国促进科技成果转化法》《辽宁省技术市场管理条例》等法律、法规，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_2b88db53c693_1 : Rule :=
  ⟨"鼓励技术创新", "促进技术交易", ["保障技术交易当事人的合法权益", "推动技术进步和经济发展"], (some "依据《中华人民共和国科学技术进步法》《中华人民共和国促进科技成果转化法》《辽宁省技术市场管理条例》等法律、法规"), (some "结合本市实际")⟩
theorem rule_2b88db53c693_1 (e : Evidence) :
    review check_2b88db53c693_1 e = .allSupported ↔ aligned check_2b88db53c693_1 e :=
  allSupported_iff check_2b88db53c693_1 e
example : tests check_2b88db53c693_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《鞍山市政务服务便民热线条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697220019bab0bdc350fe8
原文节选
第一条（节选）　为了加强政务服务便民热线（以下简称热线）的管理，规范诉求办理活动，推进依法行政，优化营商环境，提高政务服务水平，根据有关法律、法规，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_91d11344c4e4_1 : Rule :=
  ⟨"加强政务服务便民热线（以下简称热线）的管理", "规范诉求办理活动", ["推进依法行政", "优化营商环境", "提高政务服务水平"], (some "根据有关法律、法规"), (some "结合本市实际")⟩
theorem rule_91d11344c4e4_1 (e : Evidence) :
    review check_91d11344c4e4_1 e = .allSupported ↔ aligned check_91d11344c4e4_1 e :=
  allSupported_iff check_91d11344c4e4_1 e
example : tests check_91d11344c4e4_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《鞍山市气象灾害防御条例》
https://flk.npc.gov.cn/detail?id=ff80818194a5cf290194ed7da0532dc7
原文节选
第一条（节选）　为了加强气象灾害防御，保障人民生命财产安全，促进社会经济发展，根据《中华人民共和国气象法》、国务院《气象灾害防御条例》、《辽宁省气象灾害防御条例》等有关法律、法规，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_7edc535ebdf6_1 : Rule :=
  ⟨"加强气象灾害防御", "保障人民生命财产安全", ["促进社会经济发展"], (some "根据《中华人民共和国气象法》、国务院《气象灾害防御条例》、《辽宁省气象灾害防御条例》等有关法律、法规"), (some "结合本市实际")⟩
theorem rule_7edc535ebdf6_1 (e : Evidence) :
    review check_7edc535ebdf6_1 e = .allSupported ↔ aligned check_7edc535ebdf6_1 e :=
  allSupported_iff check_7edc535ebdf6_1 e
example : tests check_7edc535ebdf6_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《鞍山市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff80818185c453880185c8bb4d9c1212
原文节选
第一条（节选）　为了规范物业管理活动，维护业主和物业服务企业的合法权益，构建物业管理与基层治理共建共治共享的基层社会治理体系，营造良好的宜居环境，根据《中华人民共和国民法典》、国务院《物业管理条例》和《辽宁省物业管理条例》等法律、法规，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_88c5a80c8c16_1 : Rule :=
  ⟨"规范物业管理活动", "维护业主和物业服务企业的合法权益", ["构建物业管理与基层治理共建共治共享的基层社会治理体系", "营造良好的宜居环境"], (some "根据《中华人民共和国民法典》、国务院《物业管理条例》和《辽宁省物业管理条例》等法律、法规"), (some "结合本市实际")⟩
theorem rule_88c5a80c8c16_1 (e : Evidence) :
    review check_88c5a80c8c16_1 e = .allSupported ↔ aligned check_88c5a80c8c16_1 e :=
  allSupported_iff check_88c5a80c8c16_1 e
example : tests check_88c5a80c8c16_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《鞍山市生活垃圾分类管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a0c2bc858f20b1
原文节选
第一条（节选）　为了加强生活垃圾分类管理，改善城乡环境，促进生态文明建设和经济社会可持续发展，根据《中华人民共和国生态环境法典》等有关法律、法规，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_6b4fdfd03549_1 : Rule :=
  ⟨"加强生活垃圾分类管理", "改善城乡环境", ["促进生态文明建设和经济社会可持续发展"], (some "根据《中华人民共和国生态环境法典》等有关法律、法规"), (some "结合本市实际")⟩
theorem rule_6b4fdfd03549_1 (e : Evidence) :
    review check_6b4fdfd03549_1 e = .allSupported ↔ aligned check_6b4fdfd03549_1 e :=
  allSupported_iff check_6b4fdfd03549_1 e
example : tests check_6b4fdfd03549_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《鞍山市矿产资源保护条例》
https://flk.npc.gov.cn/detail?id=ff80818182f7fdc40182fd5686a80e62
原文节选
第一条（节选）　为了加强矿产资源的统一管理，合理勘查、开发利用和保护矿产资源，根据《中华人民共和国矿产资源法》和《辽宁省矿产资源管理条例》等有关法律、法规，结合我市实际，制定本条例。
并列立法目的与制定依据
-/
def check_4e0bb8463de4_1 : Rule :=
  ⟨"加强矿产资源的统一管理", "合理勘查、开发利用和保护矿产资源", [], (some "根据《中华人民共和国矿产资源法》和《辽宁省矿产资源管理条例》等有关法律、法规"), (some "结合我市实际")⟩
theorem rule_4e0bb8463de4_1 (e : Evidence) :
    review check_4e0bb8463de4_1 e = .allSupported ↔ aligned check_4e0bb8463de4_1 e :=
  allSupported_iff check_4e0bb8463de4_1 e
example : tests check_4e0bb8463de4_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《鞍山市矿山地质环境治理恢复条例》
https://flk.npc.gov.cn/detail?id=ff80808171ba0ccc0171e912a73a1750
原文节选
第一条（节选）　为了保护和改善矿山生态环境，促进和规范本市以矿山绿色植被恢复为主的矿山地质环境治理恢复，促进矿业经济可持续发展，根据《中华人民共和国矿产资源法》《土地复垦条例》《辽宁省地质环境保护条例》《辽宁省矿山综合治理条例》等有关法律、法规，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_cab53316512f_1 : Rule :=
  ⟨"保护和改善矿山生态环境", "促进和规范本市以矿山绿色植被恢复为主的矿山地质环境治理恢复", ["促进矿业经济可持续发展"], (some "根据《中华人民共和国矿产资源法》《土地复垦条例》《辽宁省地质环境保护条例》《辽宁省矿山综合治理条例》等有关法律、法规"), (some "结合本市实际")⟩
theorem rule_cab53316512f_1 (e : Evidence) :
    review check_cab53316512f_1 e = .allSupported ↔ aligned check_cab53316512f_1 e :=
  allSupported_iff check_cab53316512f_1 e
example : tests check_cab53316512f_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《鞍山市矿山扬尘污染防治规定》
https://flk.npc.gov.cn/detail?id=ff8081819150415e0191a765ff230c45
原文节选
第一条（节选）　为了防治矿山扬尘污染，保护和改善大气环境，根据有关法律、法规，结合本市实际，制定本规定。
并列立法目的与制定依据
-/
def check_4ef32c379922_1 : Rule :=
  ⟨"防治矿山扬尘污染", "保护和改善大气环境", [], (some "根据有关法律、法规"), (some "结合本市实际")⟩
theorem rule_4ef32c379922_1 (e : Evidence) :
    review check_4ef32c379922_1 e = .allSupported ↔ aligned check_4ef32c379922_1 e :=
  allSupported_iff check_4ef32c379922_1 e
example : tests check_4ef32c379922_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《鞍山市科学技术进步条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127fb73e73c5e
原文节选
第一条（节选）　为了促进科学技术进步，发挥科学技术第一生产力的作用，促进科学技术成果向现实生产力转化，推动经济建设和社会发展，实施科教兴市战略，建设创新型城市，根据《中华人民共和国科学技术进步法》和有关法律、法规，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_fa3276c16b72_1 : Rule :=
  ⟨"促进科学技术进步", "发挥科学技术第一生产力的作用", ["促进科学技术成果向现实生产力转化", "推动经济建设和社会发展", "实施科教兴市战略", "建设创新型城市"], (some "根据《中华人民共和国科学技术进步法》和有关法律、法规"), (some "结合本市实际")⟩
theorem rule_fa3276c16b72_1 (e : Evidence) :
    review check_fa3276c16b72_1 e = .allSupported ↔ aligned check_fa3276c16b72_1 e :=
  allSupported_iff check_fa3276c16b72_1 e
example : tests check_fa3276c16b72_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《鞍山市节约能源条例》
https://flk.npc.gov.cn/detail?id=ff80818185c455590185c8c9e79a22de
原文节选
第一条（节选）　为推进全社会节约能源，提高能源利用效率，保护环境，实施可持续发展战略，满足人民生活需要，根据《中华人民共和国节约能源法》和其他相关法律、法规，结合本市实际情况，制定本条例。
并列立法目的与制定依据
-/
def check_8849bf7d82dd_1 : Rule :=
  ⟨"推进全社会节约能源", "提高能源利用效率", ["保护环境", "实施可持续发展战略", "满足人民生活需要"], (some "根据《中华人民共和国节约能源法》和其他相关法律、法规"), (some "结合本市实际情况")⟩
theorem rule_8849bf7d82dd_1 (e : Evidence) :
    review check_8849bf7d82dd_1 e = .allSupported ↔ aligned check_8849bf7d82dd_1 e :=
  allSupported_iff check_8849bf7d82dd_1 e
example : tests check_8849bf7d82dd_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《鞍山玉佛山风景名胜区条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f6797b36d5
原文节选
第一条（节选）　为了加强对玉佛山风景名胜区的管理，有效保护和合理利用风景名胜资源，根据国务院《风景名胜区条例》和相关法律法规，结合我市实际，制定本条例。
并列立法目的与制定依据
-/
def check_f9b6e26766b2_1 : Rule :=
  ⟨"加强对玉佛山风景名胜区的管理", "有效保护和合理利用风景名胜资源", [], (some "根据国务院《风景名胜区条例》和相关法律法规"), (some "结合我市实际")⟩
theorem rule_f9b6e26766b2_1 (e : Evidence) :
    review check_f9b6e26766b2_1 e = .allSupported ↔ aligned check_f9b6e26766b2_1 e :=
  allSupported_iff check_f9b6e26766b2_1 e
example : tests check_f9b6e26766b2_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

end LocalLaw.Supplement

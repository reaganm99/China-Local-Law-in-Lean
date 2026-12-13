import LocalLaw.StatedAims

/- 第一条的立法目的按并列短语分项建模，不给目的排序或赋权。
制定依据和地方实际另列为背景。给定同一方案对各目的的影响，区分支持、冲突和证据不足。
这只是目的对照，不由此认定具体义务、效力或方案合法性。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.StatedAims

/- 《中国（安徽）自由贸易试验区条例》
https://flk.npc.gov.cn/detail?id=ff8081818073c77c018074231b560a87
原文节选
第一条（节选）　为了推进和保障中国（安徽）自由贸易试验区高标准高质量建设，加快打造具有重要影响力的改革开放新高地，根据有关法律、行政法规和《中国（安徽）自由贸易试验区总体方案》，结合本省实际，制定本条例。
并列立法目的与制定依据
-/
def check_9698b9dfea35_1 : Rule :=
  ⟨"推进和保障中国（安徽）自由贸易试验区高标准高质量建设", "加快打造具有重要影响力的改革开放新高地", [], (some "根据有关法律、行政法规和《中国（安徽）自由贸易试验区总体方案》"), (some "结合本省实际")⟩
theorem rule_9698b9dfea35_1 (e : Evidence) :
    review check_9698b9dfea35_1 e = .allSupported ↔ aligned check_9698b9dfea35_1 e :=
  allSupported_iff check_9698b9dfea35_1 e
example : tests check_9698b9dfea35_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《九华山风景名胜区管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ec0117d746a74
原文节选
第一条（节选）　为了加强对九华山风景名胜区的管理，保护、利用和开发以佛教文化和自然景观为特色的风景名胜资源，根据有关法律、行政法规，结合实际，制定本条例。
并列立法目的与制定依据
-/
def check_e398a73395eb_1 : Rule :=
  ⟨"加强对九华山风景名胜区的管理", "保护、利用和开发以佛教文化和自然景观为特色的风景名胜资源", [], (some "根据有关法律、行政法规"), (some "结合实际")⟩
theorem rule_e398a73395eb_1 (e : Evidence) :
    review check_e398a73395eb_1 e = .allSupported ↔ aligned check_e398a73395eb_1 e :=
  allSupported_iff check_e398a73395eb_1 e
example : tests check_e398a73395eb_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《安徽创新型省份建设促进条例》
https://flk.npc.gov.cn/detail?id=ff8081817a9a3557017aa27bec2d25a9
原文节选
第一条（节选）　为了全面塑造发展新优势，坚持创新在现代化建设全局中的核心地位，发挥科技自立自强的战略支撑作用，推进创新型省份建设，根据有关法律、行政法规，结合本省实际，制定本条例。
并列立法目的与制定依据
-/
def check_409956503a72_1 : Rule :=
  ⟨"全面塑造发展新优势", "坚持创新在现代化建设全局中的核心地位", ["发挥科技自立自强的战略支撑作用", "推进创新型省份建设"], (some "根据有关法律、行政法规"), (some "结合本省实际")⟩
theorem rule_409956503a72_1 (e : Evidence) :
    review check_409956503a72_1 e = .allSupported ↔ aligned check_409956503a72_1 e :=
  allSupported_iff check_409956503a72_1 e
example : tests check_409956503a72_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《安徽省人力资源市场条例》
https://flk.npc.gov.cn/detail?id=ff8081817e5817ac017e6ff705157c09
原文节选
第一条（节选）　为了规范人力资源市场活动，培育、发展人力资源市场，推动人力资源合理流动和优化配置，促进就业创业，根据《中华人民共和国就业促进法》、国务院《人力资源市场暂行条例》和有关法律、行政法规，结合本省实际，制定本条例。
并列立法目的与制定依据
-/
def check_9979e6132a52_1 : Rule :=
  ⟨"规范人力资源市场活动", "培育、发展人力资源市场", ["推动人力资源合理流动和优化配置", "促进就业创业"], (some "根据《中华人民共和国就业促进法》、国务院《人力资源市场暂行条例》和有关法律、行政法规"), (some "结合本省实际")⟩
theorem rule_9979e6132a52_1 (e : Evidence) :
    review check_9979e6132a52_1 e = .allSupported ↔ aligned check_9979e6132a52_1 e :=
  allSupported_iff check_9979e6132a52_1 e
example : tests check_9979e6132a52_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《安徽省人民代表大会常务委员会专题询问办法》
https://flk.npc.gov.cn/detail?id=ff80818194a5cf290194da35255c4921
原文节选
第一条（节选）　为了保障省人民代表大会常务委员会依法行使监督职权，规范对省人民政府、省监察委员会、省高级人民法院和省人民检察院的专题询问工作，促进依法行政、依法监察、公正司法，根据《中华人民共和国各级人民代表大会常务委员会监督法》和有关法律，结合本省实际，制定本办法。
并列立法目的与制定依据
-/
def check_02df75c25954_1 : Rule :=
  ⟨"保障省人民代表大会常务委员会依法行使监督职权", "规范对省人民政府、省监察委员会、省高级人民法院和省人民检察院的专题询问工作", ["促进依法行政、依法监察、公正司法"], (some "根据《中华人民共和国各级人民代表大会常务委员会监督法》和有关法律"), (some "结合本省实际")⟩
theorem rule_02df75c25954_1 (e : Evidence) :
    review check_02df75c25954_1 e = .allSupported ↔ aligned check_02df75c25954_1 e :=
  allSupported_iff check_02df75c25954_1 e
example : tests check_02df75c25954_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《安徽省人民代表大会常务委员会立法征求意见工作规定》
https://flk.npc.gov.cn/detail?id=ff808181813cac0801814c308c5451c0
原文节选
第一条（节选）　为了深入贯彻习近平法治思想，全面落实习近平总书记关于发展全过程人民民主的重大理念，推进科学立法、民主立法、依法立法，健全立法征求意见机制，提高立法质量和效率，根据《中华人民共和国立法法》和有关法律，结合本省立法实际，制定本规定。
并列立法目的与制定依据
-/
def check_b4219dd11694_1 : Rule :=
  ⟨"深入贯彻习近平法治思想", "全面落实习近平总书记关于发展全过程人民民主的重大理念", ["推进科学立法、民主立法、依法立法", "健全立法征求意见机制", "提高立法质量和效率"], (some "根据《中华人民共和国立法法》和有关法律"), (some "结合本省立法实际")⟩
theorem rule_b4219dd11694_1 (e : Evidence) :
    review check_b4219dd11694_1 e = .allSupported ↔ aligned check_b4219dd11694_1 e :=
  allSupported_iff check_b4219dd11694_1 e
example : tests check_b4219dd11694_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《安徽省人民代表大会常务委员会组成人员守则》
https://flk.npc.gov.cn/detail?id=ff80818188d322d50188dce578ea3239
原文节选
第一条（节选）　为了坚持和完善人民代表大会制度，加强省人民代表大会常务委员会自身建设，保证常务委员会组成人员依法履行职责，根据宪法、法律的有关规定，结合实际，制定本守则。
并列立法目的与制定依据
-/
def check_31e115af7719_1 : Rule :=
  ⟨"坚持和完善人民代表大会制度", "加强省人民代表大会常务委员会自身建设", ["保证常务委员会组成人员依法履行职责"], (some "根据宪法、法律的有关规定"), (some "结合实际")⟩
theorem rule_31e115af7719_1 (e : Evidence) :
    review check_31e115af7719_1 e = .allSupported ↔ aligned check_31e115af7719_1 e :=
  allSupported_iff check_31e115af7719_1 e
example : tests check_31e115af7719_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《安徽省人民代表大会常务委员会议事规则》
https://flk.npc.gov.cn/detail?id=ff808181971b83ab01975214eb6b3a11
原文节选
第一条（节选）　为了规范省人民代表大会常务委员会（以下简称常务委员会）的议事程序，保证其依法行使职权，根据《中华人民共和国地方各级人民代表大会和地方各级人民政府组织法》《中华人民共和国各级人民代表大会常务委员会监督法》和有关法律规定，结合本省实际，制定本规则。
并列立法目的与制定依据
-/
def check_2ae63ddb6c9a_1 : Rule :=
  ⟨"规范省人民代表大会常务委员会（以下简称常务委员会）的议事程序", "保证其依法行使职权", [], (some "根据《中华人民共和国地方各级人民代表大会和地方各级人民政府组织法》《中华人民共和国各级人民代表大会常务委员会监督法》和有关法律规定"), (some "结合本省实际")⟩
theorem rule_2ae63ddb6c9a_1 (e : Evidence) :
    review check_2ae63ddb6c9a_1 e = .allSupported ↔ aligned check_2ae63ddb6c9a_1 e :=
  allSupported_iff check_2ae63ddb6c9a_1 e
example : tests check_2ae63ddb6c9a_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《安徽省人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=ff8081819c46fdc3019c4a2bb8cb0959
原文节选
第一条（节选）　为了保障省人民代表大会依法行使职权，坚持好、完善好、运行好人民代表大会制度，根据《中华人民共和国地方各级人民代表大会和地方各级人民政府组织法》和有关法律，结合省人民代表大会的实际，制定本规则。
并列立法目的与制定依据
-/
def check_718df954bca4_1 : Rule :=
  ⟨"保障省人民代表大会依法行使职权", "坚持好、完善好、运行好人民代表大会制度", [], (some "根据《中华人民共和国地方各级人民代表大会和地方各级人民政府组织法》和有关法律"), (some "结合省人民代表大会的实际")⟩
theorem rule_718df954bca4_1 (e : Evidence) :
    review check_718df954bca4_1 e = .allSupported ↔ aligned check_718df954bca4_1 e :=
  allSupported_iff check_718df954bca4_1 e
example : tests check_718df954bca4_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《安徽省价格监督检查条例》
https://flk.npc.gov.cn/detail?id=ff80818187c29b140187efef432c0670
原文节选
第一条（节选）　为了规范价格行为、强化市场监督管理，维护公平竞争的市场秩序，保护自然人、法人和其他组织的合法权益，根据《中华人民共和国价格法》和有关法律、行政法规，结合本省实际，制定本条例。
并列立法目的与制定依据
-/
def check_5ab207dc2548_1 : Rule :=
  ⟨"规范价格行为、强化市场监督管理", "维护公平竞争的市场秩序", ["保护自然人、法人和其他组织的合法权益"], (some "根据《中华人民共和国价格法》和有关法律、行政法规"), (some "结合本省实际")⟩
theorem rule_5ab207dc2548_1 (e : Evidence) :
    review check_5ab207dc2548_1 e = .allSupported ↔ aligned check_5ab207dc2548_1 e :=
  allSupported_iff check_5ab207dc2548_1 e
example : tests check_5ab207dc2548_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《安徽省企业和企业经营管理者权益保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127cd58140d75
原文节选
第一条（节选）　为了保护企业和企业经营管理者的合法权益，改善企业的经营环境，促进经济发展和社会进步，根据有关法律、法规，结合本省实际，制定本条例。
并列立法目的与制定依据
-/
def check_7a3bfb0c86f2_1 : Rule :=
  ⟨"保护企业和企业经营管理者的合法权益", "改善企业的经营环境", ["促进经济发展和社会进步"], (some "根据有关法律、法规"), (some "结合本省实际")⟩
theorem rule_7a3bfb0c86f2_1 (e : Evidence) :
    review check_7a3bfb0c86f2_1 e = .allSupported ↔ aligned check_7a3bfb0c86f2_1 e :=
  allSupported_iff check_7a3bfb0c86f2_1 e
example : tests check_7a3bfb0c86f2_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《安徽省企业民主管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127df31ed1e0b
原文节选
第一条（节选）　为了推进企业民主管理，保障职工民主权利，维护职工合法权益，构建和谐劳动关系，促进企业科学发展，根据有关法律、行政法规的规定，结合本省实际，制定本条例。
并列立法目的与制定依据
-/
def check_a57eea822575_1 : Rule :=
  ⟨"推进企业民主管理", "保障职工民主权利", ["维护职工合法权益", "构建和谐劳动关系", "促进企业科学发展"], (some "根据有关法律、行政法规的规定"), (some "结合本省实际")⟩
theorem rule_a57eea822575_1 (e : Evidence) :
    review check_a57eea822575_1 e = .allSupported ↔ aligned check_a57eea822575_1 e :=
  allSupported_iff check_a57eea822575_1 e
example : tests check_a57eea822575_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《安徽省企业负担监督管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612841222200a8
原文节选
第一条（节选）　为了加强对企业负担的监督管理，优化企业的生产经营环境，维护企业的合法权益，促进经济发展，根据有关法律、行政法规，结合本省实际，制定本条例。
并列立法目的与制定依据
-/
def check_638c84fa5d80_1 : Rule :=
  ⟨"加强对企业负担的监督管理", "优化企业的生产经营环境", ["维护企业的合法权益", "促进经济发展"], (some "根据有关法律、行政法规"), (some "结合本省实际")⟩
theorem rule_638c84fa5d80_1 (e : Evidence) :
    review check_638c84fa5d80_1 e = .allSupported ↔ aligned check_638c84fa5d80_1 e :=
  allSupported_iff check_638c84fa5d80_1 e
example : tests check_638c84fa5d80_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《安徽省优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601941afee0d77653
原文节选
第一条（节选）　为了持续优化营商环境，维护市场主体合法权益，激发市场主体活力和发展内生动力，提高投资吸引力和发展竞争力，提升新质生产力水平，推动高质量发展，根据国务院《优化营商环境条例》和有关法律、行政法规，结合本省实际，制定本条例。
并列立法目的与制定依据
-/
def check_7582db11e014_1 : Rule :=
  ⟨"持续优化营商环境", "维护市场主体合法权益", ["激发市场主体活力和发展内生动力", "提高投资吸引力和发展竞争力", "提升新质生产力水平", "推动高质量发展"], (some "根据国务院《优化营商环境条例》和有关法律、行政法规"), (some "结合本省实际")⟩
theorem rule_7582db11e014_1 (e : Evidence) :
    review check_7582db11e014_1 e = .allSupported ↔ aligned check_7582db11e014_1 e :=
  allSupported_iff check_7582db11e014_1 e
example : tests check_7582db11e014_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《安徽省传统村落保护传承利用条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01966169c98d1985
原文节选
第一条（节选）　为了加强传统村落保护传承利用，推动优秀传统文化创造性转化、创新性发展，建设彰显徽风皖韵的宜居宜业和美乡村，根据有关法律、行政法规，结合本省实际，制定本条例。
并列立法目的与制定依据
-/
def check_83b51928d353_1 : Rule :=
  ⟨"加强传统村落保护传承利用", "推动优秀传统文化创造性转化、创新性发展", ["建设彰显徽风皖韵的宜居宜业和美乡村"], (some "根据有关法律、行政法规"), (some "结合本省实际")⟩
theorem rule_83b51928d353_1 (e : Evidence) :
    review check_83b51928d353_1 e = .allSupported ↔ aligned check_83b51928d353_1 e :=
  allSupported_iff check_83b51928d353_1 e
example : tests check_83b51928d353_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《安徽省促进散装水泥发展和应用条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c382dd0461
原文节选
第一条（节选）　为了促进散装水泥的发展和应用，节约资源和能源，保护和改善生态环境，根据《中华人民共和国循环经济促进法》等有关法律、行政法规，结合本省实际，制定本条例。
并列立法目的与制定依据
-/
def check_ac211aa3058c_1 : Rule :=
  ⟨"促进散装水泥的发展和应用", "节约资源和能源", ["保护和改善生态环境"], (some "根据《中华人民共和国循环经济促进法》等有关法律、行政法规"), (some "结合本省实际")⟩
theorem rule_ac211aa3058c_1 (e : Evidence) :
    review check_ac211aa3058c_1 e = .allSupported ↔ aligned check_ac211aa3058c_1 e :=
  allSupported_iff check_ac211aa3058c_1 e
example : tests check_ac211aa3058c_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《安徽省促进科技成果转化条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb65c68cfd0166f0bc7ab7124d
原文节选
第一条（节选）　为了实施创新驱动发展战略，促进科技成果转化，规范科技成果转化活动，推动经济建设和社会发展，根据《中华人民共和国促进科技成果转化法》和有关法律、行政法规，结合本省实际，制定本条例。
并列立法目的与制定依据
-/
def check_b856d81d772a_1 : Rule :=
  ⟨"实施创新驱动发展战略", "促进科技成果转化", ["规范科技成果转化活动", "推动经济建设和社会发展"], (some "根据《中华人民共和国促进科技成果转化法》和有关法律、行政法规"), (some "结合本省实际")⟩
theorem rule_b856d81d772a_1 (e : Evidence) :
    review check_b856d81d772a_1 e = .allSupported ↔ aligned check_b856d81d772a_1 e :=
  allSupported_iff check_b856d81d772a_1 e
example : tests check_b856d81d772a_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《安徽省促进茶产业发展条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b3aa019ecf4579ca10f1
原文节选
第一条（节选）　为了促进茶产业高质量发展，增强茶产业竞争力和可持续发展能力，推动乡村富民产业升级，根据有关法律、行政法规，结合本省实际，制定本条例。
并列立法目的与制定依据
-/
def check_0bfba7b0e29b_1 : Rule :=
  ⟨"促进茶产业高质量发展", "增强茶产业竞争力和可持续发展能力", ["推动乡村富民产业升级"], (some "根据有关法律、行政法规"), (some "结合本省实际")⟩
theorem rule_0bfba7b0e29b_1 (e : Evidence) :
    review check_0bfba7b0e29b_1 e = .allSupported ↔ aligned check_0bfba7b0e29b_1 e :=
  allSupported_iff check_0bfba7b0e29b_1 e
example : tests check_0bfba7b0e29b_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《安徽省保护公民举报条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127ce03450e06
原文节选
第一条（节选）　为加强廉政建设，切实保障公民依法行使举报国家机关和国家工作人员违纪、违法和犯罪行为的权利，根据《中华人民共和国宪法》、《中华人民共和国刑法》和其他法律的有关规定，结合本省实际，制定本条例。
并列立法目的与制定依据
-/
def check_16e73e429b23_1 : Rule :=
  ⟨"加强廉政建设", "切实保障公民依法行使举报国家机关和国家工作人员违纪、违法和犯罪行为的权利", [], (some "根据《中华人民共和国宪法》、《中华人民共和国刑法》和其他法律的有关规定"), (some "结合本省实际")⟩
theorem rule_16e73e429b23_1 (e : Evidence) :
    review check_16e73e429b23_1 e = .allSupported ↔ aligned check_16e73e429b23_1 e :=
  allSupported_iff check_16e73e429b23_1 e
example : tests check_16e73e429b23_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《安徽省信息化促进条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127cf473f0f2b
原文节选
第一条（节选）　为了加快信息化发展，促进信息化与各产业、各领域的深度融合，根据有关法律、行政法规，结合本省实际，制定本条例。
并列立法目的与制定依据
-/
def check_37bd207a107a_1 : Rule :=
  ⟨"加快信息化发展", "促进信息化与各产业、各领域的深度融合", [], (some "根据有关法律、行政法规"), (some "结合本省实际")⟩
theorem rule_37bd207a107a_1 (e : Evidence) :
    review check_37bd207a107a_1 e = .allSupported ↔ aligned check_37bd207a107a_1 e :=
  allSupported_iff check_37bd207a107a_1 e
example : tests check_37bd207a107a_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《安徽省公共文化服务保障条例》
https://flk.npc.gov.cn/detail?id=ff808081736ba7420174438b12f501e8
原文节选
第一条（节选）　为了加强公共文化服务体系建设，丰富人民群众精神文化生活，弘扬社会主义核心价值观，发展中国特色社会主义文化，增强文化自信，提高全社会文明素质，根据《中华人民共和国公共文化服务保障法》和有关法律、行政法规，结合本省实际，制定本条例。
并列立法目的与制定依据
-/
def check_295adec6670b_1 : Rule :=
  ⟨"加强公共文化服务体系建设", "丰富人民群众精神文化生活", ["弘扬社会主义核心价值观", "发展中国特色社会主义文化", "增强文化自信", "提高全社会文明素质"], (some "根据《中华人民共和国公共文化服务保障法》和有关法律、行政法规"), (some "结合本省实际")⟩
theorem rule_295adec6670b_1 (e : Evidence) :
    review check_295adec6670b_1 e = .allSupported ↔ aligned check_295adec6670b_1 e :=
  allSupported_iff check_295adec6670b_1 e
example : tests check_295adec6670b_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《安徽省公路安全保护条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb64fa831301651226c0260037
原文节选
第一条（节选）　为了加强公路安全保护，保障公路完好、安全和畅通，根据《中华人民共和国公路法》、国务院《公路安全保护条例》和其他有关法律、行政法规，结合本省实际，制定本条例。
并列立法目的与制定依据
-/
def check_1546c9175fe3_1 : Rule :=
  ⟨"加强公路安全保护", "保障公路完好、安全和畅通", [], (some "根据《中华人民共和国公路法》、国务院《公路安全保护条例》和其他有关法律、行政法规"), (some "结合本省实际")⟩
theorem rule_1546c9175fe3_1 (e : Evidence) :
    review check_1546c9175fe3_1 e = .allSupported ↔ aligned check_1546c9175fe3_1 e :=
  allSupported_iff check_1546c9175fe3_1 e
example : tests check_1546c9175fe3_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《安徽省养老服务条例》
https://flk.npc.gov.cn/detail?id=ff808181842c261c01843da824212ea5
原文节选
第一条（节选）　为了贯彻积极老龄观、健康老龄化理念，健全养老服务体系，规范养老服务工作，保障老年人合法权益，促进养老服务健康发展，根据《中华人民共和国老年人权益保障法》和有关法律、行政法规，结合本省实际，制定本条例。
并列立法目的与制定依据
-/
def check_11ce53b2c413_1 : Rule :=
  ⟨"贯彻积极老龄观、健康老龄化理念", "健全养老服务体系", ["规范养老服务工作", "保障老年人合法权益", "促进养老服务健康发展"], (some "根据《中华人民共和国老年人权益保障法》和有关法律、行政法规"), (some "结合本省实际")⟩
theorem rule_11ce53b2c413_1 (e : Evidence) :
    review check_11ce53b2c413_1 e = .allSupported ↔ aligned check_11ce53b2c413_1 e :=
  allSupported_iff check_11ce53b2c413_1 e
example : tests check_11ce53b2c413_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《安徽省农业机械化促进条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612841b7790137
原文节选
第一条（节选）　为了促进农业机械化，提高农业综合生产能力，建设现代农业，根据《中华人民共和国农业机械化促进法》、《中华人民共和国道路交通安全法》等有关法律、行政法规，结合本省实际，制定本条例。
并列立法目的与制定依据
-/
def check_ad99656251ee_1 : Rule :=
  ⟨"促进农业机械化", "提高农业综合生产能力", ["建设现代农业"], (some "根据《中华人民共和国农业机械化促进法》、《中华人民共和国道路交通安全法》等有关法律、行政法规"), (some "结合本省实际")⟩
theorem rule_ad99656251ee_1 (e : Evidence) :
    review check_ad99656251ee_1 e = .allSupported ↔ aligned check_ad99656251ee_1 e :=
  allSupported_iff check_ad99656251ee_1 e
example : tests check_ad99656251ee_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《安徽省农业生态环境保护条例》
https://flk.npc.gov.cn/detail?id=ff8080816ecb2302016ececb3b0308ca
原文节选
第一条（节选）　为了合理开发利用农业资源，保护和改善农业生态环境，提高农产品的产量、质量和安全性，保障人体健康，促进农业可持续发展，根据《中华人民共和国农业法》、《中华人民共和国环境保护法》等法律、行政法规，结合本省实际，制定本条例。
并列立法目的与制定依据
-/
def check_41386f0ad75b_1 : Rule :=
  ⟨"合理开发利用农业资源", "保护和改善农业生态环境", ["提高农产品的产量、质量和安全性", "保障人体健康", "促进农业可持续发展"], (some "根据《中华人民共和国农业法》、《中华人民共和国环境保护法》等法律、行政法规"), (some "结合本省实际")⟩
theorem rule_41386f0ad75b_1 (e : Evidence) :
    review check_41386f0ad75b_1 e = .allSupported ↔ aligned check_41386f0ad75b_1 e :=
  allSupported_iff check_41386f0ad75b_1 e
example : tests check_41386f0ad75b_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《安徽省农产品质量安全条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd40176075111622e2c
原文节选
第一条（节选）　为了保障农产品质量安全，维护公众健康，促进农业和农村经济发展，根据《中华人民共和国农产品质量安全法》和有关法律、行政法规，结合本省实际，制定本条例。
并列立法目的与制定依据
-/
def check_a962fe5dc407_1 : Rule :=
  ⟨"保障农产品质量安全", "维护公众健康", ["促进农业和农村经济发展"], (some "根据《中华人民共和国农产品质量安全法》和有关法律、行政法规"), (some "结合本省实际")⟩
theorem rule_a962fe5dc407_1 (e : Evidence) :
    review check_a962fe5dc407_1 e = .allSupported ↔ aligned check_a962fe5dc407_1 e :=
  allSupported_iff check_a962fe5dc407_1 e
example : tests check_a962fe5dc407_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《安徽省农村公路条例》
https://flk.npc.gov.cn/detail?id=ff8080816ecb2302016ecec82c190887
原文节选
第一条（节选）　为了加强农村公路的建设、养护和管理，促进农村公路事业发展，推进社会主义新农村建设，根据《中华人民共和国公路法》和有关法律、行政法规，结合本省实际，制定本条例。
并列立法目的与制定依据
-/
def check_77511b143c63_1 : Rule :=
  ⟨"加强农村公路的建设、养护和管理", "促进农村公路事业发展", ["推进社会主义新农村建设"], (some "根据《中华人民共和国公路法》和有关法律、行政法规"), (some "结合本省实际")⟩
theorem rule_77511b143c63_1 (e : Evidence) :
    review check_77511b143c63_1 e = .allSupported ↔ aligned check_77511b143c63_1 e :=
  allSupported_iff check_77511b143c63_1 e
example : tests check_77511b143c63_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《安徽省农村能源建设与管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612846541d0574
原文节选
第一条（节选）　为加强农村能源建设与管理，合理开发、利用、节约农村能源，保护和改善生态环境，提高人民生活质量，促进国民经济可持续发展，根据有关法律、法规，结合我省实际，制定本条例。
并列立法目的与制定依据
-/
def check_4d620c48defe_1 : Rule :=
  ⟨"加强农村能源建设与管理", "合理开发、利用、节约农村能源", ["保护和改善生态环境", "提高人民生活质量", "促进国民经济可持续发展"], (some "根据有关法律、法规"), (some "结合我省实际")⟩
theorem rule_4d620c48defe_1 (e : Evidence) :
    review check_4d620c48defe_1 e = .allSupported ↔ aligned check_4d620c48defe_1 e :=
  allSupported_iff check_4d620c48defe_1 e
example : tests check_4d620c48defe_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《安徽省办理人民代表大会代表建议、批评和意见的规定》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ec0b26a0b0a6c
原文节选
第一条（节选）　为保障人民代表大会代表（以下简称人大代表）依法行使职权，做好人大代表建议、批评和意见的办理工作，根据《中华人民共和国地方各级人民代表大会和地方各级人民政府组织法》《中华人民共和国全国人民代表大会和地方各级人民代表大会代表法》，结合本省实际，制定本规定。
并列立法目的与制定依据
-/
def check_ae8044a84025_1 : Rule :=
  ⟨"保障人民代表大会代表（以下简称人大代表）依法行使职权", "做好人大代表建议、批评和意见的办理工作", [], (some "根据《中华人民共和国地方各级人民代表大会和地方各级人民政府组织法》《中华人民共和国全国人民代表大会和地方各级人民代表大会代表法》"), (some "结合本省实际")⟩
theorem rule_ae8044a84025_1 (e : Evidence) :
    review check_ae8044a84025_1 e = .allSupported ↔ aligned check_ae8044a84025_1 e :=
  allSupported_iff check_ae8044a84025_1 e
example : tests check_ae8044a84025_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《安徽省发展新型墙体材料条例》
https://flk.npc.gov.cn/detail?id=ff80808171e9e18101724fe51386674f
原文节选
第一条（节选）　为了发展新型墙体材料，改善建筑功能，节约能源，保护土地资源和生态环境，促进资源综合利用，推进绿色建筑发展，根据《中华人民共和国循环经济促进法》和有关法律、行政法规，结合本省实际，制定本条例。
并列立法目的与制定依据
-/
def check_f331111242ed_1 : Rule :=
  ⟨"发展新型墙体材料", "改善建筑功能", ["节约能源", "保护土地资源和生态环境", "促进资源综合利用", "推进绿色建筑发展"], (some "根据《中华人民共和国循环经济促进法》和有关法律、行政法规"), (some "结合本省实际")⟩
theorem rule_f331111242ed_1 (e : Evidence) :
    review check_f331111242ed_1 e = .allSupported ↔ aligned check_f331111242ed_1 e :=
  allSupported_iff check_f331111242ed_1 e
example : tests check_f331111242ed_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《安徽省古树名木保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c91f0b09f8
原文节选
第一条（节选）　为了加强古树名木保护，合理利用古树名木资源，促进生态文明建设，根据《中华人民共和国森林法》等法律、行政法规，结合本省实际，制定本条例。
并列立法目的与制定依据
-/
def check_9b05e902156a_1 : Rule :=
  ⟨"加强古树名木保护", "合理利用古树名木资源", ["促进生态文明建设"], (some "根据《中华人民共和国森林法》等法律、行政法规"), (some "结合本省实际")⟩
theorem rule_9b05e902156a_1 (e : Evidence) :
    review check_9b05e902156a_1 e = .allSupported ↔ aligned check_9b05e902156a_1 e :=
  allSupported_iff check_9b05e902156a_1 e
example : tests check_9b05e902156a_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《安徽省司法鉴定管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128221ae363fa
原文节选
第一条（节选）　为了规范司法鉴定活动，维护司法公正，保障当事人的合法权益，根据《全国人民代表大会常务委员会关于司法鉴定管理问题的决定》和有关法律、行政法规，结合本省实际，制定本条例。
并列立法目的与制定依据
-/
def check_f750bbe7913a_1 : Rule :=
  ⟨"规范司法鉴定活动", "维护司法公正", ["保障当事人的合法权益"], (some "根据《全国人民代表大会常务委员会关于司法鉴定管理问题的决定》和有关法律、行政法规"), (some "结合本省实际")⟩
theorem rule_f750bbe7913a_1 (e : Evidence) :
    review check_f750bbe7913a_1 e = .allSupported ↔ aligned check_f750bbe7913a_1 e :=
  allSupported_iff check_f750bbe7913a_1 e
example : tests check_f750bbe7913a_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《安徽省各级人民代表大会常务委员会执法检查工作条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72d6e0199f0dcaaec25ee
原文节选
第一条（节选）　为了保证宪法、法律、法规以及上级和本级人民代表大会及其常务委员会有关决议、决定在本行政区域内的遵守和执行，规范执法检查工作，提高执法检查实效，根据《中华人民共和国各级人民代表大会常务委员会监督法》和有关法律的规定，结合本省实际，制定本条例。
并列立法目的与制定依据
-/
def check_f14b4dd1680f_1 : Rule :=
  ⟨"保证宪法、法律、法规以及上级和本级人民代表大会及其常务委员会有关决议、决定在本行政区域内的遵守和执行", "规范执法检查工作", ["提高执法检查实效"], (some "根据《中华人民共和国各级人民代表大会常务委员会监督法》和有关法律的规定"), (some "结合本省实际")⟩
theorem rule_f14b4dd1680f_1 (e : Evidence) :
    review check_f14b4dd1680f_1 e = .allSupported ↔ aligned check_f14b4dd1680f_1 e :=
  allSupported_iff check_f14b4dd1680f_1 e
example : tests check_f14b4dd1680f_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《安徽省各级人民代表大会常务委员会监督条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72d6e0199f0cc232d24ea
原文节选
第一条（节选）　为了保障本省各级人民代表大会常务委员会（以下简称常务委员会）依法行使监督职权，坚持好、完善好、运行好人民代表大会制度，发展社会主义民主政治，推进全面依法治省，根据《中华人民共和国各级人民代表大会常务委员会监督法》和有关法律的规定，结合本省实际，制定本条例。
并列立法目的与制定依据
-/
def check_4c700194e7f5_1 : Rule :=
  ⟨"保障本省各级人民代表大会常务委员会（以下简称常务委员会）依法行使监督职权", "坚持好、完善好、运行好人民代表大会制度", ["发展社会主义民主政治", "推进全面依法治省"], (some "根据《中华人民共和国各级人民代表大会常务委员会监督法》和有关法律的规定"), (some "结合本省实际")⟩
theorem rule_4c700194e7f5_1 (e : Evidence) :
    review check_4c700194e7f5_1 e = .allSupported ↔ aligned check_4c700194e7f5_1 e :=
  allSupported_iff check_4c700194e7f5_1 e
example : tests check_4c700194e7f5_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《安徽省各级人民代表大会常务委员会规范性文件备案审查条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01941af7c8a264df
原文节选
第一条（节选）　为了加强规范性文件备案审查工作，保障宪法、法律实施和监督，维护国家法制统一，根据《中华人民共和国立法法》《中华人民共和国各级人民代表大会常务委员会监督法》《全国人民代表大会常务委员会关于完善和加强备案审查制度的决定》以及有关法律、行政法规，结合本省实际，制定本条例。
并列立法目的与制定依据
-/
def check_b59bc37483d7_1 : Rule :=
  ⟨"加强规范性文件备案审查工作", "保障宪法、法律实施和监督", ["维护国家法制统一"], (some "根据《中华人民共和国立法法》《中华人民共和国各级人民代表大会常务委员会监督法》《全国人民代表大会常务委员会关于完善和加强备案审查制度的决定》以及有关法律、行政法规"), (some "结合本省实际")⟩
theorem rule_b59bc37483d7_1 (e : Evidence) :
    review check_b59bc37483d7_1 e = .allSupported ↔ aligned check_b59bc37483d7_1 e :=
  allSupported_iff check_b59bc37483d7_1 e
example : tests check_b59bc37483d7_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《安徽省商会条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016cdad744254e60
原文节选
第一条（节选）　为了促进商会健康发展，营造诚信有序的营商环境，发挥商会在经济发展和社会治理中的作用，根据有关法律、行政法规，结合本省实际，制定本条例。
并列立法目的与制定依据
-/
def check_9a2f85d84462_1 : Rule :=
  ⟨"促进商会健康发展", "营造诚信有序的营商环境", ["发挥商会在经济发展和社会治理中的作用"], (some "根据有关法律、行政法规"), (some "结合本省实际")⟩
theorem rule_9a2f85d84462_1 (e : Evidence) :
    review check_9a2f85d84462_1 e = .allSupported ↔ aligned check_9a2f85d84462_1 e :=
  allSupported_iff check_9a2f85d84462_1 e
example : tests check_9a2f85d84462_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《安徽省地下水管理条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72d6e0199f0d970d725b0
原文节选
第一条（节选）　为了加强地下水管理，防治地下水超采和污染，保障地下水质量和可持续利用，推进生态文明建设，根据《中华人民共和国水法》、国务院《地下水管理条例》和有关法律、行政法规，结合本省实际，制定本条例。
并列立法目的与制定依据
-/
def check_49950c55d872_1 : Rule :=
  ⟨"加强地下水管理", "防治地下水超采和污染", ["保障地下水质量和可持续利用", "推进生态文明建设"], (some "根据《中华人民共和国水法》、国务院《地下水管理条例》和有关法律、行政法规"), (some "结合本省实际")⟩
theorem rule_49950c55d872_1 (e : Evidence) :
    review check_49950c55d872_1 e = .allSupported ↔ aligned check_49950c55d872_1 e :=
  allSupported_iff check_49950c55d872_1 e
example : tests check_49950c55d872_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《安徽省地方志工作条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e6f1072619
原文节选
第一条（节选）　为了规范地方志工作，发挥地方志服务、促进经济建设和社会发展的作用，根据有关法律、行政法规，结合本省实际，制定本条例。
并列立法目的与制定依据
-/
def check_bb83bd2a6dde_1 : Rule :=
  ⟨"规范地方志工作", "发挥地方志服务、促进经济建设和社会发展的作用", [], (some "根据有关法律、行政法规"), (some "结合本省实际")⟩
theorem rule_bb83bd2a6dde_1 (e : Evidence) :
    review check_bb83bd2a6dde_1 e = .allSupported ↔ aligned check_bb83bd2a6dde_1 e :=
  allSupported_iff check_bb83bd2a6dde_1 e
example : tests check_bb83bd2a6dde_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《安徽省地方金融条例》
https://flk.npc.gov.cn/detail?id=ff80818182fddda501831bdf905a6d1b
原文节选
第一条（节选）　为了加强地方金融监督管理，防范化解金融风险，保护人民群众财产安全，引导金融服务实体经济，促进地方金融健康发展，根据有关法律、行政法规，结合本省实际，制定本条例。
并列立法目的与制定依据
-/
def check_1397b993d278_1 : Rule :=
  ⟨"加强地方金融监督管理", "防范化解金融风险", ["保护人民群众财产安全", "引导金融服务实体经济", "促进地方金融健康发展"], (some "根据有关法律、行政法规"), (some "结合本省实际")⟩
theorem rule_1397b993d278_1 (e : Evidence) :
    review check_1397b993d278_1 e = .allSupported ↔ aligned check_1397b993d278_1 e :=
  allSupported_iff check_1397b993d278_1 e
example : tests check_1397b993d278_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《安徽省城乡规划条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c9b6980a91
原文节选
第一条（节选）　为了加强城乡规划管理，协调城乡空间布局，改善人居环境，促进城乡经济社会全面协调可持续发展，根据《中华人民共和国城乡规划法》和有关法律、行政法规，结合本省实际，制定本条例。
并列立法目的与制定依据
-/
def check_c6e0413dde15_1 : Rule :=
  ⟨"加强城乡规划管理", "协调城乡空间布局", ["改善人居环境", "促进城乡经济社会全面协调可持续发展"], (some "根据《中华人民共和国城乡规划法》和有关法律、行政法规"), (some "结合本省实际")⟩
theorem rule_c6e0413dde15_1 (e : Evidence) :
    review check_c6e0413dde15_1 e = .allSupported ↔ aligned check_c6e0413dde15_1 e :=
  allSupported_iff check_c6e0413dde15_1 e
example : tests check_c6e0413dde15_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《安徽省城市公共汽车客运管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127dc46081b14
原文节选
第一条（节选）　为了促进城市公共交通事业优先发展，规范城市公共汽车客运市场秩序，维护城市公共交通活动当事人合法权益，引导公众绿色出行，根据有关法律、行政法规，结合本省实际，制定本条例。
并列立法目的与制定依据
-/
def check_6a7ae0dcc4db_1 : Rule :=
  ⟨"促进城市公共交通事业优先发展", "规范城市公共汽车客运市场秩序", ["维护城市公共交通活动当事人合法权益", "引导公众绿色出行"], (some "根据有关法律、行政法规"), (some "结合本省实际")⟩
theorem rule_6a7ae0dcc4db_1 (e : Evidence) :
    review check_6a7ae0dcc4db_1 e = .allSupported ↔ aligned check_6a7ae0dcc4db_1 e :=
  allSupported_iff check_6a7ae0dcc4db_1 e
example : tests check_6a7ae0dcc4db_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《安徽省城市居民委员会选举办法》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a06b3eafcf1006
原文节选
第一条（节选）　为了规范居民委员会选举工作，保障居民依法行使民主权利，根据《中华人民共和国城市居民委员会组织法》等法律，结合本省实际，制定本办法。
并列立法目的与制定依据
-/
def check_3dc27f4d1066_1 : Rule :=
  ⟨"规范居民委员会选举工作", "保障居民依法行使民主权利", [], (some "根据《中华人民共和国城市居民委员会组织法》等法律"), (some "结合本省实际")⟩
theorem rule_3dc27f4d1066_1 (e : Evidence) :
    review check_3dc27f4d1066_1 e = .allSupported ↔ aligned check_3dc27f4d1066_1 e :=
  allSupported_iff check_3dc27f4d1066_1 e
example : tests check_3dc27f4d1066_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《安徽省城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817a388fca017a50308b5d1269
原文节选
第一条（节选）　为了加强城市市容和环境卫生管理，创造清洁、优美的城市环境，保障居民身体健康，促进城市文明建设，根据《中华人民共和国固体废物污染环境防治法》、《城市市容和环境卫生管理条例》等法律和行政法规，结合本省实际，制定本条例。
并列立法目的与制定依据
-/
def check_1c86b9f9bc44_1 : Rule :=
  ⟨"加强城市市容和环境卫生管理", "创造清洁、优美的城市环境", ["保障居民身体健康", "促进城市文明建设"], (some "根据《中华人民共和国固体废物污染环境防治法》、《城市市容和环境卫生管理条例》等法律和行政法规"), (some "结合本省实际")⟩
theorem rule_1c86b9f9bc44_1 (e : Evidence) :
    review check_1c86b9f9bc44_1 e = .allSupported ↔ aligned check_1c86b9f9bc44_1 e :=
  allSupported_iff check_1c86b9f9bc44_1 e
example : tests check_1c86b9f9bc44_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《安徽省城市建设监察条例》
https://flk.npc.gov.cn/detail?id=ff8080816ecb2302016eceb8109e0743
原文节选
第一条（节选）　为了加强现代文明城市建设，规范城市建设监察工作，保障建设法律、法规的实施，根据《中华人民共和国行政处罚法》等有关法律、行政法规，结合本省实际，制定本条例。
并列立法目的与制定依据
-/
def check_3ba6a20c9171_1 : Rule :=
  ⟨"加强现代文明城市建设", "规范城市建设监察工作", ["保障建设法律、法规的实施"], (some "根据《中华人民共和国行政处罚法》等有关法律、行政法规"), (some "结合本省实际")⟩
theorem rule_3ba6a20c9171_1 (e : Evidence) :
    review check_3ba6a20c9171_1 e = .allSupported ↔ aligned check_3ba6a20c9171_1 e :=
  allSupported_iff check_3ba6a20c9171_1 e
example : tests check_3ba6a20c9171_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《安徽省城镇供水条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127cbe37b0c2e
原文节选
第一条（节选）　为了规范城镇供水用水活动，保障城镇供水用水安全，维护用户和供水单位的合法权益，发展城镇供水事业，根据有关法律、行政法规，结合本省实际，制定本条例。
并列立法目的与制定依据
-/
def check_d8df6690cc69_1 : Rule :=
  ⟨"规范城镇供水用水活动", "保障城镇供水用水安全", ["维护用户和供水单位的合法权益", "发展城镇供水事业"], (some "根据有关法律、行政法规"), (some "结合本省实际")⟩
theorem rule_d8df6690cc69_1 (e : Evidence) :
    review check_d8df6690cc69_1 e = .allSupported ↔ aligned check_d8df6690cc69_1 e :=
  allSupported_iff check_d8df6690cc69_1 e
example : tests check_d8df6690cc69_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《安徽省城镇燃气管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96a292396016a66aad02d0612
原文节选
第一条（节选）　为了加强城镇燃气管理，保障燃气供应，防止和减少燃气安全事故，保障公民生命、财产安全和公共安全，维护燃气用户和燃气经营企业的合法权益，促进燃气事业健康发展，根据国务院《城镇燃气管理条例》和有关法律、行政法规，结合我省实际，制定本条例。
并列立法目的与制定依据
-/
def check_5a97323663a8_1 : Rule :=
  ⟨"加强城镇燃气管理", "保障燃气供应", ["防止和减少燃气安全事故", "保障公民生命、财产安全和公共安全", "维护燃气用户和燃气经营企业的合法权益", "促进燃气事业健康发展"], (some "根据国务院《城镇燃气管理条例》和有关法律、行政法规"), (some "结合我省实际")⟩
theorem rule_5a97323663a8_1 (e : Evidence) :
    review check_5a97323663a8_1 e = .allSupported ↔ aligned check_5a97323663a8_1 e :=
  allSupported_iff check_5a97323663a8_1 e
example : tests check_5a97323663a8_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《安徽省学前教育条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127cb30850b83
原文节选
第一条（节选）　为了促进和保障学前教育健康发展，规范学前教育，维护幼儿、幼儿园及其工作人员的合法权益，满足人民群众对学前教育的基本需求，根据《中华人民共和国教育法》等法律、行政法规，结合本省实际，制定本条例。
并列立法目的与制定依据
-/
def check_4a2203e96636_1 : Rule :=
  ⟨"促进和保障学前教育健康发展", "规范学前教育", ["维护幼儿、幼儿园及其工作人员的合法权益", "满足人民群众对学前教育的基本需求"], (some "根据《中华人民共和国教育法》等法律、行政法规"), (some "结合本省实际")⟩
theorem rule_4a2203e96636_1 (e : Evidence) :
    review check_4a2203e96636_1 e = .allSupported ↔ aligned check_4a2203e96636_1 e :=
  allSupported_iff check_4a2203e96636_1 e
example : tests check_4a2203e96636_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《安徽省学校安全条例》
https://flk.npc.gov.cn/detail?id=ff808181842c261c018560913b947dcc
原文节选
第一条（节选）　为了规范和加强学校安全工作，保障学生和教职工的人身财产安全，维护学校教育教学秩序，根据《中华人民共和国教育法》《中华人民共和国未成年人保护法》和有关法律、行政法规，结合本省实际，制定本条例。
并列立法目的与制定依据
-/
def check_1e50f183f091_1 : Rule :=
  ⟨"规范和加强学校安全工作", "保障学生和教职工的人身财产安全", ["维护学校教育教学秩序"], (some "根据《中华人民共和国教育法》《中华人民共和国未成年人保护法》和有关法律、行政法规"), (some "结合本省实际")⟩
theorem rule_1e50f183f091_1 (e : Evidence) :
    review check_1e50f183f091_1 e = .allSupported ↔ aligned check_1e50f183f091_1 e :=
  allSupported_iff check_1e50f183f091_1 e
example : tests check_1e50f183f091_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《安徽省安全生产条例》
https://flk.npc.gov.cn/detail?id=ff808181907350630190818aa4d01d3a
原文节选
第一条（节选）　为了加强安全生产工作，防止和减少生产安全事故，保障人民群众生命和财产安全，促进经济社会持续健康发展，根据《中华人民共和国安全生产法》等有关法律、行政法规，结合本省实际，制定本条例。
并列立法目的与制定依据
-/
def check_685a58746ce8_1 : Rule :=
  ⟨"加强安全生产工作", "防止和减少生产安全事故", ["保障人民群众生命和财产安全", "促进经济社会持续健康发展"], (some "根据《中华人民共和国安全生产法》等有关法律、行政法规"), (some "结合本省实际")⟩
theorem rule_685a58746ce8_1 (e : Evidence) :
    review check_685a58746ce8_1 e = .allSupported ↔ aligned check_685a58746ce8_1 e :=
  allSupported_iff check_685a58746ce8_1 e
example : tests check_685a58746ce8_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《安徽省宗教事务条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c1016fcadc4bd616f5
原文节选
第一条（节选）　为了保障公民宗教信仰自由，维护宗教和睦与社会和谐，规范宗教事务管理，提高宗教工作法治化水平，根据国务院《宗教事务条例》和有关法律、行政法规，结合本省实际，制定本条例。
并列立法目的与制定依据
-/
def check_761811f510b9_1 : Rule :=
  ⟨"保障公民宗教信仰自由", "维护宗教和睦与社会和谐", ["规范宗教事务管理", "提高宗教工作法治化水平"], (some "根据国务院《宗教事务条例》和有关法律、行政法规"), (some "结合本省实际")⟩
theorem rule_761811f510b9_1 (e : Evidence) :
    review check_761811f510b9_1 e = .allSupported ↔ aligned check_761811f510b9_1 e :=
  allSupported_iff check_761811f510b9_1 e
example : tests check_761811f510b9_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《安徽省实施《中华人民共和国农业技术推广法》办法》
https://flk.npc.gov.cn/detail?id=2c90e5b965c6ae130166f0ccecb412ef
原文节选
第一条（节选）　为了实施《中华人民共和国农业技术推广法》，促进乡村振兴，结合本省实际，制定本办法。
并列立法目的及地方背景
-/
def check_071f394fdd6b_1 : Rule :=
  ⟨"实施《中华人民共和国农业技术推广法》", "促进乡村振兴", [], none, (some "结合本省实际")⟩
theorem rule_071f394fdd6b_1 (e : Evidence) :
    review check_071f394fdd6b_1 e = .allSupported ↔ aligned check_071f394fdd6b_1 e :=
  allSupported_iff check_071f394fdd6b_1 e
example : tests check_071f394fdd6b_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .allSupported, .allSupported, .wrongLocality, .pending] := by rfl

/- 《安徽省实施《中华人民共和国教师法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161284319cb0292
原文节选
第一条（节选）　为了保障教师的合法权益，加强教师队伍建设，促进教育事业的发展，根据《中华人民共和国教师法》（以下简称《教师法）》，结合本省实际，制定本办法。
并列立法目的与制定依据
-/
def check_1c27c6e89571_1 : Rule :=
  ⟨"保障教师的合法权益", "加强教师队伍建设", ["促进教育事业的发展"], (some "根据《中华人民共和国教师法》（以下简称《教师法）》"), (some "结合本省实际")⟩
theorem rule_1c27c6e89571_1 (e : Evidence) :
    review check_1c27c6e89571_1 e = .allSupported ↔ aligned check_1c27c6e89571_1 e :=
  allSupported_iff check_1c27c6e89571_1 e
example : tests check_1c27c6e89571_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《安徽省实施《中华人民共和国母婴保健法》办法》
https://flk.npc.gov.cn/detail?id=ff80818188d322d50188dcebfb4a326b
原文节选
第一条（节选）　为保障母亲和婴幼儿健康，提高人口素质，根据《中华人民共和国母婴保健法》（以下简称《母婴保健法》），结合本省实际，制定本办法。
并列立法目的与制定依据
-/
def check_69b69d4a2061_1 : Rule :=
  ⟨"保障母亲和婴幼儿健康", "提高人口素质", [], (some "根据《中华人民共和国母婴保健法》（以下简称《母婴保健法》）"), (some "结合本省实际")⟩
theorem rule_69b69d4a2061_1 (e : Evidence) :
    review check_69b69d4a2061_1 e = .allSupported ↔ aligned check_69b69d4a2061_1 e :=
  allSupported_iff check_69b69d4a2061_1 e
example : tests check_69b69d4a2061_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《安徽省实施《中华人民共和国水法》办法》
https://flk.npc.gov.cn/detail?id=ff8081818073c95d018074535ec60c76
原文节选
第一条（节选）　为了保障水资源的可持续利用，防治水害，适应经济、社会发展和公民生活的需要，根据《中华人民共和国水法》和有关法律、行政法规，结合本省实际，制定本办法。
并列立法目的与制定依据
-/
def check_d947b7882b46_1 : Rule :=
  ⟨"保障水资源的可持续利用", "防治水害", ["适应经济、社会发展和公民生活的需要"], (some "根据《中华人民共和国水法》和有关法律、行政法规"), (some "结合本省实际")⟩
theorem rule_d947b7882b46_1 (e : Evidence) :
    review check_d947b7882b46_1 e = .allSupported ↔ aligned check_d947b7882b46_1 e :=
  allSupported_iff check_d947b7882b46_1 e
example : tests check_d947b7882b46_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《安徽省实施《中华人民共和国渔业法》办法》
https://flk.npc.gov.cn/detail?id=ff8081818073c85f0180744e1e8d0d4c
原文节选
第一条（节选）　为了加强渔业资源的保护、增殖、开发和合理利用，科学发展人工养殖，保障水产品质量安全，保护渔业生产者的合法权益，促进渔业可持续发展，根据《中华人民共和国渔业法》，结合本省实际，制定本办法。
并列立法目的与制定依据
-/
def check_8d566647e2ed_1 : Rule :=
  ⟨"加强渔业资源的保护、增殖、开发和合理利用", "科学发展人工养殖", ["保障水产品质量安全", "保护渔业生产者的合法权益", "促进渔业可持续发展"], (some "根据《中华人民共和国渔业法》"), (some "结合本省实际")⟩
theorem rule_8d566647e2ed_1 (e : Evidence) :
    review check_8d566647e2ed_1 e = .allSupported ↔ aligned check_8d566647e2ed_1 e :=
  allSupported_iff check_8d566647e2ed_1 e
example : tests check_8d566647e2ed_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《安徽省实施《中华人民共和国矿山安全法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161283d156c7c8d
原文节选
第一条（节选）　为了保障矿山生产和职工人身安全，防止矿山事故，促进采矿业的发展，根据《中华人民共和国矿山安全法》（以下简称《矿山安全法》）的规定，结合我省实际情况，制定本办法。
并列立法目的与制定依据
-/
def check_f641ea2e23fc_1 : Rule :=
  ⟨"保障矿山生产和职工人身安全", "防止矿山事故", ["促进采矿业的发展"], (some "根据《中华人民共和国矿山安全法》（以下简称《矿山安全法》）的规定"), (some "结合我省实际情况")⟩
theorem rule_f641ea2e23fc_1 (e : Evidence) :
    review check_f641ea2e23fc_1 e = .allSupported ↔ aligned check_f641ea2e23fc_1 e :=
  allSupported_iff check_f641ea2e23fc_1 e
example : tests check_f641ea2e23fc_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《安徽省审计监督条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ec06c29307c2e
原文节选
第一条（节选）　为了加强审计监督，维护财政经济秩序，促进廉政建设，保障国民经济和社会健康发展，根据《中华人民共和国审计法》《中华人民共和国审计法实施条例》等有关法律、行政法规，结合本省实际，制定本条例。
并列立法目的与制定依据
-/
def check_21f3867fc71d_1 : Rule :=
  ⟨"加强审计监督", "维护财政经济秩序", ["促进廉政建设", "保障国民经济和社会健康发展"], (some "根据《中华人民共和国审计法》《中华人民共和国审计法实施条例》等有关法律、行政法规"), (some "结合本省实际")⟩
theorem rule_21f3867fc71d_1 (e : Evidence) :
    review check_21f3867fc71d_1 e = .allSupported ↔ aligned check_21f3867fc71d_1 e :=
  allSupported_iff check_21f3867fc71d_1 e
example : tests check_21f3867fc71d_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《安徽省工业企业技术进步条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612845e6be0519
原文节选
第一条（节选）　为了促进工业企业技术进步，增强工业企业自主创新能力，推动经济发展方式的转变，根据《中华人民共和国科学技术进步法》、《中华人民共和国促进科技成果转化法》和有关法律、行政法规，结合本省实际，制定本条例。
并列立法目的与制定依据
-/
def check_0eb8de38e23c_1 : Rule :=
  ⟨"促进工业企业技术进步", "增强工业企业自主创新能力", ["推动经济发展方式的转变"], (some "根据《中华人民共和国科学技术进步法》、《中华人民共和国促进科技成果转化法》和有关法律、行政法规"), (some "结合本省实际")⟩
theorem rule_0eb8de38e23c_1 (e : Evidence) :
    review check_0eb8de38e23c_1 e = .allSupported ↔ aligned check_0eb8de38e23c_1 e :=
  allSupported_iff check_0eb8de38e23c_1 e
example : tests check_0eb8de38e23c_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《安徽省工会劳动法律监督条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c1016fcadeb6a31728
原文节选
第一条（节选）　为了保障和规范工会劳动法律监督，维护职工合法权益，构建和谐劳动关系，根据《中华人民共和国工会法》《中华人民共和国劳动法》《中华人民共和国劳动合同法》和有关法律、行政法规，结合本省实际，制定本条例。
并列立法目的与制定依据
-/
def check_eb2a0b9854ef_1 : Rule :=
  ⟨"保障和规范工会劳动法律监督", "维护职工合法权益", ["构建和谐劳动关系"], (some "根据《中华人民共和国工会法》《中华人民共和国劳动法》《中华人民共和国劳动合同法》和有关法律、行政法规"), (some "结合本省实际")⟩
theorem rule_eb2a0b9854ef_1 (e : Evidence) :
    review check_eb2a0b9854ef_1 e = .allSupported ↔ aligned check_eb2a0b9854ef_1 e :=
  allSupported_iff check_eb2a0b9854ef_1 e
example : tests check_eb2a0b9854ef_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《安徽省广播电视管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ec0d6d67a1345
原文节选
第一条（节选）　为了规范广播电视管理，发展广播电视事业，根据有关法律、行政法规，结合本省实际，制定本条例。
并列立法目的与制定依据
-/
def check_a6fb4b4326b4_1 : Rule :=
  ⟨"规范广播电视管理", "发展广播电视事业", [], (some "根据有关法律、行政法规"), (some "结合本省实际")⟩
theorem rule_a6fb4b4326b4_1 (e : Evidence) :
    review check_a6fb4b4326b4_1 e = .allSupported ↔ aligned check_a6fb4b4326b4_1 e :=
  allSupported_iff check_a6fb4b4326b4_1 e
example : tests check_a6fb4b4326b4_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《安徽省建筑市场管理条例》
https://flk.npc.gov.cn/detail?id=ff80808176f4df3701773c6faf555caf
原文节选
第一条（节选）　为了加强对建筑活动的监督管理，维护建筑市场秩序，保障当事人的合法权益，保证建设工程质量和安全，促进建筑业健康发展，根据《中华人民共和国建筑法》和有关法律、行政法规，结合本省实际，制定本条例。
并列立法目的与制定依据
-/
def check_7e4076edc1b0_1 : Rule :=
  ⟨"加强对建筑活动的监督管理", "维护建筑市场秩序", ["保障当事人的合法权益", "保证建设工程质量和安全", "促进建筑业健康发展"], (some "根据《中华人民共和国建筑法》和有关法律、行政法规"), (some "结合本省实际")⟩
theorem rule_7e4076edc1b0_1 (e : Evidence) :
    review check_7e4076edc1b0_1 e = .allSupported ↔ aligned check_7e4076edc1b0_1 e :=
  allSupported_iff check_7e4076edc1b0_1 e
example : tests check_7e4076edc1b0_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《安徽省建设工程造价管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818073c85f01807463fc7b10bf
原文节选
第一条（节选）　为了规范建设工程造价管理，合理确定和有效控制建设工程造价，保障建设工程质量和安全，维护建设工程当事人的合法权益，根据《中华人民共和国建筑法》和有关法律、行政法规，结合本省实际，制定本条例。
并列立法目的与制定依据
-/
def check_49976b2cb930_1 : Rule :=
  ⟨"规范建设工程造价管理", "合理确定和有效控制建设工程造价", ["保障建设工程质量和安全", "维护建设工程当事人的合法权益"], (some "根据《中华人民共和国建筑法》和有关法律、行政法规"), (some "结合本省实际")⟩
theorem rule_49976b2cb930_1 (e : Evidence) :
    review check_49976b2cb930_1 e = .allSupported ↔ aligned check_49976b2cb930_1 e :=
  allSupported_iff check_49976b2cb930_1 e
example : tests check_49976b2cb930_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《安徽省开发区条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72c4f0199f0d0d0a71e03
原文节选
第一条（节选）　为了加强开发区建设，规范开发区管理和服务，深化开发区管理制度改革，激发开发区创新活力和内生动力，促进开发区高质量发展，提升全省经济社会发展水平，根据有关法律、行政法规，结合本省实际，制定本条例。
并列立法目的与制定依据
-/
def check_f9a55d8ca21e_1 : Rule :=
  ⟨"加强开发区建设", "规范开发区管理和服务", ["深化开发区管理制度改革", "激发开发区创新活力和内生动力", "促进开发区高质量发展", "提升全省经济社会发展水平"], (some "根据有关法律、行政法规"), (some "结合本省实际")⟩
theorem rule_f9a55d8ca21e_1 (e : Evidence) :
    review check_f9a55d8ca21e_1 e = .allSupported ↔ aligned check_f9a55d8ca21e_1 e :=
  allSupported_iff check_f9a55d8ca21e_1 e
example : tests check_f9a55d8ca21e_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《安徽省引江济淮工程管理和保护条例》
https://flk.npc.gov.cn/detail?id=ff8081817e5817ac017e6ff274dc7be6
原文节选
第一条（节选）　为了加强引江济淮工程管理和保护，充分发挥引江济淮工程的经济效益、社会效益和生态效益，促进经济和社会高质量发展，根据有关法律、行政法规，结合本省实际，制定本条例。
并列立法目的与制定依据
-/
def check_69948308459d_1 : Rule :=
  ⟨"加强引江济淮工程管理和保护", "充分发挥引江济淮工程的经济效益、社会效益和生态效益", ["促进经济和社会高质量发展"], (some "根据有关法律、行政法规"), (some "结合本省实际")⟩
theorem rule_69948308459d_1 (e : Evidence) :
    review check_69948308459d_1 e = .allSupported ↔ aligned check_69948308459d_1 e :=
  allSupported_iff check_69948308459d_1 e
example : tests check_69948308459d_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《安徽省志愿服务条例》
https://flk.npc.gov.cn/detail?id=ff8080816f3cbb3c016f40e9c4640acc
原文节选
第一条（节选）　为了保障志愿者、志愿服务组织、志愿服务对象的合法权益，鼓励和规范志愿服务，发展志愿服务事业，弘扬奉献、友爱、互助、进步的志愿精神，培育和践行社会主义核心价值观，促进社会文明进步，根据国务院《志愿服务条例》和有关法律、行政法规，结合本省实际，制定本条例。
并列立法目的与制定依据
-/
def check_66b8747fe55b_1 : Rule :=
  ⟨"保障志愿者、志愿服务组织、志愿服务对象的合法权益", "鼓励和规范志愿服务", ["发展志愿服务事业", "弘扬奉献、友爱、互助、进步的志愿精神", "培育和践行社会主义核心价值观", "促进社会文明进步"], (some "根据国务院《志愿服务条例》和有关法律、行政法规"), (some "结合本省实际")⟩
theorem rule_66b8747fe55b_1 (e : Evidence) :
    review check_66b8747fe55b_1 e = .allSupported ↔ aligned check_66b8747fe55b_1 e :=
  allSupported_iff check_66b8747fe55b_1 e
example : tests check_66b8747fe55b_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《安徽省教育督导条例》
https://flk.npc.gov.cn/detail?id=ff8081818073c95d01807428dbf70a75
原文节选
第一条（节选）　为了加强教育督导工作，保证教育法律、法规、规章和国家教育方针、政策的贯彻执行，促进教育公平，推动教育高质量发展，根据《中华人民共和国教育法》、国务院《教育督导条例》和有关法律、行政法规，结合本省实际，制定本条例。
并列立法目的与制定依据
-/
def check_96c7bb66ac1e_1 : Rule :=
  ⟨"加强教育督导工作", "保证教育法律、法规、规章和国家教育方针、政策的贯彻执行", ["促进教育公平", "推动教育高质量发展"], (some "根据《中华人民共和国教育法》、国务院《教育督导条例》和有关法律、行政法规"), (some "结合本省实际")⟩
theorem rule_96c7bb66ac1e_1 (e : Evidence) :
    review check_96c7bb66ac1e_1 e = .allSupported ↔ aligned check_96c7bb66ac1e_1 e :=
  allSupported_iff check_96c7bb66ac1e_1 e
example : tests check_96c7bb66ac1e_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《安徽省新就业形态劳动者劳动权益保障规定》
https://flk.npc.gov.cn/detail?id=ff808181987864eb01987e3a49802dee
原文节选
第一条（节选）　为了支持和规范发展新就业形态，保障新就业形态劳动者劳动权益，根据有关法律、行政法规，结合本省实际，制定本规定。
并列立法目的与制定依据
-/
def check_e09639a590d7_1 : Rule :=
  ⟨"支持和规范发展新就业形态", "保障新就业形态劳动者劳动权益", [], (some "根据有关法律、行政法规"), (some "结合本省实际")⟩
theorem rule_e09639a590d7_1 (e : Evidence) :
    review check_e09639a590d7_1 e = .allSupported ↔ aligned check_e09639a590d7_1 e :=
  allSupported_iff check_e09639a590d7_1 e
example : tests check_e09639a590d7_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《安徽省旅游条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612891d3924876
原文节选
第一条（节选）　为了保护和合理利用旅游资源，规范旅游市场秩序，保障旅游者和旅游经营者的合法权益，优化旅游环境，促进旅游业持续健康发展，根据《中华人民共和国旅游法》和有关法律、行政法规，结合本省实际，制定本条例。
并列立法目的与制定依据
-/
def check_950f5ebbbdd9_1 : Rule :=
  ⟨"保护和合理利用旅游资源", "规范旅游市场秩序", ["保障旅游者和旅游经营者的合法权益", "优化旅游环境", "促进旅游业持续健康发展"], (some "根据《中华人民共和国旅游法》和有关法律、行政法规"), (some "结合本省实际")⟩
theorem rule_950f5ebbbdd9_1 (e : Evidence) :
    review check_950f5ebbbdd9_1 e = .allSupported ↔ aligned check_950f5ebbbdd9_1 e :=
  allSupported_iff check_950f5ebbbdd9_1 e
example : tests check_950f5ebbbdd9_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《安徽省无线电管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817b5e8676017b60e6324300c1
原文节选
第一条（节选）　为了加强无线电管理，维护空中电波秩序，有效开发、科学利用无线电频谱资源，保障国家安全、公共安全和公民生命财产安全，服务经济和社会高质量发展，根据《中华人民共和国无线电管理条例》和有关法律、行政法规，结合本省实际，制定本条例。
并列立法目的与制定依据
-/
def check_679c8df46a00_1 : Rule :=
  ⟨"加强无线电管理", "维护空中电波秩序", ["有效开发、科学利用无线电频谱资源", "保障国家安全、公共安全和公民生命财产安全", "服务经济和社会高质量发展"], (some "根据《中华人民共和国无线电管理条例》和有关法律、行政法规"), (some "结合本省实际")⟩
theorem rule_679c8df46a00_1 (e : Evidence) :
    review check_679c8df46a00_1 e = .allSupported ↔ aligned check_679c8df46a00_1 e :=
  allSupported_iff check_679c8df46a00_1 e
example : tests check_679c8df46a00_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《安徽省机关运行保障条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697220019b8becd8620f85
原文节选
第一条（节选）　为了加强和规范机关运行保障工作，推进节约型机关建设，促进机关高效有序运行，服务经济社会高质量发展，服务国家治理体系和治理能力现代化，根据有关法律、行政法规，结合本省实际，制定本条例。
并列立法目的与制定依据
-/
def check_2aa9dca3357f_1 : Rule :=
  ⟨"加强和规范机关运行保障工作", "推进节约型机关建设", ["促进机关高效有序运行", "服务经济社会高质量发展", "服务国家治理体系和治理能力现代化"], (some "根据有关法律、行政法规"), (some "结合本省实际")⟩
theorem rule_2aa9dca3357f_1 (e : Evidence) :
    review check_2aa9dca3357f_1 e = .allSupported ↔ aligned check_2aa9dca3357f_1 e :=
  allSupported_iff check_2aa9dca3357f_1 e
example : tests check_2aa9dca3357f_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《安徽省村民委员会选举办法》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a06b394db24272
原文节选
第一条（节选）　为了规范村民委员会选举工作，保障村民依法行使民主权利，根据《中华人民共和国村民委员会组织法》等法律，结合本省实际，制定本办法。
并列立法目的与制定依据
-/
def check_c9e3feb27a86_1 : Rule :=
  ⟨"规范村民委员会选举工作", "保障村民依法行使民主权利", [], (some "根据《中华人民共和国村民委员会组织法》等法律"), (some "结合本省实际")⟩
theorem rule_c9e3feb27a86_1 (e : Evidence) :
    review check_c9e3feb27a86_1 e = .allSupported ↔ aligned check_c9e3feb27a86_1 e :=
  allSupported_iff check_c9e3feb27a86_1 e
example : tests check_c9e3feb27a86_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《安徽省林权管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817a389105017a5034137d131c
原文节选
第一条（节选）　为了规范林权管理，保护林权权利人的合法权益，促进森林资源开发利用和林业可持续发展，提高林业生态效益、经济效益和社会效益，根据《中华人民共和国森林法》和有关法律、行政法规，结合本省实际，制定本条例。
并列立法目的与制定依据
-/
def check_bad1e7055965_1 : Rule :=
  ⟨"规范林权管理", "保护林权权利人的合法权益", ["促进森林资源开发利用和林业可持续发展", "提高林业生态效益、经济效益和社会效益"], (some "根据《中华人民共和国森林法》和有关法律、行政法规"), (some "结合本省实际")⟩
theorem rule_bad1e7055965_1 (e : Evidence) :
    review check_bad1e7055965_1 e = .allSupported ↔ aligned check_bad1e7055965_1 e :=
  allSupported_iff check_bad1e7055965_1 e
example : tests check_bad1e7055965_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《安徽省森林公园管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161284500890466
原文节选
第一条（节选）　为了规范森林公园管理，保护和合理利用森林风景资源，改善生态环境，促进森林旅游业发展，提高人民生活质量，根据《中华人民共和国森林法》等有关法律、行政法规，结合本省实际，制定本条例。
并列立法目的与制定依据
-/
def check_e7ee7db05ead_1 : Rule :=
  ⟨"规范森林公园管理", "保护和合理利用森林风景资源", ["改善生态环境", "促进森林旅游业发展", "提高人民生活质量"], (some "根据《中华人民共和国森林法》等有关法律、行政法规"), (some "结合本省实际")⟩
theorem rule_e7ee7db05ead_1 (e : Evidence) :
    review check_e7ee7db05ead_1 e = .allSupported ↔ aligned check_e7ee7db05ead_1 e :=
  allSupported_iff check_e7ee7db05ead_1 e
example : tests check_e7ee7db05ead_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《安徽省民族工作条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d1133910bc
原文节选
第一条（节选）　为了加强民族工作，保障少数民族合法权益，维护和发展平等、团结、互助、和谐的社会主义民族关系，促进各民族共同繁荣发展，根据宪法和有关法律、行政法规，结合本省实际，制定本条例。
并列立法目的与制定依据
-/
def check_0c2e78fc951c_1 : Rule :=
  ⟨"加强民族工作", "保障少数民族合法权益", ["维护和发展平等、团结、互助、和谐的社会主义民族关系", "促进各民族共同繁荣发展"], (some "根据宪法和有关法律、行政法规"), (some "结合本省实际")⟩
theorem rule_0c2e78fc951c_1 (e : Evidence) :
    review check_0c2e78fc951c_1 e = .allSupported ↔ aligned check_0c2e78fc951c_1 e :=
  allSupported_iff check_0c2e78fc951c_1 e
example : tests check_0c2e78fc951c_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《安徽省气候资源开发利用和保护条例》
https://flk.npc.gov.cn/detail?id=ff8080816ecb2302016ecece4bba0930
原文节选
第一条（节选）　为了合理开发利用和保护气候资源，促进经济社会与生态环境协调发展，根据《中华人民共和国气象法》、《中华人民共和国可再生能源法》和有关法律、行政法规，结合本省实际，制定本条例。
并列立法目的与制定依据
-/
def check_5c471251fbd6_1 : Rule :=
  ⟨"合理开发利用和保护气候资源", "促进经济社会与生态环境协调发展", [], (some "根据《中华人民共和国气象法》、《中华人民共和国可再生能源法》和有关法律、行政法规"), (some "结合本省实际")⟩
theorem rule_5c471251fbd6_1 (e : Evidence) :
    review check_5c471251fbd6_1 e = .allSupported ↔ aligned check_5c471251fbd6_1 e :=
  allSupported_iff check_5c471251fbd6_1 e
example : tests check_5c471251fbd6_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《安徽省水上交通安全管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127ca10aa0aca
原文节选
第一条（节选）　为了加强水上交通安全管理，维护水上交通秩序，保障人身、财产安全，根据《中华人民共和国内河交通安全管理条例》和有关法律、行政法规，结合本省实际，制定本条例。
并列立法目的与制定依据
-/
def check_43af8a84b3e8_1 : Rule :=
  ⟨"加强水上交通安全管理", "维护水上交通秩序", ["保障人身、财产安全"], (some "根据《中华人民共和国内河交通安全管理条例》和有关法律、行政法规"), (some "结合本省实际")⟩
theorem rule_43af8a84b3e8_1 (e : Evidence) :
    review check_43af8a84b3e8_1 e = .allSupported ↔ aligned check_43af8a84b3e8_1 e :=
  allSupported_iff check_43af8a84b3e8_1 e
example : tests check_43af8a84b3e8_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《安徽省水工程管理和保护条例》
https://flk.npc.gov.cn/detail?id=ff8081818073c95d0180745981410ce2
原文节选
第一条（节选）　为了加强水工程管理和保护，保障水工程的安全与正常运行，发挥水工程功能和效益，促进经济和社会可持续发展，根据有关法律、行政法规，结合本省实际，制定本条例。
并列立法目的与制定依据
-/
def check_8c4a1da34f05_1 : Rule :=
  ⟨"加强水工程管理和保护", "保障水工程的安全与正常运行", ["发挥水工程功能和效益", "促进经济和社会可持续发展"], (some "根据有关法律、行政法规"), (some "结合本省实际")⟩
theorem rule_8c4a1da34f05_1 (e : Evidence) :
    review check_8c4a1da34f05_1 e = .allSupported ↔ aligned check_8c4a1da34f05_1 e :=
  allSupported_iff check_8c4a1da34f05_1 e
example : tests check_8c4a1da34f05_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《安徽省法律援助条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601966160b0f942fa
原文节选
第一条（节选）　为了规范和促进法律援助工作，保障公民和有关当事人的合法权益，保障法律正确实施，维护社会公平正义，根据《中华人民共和国法律援助法》和有关法律、行政法规，结合本省实际，制定本条例。
并列立法目的与制定依据
-/
def check_fedb2f4f837a_1 : Rule :=
  ⟨"规范和促进法律援助工作", "保障公民和有关当事人的合法权益", ["保障法律正确实施", "维护社会公平正义"], (some "根据《中华人民共和国法律援助法》和有关法律、行政法规"), (some "结合本省实际")⟩
theorem rule_fedb2f4f837a_1 (e : Evidence) :
    review check_fedb2f4f837a_1 e = .allSupported ↔ aligned check_fedb2f4f837a_1 e :=
  allSupported_iff check_fedb2f4f837a_1 e
example : tests check_fedb2f4f837a_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《安徽省消费者权益保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612834a96f74b3
原文节选
第一条（节选）　为了保护消费者的合法权益，维护社会经济秩序，根据《中华人民共和国消费者权益保护法》等有关法律、行政法规，结合本省实际，制定本条例。
并列立法目的与制定依据
-/
def check_eb3019d1c5c5_1 : Rule :=
  ⟨"保护消费者的合法权益", "维护社会经济秩序", [], (some "根据《中华人民共和国消费者权益保护法》等有关法律、行政法规"), (some "结合本省实际")⟩
theorem rule_eb3019d1c5c5_1 (e : Evidence) :
    review check_eb3019d1c5c5_1 e = .allSupported ↔ aligned check_eb3019d1c5c5_1 e :=
  allSupported_iff check_eb3019d1c5c5_1 e
example : tests check_eb3019d1c5c5_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《安徽省消防条例》
https://flk.npc.gov.cn/detail?id=ff80818182fddabe01831becf3f46010
原文节选
第一条（节选）　为了预防火灾和减少火灾危害，加强应急救援工作，保护人身、财产安全，维护公共安全，根据《中华人民共和国消防法》和有关法律、行政法规，结合本省实际，制定本条例。
并列立法目的与制定依据
-/
def check_797aea3f5e44_1 : Rule :=
  ⟨"预防火灾和减少火灾危害", "加强应急救援工作", ["保护人身、财产安全", "维护公共安全"], (some "根据《中华人民共和国消防法》和有关法律、行政法规"), (some "结合本省实际")⟩
theorem rule_797aea3f5e44_1 (e : Evidence) :
    review check_797aea3f5e44_1 e = .allSupported ↔ aligned check_797aea3f5e44_1 e :=
  allSupported_iff check_797aea3f5e44_1 e
example : tests check_797aea3f5e44_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《安徽省淮河流域水污染防治条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba65c68cf70167ddbf68c33e78
原文节选
第一条（节选）　为了防治淮河流域水污染，保障人民身体健康，合理开发利用水资源,推进生态文明建设，促进经济社会可持续发展，根据《中华人民共和国环境保护法》《中华人民共和国水污染防治法》，结合我省淮河流域的实际情况，制定本条例。
并列立法目的与制定依据
-/
def check_4cf22a455649_1 : Rule :=
  ⟨"防治淮河流域水污染", "保障人民身体健康", ["合理开发利用水资源,推进生态文明建设", "促进经济社会可持续发展"], (some "根据《中华人民共和国环境保护法》《中华人民共和国水污染防治法》"), (some "结合我省淮河流域的实际情况")⟩
theorem rule_4cf22a455649_1 (e : Evidence) :
    review check_4cf22a455649_1 e = .allSupported ↔ aligned check_4cf22a455649_1 e :=
  allSupported_iff check_4cf22a455649_1 e
example : tests check_4cf22a455649_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《安徽省湖泊管理保护条例》
https://flk.npc.gov.cn/detail?id=ff8081818073c77c018074626aaa0fe9
原文节选
第一条（节选）　为了加强湖泊管理和保护，防止湖泊面积、容积减少，保护水资源，防治水污染，改善水环境，修复水生态，促进经济社会可持续发展，根据《中华人民共和国水法》和有关法律、行政法规，结合本省实际，制定本条例。
并列立法目的与制定依据
-/
def check_859254ef0180_1 : Rule :=
  ⟨"加强湖泊管理和保护", "防止湖泊面积、容积减少", ["保护水资源", "防治水污染", "改善水环境", "修复水生态", "促进经济社会可持续发展"], (some "根据《中华人民共和国水法》和有关法律、行政法规"), (some "结合本省实际")⟩
theorem rule_859254ef0180_1 (e : Evidence) :
    review check_859254ef0180_1 e = .allSupported ↔ aligned check_859254ef0180_1 e :=
  allSupported_iff check_859254ef0180_1 e
example : tests check_859254ef0180_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《安徽省物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697220019b8be286b00da5
原文节选
第一条（节选）　为了规范物业管理活动，提升物业服务质量，维护物业管理各方的合法权益，营造良好的居住和工作环境，根据《中华人民共和国民法典》、国务院《物业管理条例》和有关法律、行政法规，结合本省实际，制定本条例。
并列立法目的与制定依据
-/
def check_4e5abe519af4_1 : Rule :=
  ⟨"规范物业管理活动", "提升物业服务质量", ["维护物业管理各方的合法权益", "营造良好的居住和工作环境"], (some "根据《中华人民共和国民法典》、国务院《物业管理条例》和有关法律、行政法规"), (some "结合本省实际")⟩
theorem rule_4e5abe519af4_1 (e : Evidence) :
    review check_4e5abe519af4_1 e = .allSupported ↔ aligned check_4e5abe519af4_1 e :=
  allSupported_iff check_4e5abe519af4_1 e
example : tests check_4e5abe519af4_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《安徽省环境保护条例》
https://flk.npc.gov.cn/detail?id=ff808181927f093101941afe47786812
原文节选
第一条（节选）　为了保护和改善环境，防治污染和其他公害，保障公众健康，推进生态文明建设，促进人与自然和谐共生，促进经济社会可持续发展，建设美丽安徽，根据《中华人民共和国环境保护法》和其他有关法律、行政法规，结合本省实际，制定本条例。
并列立法目的与制定依据
-/
def check_9818ce7a0287_1 : Rule :=
  ⟨"保护和改善环境", "防治污染和其他公害", ["保障公众健康", "推进生态文明建设", "促进人与自然和谐共生", "促进经济社会可持续发展", "建设美丽安徽"], (some "根据《中华人民共和国环境保护法》和其他有关法律、行政法规"), (some "结合本省实际")⟩
theorem rule_9818ce7a0287_1 (e : Evidence) :
    review check_9818ce7a0287_1 e = .allSupported ↔ aligned check_9818ce7a0287_1 e :=
  allSupported_iff check_9818ce7a0287_1 e
example : tests check_9818ce7a0287_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《安徽省生活垃圾分类管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817dc2b0a3017dc60ac8b306b3
原文节选
第一条（节选）　为了加强生活垃圾分类管理，改善人居环境，维护生态安全，促进经济社会可持续发展，根据《中华人民共和国固体废物污染环境防治法》和有关法律、行政法规，结合本省实际，制定本条例。
并列立法目的与制定依据
-/
def check_10eb88f5813f_1 : Rule :=
  ⟨"加强生活垃圾分类管理", "改善人居环境", ["维护生态安全", "促进经济社会可持续发展"], (some "根据《中华人民共和国固体废物污染环境防治法》和有关法律、行政法规"), (some "结合本省实际")⟩
theorem rule_10eb88f5813f_1 (e : Evidence) :
    review check_10eb88f5813f_1 e = .allSupported ↔ aligned check_10eb88f5813f_1 e :=
  allSupported_iff check_10eb88f5813f_1 e
example : tests check_10eb88f5813f_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《安徽省电力设施和电能保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d9e8e418d1
原文节选
第一条（节选）　为了保障电力安全运行，规范供用电秩序，维护公共安全和公共利益，根据《中华人民共和国电力法》和有关法律、行政法规，结合本省实际，制定本条例。
并列立法目的与制定依据
-/
def check_d623e5a040e0_1 : Rule :=
  ⟨"保障电力安全运行", "规范供用电秩序", ["维护公共安全和公共利益"], (some "根据《中华人民共和国电力法》和有关法律、行政法规"), (some "结合本省实际")⟩
theorem rule_d623e5a040e0_1 (e : Evidence) :
    review check_d623e5a040e0_1 e = .allSupported ↔ aligned check_d623e5a040e0_1 e :=
  allSupported_iff check_d623e5a040e0_1 e
example : tests check_d623e5a040e0_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《安徽省电动自行车管理条例》
https://flk.npc.gov.cn/detail?id=ff80818185c453880185c7849bd606b7
原文节选
第一条（节选）　为了加强电动自行车管理，维护道路交通秩序，引导文明出行，预防和减少事故，保护人身、财产安全，根据《中华人民共和国道路交通安全法》和有关法律、行政法规，结合本省实际，制定本条例。
并列立法目的与制定依据
-/
def check_8b0b2a698710_1 : Rule :=
  ⟨"加强电动自行车管理", "维护道路交通秩序", ["引导文明出行", "预防和减少事故", "保护人身、财产安全"], (some "根据《中华人民共和国道路交通安全法》和有关法律、行政法规"), (some "结合本省实际")⟩
theorem rule_8b0b2a698710_1 (e : Evidence) :
    review check_8b0b2a698710_1 e = .allSupported ↔ aligned check_8b0b2a698710_1 e :=
  allSupported_iff check_8b0b2a698710_1 e
example : tests check_8b0b2a698710_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《安徽省畜产品质量安全管理条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d4301760759728f3655
原文节选
第一条（节选）　为了规范畜产品质量安全管理，保障人体健康和生命安全，促进畜牧业发展，根据有关法律、行政法规，结合本省实际，制定本条例。
并列立法目的与制定依据
-/
def check_5bf7acbd44e9_1 : Rule :=
  ⟨"规范畜产品质量安全管理", "保障人体健康和生命安全", ["促进畜牧业发展"], (some "根据有关法律、行政法规"), (some "结合本省实际")⟩
theorem rule_5bf7acbd44e9_1 (e : Evidence) :
    review check_5bf7acbd44e9_1 e = .allSupported ↔ aligned check_5bf7acbd44e9_1 e :=
  allSupported_iff check_5bf7acbd44e9_1 e
example : tests check_5bf7acbd44e9_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《安徽省知识产权保护和促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b3aa019ecf53950c1188
原文节选
第一条（节选）　为了全面加强知识产权保护，激发创新创造活力，建设知识产权强省，培育和发展新质生产力，服务高质量发展，根据有关法律、行政法规，结合本省实际，制定本条例。
并列立法目的与制定依据
-/
def check_ba9d82092c0d_1 : Rule :=
  ⟨"全面加强知识产权保护", "激发创新创造活力", ["建设知识产权强省", "培育和发展新质生产力", "服务高质量发展"], (some "根据有关法律、行政法规"), (some "结合本省实际")⟩
theorem rule_ba9d82092c0d_1 (e : Evidence) :
    review check_ba9d82092c0d_1 e = .allSupported ↔ aligned check_ba9d82092c0d_1 e :=
  allSupported_iff check_ba9d82092c0d_1 e
example : tests check_ba9d82092c0d_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《安徽省矿产资源管理办法》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612841bba4013c
原文节选
第一条（节选）　为了加强矿产资源勘查、合理开发、有效利用和保护工作，维护矿业秩序，促进可持续发展，根据《中华人民共和国矿产资源法》和国务院《矿产资源勘查区块登记管理办法》、《矿产资源开采登记管理办法》、《探矿权采矿权转让管理办法》及有关法律、法规，结合本省实际，制定本办法。
并列立法目的与制定依据
-/
def check_a5e857bb1b65_1 : Rule :=
  ⟨"加强矿产资源勘查、合理开发、有效利用和保护工作", "维护矿业秩序", ["促进可持续发展"], (some "根据《中华人民共和国矿产资源法》和国务院《矿产资源勘查区块登记管理办法》、《矿产资源开采登记管理办法》、《探矿权采矿权转让管理办法》及有关法律、法规"), (some "结合本省实际")⟩
theorem rule_a5e857bb1b65_1 (e : Evidence) :
    review check_a5e857bb1b65_1 e = .allSupported ↔ aligned check_a5e857bb1b65_1 e :=
  allSupported_iff check_a5e857bb1b65_1 e
example : tests check_a5e857bb1b65_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《安徽省矿区生态保护修复条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b493019ecf4a49295e9d
原文节选
第一条（节选）　为了加强矿区生态保护修复，推进生态文明建设，促进经济社会可持续发展，根据《中华人民共和国生态环境法典》《中华人民共和国矿产资源法》和有关法律、行政法规，结合本省实际，制定本条例。
并列立法目的与制定依据
-/
def check_113bc7058f59_1 : Rule :=
  ⟨"加强矿区生态保护修复", "推进生态文明建设", ["促进经济社会可持续发展"], (some "根据《中华人民共和国生态环境法典》《中华人民共和国矿产资源法》和有关法律、行政法规"), (some "结合本省实际")⟩
theorem rule_113bc7058f59_1 (e : Evidence) :
    review check_113bc7058f59_1 e = .allSupported ↔ aligned check_113bc7058f59_1 e :=
  allSupported_iff check_113bc7058f59_1 e
example : tests check_113bc7058f59_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《安徽省科学技术协会条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127ceb7a80ea4
原文节选
第一条（节选）　为了发挥科学技术协会（以下简称科协）在实施科教兴皖和可持续发展战略中的作用，维护科协的合法权益，根据国家有关法律、法规，结合本省实际，制定本条例。
并列立法目的与制定依据
-/
def check_ac090430a75e_1 : Rule :=
  ⟨"发挥科学技术协会（以下简称科协）在实施科教兴皖和可持续发展战略中的作用", "维护科协的合法权益", [], (some "根据国家有关法律、法规"), (some "结合本省实际")⟩
theorem rule_ac090430a75e_1 (e : Evidence) :
    review check_ac090430a75e_1 e = .allSupported ↔ aligned check_ac090430a75e_1 e :=
  allSupported_iff check_ac090430a75e_1 e
example : tests check_ac090430a75e_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《安徽省科学技术普及条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c837790918
原文节选
第一条（节选）　为了加强科学技术普及工作，提高公民的科学文化素质，增强自主创新能力，推动经济发展和社会进步，根据《中华人民共和国科学技术普及法》和有关法律、行政法规，结合本省实际，制定本条例。
并列立法目的与制定依据
-/
def check_253f3f6f4997_1 : Rule :=
  ⟨"加强科学技术普及工作", "提高公民的科学文化素质", ["增强自主创新能力", "推动经济发展和社会进步"], (some "根据《中华人民共和国科学技术普及法》和有关法律、行政法规"), (some "结合本省实际")⟩
theorem rule_253f3f6f4997_1 (e : Evidence) :
    review check_253f3f6f4997_1 e = .allSupported ↔ aligned check_253f3f6f4997_1 e :=
  allSupported_iff check_253f3f6f4997_1 e
example : tests check_253f3f6f4997_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《安徽省粮食作物生长期保护规定》
https://flk.npc.gov.cn/detail?id=ff80818182fddda501831bda3db96d02
原文节选
第一条（节选）　为加强粮食作物生长期保护，保障粮食安全，根据有关法律、行政法规，结合本省实际，制定本规定。
并列立法目的与制定依据
-/
def check_93a8f2147b5d_1 : Rule :=
  ⟨"加强粮食作物生长期保护", "保障粮食安全", [], (some "根据有关法律、行政法规"), (some "结合本省实际")⟩
theorem rule_93a8f2147b5d_1 (e : Evidence) :
    review check_93a8f2147b5d_1 e = .allSupported ↔ aligned check_93a8f2147b5d_1 e :=
  allSupported_iff check_93a8f2147b5d_1 e
example : tests check_93a8f2147b5d_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《安徽省老年教育条例》
https://flk.npc.gov.cn/detail?id=ff8081818073c85f0180746ce30111be
原文节选
第一条（节选）　为了保障老年人受教育权利，促进老年教育事业发展，构建老有所学的终身学习体系，积极应对人口老龄化，根据《中华人民共和国教育法》《中华人民共和国老年人权益保障法》等有关法律、行政法规，结合本省实际，制定本条例。
并列立法目的与制定依据
-/
def check_43e4e6395104_1 : Rule :=
  ⟨"保障老年人受教育权利", "促进老年教育事业发展", ["构建老有所学的终身学习体系", "积极应对人口老龄化"], (some "根据《中华人民共和国教育法》《中华人民共和国老年人权益保障法》等有关法律、行政法规"), (some "结合本省实际")⟩
theorem rule_43e4e6395104_1 (e : Evidence) :
    review check_43e4e6395104_1 e = .allSupported ↔ aligned check_43e4e6395104_1 e :=
  allSupported_iff check_43e4e6395104_1 e
example : tests check_43e4e6395104_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《安徽省自建房屋安全管理条例》
https://flk.npc.gov.cn/detail?id=ff808181844230ec01856099b6b07071
原文节选
第一条（节选）　为了加强自建房屋的安全管理，保障人民群众生命和财产安全，维护公共安全和社会秩序，根据有关法律、行政法规，结合本省实际，制定本条例。
并列立法目的与制定依据
-/
def check_79468768a60d_1 : Rule :=
  ⟨"加强自建房屋的安全管理", "保障人民群众生命和财产安全", ["维护公共安全和社会秩序"], (some "根据有关法律、行政法规"), (some "结合本省实际")⟩
theorem rule_79468768a60d_1 (e : Evidence) :
    review check_79468768a60d_1 e = .allSupported ↔ aligned check_79468768a60d_1 e :=
  allSupported_iff check_79468768a60d_1 e
example : tests check_79468768a60d_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《安徽省节约用水条例》
https://flk.npc.gov.cn/detail?id=ff8081818073c95d0180746099a80f3e
原文节选
第一条（节选）　为了促进节约用水，科学合理利用水资源，保障经济社会可持续发展，根据《中华人民共和国水法》和有关法律、行政法规，结合本省实际，制定本条例。
并列立法目的与制定依据
-/
def check_bbd6fd231906_1 : Rule :=
  ⟨"促进节约用水", "科学合理利用水资源", ["保障经济社会可持续发展"], (some "根据《中华人民共和国水法》和有关法律、行政法规"), (some "结合本省实际")⟩
theorem rule_bbd6fd231906_1 (e : Evidence) :
    review check_bbd6fd231906_1 e = .allSupported ↔ aligned check_bbd6fd231906_1 e :=
  allSupported_iff check_bbd6fd231906_1 e
example : tests check_bbd6fd231906_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《安徽省节约能源条例》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d01744c32d8c408ba
原文节选
第一条（节选）　为了节约能源，提高能源利用效率，保护和改善环境，加强生态文明建设，促进经济社会全面协调可持续发展，根据《中华人民共和国节约能源法》和有关法律、行政法规，结合本省实际，制定本条例。
并列立法目的与制定依据
-/
def check_2b082d3eb167_1 : Rule :=
  ⟨"节约能源", "提高能源利用效率", ["保护和改善环境", "加强生态文明建设", "促进经济社会全面协调可持续发展"], (some "根据《中华人民共和国节约能源法》和有关法律、行政法规"), (some "结合本省实际")⟩
theorem rule_2b082d3eb167_1 (e : Evidence) :
    review check_2b082d3eb167_1 e = .allSupported ↔ aligned check_2b082d3eb167_1 e :=
  allSupported_iff check_2b082d3eb167_1 e
example : tests check_2b082d3eb167_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《安徽省街道人大工作条例》
https://flk.npc.gov.cn/detail?id=ff808181842c27da01843dbfceb63008
原文节选
第一条（节选）　为了加强和规范街道人大工作，推进基层民主法治建设，发展全过程人民民主，根据《中华人民共和国地方各级人民代表大会和地方各级人民政府组织法》和有关法律规定，结合本省实际，制定本条例。
并列立法目的与制定依据
-/
def check_ec58fb61238f_1 : Rule :=
  ⟨"加强和规范街道人大工作", "推进基层民主法治建设", ["发展全过程人民民主"], (some "根据《中华人民共和国地方各级人民代表大会和地方各级人民政府组织法》和有关法律规定"), (some "结合本省实际")⟩
theorem rule_ec58fb61238f_1 (e : Evidence) :
    review check_ec58fb61238f_1 e = .allSupported ↔ aligned check_ec58fb61238f_1 e :=
  allSupported_iff check_ec58fb61238f_1 e
example : tests check_ec58fb61238f_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《安徽省见义勇为人员奖励和保障条例》
https://flk.npc.gov.cn/detail?id=ff8081817d2768fd017d27e99c330386
原文节选
第一条（节选）　为了培育和践行社会主义核心价值观，促进社会主义精神文明建设，弘扬社会正气，规范见义勇为人员奖励和保障工作，根据有关法律、行政法规，结合本省实际，制定本条例。
并列立法目的与制定依据
-/
def check_24a5bc6495e9_1 : Rule :=
  ⟨"培育和践行社会主义核心价值观", "促进社会主义精神文明建设", ["弘扬社会正气", "规范见义勇为人员奖励和保障工作"], (some "根据有关法律、行政法规"), (some "结合本省实际")⟩
theorem rule_24a5bc6495e9_1 (e : Evidence) :
    review check_24a5bc6495e9_1 e = .allSupported ↔ aligned check_24a5bc6495e9_1 e :=
  allSupported_iff check_24a5bc6495e9_1 e
example : tests check_24a5bc6495e9_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《安徽省计量监督管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ec06260477a74
原文节选
第一条（节选）　为了加强计量监督管理，保障国家计量单位制的统一和量值的准确可靠，保护消费者和经营者的合法权益，维护社会经济秩序，促进经济和社会发展，根据《中华人民共和国计量法》《中华人民共和国计量法实施细则》，结合本省实际，制定本条例。
并列立法目的与制定依据
-/
def check_e8ba5ef856ed_1 : Rule :=
  ⟨"加强计量监督管理", "保障国家计量单位制的统一和量值的准确可靠", ["保护消费者和经营者的合法权益", "维护社会经济秩序", "促进经济和社会发展"], (some "根据《中华人民共和国计量法》《中华人民共和国计量法实施细则》"), (some "结合本省实际")⟩
theorem rule_e8ba5ef856ed_1 (e : Evidence) :
    review check_e8ba5ef856ed_1 e = .allSupported ↔ aligned check_e8ba5ef856ed_1 e :=
  allSupported_iff check_e8ba5ef856ed_1 e
example : tests check_e8ba5ef856ed_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《安徽省财政监督条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e5be6124d5
原文节选
第一条（节选）　为了加强财政监督，维护财经秩序，保障政府性资金安全规范有效使用，根据《中华人民共和国预算法》、《中华人民共和国会计法》、国务院《财政违法行为处罚处分条例》和有关法律、行政法规，结合本省实际，制定本条例。
并列立法目的与制定依据
-/
def check_76ddd516d4d6_1 : Rule :=
  ⟨"加强财政监督", "维护财经秩序", ["保障政府性资金安全规范有效使用"], (some "根据《中华人民共和国预算法》、《中华人民共和国会计法》、国务院《财政违法行为处罚处分条例》和有关法律、行政法规"), (some "结合本省实际")⟩
theorem rule_76ddd516d4d6_1 (e : Evidence) :
    review check_76ddd516d4d6_1 e = .allSupported ↔ aligned check_76ddd516d4d6_1 e :=
  allSupported_iff check_76ddd516d4d6_1 e
example : tests check_76ddd516d4d6_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《安徽省质量促进条例》
https://flk.npc.gov.cn/detail?id=ff80818185c455590185c777f76b0e5f
原文节选
第一条（节选）　为了实施质量强国战略，建设质量强省，促进经济社会高质量发展，根据有关法律、行政法规，结合本省实际，制定本条例。
并列立法目的与制定依据
-/
def check_9caecd392556_1 : Rule :=
  ⟨"实施质量强国战略", "建设质量强省", ["促进经济社会高质量发展"], (some "根据有关法律、行政法规"), (some "结合本省实际")⟩
theorem rule_9caecd392556_1 (e : Evidence) :
    review check_9caecd392556_1 e = .allSupported ↔ aligned check_9caecd392556_1 e :=
  allSupported_iff check_9caecd392556_1 e
example : tests check_9caecd392556_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《安徽省道路运输管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697220019ba05a3de14a07
原文节选
第一条（节选）　为了规范道路运输市场秩序，保障道路运输安全，保护道路运输当事人的合法权益，促进道路运输业的健康发展，根据《中华人民共和国道路运输条例》等有关法律、行政法规，结合本省实际，制定本条例。
并列立法目的与制定依据
-/
def check_36842c2a0965_1 : Rule :=
  ⟨"规范道路运输市场秩序", "保障道路运输安全", ["保护道路运输当事人的合法权益", "促进道路运输业的健康发展"], (some "根据《中华人民共和国道路运输条例》等有关法律、行政法规"), (some "结合本省实际")⟩
theorem rule_36842c2a0965_1 (e : Evidence) :
    review check_36842c2a0965_1 e = .allSupported ↔ aligned check_36842c2a0965_1 e :=
  allSupported_iff check_36842c2a0965_1 e
example : tests check_36842c2a0965_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《安徽省邮政条例》
https://flk.npc.gov.cn/detail?id=ff8080816ecb2302016ecef5cf160d66
原文节选
第一条（节选）　为了保障邮政普遍服务和特殊服务，加强对邮政市场的监督管理，保护用户合法权益，促进邮政业健康发展，根据《中华人民共和国邮政法》和有关法律、行政法规，结合本省实际，制定本条例。
并列立法目的与制定依据
-/
def check_38ca8aab94c8_1 : Rule :=
  ⟨"保障邮政普遍服务和特殊服务", "加强对邮政市场的监督管理", ["保护用户合法权益", "促进邮政业健康发展"], (some "根据《中华人民共和国邮政法》和有关法律、行政法规"), (some "结合本省实际")⟩
theorem rule_38ca8aab94c8_1 (e : Evidence) :
    review check_38ca8aab94c8_1 e = .allSupported ↔ aligned check_38ca8aab94c8_1 e :=
  allSupported_iff check_38ca8aab94c8_1 e
example : tests check_38ca8aab94c8_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《安徽省铁路安全管理条例》
https://flk.npc.gov.cn/detail?id=ff80818182fddabe01831be4c1525fca
原文节选
第一条（节选）　为了加强铁路安全管理，保障铁路运输安全和畅通，保护人身安全和财产安全，促进经济社会持续健康发展，根据《中华人民共和国铁路法》、国务院《铁路安全管理条例》和有关法律、行政法规，结合本省实际，制定本条例。
并列立法目的与制定依据
-/
def check_312269b9ddcc_1 : Rule :=
  ⟨"加强铁路安全管理", "保障铁路运输安全和畅通", ["保护人身安全和财产安全", "促进经济社会持续健康发展"], (some "根据《中华人民共和国铁路法》、国务院《铁路安全管理条例》和有关法律、行政法规"), (some "结合本省实际")⟩
theorem rule_312269b9ddcc_1 (e : Evidence) :
    review check_312269b9ddcc_1 e = .allSupported ↔ aligned check_312269b9ddcc_1 e :=
  allSupported_iff check_312269b9ddcc_1 e
example : tests check_312269b9ddcc_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《安徽省长江船舶污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081818a1cb3c3018a200e3c6c05a2
原文节选
第一条（节选）　为了加强长江水域船舶污染防治，保护长江水域生态环境，推进生态文明建设，促进高质量发展，根据《中华人民共和国长江保护法》《中华人民共和国水污染防治法》《中华人民共和国大气污染防治法》和有关法律、行政法规，结合本省实际，制定本条例。
并列立法目的与制定依据
-/
def check_a0207cd7bf41_1 : Rule :=
  ⟨"加强长江水域船舶污染防治", "保护长江水域生态环境", ["推进生态文明建设", "促进高质量发展"], (some "根据《中华人民共和国长江保护法》《中华人民共和国水污染防治法》《中华人民共和国大气污染防治法》和有关法律、行政法规"), (some "结合本省实际")⟩
theorem rule_a0207cd7bf41_1 (e : Evidence) :
    review check_a0207cd7bf41_1 e = .allSupported ↔ aligned check_a0207cd7bf41_1 e :=
  allSupported_iff check_a0207cd7bf41_1 e
example : tests check_a0207cd7bf41_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《安徽省集体合同条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c4e48a05b8
原文节选
第一条（节选）　为明确集体合同双方当事人的权利和义务，保护劳动者的合法权益，规范、促进和保障集体合同制度的实施，构建和发展和谐稳定的劳动关系，根据《中华人民共和国劳动法》、《中华人民共和国劳动合同法》、《中华人民共和国工会法》和有关法律、行政法规的规定，结合本省实际，制定本条例。
并列立法目的与制定依据
-/
def check_cd8f31594cfb_1 : Rule :=
  ⟨"明确集体合同双方当事人的权利和义务", "保护劳动者的合法权益", ["规范、促进和保障集体合同制度的实施", "构建和发展和谐稳定的劳动关系"], (some "根据《中华人民共和国劳动法》、《中华人民共和国劳动合同法》、《中华人民共和国工会法》和有关法律、行政法规的规定"), (some "结合本省实际")⟩
theorem rule_cd8f31594cfb_1 (e : Evidence) :
    review check_cd8f31594cfb_1 e = .allSupported ↔ aligned check_cd8f31594cfb_1 e :=
  allSupported_iff check_cd8f31594cfb_1 e
example : tests check_cd8f31594cfb_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《安徽省非物质文化遗产条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d8ba2617a5
原文节选
第一条（节选）　为了保护非物质文化遗产，继承和弘扬优秀传统文化，推进文化强省建设，根据《中华人民共和国非物质文化遗产法》和有关法律、行政法规，结合本省实际，制定本条例。
并列立法目的与制定依据
-/
def check_68013b865e6c_1 : Rule :=
  ⟨"保护非物质文化遗产", "继承和弘扬优秀传统文化", ["推进文化强省建设"], (some "根据《中华人民共和国非物质文化遗产法》和有关法律、行政法规"), (some "结合本省实际")⟩
theorem rule_68013b865e6c_1 (e : Evidence) :
    review check_68013b865e6c_1 e = .allSupported ↔ aligned check_68013b865e6c_1 e :=
  allSupported_iff check_68013b865e6c_1 e
example : tests check_68013b865e6c_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《安徽省非税收入管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612822176f63f6
原文节选
第一条（节选）　为了规范非税收入管理，健全公共财政职能，保护公民、法人和其他组织的合法权益，根据《中华人民共和国预算法》和有关法律、行政法规，结合本省实际，制定本条例。
并列立法目的与制定依据
-/
def check_375558b297a5_1 : Rule :=
  ⟨"规范非税收入管理", "健全公共财政职能", ["保护公民、法人和其他组织的合法权益"], (some "根据《中华人民共和国预算法》和有关法律、行政法规"), (some "结合本省实际")⟩
theorem rule_375558b297a5_1 (e : Evidence) :
    review check_375558b297a5_1 e = .allSupported ↔ aligned check_375558b297a5_1 e :=
  allSupported_iff check_375558b297a5_1 e
example : tests check_375558b297a5_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《安徽省食品安全条例》
https://flk.npc.gov.cn/detail?id=ff8080817208270701724fe9651426bb
原文节选
第一条（节选）　为了保证食品安全，保障公众生命安全和身体健康，根据《中华人民共和国食品安全法》和有关法律、行政法规，结合本省实际，制定本条例。
并列立法目的与制定依据
-/
def check_fc44524b33ec_1 : Rule :=
  ⟨"保证食品安全", "保障公众生命安全和身体健康", [], (some "根据《中华人民共和国食品安全法》和有关法律、行政法规"), (some "结合本省实际")⟩
theorem rule_fc44524b33ec_1 (e : Evidence) :
    review check_fc44524b33ec_1 e = .allSupported ↔ aligned check_fc44524b33ec_1 e :=
  allSupported_iff check_fc44524b33ec_1 e
example : tests check_fc44524b33ec_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《安徽省饮用水水源环境保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127cb4f050ba3
原文节选
第一条（节选）　为了加强饮用水水源环境保护，保障饮用水安全，根据《中华人民共和国水污染防治法》和其他有关法律、行政法规，结合本省实际，制定本条例。
并列立法目的与制定依据
-/
def check_18b619e11c8a_1 : Rule :=
  ⟨"加强饮用水水源环境保护", "保障饮用水安全", [], (some "根据《中华人民共和国水污染防治法》和其他有关法律、行政法规"), (some "结合本省实际")⟩
theorem rule_18b619e11c8a_1 (e : Evidence) :
    review check_18b619e11c8a_1 e = .allSupported ↔ aligned check_18b619e11c8a_1 e :=
  allSupported_iff check_18b619e11c8a_1 e
example : tests check_18b619e11c8a_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《巢湖流域水污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c1016fcad96f3616cb
原文节选
第一条（节选）　为了保护和改善巢湖流域环境，防治水污染，保护水生态，建设绿色发展的美丽巢湖，根据《中华人民共和国环境保护法》《中华人民共和国水污染防治法》和有关法律、行政法规，结合实际，制定本条例。
并列立法目的与制定依据
-/
def check_f2a9deaf6849_1 : Rule :=
  ⟨"保护和改善巢湖流域环境", "防治水污染", ["保护水生态", "建设绿色发展的美丽巢湖"], (some "根据《中华人民共和国环境保护法》《中华人民共和国水污染防治法》和有关法律、行政法规"), (some "结合实际")⟩
theorem rule_f2a9deaf6849_1 (e : Evidence) :
    review check_f2a9deaf6849_1 e = .allSupported ↔ aligned check_f2a9deaf6849_1 e :=
  allSupported_iff check_f2a9deaf6849_1 e
example : tests check_f2a9deaf6849_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

end LocalLaw.Supplement

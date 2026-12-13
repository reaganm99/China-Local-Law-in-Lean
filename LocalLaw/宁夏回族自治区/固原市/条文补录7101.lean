import LocalLaw.StatedAims

/- 第一条的立法目的按并列短语分项建模，不给目的排序或赋权。
制定依据和地方实际另列为背景。给定同一方案对各目的的影响，区分支持、冲突和证据不足。
这只是目的对照，不由此认定具体义务、效力或方案合法性。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.StatedAims

/- 《固原古城遗址保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a036e7919225bb
原文节选
第一条（节选）　为了加强固原古城遗址的保护，传承和弘扬历史文脉，根据有关法律法规，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_0f3af937d1a9_1 : Rule :=
  ⟨"加强固原古城遗址的保护", "传承和弘扬历史文脉", [], (some "根据有关法律法规"), (some "结合本市实际")⟩
theorem rule_0f3af937d1a9_1 (e : Evidence) :
    review check_0f3af937d1a9_1 e = .allSupported ↔ aligned check_0f3af937d1a9_1 e :=
  allSupported_iff check_0f3af937d1a9_1 e
example : tests check_0f3af937d1a9_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《固原市人民代表大会及其常务委员会立法程序规定》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128307eb47407
原文节选
第一条（节选）　为了规范地方立法活动，提高地方立法质量，根据《中华人民共和国地方各级人民代表大会和地方各级人民政府组织法》《中华人民共和国立法法》和《宁夏回族自治区人民代表大会及其常务委员会立法程序规定》等法律法规的规定，结合本市实际，制定本规定。
并列立法目的与制定依据
-/
def check_c1a3abfdb4f8_1 : Rule :=
  ⟨"规范地方立法活动", "提高地方立法质量", [], (some "根据《中华人民共和国地方各级人民代表大会和地方各级人民政府组织法》《中华人民共和国立法法》和《宁夏回族自治区人民代表大会及其常务委员会立法程序规定》等法律法规的规定"), (some "结合本市实际")⟩
theorem rule_c1a3abfdb4f8_1 (e : Evidence) :
    review check_c1a3abfdb4f8_1 e = .allSupported ↔ aligned check_c1a3abfdb4f8_1 e :=
  allSupported_iff check_c1a3abfdb4f8_1 e
example : tests check_c1a3abfdb4f8_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《固原市城市环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819014e99a01902f6d288108bc
原文节选
第一条（节选）　为了加强城市环境卫生管理，创造整洁、优美、文明的城市环境，根据有关法律、法规规定，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_e7fe43f9acce_1 : Rule :=
  ⟨"加强城市环境卫生管理", "创造整洁、优美、文明的城市环境", [], (some "根据有关法律、法规规定"), (some "结合本市实际")⟩
theorem rule_e7fe43f9acce_1 (e : Evidence) :
    review check_e7fe43f9acce_1 e = .allSupported ↔ aligned check_e7fe43f9acce_1 e :=
  allSupported_iff check_e7fe43f9acce_1 e
example : tests check_e7fe43f9acce_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《固原市清水河流域协同保护条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72c4f019a2a239c2c1150
原文节选
第一条（节选）　为了加强清水河流域协同保护，推进流域综合治理，促进黄河流域生态保护和高质量发展，根据《中华人民共和国黄河保护法》等有关法律、法规，结合实际，制定本条例。
并列立法目的与制定依据
-/
def check_d2570a9d85b9_1 : Rule :=
  ⟨"加强清水河流域协同保护", "推进流域综合治理", ["促进黄河流域生态保护和高质量发展"], (some "根据《中华人民共和国黄河保护法》等有关法律、法规"), (some "结合实际")⟩
theorem rule_d2570a9d85b9_1 (e : Evidence) :
    review check_d2570a9d85b9_1 e = .allSupported ↔ aligned check_d2570a9d85b9_1 e :=
  allSupported_iff check_d2570a9d85b9_1 e
example : tests check_d2570a9d85b9_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《固原市移风易俗促进条例》
https://flk.npc.gov.cn/detail?id=ff80818198a7eafa0198f3c471886c81
原文节选
第一条（节选）　为了培育和践行社会主义核心价值观，倡导、弘扬文明新风，推进移风易俗促进工作法治化、常态化、规范化，根据有关法律、法规，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_52b903b3ab1c_1 : Rule :=
  ⟨"培育和践行社会主义核心价值观", "倡导、弘扬文明新风", ["推进移风易俗促进工作法治化、常态化、规范化"], (some "根据有关法律、法规"), (some "结合本市实际")⟩
theorem rule_52b903b3ab1c_1 (e : Evidence) :
    review check_52b903b3ab1c_1 e = .allSupported ↔ aligned check_52b903b3ab1c_1 e :=
  allSupported_iff check_52b903b3ab1c_1 e
example : tests check_52b903b3ab1c_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《固原市红色文化遗址保护条例》
https://flk.npc.gov.cn/detail?id=ff8080816f21a161016f36d6f28a64f3
原文节选
第一条（节选）　为了加强红色文化遗址保护，促进红色文化遗址资源合理利用，传承红色基因，弘扬社会主义核心价值观，根据《中华人民共和国文物保护法》《中华人民共和国公共文化服务保障法》等法律、法规的规定，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_131dc940e8c6_1 : Rule :=
  ⟨"加强红色文化遗址保护", "促进红色文化遗址资源合理利用", ["传承红色基因", "弘扬社会主义核心价值观"], (some "根据《中华人民共和国文物保护法》《中华人民共和国公共文化服务保障法》等法律、法规的规定"), (some "结合本市实际")⟩
theorem rule_131dc940e8c6_1 (e : Evidence) :
    review check_131dc940e8c6_1 e = .allSupported ↔ aligned check_131dc940e8c6_1 e :=
  allSupported_iff check_131dc940e8c6_1 e
example : tests check_131dc940e8c6_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

end LocalLaw.Supplement

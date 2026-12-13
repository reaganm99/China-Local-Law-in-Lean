import LocalLaw.StatedAims

/- 第一条的立法目的按并列短语分项建模，不给目的排序或赋权。
制定依据和地方实际另列为背景。给定同一方案对各目的的影响，区分支持、冲突和证据不足。
这只是目的对照，不由此认定具体义务、效力或方案合法性。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.StatedAims

/- 《吉林伊通火山群国家级自然保护区管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba681ce0d4016850625e340c86
原文节选
第一条（节选）　为加强对吉林伊通火山群国家级自然保护区(以下简称保护区)的保护和管理，保护自然遗迹和火山地质景观，发挥其在科研、科普、教学和旅游方面的作用，根据《中华人民共和国环境保护法》、《中华人民共和国自然保护区条例》，结合保护区实际，制定本条例。
并列立法目的与制定依据
-/
def check_812a4f9f750c_1 : Rule :=
  ⟨"加强对吉林伊通火山群国家级自然保护区(以下简称保护区)的保护和管理", "保护自然遗迹和火山地质景观", ["发挥其在科研、科普、教学和旅游方面的作用"], (some "根据《中华人民共和国环境保护法》、《中华人民共和国自然保护区条例》"), (some "结合保护区实际")⟩
theorem rule_812a4f9f750c_1 (e : Evidence) :
    review check_812a4f9f750c_1 e = .allSupported ↔ aligned check_812a4f9f750c_1 e :=
  allSupported_iff check_812a4f9f750c_1 e
example : tests check_812a4f9f750c_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《吉林省专利条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612821a64f6370
原文节选
第一条（节选）　为了保护专利权人的合法权益，鼓励发明创造，推动专利运用，提高创新能力，促进科学技术进步和经济社会发展，根据《中华人民共和国专利法》《中华人民共和国专利法实施细则》等法律、行政法规，结合本省实际，制定本条例。
并列立法目的与制定依据
-/
def check_8ba98cc32898_1 : Rule :=
  ⟨"保护专利权人的合法权益", "鼓励发明创造", ["推动专利运用", "提高创新能力", "促进科学技术进步和经济社会发展"], (some "根据《中华人民共和国专利法》《中华人民共和国专利法实施细则》等法律、行政法规"), (some "结合本省实际")⟩
theorem rule_8ba98cc32898_1 (e : Evidence) :
    review check_8ba98cc32898_1 e = .allSupported ↔ aligned check_8ba98cc32898_1 e :=
  allSupported_iff check_8ba98cc32898_1 e
example : tests check_8ba98cc32898_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《吉林省乡、民族乡、镇人民代表大会工作条例》
https://flk.npc.gov.cn/detail?id=ff8081818996d8fa0189a0cbfbd20fac
原文节选
第一条（节选）　为健全我省乡、民族乡、镇（以下简称乡镇）人民代表大会的组织和工作制度，保障和规范其行使职权，坚持和完善人民代表大会制度，保证人民当家作主，根据宪法和有关法律的规定，结合我省实际，制定本条例。
并列立法目的与制定依据
-/
def check_337714c0de42_1 : Rule :=
  ⟨"健全我省乡、民族乡、镇（以下简称乡镇）人民代表大会的组织和工作制度", "保障和规范其行使职权", ["坚持和完善人民代表大会制度", "保证人民当家作主"], (some "根据宪法和有关法律的规定"), (some "结合我省实际")⟩
theorem rule_337714c0de42_1 (e : Evidence) :
    review check_337714c0de42_1 e = .allSupported ↔ aligned check_337714c0de42_1 e :=
  allSupported_iff check_337714c0de42_1 e
example : tests check_337714c0de42_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《吉林省乡村振兴促进条例》
https://flk.npc.gov.cn/detail?id=ff8081817e581772017e7536aac77706
原文节选
第一条（节选）　为了全面实施乡村振兴战略，促进农业全面升级、农村全面进步、农民全面发展，加快农业农村现代化，根据《中华人民共和国乡村振兴促进法》等有关法律、行政法规，结合本省实际，制定本条例。
并列立法目的与制定依据
-/
def check_445e192f3103_1 : Rule :=
  ⟨"全面实施乡村振兴战略", "促进农业全面升级、农村全面进步、农民全面发展", ["加快农业农村现代化"], (some "根据《中华人民共和国乡村振兴促进法》等有关法律、行政法规"), (some "结合本省实际")⟩
theorem rule_445e192f3103_1 (e : Evidence) :
    review check_445e192f3103_1 e = .allSupported ↔ aligned check_445e192f3103_1 e :=
  allSupported_iff check_445e192f3103_1 e
example : tests check_445e192f3103_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《吉林省人力资源市场条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0192ade5628c623a
原文节选
第一条（节选）　为了规范人力资源市场活动，培育和发展人力资源市场，促进人力资源合理流动和优化配置，促进就业创业，推动经济社会高质量发展，根据《中华人民共和国就业促进法》《人力资源市场暂行条例》等有关法律、行政法规，结合本省实际，制定本条例。
并列立法目的与制定依据
-/
def check_e3d8dc5376ba_1 : Rule :=
  ⟨"规范人力资源市场活动", "培育和发展人力资源市场", ["促进人力资源合理流动和优化配置", "促进就业创业", "推动经济社会高质量发展"], (some "根据《中华人民共和国就业促进法》《人力资源市场暂行条例》等有关法律、行政法规"), (some "结合本省实际")⟩
theorem rule_e3d8dc5376ba_1 (e : Evidence) :
    review check_e3d8dc5376ba_1 e = .allSupported ↔ aligned check_e3d8dc5376ba_1 e :=
  allSupported_iff check_e3d8dc5376ba_1 e
example : tests check_e3d8dc5376ba_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《吉林省人参产业条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697249019b6e0378b01fe5
原文节选
第一条（节选）　为了保护和合理利用人参资源，促进人参产业高质量发展，根据国家有关法律、行政法规，结合本省实际，制定本条例。
并列立法目的与制定依据
-/
def check_2e4d9cf7473b_1 : Rule :=
  ⟨"保护和合理利用人参资源", "促进人参产业高质量发展", [], (some "根据国家有关法律、行政法规"), (some "结合本省实际")⟩
theorem rule_2e4d9cf7473b_1 (e : Evidence) :
    review check_2e4d9cf7473b_1 e = .allSupported ↔ aligned check_2e4d9cf7473b_1 e :=
  allSupported_iff check_2e4d9cf7473b_1 e
example : tests check_2e4d9cf7473b_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《吉林省人民代表大会代表建议、批评和意见办理条例》
https://flk.npc.gov.cn/detail?id=ff80818198a7ecd40198f0470d7a017b
原文节选
第一条（节选）　为了保障省人民代表大会代表（以下简称代表）依法行使提出对各方面工作的建议、批评和意见的权利，提高代表建议、批评和意见办理工作质量，更好发挥代表作用，根据有关法律，结合我省实际，制定本条例。
并列立法目的与制定依据
-/
def check_94d34cf9a1e6_1 : Rule :=
  ⟨"保障省人民代表大会代表（以下简称代表）依法行使提出对各方面工作的建议、批评和意见的权利", "提高代表建议、批评和意见办理工作质量", ["更好发挥代表作用"], (some "根据有关法律"), (some "结合我省实际")⟩
theorem rule_94d34cf9a1e6_1 (e : Evidence) :
    review check_94d34cf9a1e6_1 e = .allSupported ↔ aligned check_94d34cf9a1e6_1 e :=
  allSupported_iff check_94d34cf9a1e6_1 e
example : tests check_94d34cf9a1e6_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《吉林省人民代表大会常务委员会批准民族自治地方自治条例和单行条例工作程序的规定》
https://flk.npc.gov.cn/detail?id=ff808181971b897301975dd01e807091
原文节选
第一条（节选）　为了规范省人大常委会批准民族自治地方自治条例和单行条例工作程序，提高立法质量，根据《中华人民共和国立法法》等法律、法规，结合本省实际，制定本规定。
并列立法目的与制定依据
-/
def check_43fe1e81f13c_1 : Rule :=
  ⟨"规范省人大常委会批准民族自治地方自治条例和单行条例工作程序", "提高立法质量", [], (some "根据《中华人民共和国立法法》等法律、法规"), (some "结合本省实际")⟩
theorem rule_43fe1e81f13c_1 (e : Evidence) :
    review check_43fe1e81f13c_1 e = .allSupported ↔ aligned check_43fe1e81f13c_1 e :=
  allSupported_iff check_43fe1e81f13c_1 e
example : tests check_43fe1e81f13c_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《吉林省优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697249019b6e09d7952097
原文节选
第一条（节选）　为了持续优化营商环境，维护经营主体合法权益，激发经营主体活力，促进高质量发展，根据《中华人民共和国民营经济促进法》、《优化营商环境条例》等有关法律、行政法规，结合本省实际，制定本条例。
并列立法目的与制定依据
-/
def check_f3f86511181f_1 : Rule :=
  ⟨"持续优化营商环境", "维护经营主体合法权益", ["激发经营主体活力", "促进高质量发展"], (some "根据《中华人民共和国民营经济促进法》、《优化营商环境条例》等有关法律、行政法规"), (some "结合本省实际")⟩
theorem rule_f3f86511181f_1 (e : Evidence) :
    review check_f3f86511181f_1 e = .allSupported ↔ aligned check_f3f86511181f_1 e :=
  allSupported_iff check_f3f86511181f_1 e
example : tests check_f3f86511181f_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《吉林省促进科技成果转化条例》
https://flk.npc.gov.cn/detail?id=ff80818187c29b5001881f2e2a6f5df9
原文节选
第一条（节选）　为了实施创新驱动发展战略，促进科技成果转化为现实生产力，提高科技成果转化和产业化水平，规范科技成果转化活动，推动经济建设和社会发展，根据《中华人民共和国促进科技成果转化法》等有关法律法规，结合本省实际，制定本条例。
并列立法目的与制定依据
-/
def check_4624ad00a18e_1 : Rule :=
  ⟨"实施创新驱动发展战略", "促进科技成果转化为现实生产力", ["提高科技成果转化和产业化水平", "规范科技成果转化活动", "推动经济建设和社会发展"], (some "根据《中华人民共和国促进科技成果转化法》等有关法律法规"), (some "结合本省实际")⟩
theorem rule_4624ad00a18e_1 (e : Evidence) :
    review check_4624ad00a18e_1 e = .allSupported ↔ aligned check_4624ad00a18e_1 e :=
  allSupported_iff check_4624ad00a18e_1 e
example : tests check_4624ad00a18e_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《吉林省保健用品管理条例》
https://flk.npc.gov.cn/detail?id=ff80818198a7eafa0198eabb81cf40f2
原文节选
第一条（节选）　为了加强保健用品监督管理，规范和促进保健用品行业发展，保障公众使用安全和身体健康，根据有关法律、法规，结合本省实际，制定本条例。
并列立法目的与制定依据
-/
def check_ab354f853351_1 : Rule :=
  ⟨"加强保健用品监督管理", "规范和促进保健用品行业发展", ["保障公众使用安全和身体健康"], (some "根据有关法律、法规"), (some "结合本省实际")⟩
theorem rule_ab354f853351_1 (e : Evidence) :
    review check_ab354f853351_1 e = .allSupported ↔ aligned check_ab354f853351_1 e :=
  allSupported_iff check_ab354f853351_1 e
example : tests check_ab354f853351_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《吉林省全民健身条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba681ce0d40168500d3a7a0bf6
原文节选
第一条（节选）　为了促进全民健身活动的开展，保障公民参加全民健身活动的合法权益，提高公民身体素质，根据《中华人民共和国体育法》、《全民健身条例》等法律、法规的规定，结合本省实际，制定本条例。
并列立法目的与制定依据
-/
def check_1924b68527be_1 : Rule :=
  ⟨"促进全民健身活动的开展", "保障公民参加全民健身活动的合法权益", ["提高公民身体素质"], (some "根据《中华人民共和国体育法》、《全民健身条例》等法律、法规的规定"), (some "结合本省实际")⟩
theorem rule_1924b68527be_1 (e : Evidence) :
    review check_1924b68527be_1 e = .allSupported ↔ aligned check_1924b68527be_1 e :=
  allSupported_iff check_1924b68527be_1 e
example : tests check_1924b68527be_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《吉林省全民阅读促进条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612821a1d7636c
原文节选
第一条（节选）　为了促进全民阅读，提高公民思想道德素质和科学文化素质，推动社会文明进步，根据有关法律法规，结合本省实际，制定本条例。
并列立法目的与制定依据
-/
def check_e2c4a707c4fe_1 : Rule :=
  ⟨"促进全民阅读", "提高公民思想道德素质和科学文化素质", ["推动社会文明进步"], (some "根据有关法律法规"), (some "结合本省实际")⟩
theorem rule_e2c4a707c4fe_1 (e : Evidence) :
    review check_e2c4a707c4fe_1 e = .allSupported ↔ aligned check_e2c4a707c4fe_1 e :=
  allSupported_iff check_e2c4a707c4fe_1 e
example : tests check_e2c4a707c4fe_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《吉林省公共文化服务保障条例》
https://flk.npc.gov.cn/detail?id=ff8081818a1cb709018a215543401142
原文节选
第一条（节选）　为了加强现代公共文化服务体系建设，保障人民群众公共文化权益，丰富人民群众精神文化生活，传承中华优秀传统文化，弘扬社会主义核心价值观，推进文化自信自强，加快文化强省建设，促进中国特色社会主义文化繁荣发展，根据《中华人民共和国公共文化服务保障法》等法律、行政法规，结合本省实际，制定本条例。
并列立法目的与制定依据
-/
def check_46c110c3a547_1 : Rule :=
  ⟨"加强现代公共文化服务体系建设", "保障人民群众公共文化权益", ["丰富人民群众精神文化生活", "传承中华优秀传统文化", "弘扬社会主义核心价值观", "推进文化自信自强", "加快文化强省建设", "促进中国特色社会主义文化繁荣发展"], (some "根据《中华人民共和国公共文化服务保障法》等法律、行政法规"), (some "结合本省实际")⟩
theorem rule_46c110c3a547_1 (e : Evidence) :
    review check_46c110c3a547_1 e = .allSupported ↔ aligned check_46c110c3a547_1 e :=
  allSupported_iff check_46c110c3a547_1 e
example : tests check_46c110c3a547_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《吉林省公证条例》
https://flk.npc.gov.cn/detail?id=2c90e5b9617a3e490161c14d116d0584
原文节选
第一条（节选）　为了规范公证活动，保障公证机构和公证员依法履行职责，预防纠纷，保障当事人合法权益，根据《中华人民共和国公证法》（以下简称公证法）等法律，结合本省实际，制定本条例。
并列立法目的与制定依据
-/
def check_250f28f7f8c9_1 : Rule :=
  ⟨"规范公证活动", "保障公证机构和公证员依法履行职责", ["预防纠纷", "保障当事人合法权益"], (some "根据《中华人民共和国公证法》（以下简称公证法）等法律"), (some "结合本省实际")⟩
theorem rule_250f28f7f8c9_1 (e : Evidence) :
    review check_250f28f7f8c9_1 e = .allSupported ↔ aligned check_250f28f7f8c9_1 e :=
  allSupported_iff check_250f28f7f8c9_1 e
example : tests check_250f28f7f8c9_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《吉林省公路条例》
https://flk.npc.gov.cn/detail?id=ff80818186024e9601860fe00eb742e9
原文节选
第一条（节选）　为了加强公路的建设和管理，促进公路事业的发展，保障公路的完好、安全和畅通，适应经济社会发展的需要，根据《中华人民共和国公路法》《公路安全保护条例》和有关法律、行政法规，结合本省实际，制定本条例。
并列立法目的与制定依据
-/
def check_7a7bb120f123_1 : Rule :=
  ⟨"加强公路的建设和管理", "促进公路事业的发展", ["保障公路的完好、安全和畅通", "适应经济社会发展的需要"], (some "根据《中华人民共和国公路法》《公路安全保护条例》和有关法律、行政法规"), (some "结合本省实际")⟩
theorem rule_7a7bb120f123_1 (e : Evidence) :
    review check_7a7bb120f123_1 e = .allSupported ↔ aligned check_7a7bb120f123_1 e :=
  allSupported_iff check_7a7bb120f123_1 e
example : tests check_7a7bb120f123_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《吉林省公路水运工程质量和安全生产条例》
https://flk.npc.gov.cn/detail?id=ff80818185e7f9390186018f7abe3eaa
原文节选
第一条（节选）　为了加强对公路水运工程质量和安全生产的监督管理，保障人民群众生命和财产安全，根据有关法律、法规，结合本省实际，制定本条例。
并列立法目的与制定依据
-/
def check_67bb7440d11e_1 : Rule :=
  ⟨"加强对公路水运工程质量和安全生产的监督管理", "保障人民群众生命和财产安全", [], (some "根据有关法律、法规"), (some "结合本省实际")⟩
theorem rule_67bb7440d11e_1 (e : Evidence) :
    review check_67bb7440d11e_1 e = .allSupported ↔ aligned check_67bb7440d11e_1 e :=
  allSupported_iff check_67bb7440d11e_1 e
example : tests check_67bb7440d11e_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《吉林省农业机械管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817ac3a228017ac6b02d040d91
原文节选
第一条（节选）　为了促进农业机械化发展，规范农业机械生产、销售、推广、使用和管理秩序，维护农业机械生产者、销售者和使用者的合法权益，根据国家有关法律、法规，结合本省实际，制定本条例。
并列立法目的与制定依据
-/
def check_5659c0141131_1 : Rule :=
  ⟨"促进农业机械化发展", "规范农业机械生产、销售、推广、使用和管理秩序", ["维护农业机械生产者、销售者和使用者的合法权益"], (some "根据国家有关法律、法规"), (some "结合本省实际")⟩
theorem rule_5659c0141131_1 (e : Evidence) :
    review check_5659c0141131_1 e = .allSupported ↔ aligned check_5659c0141131_1 e :=
  allSupported_iff check_5659c0141131_1 e
example : tests check_5659c0141131_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《吉林省农村供水条例》
https://flk.npc.gov.cn/detail?id=ff8081818b287dfc018b5f22cfa20a90
原文节选
第一条（节选）　为加强农村供水管理，规范农村供水用水活动，维护供水用水双方合法权益，保障农村供水安全，根据《中华人民共和国水法》《中华人民共和国乡村振兴促进法》《中华人民共和国水污染防治法》等法律法规，结合我省实际，制定本条例。
并列立法目的与制定依据
-/
def check_14a4fb4679e8_1 : Rule :=
  ⟨"加强农村供水管理", "规范农村供水用水活动", ["维护供水用水双方合法权益", "保障农村供水安全"], (some "根据《中华人民共和国水法》《中华人民共和国乡村振兴促进法》《中华人民共和国水污染防治法》等法律法规"), (some "结合我省实际")⟩
theorem rule_14a4fb4679e8_1 (e : Evidence) :
    review check_14a4fb4679e8_1 e = .allSupported ↔ aligned check_14a4fb4679e8_1 e :=
  allSupported_iff check_14a4fb4679e8_1 e
example : tests check_14a4fb4679e8_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《吉林省农村公路条例》
https://flk.npc.gov.cn/detail?id=ff80818185e7f7ab0186019114101b31
原文节选
第一条（节选）　为了加强农村公路的建设、养护和管理，保障农村公路的安全畅通，根据《中华人民共和国公路法》《公路安全保护条例》等法律、法规，结合本省实际，制定本条例。
并列立法目的与制定依据
-/
def check_2bc483dbde76_1 : Rule :=
  ⟨"加强农村公路的建设、养护和管理", "保障农村公路的安全畅通", [], (some "根据《中华人民共和国公路法》《公路安全保护条例》等法律、法规"), (some "结合本省实际")⟩
theorem rule_2bc483dbde76_1 (e : Evidence) :
    review check_2bc483dbde76_1 e = .allSupported ↔ aligned check_2bc483dbde76_1 e :=
  allSupported_iff check_2bc483dbde76_1 e
example : tests check_2bc483dbde76_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《吉林省农村审计条例》
https://flk.npc.gov.cn/detail?id=ff8080816f21a161016f319e1dd215aa
原文节选
第一条（节选）　为了加强对农村集体经济活动的审计监督，维护农村集体经济组织及其成员的合法权益，促进农村廉政建设，保障农村集体经济健康发展，根据有关法律、法规，结合本省实际，制定本条例。
并列立法目的与制定依据
-/
def check_533c0384460f_1 : Rule :=
  ⟨"加强对农村集体经济活动的审计监督", "维护农村集体经济组织及其成员的合法权益", ["促进农村廉政建设", "保障农村集体经济健康发展"], (some "根据有关法律、法规"), (some "结合本省实际")⟩
theorem rule_533c0384460f_1 (e : Evidence) :
    review check_533c0384460f_1 e = .allSupported ↔ aligned check_533c0384460f_1 e :=
  allSupported_iff check_533c0384460f_1 e
example : tests check_533c0384460f_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《吉林省农村扶贫开发条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e2ffe121ff
原文节选
第一条（节选）　为推进农村扶贫开发，改善贫困地区生产生活条件，促进贫困地区经济社会发展和农村贫困人口脱贫致富，根据有关法律、法规，结合本省实际，制定本条例。
并列立法目的与制定依据
-/
def check_60469e0e59da_1 : Rule :=
  ⟨"推进农村扶贫开发", "改善贫困地区生产生活条件", ["促进贫困地区经济社会发展和农村贫困人口脱贫致富"], (some "根据有关法律、法规"), (some "结合本省实际")⟩
theorem rule_60469e0e59da_1 (e : Evidence) :
    review check_60469e0e59da_1 e = .allSupported ↔ aligned check_60469e0e59da_1 e :=
  allSupported_iff check_60469e0e59da_1 e
example : tests check_60469e0e59da_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《吉林省农村水利管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128567cb115d1
原文节选
第一条（节选）　为发展农村水利事业，改善农业生产基本条件和农村饮用水环境，发展农村经济，根据《中华人民共和国水法》、《中华人民共和国农业法》和有关法律、法规，结合本省实际，制定本条例。
并列立法目的与制定依据
-/
def check_0499cfb75e65_1 : Rule :=
  ⟨"发展农村水利事业", "改善农业生产基本条件和农村饮用水环境", ["发展农村经济"], (some "根据《中华人民共和国水法》、《中华人民共和国农业法》和有关法律、法规"), (some "结合本省实际")⟩
theorem rule_0499cfb75e65_1 (e : Evidence) :
    review check_0499cfb75e65_1 e = .allSupported ↔ aligned check_0499cfb75e65_1 e :=
  allSupported_iff check_0499cfb75e65_1 e
example : tests check_0499cfb75e65_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《吉林省农村集体资产管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161285859fc17af
原文节选
第一条（节选）　为了加强农村集体经济组织资产管理，保护资产所有者、经营者的合法权益，促进农村经济的健康发展，根据国家有关法律规定，结合我省实际情况，制定本条例。
并列立法目的与制定依据
-/
def check_4837add5bd72_1 : Rule :=
  ⟨"加强农村集体经济组织资产管理", "保护资产所有者、经营者的合法权益", ["促进农村经济的健康发展"], (some "根据国家有关法律规定"), (some "结合我省实际情况")⟩
theorem rule_4837add5bd72_1 (e : Evidence) :
    review check_4837add5bd72_1 e = .allSupported ↔ aligned check_4837add5bd72_1 e :=
  allSupported_iff check_4837add5bd72_1 e
example : tests check_4837add5bd72_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《吉林省劳动合同条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01941f6140e26fce
原文节选
第一条（节选）　为了规范劳动合同管理，明确用人单位与劳动者的权利和义务，维护劳动者的合法权益，构建和发展和谐稳定的劳动关系，根据《中华人民共和国劳动合同法》及其他有关法律、法规，结合本省实际，制定本条例。
并列立法目的与制定依据
-/
def check_3d8c3a79e706_1 : Rule :=
  ⟨"规范劳动合同管理", "明确用人单位与劳动者的权利和义务", ["维护劳动者的合法权益", "构建和发展和谐稳定的劳动关系"], (some "根据《中华人民共和国劳动合同法》及其他有关法律、法规"), (some "结合本省实际")⟩
theorem rule_3d8c3a79e706_1 (e : Evidence) :
    review check_3d8c3a79e706_1 e = .allSupported ↔ aligned check_3d8c3a79e706_1 e :=
  allSupported_iff check_3d8c3a79e706_1 e
example : tests check_3d8c3a79e706_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《吉林省博物馆条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72aa4019a00851bbc4c8f
原文节选
第一条（节选）　为了促进博物馆事业发展，发挥博物馆功能，提升公共文化服务水平，满足公民精神文化需求，提高公民思想道德和科学文化素质，增强文化软实力和影响力，根据有关法律、行政法规的规定，结合本省实际，制定本条例。
并列立法目的与制定依据
-/
def check_c585ace03d55_1 : Rule :=
  ⟨"促进博物馆事业发展", "发挥博物馆功能", ["提升公共文化服务水平", "满足公民精神文化需求", "提高公民思想道德和科学文化素质", "增强文化软实力和影响力"], (some "根据有关法律、行政法规的规定"), (some "结合本省实际")⟩
theorem rule_c585ace03d55_1 (e : Evidence) :
    review check_c585ace03d55_1 e = .allSupported ↔ aligned check_c585ace03d55_1 e :=
  allSupported_iff check_c585ace03d55_1 e
example : tests check_c585ace03d55_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《吉林省历史文化名城名镇名村保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a0137129f7156e
原文节选
第一条（节选）　为了加强历史文化名城、名镇、名村的保护与管理，促进历史文化传承与城乡建设高质量融合发展，根据有关法律、行政法规，结合本省实际，制定本条例。
并列立法目的与制定依据
-/
def check_cb72b751a051_1 : Rule :=
  ⟨"加强历史文化名城、名镇、名村的保护与管理", "促进历史文化传承与城乡建设高质量融合发展", [], (some "根据有关法律、行政法规"), (some "结合本省实际")⟩
theorem rule_cb72b751a051_1 (e : Evidence) :
    review check_cb72b751a051_1 e = .allSupported ↔ aligned check_cb72b751a051_1 e :=
  allSupported_iff check_cb72b751a051_1 e
example : tests check_cb72b751a051_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《吉林省古树名木保护条例》
https://flk.npc.gov.cn/detail?id=ff80818198a7eafa0198eab1f4c04078
原文节选
第一条（节选）　为了加强对古树名木的保护，推进生态文明建设，传承中华优秀传统文化，根据《中华人民共和国森林法》、《古树名木保护条例》等法律、行政法规，结合本省实际，制定本条例。
并列立法目的与制定依据
-/
def check_0a1b5ce57a17_1 : Rule :=
  ⟨"加强对古树名木的保护", "推进生态文明建设", ["传承中华优秀传统文化"], (some "根据《中华人民共和国森林法》、《古树名木保护条例》等法律、行政法规"), (some "结合本省实际")⟩
theorem rule_0a1b5ce57a17_1 (e : Evidence) :
    review check_0a1b5ce57a17_1 e = .allSupported ↔ aligned check_0a1b5ce57a17_1 e :=
  allSupported_iff check_0a1b5ce57a17_1 e
example : tests check_0a1b5ce57a17_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《吉林省各级人民代表大会常务委员会规范性文件备案审查条例》
https://flk.npc.gov.cn/detail?id=ff808181907351a50190c8859c534c34
原文节选
第一条（节选）　为了规范本省各级人民代表大会常务委员会（以下称人大常委会）规范性文件备案审查工作，加强对规范性文件的监督，提高规范性文件质量，维护宪法、法律权威，根据宪法和《中华人民共和国地方各级人民代表大会和地方各级人民政府组织法》《中华人民共和国立法法》《中华人民共和国各级人民代表大会常务委员会监督法》《全国人民代表大会常务委员会关于完善和加强备案审查制度的决定》，结合本省实际，制定本条例。
并列立法目的与制定依据
-/
def check_cb0b626188a9_1 : Rule :=
  ⟨"规范本省各级人民代表大会常务委员会（以下称人大常委会）规范性文件备案审查工作", "加强对规范性文件的监督", ["提高规范性文件质量", "维护宪法、法律权威"], (some "根据宪法和《中华人民共和国地方各级人民代表大会和地方各级人民政府组织法》《中华人民共和国立法法》《中华人民共和国各级人民代表大会常务委员会监督法》《全国人民代表大会常务委员会关于完善和加强备案审查制度的决定》"), (some "结合本省实际")⟩
theorem rule_cb0b626188a9_1 (e : Evidence) :
    review check_cb0b626188a9_1 e = .allSupported ↔ aligned check_cb0b626188a9_1 e :=
  allSupported_iff check_cb0b626188a9_1 e
example : tests check_cb0b626188a9_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《吉林省哲学社会科学普及条例》
https://flk.npc.gov.cn/detail?id=ff8081818b2884d0018b5f26ff2c4f26
原文节选
第一条（节选）　为了加强和规范哲学社会科学普及工作，传承发展中华优秀传统文化，培育和践行社会主义核心价值观，提高公民的哲学社会科学素养和思想道德素质，促进人的全面发展和社会全面进步，根据有关法律、行政法规，结合本省实际，制定本条例。
并列立法目的与制定依据
-/
def check_1496b6826732_1 : Rule :=
  ⟨"加强和规范哲学社会科学普及工作", "传承发展中华优秀传统文化", ["培育和践行社会主义核心价值观", "提高公民的哲学社会科学素养和思想道德素质", "促进人的全面发展和社会全面进步"], (some "根据有关法律、行政法规"), (some "结合本省实际")⟩
theorem rule_1496b6826732_1 (e : Evidence) :
    review check_1496b6826732_1 e = .allSupported ↔ aligned check_1496b6826732_1 e :=
  allSupported_iff check_1496b6826732_1 e
example : tests check_1496b6826732_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《吉林省土地管理条例》
https://flk.npc.gov.cn/detail?id=ff80818185e7f7ab018600a3d75e0db5
原文节选
第一条（节选）　为加强土地管理，保护、开发土地资源，合理利用土地，落实最严格的耕地保护制度，促进社会经济的可持续发展，根据《中华人民共和国土地管理法》《中华人民共和国土地管理法实施条例》以及有关法律、行政法规，结合本省实际，制定本条例。
并列立法目的与制定依据
-/
def check_818527fe48c0_1 : Rule :=
  ⟨"加强土地管理", "保护、开发土地资源", ["合理利用土地", "落实最严格的耕地保护制度", "促进社会经济的可持续发展"], (some "根据《中华人民共和国土地管理法》《中华人民共和国土地管理法实施条例》以及有关法律、行政法规"), (some "结合本省实际")⟩
theorem rule_818527fe48c0_1 (e : Evidence) :
    review check_818527fe48c0_1 e = .allSupported ↔ aligned check_818527fe48c0_1 e :=
  allSupported_iff check_818527fe48c0_1 e
example : tests check_818527fe48c0_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《吉林省地方立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b019665b991013e9f
原文节选
第一条（节选）　为了规范地方立法活动，提高地方立法质量，发挥立法的引领和推动作用，保障和发展社会主义民主，全面推进依法治国，根据《中华人民共和国地方各级人民代表大会和地方各级人民政府组织法》、《中华人民共和国立法法》，结合本省实际，制定本条例。
并列立法目的与制定依据
-/
def check_cd18224d19e5_1 : Rule :=
  ⟨"规范地方立法活动", "提高地方立法质量", ["发挥立法的引领和推动作用", "保障和发展社会主义民主", "全面推进依法治国"], (some "根据《中华人民共和国地方各级人民代表大会和地方各级人民政府组织法》、《中华人民共和国立法法》"), (some "结合本省实际")⟩
theorem rule_cd18224d19e5_1 (e : Evidence) :
    review check_cd18224d19e5_1 e = .allSupported ↔ aligned check_cd18224d19e5_1 e :=
  allSupported_iff check_cd18224d19e5_1 e
example : tests check_cd18224d19e5_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《吉林省地方金融监督管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817dc68a44017dc7229cb7023c
原文节选
第一条（节选）　为了加强地方金融监督管理，防范和化解金融风险，维护金融秩序，保护金融消费者合法权益，引导金融服务实体经济，促进地方金融健康发展，根据相关法律、行政法规和国家有关规定，结合本省实际，制定本条例。
并列立法目的与制定依据
-/
def check_3654ed5b08b4_1 : Rule :=
  ⟨"加强地方金融监督管理", "防范和化解金融风险", ["维护金融秩序", "保护金融消费者合法权益", "引导金融服务实体经济", "促进地方金融健康发展"], (some "根据相关法律、行政法规和国家有关规定"), (some "结合本省实际")⟩
theorem rule_3654ed5b08b4_1 (e : Evidence) :
    review check_3654ed5b08b4_1 e = .allSupported ↔ aligned check_3654ed5b08b4_1 e :=
  allSupported_iff check_3654ed5b08b4_1 e
example : tests check_3654ed5b08b4_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《吉林省地方铁路条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612848210e0733
原文节选
第一条（节选）　为加强对地方铁路的管理，促进地方铁路事业发展，根据《中华人民共和国铁路法》等法律、法规，结合本省实际，制定本条例。
并列立法目的与制定依据
-/
def check_3e23d8a78fae_1 : Rule :=
  ⟨"加强对地方铁路的管理", "促进地方铁路事业发展", [], (some "根据《中华人民共和国铁路法》等法律、法规"), (some "结合本省实际")⟩
theorem rule_3e23d8a78fae_1 (e : Evidence) :
    review check_3e23d8a78fae_1 e = .allSupported ↔ aligned check_3e23d8a78fae_1 e :=
  allSupported_iff check_3e23d8a78fae_1 e
example : tests check_3e23d8a78fae_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《吉林省城乡规划条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d441431356
原文节选
第一条（节选）　为了加强城乡规划管理，协调城乡空间布局，改善人居环境，促进城乡经济社会全面协调可持续发展，根据《中华人民共和国城乡规划法》和有关法律、行政法规，结合本省实际，制定本条例。
并列立法目的与制定依据
-/
def check_65f2c8c814b3_1 : Rule :=
  ⟨"加强城乡规划管理", "协调城乡空间布局", ["改善人居环境", "促进城乡经济社会全面协调可持续发展"], (some "根据《中华人民共和国城乡规划法》和有关法律、行政法规"), (some "结合本省实际")⟩
theorem rule_65f2c8c814b3_1 (e : Evidence) :
    review check_65f2c8c814b3_1 e = .allSupported ↔ aligned check_65f2c8c814b3_1 e :=
  allSupported_iff check_65f2c8c814b3_1 e
example : tests check_65f2c8c814b3_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《吉林省城市公共客运管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601941f606ac60317
原文节选
第一条（节选）　为了加强城市公共客运管理，规范城市公共客运市场秩序，保障乘客、城市公共客运经营者以及从业人员的合法权益，促进城市公共客运事业发展，根据有关法律、法规，结合本省实际，制定本条例。
并列立法目的与制定依据
-/
def check_4f7b9d5e80c3_1 : Rule :=
  ⟨"加强城市公共客运管理", "规范城市公共客运市场秩序", ["保障乘客、城市公共客运经营者以及从业人员的合法权益", "促进城市公共客运事业发展"], (some "根据有关法律、法规"), (some "结合本省实际")⟩
theorem rule_4f7b9d5e80c3_1 (e : Evidence) :
    review check_4f7b9d5e80c3_1 e = .allSupported ↔ aligned check_4f7b9d5e80c3_1 e :=
  allSupported_iff check_4f7b9d5e80c3_1 e
example : tests check_4f7b9d5e80c3_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《吉林省城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697220019b6de480e01bf5
原文节选
第一条（节选）　为加强和改善城市市容和环境卫生管理，创造清洁、优美的城市环境，促进城市文明建设，根据有关法律、行政法规的规定，结合本省实际，制定本条例。
并列立法目的与制定依据
-/
def check_fc175734a1ee_1 : Rule :=
  ⟨"加强和改善城市市容和环境卫生管理", "创造清洁、优美的城市环境", ["促进城市文明建设"], (some "根据有关法律、行政法规的规定"), (some "结合本省实际")⟩
theorem rule_fc175734a1ee_1 (e : Evidence) :
    review check_fc175734a1ee_1 e = .allSupported ↔ aligned check_fc175734a1ee_1 e :=
  allSupported_iff check_fc175734a1ee_1 e
example : tests check_fc175734a1ee_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《吉林省城市房产管理若干规定》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612851cdab1187
原文节选
第一条（节选）　为了加强对城市房产的管理，保障城市房屋的所有权人、使用人和经营管理人的合法权益，根据国家有关法律、法规的规定，结合本省实际，制定本规定。
并列立法目的与制定依据
-/
def check_3c433f1e91c9_1 : Rule :=
  ⟨"加强对城市房产的管理", "保障城市房屋的所有权人、使用人和经营管理人的合法权益", [], (some "根据国家有关法律、法规的规定"), (some "结合本省实际")⟩
theorem rule_3c433f1e91c9_1 (e : Evidence) :
    review check_3c433f1e91c9_1 e = .allSupported ↔ aligned check_3c433f1e91c9_1 e :=
  allSupported_iff check_3c433f1e91c9_1 e
example : tests check_3c433f1e91c9_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《吉林省城镇饮用水水源保护条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440bbc01a15d7badfb719b
原文节选
第一条（节选）　为了加强城镇饮用水水源保护，保障饮用水安全，维护人民生命健康，促进经济社会可持续发展，根据《中华人民共和国生态环境法典》、《中华人民共和国水法》等法律、行政法规，结合本省实际，制定本条例。
并列立法目的与制定依据
-/
def check_38d11e89674b_1 : Rule :=
  ⟨"加强城镇饮用水水源保护", "保障饮用水安全", ["维护人民生命健康", "促进经济社会可持续发展"], (some "根据《中华人民共和国生态环境法典》、《中华人民共和国水法》等法律、行政法规"), (some "结合本省实际")⟩
theorem rule_38d11e89674b_1 (e : Evidence) :
    review check_38d11e89674b_1 e = .allSupported ↔ aligned check_38d11e89674b_1 e :=
  allSupported_iff check_38d11e89674b_1 e
example : tests check_38d11e89674b_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《吉林省大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081818364d9f601841754c1f72cb7
原文节选
第一条（节选）　为保护和改善大气环境，防治大气污染，保障公众健康，促进生态文明建设，根据《中华人民共和国环境保护法》《中华人民共和国大气污染防治法》等有关法律、行政法规，结合本省实际，制定本条例。
并列立法目的与制定依据
-/
def check_0ca52f429a69_1 : Rule :=
  ⟨"保护和改善大气环境", "防治大气污染", ["保障公众健康", "促进生态文明建设"], (some "根据《中华人民共和国环境保护法》《中华人民共和国大气污染防治法》等有关法律、行政法规"), (some "结合本省实际")⟩
theorem rule_0ca52f429a69_1 (e : Evidence) :
    review check_0ca52f429a69_1 e = .allSupported ↔ aligned check_0ca52f429a69_1 e :=
  allSupported_iff check_0ca52f429a69_1 e
example : tests check_0ca52f429a69_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《吉林省宗教事务条例》
https://flk.npc.gov.cn/detail?id=ff8080817703add2017738cd39d242fb
原文节选
第一条（节选）　为了保障公民宗教信仰自由，维护宗教和睦与社会和谐，规范宗教事务管理，提高宗教工作法治化水平，根据《宗教事务条例》和其他有关法律、法规，结合本省实际，制定本条例。
并列立法目的与制定依据
-/
def check_60fdad97aa85_1 : Rule :=
  ⟨"保障公民宗教信仰自由", "维护宗教和睦与社会和谐", ["规范宗教事务管理", "提高宗教工作法治化水平"], (some "根据《宗教事务条例》和其他有关法律、法规"), (some "结合本省实际")⟩
theorem rule_60fdad97aa85_1 (e : Evidence) :
    review check_60fdad97aa85_1 e = .allSupported ↔ aligned check_60fdad97aa85_1 e :=
  allSupported_iff check_60fdad97aa85_1 e
example : tests check_60fdad97aa85_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《吉林省实施《中华人民共和国农业技术推广法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161288c95604306
原文节选
第一条（节选）　为了加强农业技术推广工作，促使农业科研成果和实用技术尽快应用于农业生产，保障农业持续、稳定发展，实现农业的产业化、现代化，根据《中华人民共和国农业技术推广法》的规定，结合本省实际，制定本办法。
并列立法目的与制定依据
-/
def check_d713a09afa9a_1 : Rule :=
  ⟨"加强农业技术推广工作", "促使农业科研成果和实用技术尽快应用于农业生产", ["保障农业持续、稳定发展", "实现农业的产业化、现代化"], (some "根据《中华人民共和国农业技术推广法》的规定"), (some "结合本省实际")⟩
theorem rule_d713a09afa9a_1 (e : Evidence) :
    review check_d713a09afa9a_1 e = .allSupported ↔ aligned check_d713a09afa9a_1 e :=
  allSupported_iff check_d713a09afa9a_1 e
example : tests check_d713a09afa9a_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《吉林省实施《中华人民共和国城市居民委员会组织法》办法》
https://flk.npc.gov.cn/detail?id=ff8080817703add20177394634e34395
原文节选
第一条（节选）　为了加强城市居民委员会建设，保证居民依法维护自身合法权益，促进城市基层社会主义民主和社会主义物质文明、精神文明建设的发展，根据《中华人民共和国城市居民委员会组织法》，结合本省实际情况，制定本办法。
并列立法目的与制定依据
-/
def check_7c539404dc9a_1 : Rule :=
  ⟨"加强城市居民委员会建设", "保证居民依法维护自身合法权益", ["促进城市基层社会主义民主和社会主义物质文明、精神文明建设的发展"], (some "根据《中华人民共和国城市居民委员会组织法》"), (some "结合本省实际情况")⟩
theorem rule_7c539404dc9a_1 (e : Evidence) :
    review check_7c539404dc9a_1 e = .allSupported ↔ aligned check_7c539404dc9a_1 e :=
  allSupported_iff check_7c539404dc9a_1 e
example : tests check_7c539404dc9a_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《吉林省实施《中华人民共和国档案法》办法》
https://flk.npc.gov.cn/detail?id=ff808181a1440bbc01a15d45eac86da2
原文节选
第一条（节选）　为了加强档案管理，规范档案收集、整理工作，有效保护和利用档案，提高档案信息化建设水平，服务经济社会高质量发展，推进地方治理体系和治理能力现代化，根据《中华人民共和国档案法》《中华人民共和国档案法实施条例》等法律、行政法规，结合本省实际，制定本办法。
并列立法目的与制定依据
-/
def check_beb67fa0e75a_1 : Rule :=
  ⟨"加强档案管理", "规范档案收集、整理工作", ["有效保护和利用档案", "提高档案信息化建设水平", "服务经济社会高质量发展", "推进地方治理体系和治理能力现代化"], (some "根据《中华人民共和国档案法》《中华人民共和国档案法实施条例》等法律、行政法规"), (some "结合本省实际")⟩
theorem rule_beb67fa0e75a_1 (e : Evidence) :
    review check_beb67fa0e75a_1 e = .allSupported ↔ aligned check_beb67fa0e75a_1 e :=
  allSupported_iff check_beb67fa0e75a_1 e
example : tests check_beb67fa0e75a_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《吉林省实施《中华人民共和国矿山安全法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e23c4c212c
原文节选
第一条（节选）　为了保障矿山生产安全，防止矿山事故，保护矿山职工人身安全，促进采矿业的发展，根据《中华人民共和国矿山安全法》，结合本省实际情况，制定本办法。
并列立法目的与制定依据
-/
def check_6661b50fcd3a_1 : Rule :=
  ⟨"保障矿山生产安全", "防止矿山事故", ["保护矿山职工人身安全", "促进采矿业的发展"], (some "根据《中华人民共和国矿山安全法》"), (some "结合本省实际情况")⟩
theorem rule_6661b50fcd3a_1 (e : Evidence) :
    review check_6661b50fcd3a_1 e = .allSupported ↔ aligned check_6661b50fcd3a_1 e :=
  allSupported_iff check_6661b50fcd3a_1 e
example : tests check_6661b50fcd3a_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《吉林省广播电视设施保护条例》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d0174526a0485103e
原文节选
第一条（节选）　为了加强对广播电视设施的保护，确保广播电视信号顺利、优质地播放和接收，根据国家有关法律、法规，结合本省实际，制定本条例。
并列立法目的与制定依据
-/
def check_68763c07e918_1 : Rule :=
  ⟨"加强对广播电视设施的保护", "确保广播电视信号顺利、优质地播放和接收", [], (some "根据国家有关法律、法规"), (some "结合本省实际")⟩
theorem rule_68763c07e918_1 (e : Evidence) :
    review check_68763c07e918_1 e = .allSupported ↔ aligned check_68763c07e918_1 e :=
  allSupported_iff check_68763c07e918_1 e
example : tests check_68763c07e918_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《吉林省建筑市场管理条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72c4f019a009aea2a4d7d
原文节选
第一条（节选）　为了加强建筑市场管理，维护建筑市场秩序，保证建筑工程质量和安全，保护建筑市场主体合法权益，促进建筑业高质量发展，根据有关法律、行政法规，结合本省实际，制定本条例。
并列立法目的与制定依据
-/
def check_251b2e9bf458_1 : Rule :=
  ⟨"加强建筑市场管理", "维护建筑市场秩序", ["保证建筑工程质量和安全", "保护建筑市场主体合法权益", "促进建筑业高质量发展"], (some "根据有关法律、行政法规"), (some "结合本省实际")⟩
theorem rule_251b2e9bf458_1 (e : Evidence) :
    review check_251b2e9bf458_1 e = .allSupported ↔ aligned check_251b2e9bf458_1 e :=
  allSupported_iff check_251b2e9bf458_1 e
example : tests check_251b2e9bf458_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《吉林省志愿服务条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d4963b13a2
原文节选
第一条（节选）　为了培育和践行社会主义核心价值观，弘扬奉献、友爱、互助、进步的志愿精神，推动志愿服务事业发展，规范志愿服务活动，保障志愿者、志愿服务组织和服务对象的合法权益，根据有关法律、行政法规，结合本省实际，制定本条例。
并列立法目的与制定依据
-/
def check_00447b73b3b8_1 : Rule :=
  ⟨"培育和践行社会主义核心价值观", "弘扬奉献、友爱、互助、进步的志愿精神", ["推动志愿服务事业发展", "规范志愿服务活动", "保障志愿者、志愿服务组织和服务对象的合法权益"], (some "根据有关法律、行政法规"), (some "结合本省实际")⟩
theorem rule_00447b73b3b8_1 (e : Evidence) :
    review check_00447b73b3b8_1 e = .allSupported ↔ aligned check_00447b73b3b8_1 e :=
  allSupported_iff check_00447b73b3b8_1 e
example : tests check_00447b73b3b8_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《吉林省技术市场条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba65c68cf70166bec2895a09be
原文节选
第一条（节选）　为了深入实施创新驱动发展战略，完善技术创新体系，促进技术转移和科技成果转化，保障技术交易活动当事人的合法权益，规范技术市场秩序，根据有关法律、法规的规定，结合本省实际，制定本条例。
并列立法目的与制定依据
-/
def check_aa89eb196cb2_1 : Rule :=
  ⟨"深入实施创新驱动发展战略", "完善技术创新体系", ["促进技术转移和科技成果转化", "保障技术交易活动当事人的合法权益", "规范技术市场秩序"], (some "根据有关法律、法规的规定"), (some "结合本省实际")⟩
theorem rule_aa89eb196cb2_1 (e : Evidence) :
    review check_aa89eb196cb2_1 e = .allSupported ↔ aligned check_aa89eb196cb2_1 e :=
  allSupported_iff check_aa89eb196cb2_1 e
example : tests check_aa89eb196cb2_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《吉林省收费罚款没收财物管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5b9681cdbbd01685005f2600c3c
原文节选
第一条（节选）　为了加强对各种收费、罚款、没收财物的管理，保护企业、事业单位和公民的合法权益，依据国家法律、法规的有关规定，结合我省实际情况，制定本条例。
并列立法目的与制定依据
-/
def check_bc76a49b776c_1 : Rule :=
  ⟨"加强对各种收费、罚款、没收财物的管理", "保护企业、事业单位和公民的合法权益", [], (some "依据国家法律、法规的有关规定"), (some "结合我省实际情况")⟩
theorem rule_bc76a49b776c_1 (e : Evidence) :
    review check_bc76a49b776c_1 e = .allSupported ↔ aligned check_bc76a49b776c_1 e :=
  allSupported_iff check_bc76a49b776c_1 e
example : tests check_bc76a49b776c_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《吉林省散居少数民族权益保障条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01941f63dd936ff4
原文节选
第一条（节选）　为保障散居少数民族合法权益，维护和发展平等、团结、互助的社会主义民族关系，促进各民族共同繁荣，根据宪法和有关法律、法规，结合本省实际，制定本条例。
并列立法目的与制定依据
-/
def check_510bd08061f5_1 : Rule :=
  ⟨"保障散居少数民族合法权益", "维护和发展平等、团结、互助的社会主义民族关系", ["促进各民族共同繁荣"], (some "根据宪法和有关法律、法规"), (some "结合本省实际")⟩
theorem rule_510bd08061f5_1 (e : Evidence) :
    review check_510bd08061f5_1 e = .allSupported ↔ aligned check_510bd08061f5_1 e :=
  allSupported_iff check_510bd08061f5_1 e
example : tests check_510bd08061f5_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《吉林省旅游条例》
https://flk.npc.gov.cn/detail?id=ff808181927f093101941f6336b27495
原文节选
第一条（节选）　为了保障旅游者、旅游经营者和旅游从业人员的合法权益，规范旅游市场秩序，保护和合理利用旅游资源，促进旅游业持续健康发展，根据《中华人民共和国旅游法》和有关法律、法规，结合本省实际，制定本条例。
并列立法目的与制定依据
-/
def check_919056f00d1e_1 : Rule :=
  ⟨"保障旅游者、旅游经营者和旅游从业人员的合法权益", "规范旅游市场秩序", ["保护和合理利用旅游资源", "促进旅游业持续健康发展"], (some "根据《中华人民共和国旅游法》和有关法律、法规"), (some "结合本省实际")⟩
theorem rule_919056f00d1e_1 (e : Evidence) :
    review check_919056f00d1e_1 e = .allSupported ↔ aligned check_919056f00d1e_1 e :=
  allSupported_iff check_919056f00d1e_1 e
example : tests check_919056f00d1e_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《吉林省无线电管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01941f5f25176fcc
原文节选
第一条（节选）　为加强无线电管理，维护无线电波秩序，有效利用无线电频谱资源，保证各种无线电业务的正常进行，根据有关法律、法规，结合本省实际，制定本条例。
并列立法目的与制定依据
-/
def check_f7d5f7ad694b_1 : Rule :=
  ⟨"加强无线电管理", "维护无线电波秩序", ["有效利用无线电频谱资源", "保证各种无线电业务的正常进行"], (some "根据有关法律、法规"), (some "结合本省实际")⟩
theorem rule_f7d5f7ad694b_1 (e : Evidence) :
    review check_f7d5f7ad694b_1 e = .allSupported ↔ aligned check_f7d5f7ad694b_1 e :=
  allSupported_iff check_f7d5f7ad694b_1 e
example : tests check_f7d5f7ad694b_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《吉林省机动车和非道路移动机械排放污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081818364d90301841886bc7c3bfa
原文节选
第一条（节选）　为了防治机动车和非道路移动机械排放污染，保护和改善大气环境，保障公众健康，促进经济社会可持续发展，根据《中华人民共和国环境保护法》《中华人民共和国大气污染防治法》等法律、行政法规，结合本省实际，制定本条例。
并列立法目的与制定依据
-/
def check_d42be48565b9_1 : Rule :=
  ⟨"防治机动车和非道路移动机械排放污染", "保护和改善大气环境", ["保障公众健康", "促进经济社会可持续发展"], (some "根据《中华人民共和国环境保护法》《中华人民共和国大气污染防治法》等法律、行政法规"), (some "结合本省实际")⟩
theorem rule_d42be48565b9_1 (e : Evidence) :
    review check_d42be48565b9_1 e = .allSupported ↔ aligned check_d42be48565b9_1 e :=
  allSupported_iff check_d42be48565b9_1 e
example : tests check_d42be48565b9_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《吉林省村民委员会选举办法》
https://flk.npc.gov.cn/detail?id=ff80808176f4df37017738d85273591c
原文节选
第一条（节选）　为了规范村民委员会选举工作，保障村民依法行使民主权利，根据《中华人民共和国村民委员会组织法》，结合本省实际，制定本办法。
并列立法目的与制定依据
-/
def check_7844bf58a150_1 : Rule :=
  ⟨"规范村民委员会选举工作", "保障村民依法行使民主权利", [], (some "根据《中华人民共和国村民委员会组织法》"), (some "结合本省实际")⟩
theorem rule_7844bf58a150_1 (e : Evidence) :
    review check_7844bf58a150_1 e = .allSupported ↔ aligned check_7844bf58a150_1 e :=
  allSupported_iff check_7844bf58a150_1 e
example : tests check_7844bf58a150_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《吉林省村镇规划建设管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161285660bc15b6
原文节选
第一条（节选）　为了加强村镇的规划建设管理，改善村镇生产、生活环境，促进农村经济和社会发展，适应建设社会主义现代化新型村镇的需要，根据国务院颁布的《村庄和集镇规划建设管理条例》等法律、法规的有关规定，结合本省实际，制定本条例。
并列立法目的与制定依据
-/
def check_19385eb33238_1 : Rule :=
  ⟨"加强村镇的规划建设管理", "改善村镇生产、生活环境", ["促进农村经济和社会发展", "适应建设社会主义现代化新型村镇的需要"], (some "根据国务院颁布的《村庄和集镇规划建设管理条例》等法律、法规的有关规定"), (some "结合本省实际")⟩
theorem rule_19385eb33238_1 (e : Evidence) :
    review check_19385eb33238_1 e = .allSupported ↔ aligned check_19385eb33238_1 e :=
  allSupported_iff check_19385eb33238_1 e
example : tests check_19385eb33238_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《吉林省松花江三湖保护区管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d51be11420
原文节选
第一条（节选）　为了保护松花江三湖保护区自然资源和环境，合理开发利用，维护生态平衡，根据国家有关法律、法规，制定本条例。
并列立法目的与制定依据
-/
def check_bed2be018281_1 : Rule :=
  ⟨"保护松花江三湖保护区自然资源和环境", "合理开发利用", ["维护生态平衡"], (some "根据国家有关法律、法规"), none⟩
theorem rule_bed2be018281_1 (e : Evidence) :
    review check_bed2be018281_1 e = .allSupported ↔ aligned check_bed2be018281_1 e :=
  allSupported_iff check_bed2be018281_1 e
example : tests check_bed2be018281_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .allSupported, .allSupported] := by rfl

/- 《吉林省林地保护条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016c69dcf4ab38b8
原文节选
第一条（节选）　为了加强林地的保护管理，保障林业可持续发展，根据《中华人民共和国森林法》等法律法规，结合本省实际，制定本条例。
并列立法目的与制定依据
-/
def check_ab302f4a14e9_1 : Rule :=
  ⟨"加强林地的保护管理", "保障林业可持续发展", [], (some "根据《中华人民共和国森林法》等法律法规"), (some "结合本省实际")⟩
theorem rule_ab302f4a14e9_1 (e : Evidence) :
    review check_ab302f4a14e9_1 e = .allSupported ↔ aligned check_ab302f4a14e9_1 e :=
  allSupported_iff check_ab302f4a14e9_1 e
example : tests check_ab302f4a14e9_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《吉林省标准化条例》
https://flk.npc.gov.cn/detail?id=ff80818187c2962001881f344c0c3fd5
原文节选
第一条（节选）　为了加强标准化工作，提升产品和服务质量，促进科学技术进步，保障人身健康和生命财产安全，维护国家安全、生态环境安全，推动经济社会高质量发展，根据《中华人民共和国标准化法》等法律、行政法规，结合本省实际，制定本条例。
并列立法目的与制定依据
-/
def check_ba6f621dd53e_1 : Rule :=
  ⟨"加强标准化工作", "提升产品和服务质量", ["促进科学技术进步", "保障人身健康和生命财产安全", "维护国家安全、生态环境安全", "推动经济社会高质量发展"], (some "根据《中华人民共和国标准化法》等法律、行政法规"), (some "结合本省实际")⟩
theorem rule_ba6f621dd53e_1 (e : Evidence) :
    review check_ba6f621dd53e_1 e = .allSupported ↔ aligned check_ba6f621dd53e_1 e :=
  allSupported_iff check_ba6f621dd53e_1 e
example : tests check_ba6f621dd53e_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《吉林省森林管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96c128b4c016c69eb85c20453
原文节选
第一条（节选）　为了加强森林管理，保护、培育和合理利用森林资源，加快国土绿化，充分发挥森林的多种效益，根据《中华人民共和国宪法》、《中华人民共和国森林法》，结合本省实际情况，制定本条例。
并列立法目的与制定依据
-/
def check_686679d1da66_1 : Rule :=
  ⟨"加强森林管理", "保护、培育和合理利用森林资源", ["加快国土绿化", "充分发挥森林的多种效益"], (some "根据《中华人民共和国宪法》、《中华人民共和国森林法》"), (some "结合本省实际情况")⟩
theorem rule_686679d1da66_1 (e : Evidence) :
    review check_686679d1da66_1 e = .allSupported ↔ aligned check_686679d1da66_1 e :=
  allSupported_iff check_686679d1da66_1 e
example : tests check_686679d1da66_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《吉林省森林防火条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb617a3f0f0161c10ceeb9049f
原文节选
第一条（节选）　为了有效预防和扑救森林火灾，保障人民生命财产安全，保护森林资源，维护生态安全，根据《中华人民共和国森林法》《森林防火条例》等有关法律、法规，结合本省实际，制定本条例。
并列立法目的与制定依据
-/
def check_016e878c4211_1 : Rule :=
  ⟨"有效预防和扑救森林火灾", "保障人民生命财产安全", ["保护森林资源", "维护生态安全"], (some "根据《中华人民共和国森林法》《森林防火条例》等有关法律、法规"), (some "结合本省实际")⟩
theorem rule_016e878c4211_1 (e : Evidence) :
    review check_016e878c4211_1 e = .allSupported ↔ aligned check_016e878c4211_1 e :=
  allSupported_iff check_016e878c4211_1 e
example : tests check_016e878c4211_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《吉林省母婴保健条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e88b8d27cc
原文节选
第一条（节选）　为保障母亲和婴儿的健康，提高出生人口素质，根据《中华人民共和国母婴保健法》和其他有关法律、法规的规定，结合本省实际情况，制定本条例。
并列立法目的与制定依据
-/
def check_ef929c25537b_1 : Rule :=
  ⟨"保障母亲和婴儿的健康", "提高出生人口素质", [], (some "根据《中华人民共和国母婴保健法》和其他有关法律、法规的规定"), (some "结合本省实际情况")⟩
theorem rule_ef929c25537b_1 (e : Evidence) :
    review check_ef929c25537b_1 e = .allSupported ↔ aligned check_ef929c25537b_1 e :=
  allSupported_iff check_ef929c25537b_1 e
example : tests check_ef929c25537b_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《吉林省民用机场管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f284da325d
原文节选
第一条（节选）　为了规范民用机场的建设与管理，保障民用机场的安全和有序运营，维护当事人的合法权益，根据《中华人民共和国航空法》、《民用机场管理条例》的有关规定，结合本省实际，制定本条例。
并列立法目的与制定依据
-/
def check_91b31d7a41ce_1 : Rule :=
  ⟨"规范民用机场的建设与管理", "保障民用机场的安全和有序运营", ["维护当事人的合法权益"], (some "根据《中华人民共和国航空法》、《民用机场管理条例》的有关规定"), (some "结合本省实际")⟩
theorem rule_91b31d7a41ce_1 (e : Evidence) :
    review check_91b31d7a41ce_1 e = .allSupported ↔ aligned check_91b31d7a41ce_1 e :=
  allSupported_iff check_91b31d7a41ce_1 e
example : tests check_91b31d7a41ce_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《吉林省民营经济促进条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440bbc01a15d2f77a36b8a
原文节选
第一条（节选）　为了优化民营经济发展环境，保证各类经济组织公平参与市场竞争，促进民营经济健康发展和民营经济人士健康成长，更好发挥民营经济在吉林全面振兴和高质量发展中的重要作用，根据《中华人民共和国民营经济促进法》等有关法律、行政法规，结合本省实际，制定本条例。
并列立法目的与制定依据
-/
def check_18a634f3a76b_1 : Rule :=
  ⟨"优化民营经济发展环境", "保证各类经济组织公平参与市场竞争", ["促进民营经济健康发展和民营经济人士健康成长", "更好发挥民营经济在吉林全面振兴和高质量发展中的重要作用"], (some "根据《中华人民共和国民营经济促进法》等有关法律、行政法规"), (some "结合本省实际")⟩
theorem rule_18a634f3a76b_1 (e : Evidence) :
    review check_18a634f3a76b_1 e = .allSupported ↔ aligned check_18a634f3a76b_1 e :=
  allSupported_iff check_18a634f3a76b_1 e
example : tests check_18a634f3a76b_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《吉林省气象信息服务条例》
https://flk.npc.gov.cn/detail?id=ff8081818e750aac018ef3ef81812745
原文节选
第一条（节选）　为了规范气象信息服务活动，促进气象信息服务健康、有序发展，保障生命安全、生产发展、生活富裕、生态良好，根据《中华人民共和国气象法》《气象灾害防御条例》等有关法律、行政法规规定，结合本省实际，制定本条例。
并列立法目的与制定依据
-/
def check_948b9a0cbd3d_1 : Rule :=
  ⟨"规范气象信息服务活动", "促进气象信息服务健康、有序发展", ["保障生命安全、生产发展、生活富裕、生态良好"], (some "根据《中华人民共和国气象法》《气象灾害防御条例》等有关法律、行政法规规定"), (some "结合本省实际")⟩
theorem rule_948b9a0cbd3d_1 (e : Evidence) :
    review check_948b9a0cbd3d_1 e = .allSupported ↔ aligned check_948b9a0cbd3d_1 e :=
  allSupported_iff check_948b9a0cbd3d_1 e
example : tests check_948b9a0cbd3d_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《吉林省水网建设管理条例》
https://flk.npc.gov.cn/detail?id=ff80818190734f1d0190c89489300e08
原文节选
第一条（节选）　为了促进水网建设，加强水网工程管理和保护，保障水网工程安全运行，发挥水网功能和效益，根据《中华人民共和国水法》等法律法规，结合本省实际，制定本条例。
并列立法目的与制定依据
-/
def check_c24229e3dc52_1 : Rule :=
  ⟨"促进水网建设", "加强水网工程管理和保护", ["保障水网工程安全运行", "发挥水网功能和效益"], (some "根据《中华人民共和国水法》等法律法规"), (some "结合本省实际")⟩
theorem rule_c24229e3dc52_1 (e : Evidence) :
    review check_c24229e3dc52_1 e = .allSupported ↔ aligned check_c24229e3dc52_1 e :=
  allSupported_iff check_c24229e3dc52_1 e
example : tests check_c24229e3dc52_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《吉林省水能资源开发利用条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127ea50bc29ca
原文节选
第一条（节选）　为合理开发、利用水能资源，实现水能资源可持续利用，根据《中华人民共和国水法》、《中华人民共和国可再生能源法》和其他有关法律、法规，结合本省实际，制定本条例。
并列立法目的与制定依据
-/
def check_a85a2dc4d327_1 : Rule :=
  ⟨"合理开发、利用水能资源", "实现水能资源可持续利用", [], (some "根据《中华人民共和国水法》、《中华人民共和国可再生能源法》和其他有关法律、法规"), (some "结合本省实际")⟩
theorem rule_a85a2dc4d327_1 (e : Evidence) :
    review check_a85a2dc4d327_1 e = .allSupported ↔ aligned check_a85a2dc4d327_1 e :=
  allSupported_iff check_a85a2dc4d327_1 e
example : tests check_a85a2dc4d327_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《吉林省水路交通条例》
https://flk.npc.gov.cn/detail?id=ff80818185e7f93901860191a5683f06
原文节选
第一条（节选）　为了规范水路交通活动，促进水路交通事业发展，维护水路运输秩序，保护水路运输经营者的合法权益，保障水上交通安全，根据有关法律、法规，结合本省实际，制定本条例。
并列立法目的与制定依据
-/
def check_b768892dad70_1 : Rule :=
  ⟨"规范水路交通活动", "促进水路交通事业发展", ["维护水路运输秩序", "保护水路运输经营者的合法权益", "保障水上交通安全"], (some "根据有关法律、法规"), (some "结合本省实际")⟩
theorem rule_b768892dad70_1 (e : Evidence) :
    review check_b768892dad70_1 e = .allSupported ↔ aligned check_b768892dad70_1 e :=
  allSupported_iff check_b768892dad70_1 e
example : tests check_b768892dad70_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《吉林省河湖长制条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016bbaa9e8ae2cee
原文节选
第一条（节选）　为了加强河湖管理保护工作，落实河湖管理保护属地责任，健全河湖管理保护长效机制，落实绿色发展理念，推进生态文明建设，根据有关法律、法规和国家有关规定，结合本省实际，制定本条例。
并列立法目的与制定依据
-/
def check_9a0e18412545_1 : Rule :=
  ⟨"加强河湖管理保护工作", "落实河湖管理保护属地责任", ["健全河湖管理保护长效机制", "落实绿色发展理念", "推进生态文明建设"], (some "根据有关法律、法规和国家有关规定"), (some "结合本省实际")⟩
theorem rule_9a0e18412545_1 (e : Evidence) :
    review check_9a0e18412545_1 e = .allSupported ↔ aligned check_9a0e18412545_1 e :=
  allSupported_iff check_9a0e18412545_1 e
example : tests check_9a0e18412545_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《吉林省法律援助条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c1017084f4c56b0c3d
原文节选
第一条（节选）　为了保障经济困难公民和特殊案件当事人获得必要的法律服务，促进和规范法律援助工作，根据有关法律、行政法规，结合本省实际，制定本条例。
并列立法目的与制定依据
-/
def check_b04da6b8ebff_1 : Rule :=
  ⟨"保障经济困难公民和特殊案件当事人获得必要的法律服务", "促进和规范法律援助工作", [], (some "根据有关法律、行政法规"), (some "结合本省实际")⟩
theorem rule_b04da6b8ebff_1 (e : Evidence) :
    review check_b04da6b8ebff_1 e = .allSupported ↔ aligned check_b04da6b8ebff_1 e :=
  allSupported_iff check_b04da6b8ebff_1 e
example : tests check_b04da6b8ebff_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《吉林省流动人口计划生育工作若干规定》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d2b0c911fa
原文节选
第一条（节选）　为了加强对流动人口计划生育工作的管理，有效控制人口增长，根据国家《流动人口计划生育工作管理办法》，结合我省实际，制定本规定。
并列立法目的与制定依据
-/
def check_8531d98ee642_1 : Rule :=
  ⟨"加强对流动人口计划生育工作的管理", "有效控制人口增长", [], (some "根据国家《流动人口计划生育工作管理办法》"), (some "结合我省实际")⟩
theorem rule_8531d98ee642_1 (e : Evidence) :
    review check_8531d98ee642_1 e = .allSupported ↔ aligned check_8531d98ee642_1 e :=
  allSupported_iff check_8531d98ee642_1 e
example : tests check_8531d98ee642_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《吉林省消费者权益保护条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c1017084f06ec50c05
原文节选
第一条（节选）　为了保护消费者的合法权益，维护社会经济秩序，营造良好消费环境，根据《中华人民共和国消费者权益保护法》和有关法律、行政法规，结合本省实际，制定本条例。
并列立法目的与制定依据
-/
def check_e9cd50e8c94a_1 : Rule :=
  ⟨"保护消费者的合法权益", "维护社会经济秩序", ["营造良好消费环境"], (some "根据《中华人民共和国消费者权益保护法》和有关法律、行政法规"), (some "结合本省实际")⟩
theorem rule_e9cd50e8c94a_1 (e : Evidence) :
    review check_e9cd50e8c94a_1 e = .allSupported ↔ aligned check_e9cd50e8c94a_1 e :=
  allSupported_iff check_e9cd50e8c94a_1 e
example : tests check_e9cd50e8c94a_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《吉林省消防条例》
https://flk.npc.gov.cn/detail?id=ff80818198a7eafa0198eabe1ed2412c
原文节选
第一条（节选）　为了预防火灾和减少火灾危害，加强应急救援工作，保护人身、财产安全，维护公共安全，根据《中华人民共和国消防法》和其他有关法律法规，结合本省实际，制定本条例。
并列立法目的与制定依据
-/
def check_25a3e998ed82_1 : Rule :=
  ⟨"预防火灾和减少火灾危害", "加强应急救援工作", ["保护人身、财产安全", "维护公共安全"], (some "根据《中华人民共和国消防法》和其他有关法律法规"), (some "结合本省实际")⟩
theorem rule_25a3e998ed82_1 (e : Evidence) :
    review check_25a3e998ed82_1 e = .allSupported ↔ aligned check_25a3e998ed82_1 e :=
  allSupported_iff check_25a3e998ed82_1 e
example : tests check_25a3e998ed82_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《吉林省渔业管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016c69d2fd4e3852
原文节选
第一条（节选）　为了加强渔业资源的保护、增殖、开发和合理利用，保障渔业生产者的合法权益，促进渔业可持续发展，适应社会主义建设和人民生活的需要，根据《中华人民共和国渔业法》等法律、法规的规定，结合本省实际，制定本条例。
并列立法目的与制定依据
-/
def check_cd30c5ab4628_1 : Rule :=
  ⟨"加强渔业资源的保护、增殖、开发和合理利用", "保障渔业生产者的合法权益", ["促进渔业可持续发展", "适应社会主义建设和人民生活的需要"], (some "根据《中华人民共和国渔业法》等法律、法规的规定"), (some "结合本省实际")⟩
theorem rule_cd30c5ab4628_1 (e : Evidence) :
    review check_cd30c5ab4628_1 e = .allSupported ↔ aligned check_cd30c5ab4628_1 e :=
  allSupported_iff check_cd30c5ab4628_1 e
example : tests check_cd30c5ab4628_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《吉林省燃气管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb681ce1280168505e01830cf0
原文节选
第一条（节选）　为加强燃气管理，维护燃气供应企业和用户的合法权益，促进燃气事业发展，保障社会公共安全，结合本省实际，制定本条例。
并列立法目的及地方背景
-/
def check_9211ee88d043_1 : Rule :=
  ⟨"加强燃气管理", "维护燃气供应企业和用户的合法权益", ["促进燃气事业发展", "保障社会公共安全"], none, (some "结合本省实际")⟩
theorem rule_9211ee88d043_1 (e : Evidence) :
    review check_9211ee88d043_1 e = .allSupported ↔ aligned check_9211ee88d043_1 e :=
  allSupported_iff check_9211ee88d043_1 e
example : tests check_9211ee88d043_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .allSupported, .allSupported, .wrongLocality, .pending] := by rfl

/- 《吉林省物业管理条例》
https://flk.npc.gov.cn/detail?id=ff808181971b86bf01975ddce6786d0c
原文节选
第一条（节选）　为了规范物业管理活动，维护物业管理相关主体的合法权益，构建党建引领社区治理框架下的物业管理体系，营造和谐有序的生活和工作环境，根据《中华人民共和国民法典》《物业管理条例》等有关法律、行政法规，结合本省实际，制定本条例。
并列立法目的与制定依据
-/
def check_98bb4f2a7df6_1 : Rule :=
  ⟨"规范物业管理活动", "维护物业管理相关主体的合法权益", ["构建党建引领社区治理框架下的物业管理体系", "营造和谐有序的生活和工作环境"], (some "根据《中华人民共和国民法典》《物业管理条例》等有关法律、行政法规"), (some "结合本省实际")⟩
theorem rule_98bb4f2a7df6_1 (e : Evidence) :
    review check_98bb4f2a7df6_1 e = .allSupported ↔ aligned check_98bb4f2a7df6_1 e :=
  allSupported_iff check_98bb4f2a7df6_1 e
example : tests check_98bb4f2a7df6_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《吉林省生态环境保护条例》
https://flk.npc.gov.cn/detail?id=ff80808176f4df37017738ca97bf58d3
原文节选
第一条（节选）　为保护和改善生态环境，防治污染和其他公害，维护生态环境安全，保障公众健康，满足人民日益增长的优美生态环境需要，推进生态文明建设，促进经济社会可持续发展，根据《中华人民共和国环境保护法》和有关法律法规，结合本省实际，制定本条例。
并列立法目的与制定依据
-/
def check_e8d0998cc9fc_1 : Rule :=
  ⟨"保护和改善生态环境", "防治污染和其他公害", ["维护生态环境安全", "保障公众健康", "满足人民日益增长的优美生态环境需要", "推进生态文明建设", "促进经济社会可持续发展"], (some "根据《中华人民共和国环境保护法》和有关法律法规"), (some "结合本省实际")⟩
theorem rule_e8d0998cc9fc_1 (e : Evidence) :
    review check_e8d0998cc9fc_1 e = .allSupported ↔ aligned check_e8d0998cc9fc_1 e :=
  allSupported_iff check_e8d0998cc9fc_1 e
example : tests check_e8d0998cc9fc_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《吉林省电力设施保护条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72c4f019a009f5ae94dd5
原文节选
第一条（节选）　为了加强电力设施保护，保障电力系统安全稳定运行，维护社会公共安全和公共利益，促进高质量发展，根据《中华人民共和国电力法》、《电力设施保护条例》等法律、行政法规，结合本省实际，制定本条例。
并列立法目的与制定依据
-/
def check_d70b7ebaa6e2_1 : Rule :=
  ⟨"加强电力设施保护", "保障电力系统安全稳定运行", ["维护社会公共安全和公共利益", "促进高质量发展"], (some "根据《中华人民共和国电力法》、《电力设施保护条例》等法律、行政法规"), (some "结合本省实际")⟩
theorem rule_d70b7ebaa6e2_1 (e : Evidence) :
    review check_d70b7ebaa6e2_1 e = .allSupported ↔ aligned check_d70b7ebaa6e2_1 e :=
  allSupported_iff check_d70b7ebaa6e2_1 e
example : tests check_d70b7ebaa6e2_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《吉林省畜禽屠宰管理条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72c4f019a007f00c14a3c
原文节选
第一条（节选）　为了加强畜禽屠宰管理，保证畜禽产品质量安全，保障人民身体健康，根据《中华人民共和国畜牧法》、《生猪屠宰管理条例》等法律、行政法规，结合本省实际，制定本条例。
并列立法目的与制定依据
-/
def check_4345d502c9a6_1 : Rule :=
  ⟨"加强畜禽屠宰管理", "保证畜禽产品质量安全", ["保障人民身体健康"], (some "根据《中华人民共和国畜牧法》、《生猪屠宰管理条例》等法律、行政法规"), (some "结合本省实际")⟩
theorem rule_4345d502c9a6_1 (e : Evidence) :
    review check_4345d502c9a6_1 e = .allSupported ↔ aligned check_4345d502c9a6_1 e :=
  allSupported_iff check_4345d502c9a6_1 e
example : tests check_4345d502c9a6_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《吉林省知识产权保护和促进条例》
https://flk.npc.gov.cn/detail?id=ff808181907350630190c89f967842b0
原文节选
第一条（节选）　为了加强知识产权保护，促进知识产权高质量发展，激发全社会创新活力，加快发展新质生产力，根据有关法律、行政法规，结合本省实际，制定本条例。
并列立法目的与制定依据
-/
def check_ac3a896e93af_1 : Rule :=
  ⟨"加强知识产权保护", "促进知识产权高质量发展", ["激发全社会创新活力", "加快发展新质生产力"], (some "根据有关法律、行政法规"), (some "结合本省实际")⟩
theorem rule_ac3a896e93af_1 (e : Evidence) :
    review check_ac3a896e93af_1 e = .allSupported ↔ aligned check_ac3a896e93af_1 e :=
  allSupported_iff check_ac3a896e93af_1 e
example : tests check_ac3a896e93af_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《吉林省矿产资源储量管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161284e3a970cec
原文节选
第一条（节选）　为了加强矿产资源储量管理，保护和合理利用矿产资源，促进矿业发展，根据《吉林省技术市场管理条例法》的有关规定，结合本省实际，制定本条例。
并列立法目的与制定依据
-/
def check_958672ca2485_1 : Rule :=
  ⟨"加强矿产资源储量管理", "保护和合理利用矿产资源", ["促进矿业发展"], (some "根据《吉林省技术市场管理条例法》的有关规定"), (some "结合本省实际")⟩
theorem rule_958672ca2485_1 (e : Evidence) :
    review check_958672ca2485_1 e = .allSupported ↔ aligned check_958672ca2485_1 e :=
  allSupported_iff check_958672ca2485_1 e
example : tests check_958672ca2485_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《吉林省矿产资源勘查开采管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612851d284118c
原文节选
第一条（节选）　为了加强矿产资源的勘查、开采管理工作，维护矿业秩序，保护矿产资源，促进矿业发展，根据《中华人民共和国矿产资源法》和有关法律、法规的规定，结合本省实际，制定本条例。
并列立法目的与制定依据
-/
def check_14d6367da2ce_1 : Rule :=
  ⟨"加强矿产资源的勘查、开采管理工作", "维护矿业秩序", ["保护矿产资源", "促进矿业发展"], (some "根据《中华人民共和国矿产资源法》和有关法律、法规的规定"), (some "结合本省实际")⟩
theorem rule_14d6367da2ce_1 (e : Evidence) :
    review check_14d6367da2ce_1 e = .allSupported ↔ aligned check_14d6367da2ce_1 e :=
  allSupported_iff check_14d6367da2ce_1 e
example : tests check_14d6367da2ce_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《吉林省矿产资源开发利用保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161284aab530989
原文节选
第一条（节选）　为了合理开发利用和有效保护矿产资源，保护矿山生态环境，促进经济和社会的可持续发展，根据《中华人民共和国矿产资源法》等有关法律、法规，结合本省实际，制定本条例。
并列立法目的与制定依据
-/
def check_60f8bc77ca1d_1 : Rule :=
  ⟨"合理开发利用和有效保护矿产资源", "保护矿山生态环境", ["促进经济和社会的可持续发展"], (some "根据《中华人民共和国矿产资源法》等有关法律、法规"), (some "结合本省实际")⟩
theorem rule_60f8bc77ca1d_1 (e : Evidence) :
    review check_60f8bc77ca1d_1 e = .allSupported ↔ aligned check_60f8bc77ca1d_1 e :=
  allSupported_iff check_60f8bc77ca1d_1 e
example : tests check_60f8bc77ca1d_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《吉林省科学技术进步条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0194107ffabc47a4
原文节选
第一条（节选）　为了全面促进科学技术进步，发挥科学技术第一生产力、创新第一动力、人才第一资源的作用，推进科技体制改革，提高科技成果转化和产业化水平，加快发展新质生产力，推动科技创新支撑和引领经济社会高质量发展，建设创新型省份，根据《中华人民共和国科学技术进步法》和有关法律、行政法规，结合本省实际，制定本条例。
并列立法目的与制定依据
-/
def check_513a1b55672b_1 : Rule :=
  ⟨"全面促进科学技术进步", "发挥科学技术第一生产力、创新第一动力、人才第一资源的作用", ["推进科技体制改革", "提高科技成果转化和产业化水平", "加快发展新质生产力", "推动科技创新支撑和引领经济社会高质量发展", "建设创新型省份"], (some "根据《中华人民共和国科学技术进步法》和有关法律、行政法规"), (some "结合本省实际")⟩
theorem rule_513a1b55672b_1 (e : Evidence) :
    review check_513a1b55672b_1 e = .allSupported ↔ aligned check_513a1b55672b_1 e :=
  allSupported_iff check_513a1b55672b_1 e
example : tests check_513a1b55672b_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《吉林省粮食流通条例》
https://flk.npc.gov.cn/detail?id=ff8081819150415e0191741e5ff6769f
原文节选
第一条（节选）　为了保护粮食生产者的积极性，促进粮食生产，规范粮食流通秩序，发展粮食产业，确保粮食有效供给，维护粮食生产者、经营者、消费者合法权益，保障粮食安全，根据《中华人民共和国粮食安全保障法》《粮食流通管理条例》及有关法律、行政法规，结合本省实际，制定本条例。
并列立法目的与制定依据
-/
def check_48e77c1b2f4f_1 : Rule :=
  ⟨"保护粮食生产者的积极性", "促进粮食生产", ["规范粮食流通秩序", "发展粮食产业", "确保粮食有效供给", "维护粮食生产者、经营者、消费者合法权益", "保障粮食安全"], (some "根据《中华人民共和国粮食安全保障法》《粮食流通管理条例》及有关法律、行政法规"), (some "结合本省实际")⟩
theorem rule_48e77c1b2f4f_1 (e : Evidence) :
    review check_48e77c1b2f4f_1 e = .allSupported ↔ aligned check_48e77c1b2f4f_1 e :=
  allSupported_iff check_48e77c1b2f4f_1 e
example : tests check_48e77c1b2f4f_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《吉林省红十字会条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440bbc01a15d4fa7626e8c
原文节选
第一条（节选）　为了保护人的生命和健康，维护人的尊严，弘扬人道、博爱、奉献精神，保障和规范红十字会依法履行职责，根据《中华人民共和国红十字会法》等法律、行政法规，结合本省实际，制定本条例。
并列立法目的与制定依据
-/
def check_bdbe34b4f9a2_1 : Rule :=
  ⟨"保护人的生命和健康", "维护人的尊严", ["弘扬人道、博爱、奉献精神", "保障和规范红十字会依法履行职责"], (some "根据《中华人民共和国红十字会法》等法律、行政法规"), (some "结合本省实际")⟩
theorem rule_bdbe34b4f9a2_1 (e : Evidence) :
    review check_bdbe34b4f9a2_1 e = .allSupported ↔ aligned check_bdbe34b4f9a2_1 e :=
  allSupported_iff check_bdbe34b4f9a2_1 e
example : tests check_bdbe34b4f9a2_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《吉林省绿化条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016c69d9ae8c388f
原文节选
第一条（节选）　为保证我省城乡绿化事业持续发展，保护绿色植被，提高生态环境质量，维护生态平衡，促进经济和社会全面发展，根据《中华人民共和国森林法》和《城市绿化条例》等有关法律、法规，结合本省实际，制定本条例。
并列立法目的与制定依据
-/
def check_7d0bac280339_1 : Rule :=
  ⟨"保证我省城乡绿化事业持续发展", "保护绿色植被", ["提高生态环境质量", "维护生态平衡", "促进经济和社会全面发展"], (some "根据《中华人民共和国森林法》和《城市绿化条例》等有关法律、法规"), (some "结合本省实际")⟩
theorem rule_7d0bac280339_1 (e : Evidence) :
    review check_7d0bac280339_1 e = .allSupported ↔ aligned check_7d0bac280339_1 e :=
  allSupported_iff check_7d0bac280339_1 e
example : tests check_7d0bac280339_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《吉林省绿色建筑发展条例》
https://flk.npc.gov.cn/detail?id=ff80818190734f1d0190c8a614260f39
原文节选
第一条（节选）　为了贯彻绿色发展理念，推动建筑业高质量发展，促进资源节约利用，减少碳排放，改善人居环境，根据《中华人民共和国建筑法》《中华人民共和国节约能源法》《民用建筑节能条例》等有关法律、行政法规，结合本省实际，制定本条例。
并列立法目的与制定依据
-/
def check_f4c0d6af6ef0_1 : Rule :=
  ⟨"贯彻绿色发展理念", "推动建筑业高质量发展", ["促进资源节约利用", "减少碳排放", "改善人居环境"], (some "根据《中华人民共和国建筑法》《中华人民共和国节约能源法》《民用建筑节能条例》等有关法律、行政法规"), (some "结合本省实际")⟩
theorem rule_f4c0d6af6ef0_1 (e : Evidence) :
    review check_f4c0d6af6ef0_1 e = .allSupported ↔ aligned check_f4c0d6af6ef0_1 e :=
  allSupported_iff check_f4c0d6af6ef0_1 e
example : tests check_f4c0d6af6ef0_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《吉林省罚没和扣押财物管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e2ed6e21e8
原文节选
第一条（节选）　为了加强罚没和扣押财物的监督管理，保证罚没收入按时、足额缴入国库，防止国家财产损失，维护自然人、法人和其他组织的合法权益，根据《中华人民共和国行政处罚法》和有关法律、法规，结合本省实际，制定本条例。
并列立法目的与制定依据
-/
def check_f01f6b2c7517_1 : Rule :=
  ⟨"加强罚没和扣押财物的监督管理", "保证罚没收入按时、足额缴入国库", ["防止国家财产损失", "维护自然人、法人和其他组织的合法权益"], (some "根据《中华人民共和国行政处罚法》和有关法律、法规"), (some "结合本省实际")⟩
theorem rule_f01f6b2c7517_1 (e : Evidence) :
    review check_f01f6b2c7517_1 e = .allSupported ↔ aligned check_f01f6b2c7517_1 e :=
  allSupported_iff check_f01f6b2c7517_1 e
example : tests check_f01f6b2c7517_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《吉林省老年人权益保障条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f281773259
原文节选
第一条（节选）　为了保障老年人合法权益，发展老龄事业，弘扬中华民族敬老、养老、助老的美德，根据《中华人民共和国老年人权益保障法》等法律法规，结合本省实际，制定本条例。
并列立法目的与制定依据
-/
def check_d20e77ef9e0b_1 : Rule :=
  ⟨"保障老年人合法权益", "发展老龄事业", ["弘扬中华民族敬老、养老、助老的美德"], (some "根据《中华人民共和国老年人权益保障法》等法律法规"), (some "结合本省实际")⟩
theorem rule_d20e77ef9e0b_1 (e : Evidence) :
    review check_d20e77ef9e0b_1 e = .allSupported ↔ aligned check_d20e77ef9e0b_1 e :=
  allSupported_iff check_d20e77ef9e0b_1 e
example : tests check_d20e77ef9e0b_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《吉林省耕地质量保护条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016c69e69d4b38ed
原文节选
第一条（节选）　为了保护耕地资源，提高耕地质量，促进农业可持续发展，根据国家有关法律法规，结合本省实际，制定本条例。
并列立法目的与制定依据
-/
def check_aed8d7f8c4bc_1 : Rule :=
  ⟨"保护耕地资源", "提高耕地质量", ["促进农业可持续发展"], (some "根据国家有关法律法规"), (some "结合本省实际")⟩
theorem rule_aed8d7f8c4bc_1 (e : Evidence) :
    review check_aed8d7f8c4bc_1 e = .allSupported ↔ aligned check_aed8d7f8c4bc_1 e :=
  allSupported_iff check_aed8d7f8c4bc_1 e
example : tests check_aed8d7f8c4bc_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《吉林省职业教育若干规定》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e528a2242c
原文节选
第一条（节选）　为了发展职业教育，提高劳动者素质，适应经济和社会发展的需要，根据《中华人民共和国职业教育法》等法律法规的有关规定，结合本省实际，制定本规定。
并列立法目的与制定依据
-/
def check_828c7e744b38_1 : Rule :=
  ⟨"发展职业教育", "提高劳动者素质", ["适应经济和社会发展的需要"], (some "根据《中华人民共和国职业教育法》等法律法规的有关规定"), (some "结合本省实际")⟩
theorem rule_828c7e744b38_1 (e : Evidence) :
    review check_828c7e744b38_1 e = .allSupported ↔ aligned check_828c7e744b38_1 e :=
  allSupported_iff check_828c7e744b38_1 e
example : tests check_828c7e744b38_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《吉林省自然保护区条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612892aad94947
原文节选
第一条（节选）　为了加强自然保护区的建设和管理，保护自然环境和自然资源，根据《中华人民共和国自然保护区条例》和有关法律、法规的规定，结合本省实际，制定本条例。
并列立法目的与制定依据
-/
def check_28637dc7c46c_1 : Rule :=
  ⟨"加强自然保护区的建设和管理", "保护自然环境和自然资源", [], (some "根据《中华人民共和国自然保护区条例》和有关法律、法规的规定"), (some "结合本省实际")⟩
theorem rule_28637dc7c46c_1 (e : Evidence) :
    review check_28637dc7c46c_1 e = .allSupported ↔ aligned check_28637dc7c46c_1 e :=
  allSupported_iff check_28637dc7c46c_1 e
example : tests check_28637dc7c46c_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《吉林省节约用水条例》
https://flk.npc.gov.cn/detail?id=ff80808177e757ac017815fe8b66316b
原文节选
第一条（节选）　为了加强节约用水管理，提高水资源利用效率和效益，保障国民经济和社会的可持续发展，根据《中华人民共和国水法》等有关法律、法规，结合本省实际，制定本条例。
并列立法目的与制定依据
-/
def check_79cf5b887d7a_1 : Rule :=
  ⟨"加强节约用水管理", "提高水资源利用效率和效益", ["保障国民经济和社会的可持续发展"], (some "根据《中华人民共和国水法》等有关法律、法规"), (some "结合本省实际")⟩
theorem rule_79cf5b887d7a_1 (e : Evidence) :
    review check_79cf5b887d7a_1 e = .allSupported ↔ aligned check_79cf5b887d7a_1 e :=
  allSupported_iff check_79cf5b887d7a_1 e
example : tests check_79cf5b887d7a_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《吉林省节约能源条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612887af183f06
原文节选
第一条（节选）　为了推动全社会节约能源，提高能源利用效率，保护和改善环境，促进本省经济社会全面协调可持续发展，根据《中华人民共和国节约能源法》和有关法律、法规的规定，结合本省实际，制定本条例。
并列立法目的与制定依据
-/
def check_208942c30fe6_1 : Rule :=
  ⟨"推动全社会节约能源", "提高能源利用效率", ["保护和改善环境", "促进本省经济社会全面协调可持续发展"], (some "根据《中华人民共和国节约能源法》和有关法律、法规的规定"), (some "结合本省实际")⟩
theorem rule_208942c30fe6_1 (e : Evidence) :
    review check_208942c30fe6_1 e = .allSupported ↔ aligned check_208942c30fe6_1 e :=
  allSupported_iff check_208942c30fe6_1 e
example : tests check_208942c30fe6_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《吉林省行政执法监督条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd40176892232b60968
原文节选
第一条（节选）　为了加强和规范行政执法监督，促进严格规范公正文明执法，根据有关法律法规，结合本省实际，制定本条例。
并列立法目的与制定依据
-/
def check_bf93147cfd79_1 : Rule :=
  ⟨"加强和规范行政执法监督", "促进严格规范公正文明执法", [], (some "根据有关法律法规"), (some "结合本省实际")⟩
theorem rule_bf93147cfd79_1 (e : Evidence) :
    review check_bf93147cfd79_1 e = .allSupported ↔ aligned check_bf93147cfd79_1 e :=
  allSupported_iff check_bf93147cfd79_1 e
example : tests check_bf93147cfd79_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《吉林省西部地区生态环境保护与建设若干规定》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127dfebc11ed2
原文节选
第一条（节选）　为了加强西部地区生态环境的保护与建设，实现经济、社会与生态环境协调发展，根据有关法律、法规，结合本省实际，制定本规定。
并列立法目的与制定依据
-/
def check_2aea0b61f66b_1 : Rule :=
  ⟨"加强西部地区生态环境的保护与建设", "实现经济、社会与生态环境协调发展", [], (some "根据有关法律、法规"), (some "结合本省实际")⟩
theorem rule_2aea0b61f66b_1 (e : Evidence) :
    review check_2aea0b61f66b_1 e = .allSupported ↔ aligned check_2aea0b61f66b_1 e :=
  allSupported_iff check_2aea0b61f66b_1 e
example : tests check_2aea0b61f66b_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《吉林省边境管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697249019b6dfb7fde1ef8
原文节选
第一条（节选）　为全面贯彻落实总体国家安全观，维护国家主权、安全和领土完整，进一步加强边境管理，根据《中华人民共和国陆地国界法》、《中华人民共和国出境入境管理法》等法律、行政法规，结合本省实际，制定本条例。
并列立法目的与制定依据
-/
def check_002ece5ef011_1 : Rule :=
  ⟨"全面贯彻落实总体国家安全观", "维护国家主权、安全和领土完整", ["进一步加强边境管理"], (some "根据《中华人民共和国陆地国界法》、《中华人民共和国出境入境管理法》等法律、行政法规"), (some "结合本省实际")⟩
theorem rule_002ece5ef011_1 (e : Evidence) :
    review check_002ece5ef011_1 e = .allSupported ↔ aligned check_002ece5ef011_1 e :=
  allSupported_iff check_002ece5ef011_1 e
example : tests check_002ece5ef011_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《吉林省通信设施建设与保护条例》
https://flk.npc.gov.cn/detail?id=ff8081818a1cb546018a2be114a53dd6
原文节选
第一条（节选）　为了加强通信设施建设，保障通信设施安全和信息畅通，促进经济社会发展，根据《中华人民共和国电信条例》等有关法律、法规，结合本省实际，制定本条例。
并列立法目的与制定依据
-/
def check_f9868d94c22d_1 : Rule :=
  ⟨"加强通信设施建设", "保障通信设施安全和信息畅通", ["促进经济社会发展"], (some "根据《中华人民共和国电信条例》等有关法律、法规"), (some "结合本省实际")⟩
theorem rule_f9868d94c22d_1 (e : Evidence) :
    review check_f9868d94c22d_1 e = .allSupported ↔ aligned check_f9868d94c22d_1 e :=
  allSupported_iff check_f9868d94c22d_1 e
example : tests check_f9868d94c22d_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《吉林省道路运输条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697220019b6de33b3e1bd1
原文节选
第一条（节选）　为了维护道路运输市场秩序，保障道路运输安全，保护道路运输有关各方当事人的合法权益，促进道路运输业的健康发展，根据《中华人民共和国道路运输条例》等法律、法规，结合本省实际，制定本条例。
并列立法目的与制定依据
-/
def check_116a26f32e0c_1 : Rule :=
  ⟨"维护道路运输市场秩序", "保障道路运输安全", ["保护道路运输有关各方当事人的合法权益", "促进道路运输业的健康发展"], (some "根据《中华人民共和国道路运输条例》等法律、法规"), (some "结合本省实际")⟩
theorem rule_116a26f32e0c_1 (e : Evidence) :
    review check_116a26f32e0c_1 e = .allSupported ↔ aligned check_116a26f32e0c_1 e :=
  allSupported_iff check_116a26f32e0c_1 e
example : tests check_116a26f32e0c_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《吉林省邮政条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601941087763f5635
原文节选
第一条（节选）　为了保障邮政普遍服务，加强对邮政市场的监督管理，维护邮政通信与信息安全，保护通信自由、通信秘密和用户合法权益，促进邮政业高质量发展，根据《中华人民共和国邮政法》等法律、行政法规，结合本省实际，制定本条例。
并列立法目的与制定依据
-/
def check_efd5e265efff_1 : Rule :=
  ⟨"保障邮政普遍服务", "加强对邮政市场的监督管理", ["维护邮政通信与信息安全", "保护通信自由、通信秘密和用户合法权益", "促进邮政业高质量发展"], (some "根据《中华人民共和国邮政法》等法律、行政法规"), (some "结合本省实际")⟩
theorem rule_efd5e265efff_1 (e : Evidence) :
    review check_efd5e265efff_1 e = .allSupported ↔ aligned check_efd5e265efff_1 e :=
  allSupported_iff check_efd5e265efff_1 e
example : tests check_efd5e265efff_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《吉林省铁路安全管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817ac3a228017ac6a7bf830d3d
原文节选
第一条（节选）　为加强铁路安全管理，保障铁路运输安全和畅通，预防铁路交通事故发生，保护人民群众人身和财产安全，依据《中华人民共和国铁路法》《铁路安全管理条例》等法律、法规，结合本省实际，制定本条例。
并列立法目的与制定依据
-/
def check_72b5d14dd88c_1 : Rule :=
  ⟨"加强铁路安全管理", "保障铁路运输安全和畅通", ["预防铁路交通事故发生", "保护人民群众人身和财产安全"], (some "依据《中华人民共和国铁路法》《铁路安全管理条例》等法律、法规"), (some "结合本省实际")⟩
theorem rule_72b5d14dd88c_1 (e : Evidence) :
    review check_72b5d14dd88c_1 e = .allSupported ↔ aligned check_72b5d14dd88c_1 e :=
  allSupported_iff check_72b5d14dd88c_1 e
example : tests check_72b5d14dd88c_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《吉林省集体林业管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016c69e065b538cd
原文节选
第一条（节选）　为保护和合理开发、利用集体林业资源，发挥森林的生态、经济社会效益，维护林业生产者、经营者的合法权益，加快集体林业发展，根据《中华人民共和国森林法》及有关法律、法规的规定，结合本省实际，制定本条例。
并列立法目的与制定依据
-/
def check_97747815740f_1 : Rule :=
  ⟨"保护和合理开发、利用集体林业资源", "发挥森林的生态、经济社会效益", ["维护林业生产者、经营者的合法权益", "加快集体林业发展"], (some "根据《中华人民共和国森林法》及有关法律、法规的规定"), (some "结合本省实际")⟩
theorem rule_97747815740f_1 (e : Evidence) :
    review check_97747815740f_1 e = .allSupported ↔ aligned check_97747815740f_1 e :=
  allSupported_iff check_97747815740f_1 e
example : tests check_97747815740f_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《吉林省非物质文化遗产保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282cda497001
原文节选
第一条（节选）　为了继承和弘扬中华民族优秀传统文化，加强非物质文化遗产保护、保存工作，根据《中华人民共和国非物质文化遗产法》等法律、法规，结合本省实际，制定本条例。
并列立法目的与制定依据
-/
def check_fbe185460fad_1 : Rule :=
  ⟨"继承和弘扬中华民族优秀传统文化", "加强非物质文化遗产保护、保存工作", [], (some "根据《中华人民共和国非物质文化遗产法》等法律、法规"), (some "结合本省实际")⟩
theorem rule_fbe185460fad_1 (e : Evidence) :
    review check_fbe185460fad_1 e = .allSupported ↔ aligned check_fbe185460fad_1 e :=
  allSupported_iff check_fbe185460fad_1 e
example : tests check_fbe185460fad_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《吉林省预算审查监督条例》
https://flk.npc.gov.cn/detail?id=2c90e5b9617a3e4901618841d70101c5
原文节选
第一条（节选）　为了规范预算审查监督工作，完善预算审查监督工作机制，增强监督实效，根据《中华人民共和国预算法》、《中华人民共和国各级人民代表大会常务委员会监督法》及有关法律、法规的规定，结合本省实际，制定本条例。
并列立法目的与制定依据
-/
def check_18f635aab24a_1 : Rule :=
  ⟨"规范预算审查监督工作", "完善预算审查监督工作机制", ["增强监督实效"], (some "根据《中华人民共和国预算法》、《中华人民共和国各级人民代表大会常务委员会监督法》及有关法律、法规的规定"), (some "结合本省实际")⟩
theorem rule_18f635aab24a_1 (e : Evidence) :
    review check_18f635aab24a_1 e = .allSupported ↔ aligned check_18f635aab24a_1 e :=
  allSupported_iff check_18f635aab24a_1 e
example : tests check_18f635aab24a_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《吉林省预防职务犯罪工作条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161285683c715da
原文节选
第一条（节选）　为了加强和规范预防职务犯罪工作，遏制和防止职务犯罪的发生，促进国家工作人员尽职尽责、公正廉洁地履行职务，根据宪法和有关法律、法规，结合本省实际，制定本条例。
并列立法目的与制定依据
-/
def check_8459f33416d3_1 : Rule :=
  ⟨"加强和规范预防职务犯罪工作", "遏制和防止职务犯罪的发生", ["促进国家工作人员尽职尽责、公正廉洁地履行职务"], (some "根据宪法和有关法律、法规"), (some "结合本省实际")⟩
theorem rule_8459f33416d3_1 (e : Evidence) :
    review check_8459f33416d3_1 e = .allSupported ↔ aligned check_8459f33416d3_1 e :=
  allSupported_iff check_8459f33416d3_1 e
example : tests check_8459f33416d3_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《吉林省高速公路路政管理条例》
https://flk.npc.gov.cn/detail?id=ff80818185e7f9390186018e2ea93e8f
原文节选
第一条（节选）　为加强高速公路路政管理，保障高速公路安全畅通，根据《中华人民共和国公路法》等有关法律、法规，结合本省实际，制定本条例。
并列立法目的与制定依据
-/
def check_b7611b55c640_1 : Rule :=
  ⟨"加强高速公路路政管理", "保障高速公路安全畅通", [], (some "根据《中华人民共和国公路法》等有关法律、法规"), (some "结合本省实际")⟩
theorem rule_b7611b55c640_1 (e : Evidence) :
    review check_b7611b55c640_1 e = .allSupported ↔ aligned check_b7611b55c640_1 e :=
  allSupported_iff check_b7611b55c640_1 e
example : tests check_b7611b55c640_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《珲春边境经济合作区管理条例》
https://flk.npc.gov.cn/detail?id=ff80818198a7ecd40198eabae6c56140
原文节选
第一条（节选）　为了加强珲春边境经济合作区的建设，发展对外贸易和经济技术合作，促进边境地区的繁荣稳定，根据国家有关法律、法规，制定本条例。
并列立法目的与制定依据
-/
def check_5f28983519d0_1 : Rule :=
  ⟨"加强珲春边境经济合作区的建设", "发展对外贸易和经济技术合作", ["促进边境地区的繁荣稳定"], (some "根据国家有关法律、法规"), none⟩
theorem rule_5f28983519d0_1 (e : Evidence) :
    review check_5f28983519d0_1 e = .allSupported ↔ aligned check_5f28983519d0_1 e :=
  allSupported_iff check_5f28983519d0_1 e
example : tests check_5f28983519d0_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .allSupported, .allSupported] := by rfl

/- 《长春经济技术开发区管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818b2884d0018b5f792797520b
原文节选
第一条（节选）　为发展对外经济技术合作和交流，加快长春经济技术开发区的建设，根据国家有关法律、法规的规定，制定本条例。
并列立法目的与制定依据
-/
def check_5cb5a7048bcc_1 : Rule :=
  ⟨"发展对外经济技术合作和交流", "加快长春经济技术开发区的建设", [], (some "根据国家有关法律、法规的规定"), none⟩
theorem rule_5cb5a7048bcc_1 (e : Evidence) :
    review check_5cb5a7048bcc_1 e = .allSupported ↔ aligned check_5cb5a7048bcc_1 e :=
  allSupported_iff check_5cb5a7048bcc_1 e
example : tests check_5cb5a7048bcc_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .allSupported, .allSupported] := by rfl

end LocalLaw.Supplement

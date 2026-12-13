import LocalLaw.StatedAims

/- 第一条的立法目的按并列短语分项建模，不给目的排序或赋权。
制定依据和地方实际另列为背景。给定同一方案对各目的的影响，区分支持、冲突和证据不足。
这只是目的对照，不由此认定具体义务、效力或方案合法性。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.StatedAims

/- 《甘肃敦煌莫高窟保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280cbd2f4d3a
原文节选
第一条（节选）　为了加强对敦煌莫高窟的保护、管理和利用，弘扬中华民族优秀的历史文化，根据《中华人民共和国文物保护法》和有关法律、法规，制定本条例。
并列立法目的与制定依据
-/
def check_5c4892e7d977_1 : Rule :=
  ⟨"加强对敦煌莫高窟的保护、管理和利用", "弘扬中华民族优秀的历史文化", [], (some "根据《中华人民共和国文物保护法》和有关法律、法规"), none⟩
theorem rule_5c4892e7d977_1 (e : Evidence) :
    review check_5c4892e7d977_1 e = .allSupported ↔ aligned check_5c4892e7d977_1 e :=
  allSupported_iff check_5c4892e7d977_1 e
example : tests check_5c4892e7d977_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .allSupported, .allSupported] := by rfl

/- 《甘肃炳灵寺石窟保护条例》
https://flk.npc.gov.cn/detail?id=ff8081817cea66e8017cf94970872ad4
原文节选
第一条（节选）　为了加强世界文化遗产炳灵寺石窟的保护管理，传承和弘扬中华民族优秀历史文化，根据《中华人民共和国文物保护法》等相关法律、行政法规，结合炳灵寺石窟实际，制定本条例。
并列立法目的与制定依据
-/
def check_7e3216d586dd_1 : Rule :=
  ⟨"加强世界文化遗产炳灵寺石窟的保护管理", "传承和弘扬中华民族优秀历史文化", [], (some "根据《中华人民共和国文物保护法》等相关法律、行政法规"), (some "结合炳灵寺石窟实际")⟩
theorem rule_7e3216d586dd_1 (e : Evidence) :
    review check_7e3216d586dd_1 e = .allSupported ↔ aligned check_7e3216d586dd_1 e :=
  allSupported_iff check_7e3216d586dd_1 e
example : tests check_7e3216d586dd_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《甘肃省专业技术人员继续教育条例》
https://flk.npc.gov.cn/detail?id=ff80818182d3e4cf0182d40f2e12017c
原文节选
第一条（节选）　为了规范专业技术人员继续教育工作，提高专业技术人员的综合素质和能力，根据《中华人民共和国教育法》《中华人民共和国科学技术进步法》等法律、行政法规，结合本省实际，制定本条例。
并列立法目的与制定依据
-/
def check_01d800fe30f9_1 : Rule :=
  ⟨"规范专业技术人员继续教育工作", "提高专业技术人员的综合素质和能力", [], (some "根据《中华人民共和国教育法》《中华人民共和国科学技术进步法》等法律、行政法规"), (some "结合本省实际")⟩
theorem rule_01d800fe30f9_1 (e : Evidence) :
    review check_01d800fe30f9_1 e = .allSupported ↔ aligned check_01d800fe30f9_1 e :=
  allSupported_iff check_01d800fe30f9_1 e
example : tests check_01d800fe30f9_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《甘肃省专利条例》
https://flk.npc.gov.cn/detail?id=ff808181842c261c01853c9c18d045d8
原文节选
第一条（节选）　为了鼓励发明创造，促进专利实施与运用，加强专利保护，维护专利权人的合法权益，促进科学技术进步和经济社会发展，根据《中华人民共和国专利法》《中华人民共和国专利法实施细则》等法律、行政法规，结合本省实际，制定本条例。
并列立法目的与制定依据
-/
def check_a8fc664d59d5_1 : Rule :=
  ⟨"鼓励发明创造", "促进专利实施与运用", ["加强专利保护", "维护专利权人的合法权益", "促进科学技术进步和经济社会发展"], (some "根据《中华人民共和国专利法》《中华人民共和国专利法实施细则》等法律、行政法规"), (some "结合本省实际")⟩
theorem rule_a8fc664d59d5_1 (e : Evidence) :
    review check_a8fc664d59d5_1 e = .allSupported ↔ aligned check_a8fc664d59d5_1 e :=
  allSupported_iff check_a8fc664d59d5_1 e
example : tests check_a8fc664d59d5_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《甘肃省中小学校安全条例》
https://flk.npc.gov.cn/detail?id=ff8080817703add20177051466330610
原文节选
第一条（节选）　为了加强中小学校安全管理，保障学校安全和学生、教职工、学校的合法权益，维护学校秩序和社会稳定，根据《中华人民共和国教育法》《中华人民共和国未成年人保护法》等有关法律、行政法规，结合本省实际，制定本条例。
并列立法目的与制定依据
-/
def check_a5c6ea98f137_1 : Rule :=
  ⟨"加强中小学校安全管理", "保障学校安全和学生、教职工、学校的合法权益", ["维护学校秩序和社会稳定"], (some "根据《中华人民共和国教育法》《中华人民共和国未成年人保护法》等有关法律、行政法规"), (some "结合本省实际")⟩
theorem rule_a5c6ea98f137_1 (e : Evidence) :
    review check_a5c6ea98f137_1 e = .allSupported ↔ aligned check_a5c6ea98f137_1 e :=
  allSupported_iff check_a5c6ea98f137_1 e
example : tests check_a5c6ea98f137_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《甘肃省义务教育条例》
https://flk.npc.gov.cn/detail?id=ff808181844230ec01853c92cffb2a60
原文节选
第一条（节选）　为了保障适龄儿童、少年享有平等接受义务教育的权利，促进义务教育均衡发展，保证义务教育的实施，根据《中华人民共和国教育法》《中华人民共和国义务教育法》等法律、行政法规，结合本省实际，制定本条例。
并列立法目的与制定依据
-/
def check_94d3dd12bdde_1 : Rule :=
  ⟨"保障适龄儿童、少年享有平等接受义务教育的权利", "促进义务教育均衡发展", ["保证义务教育的实施"], (some "根据《中华人民共和国教育法》《中华人民共和国义务教育法》等法律、行政法规"), (some "结合本省实际")⟩
theorem rule_94d3dd12bdde_1 (e : Evidence) :
    review check_94d3dd12bdde_1 e = .allSupported ↔ aligned check_94d3dd12bdde_1 e :=
  allSupported_iff check_94d3dd12bdde_1 e
example : tests check_94d3dd12bdde_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《甘肃省乡村振兴促进条例》
https://flk.npc.gov.cn/detail?id=ff808181844230ec018537ce6cfb2583
原文节选
第一条（节选）　为了全面实施乡村振兴战略，促进甘肃农业全面升级、农村全面进步、农民全面发展，加快农业农村现代化，根据《中华人民共和国乡村振兴促进法》等法律、行政法规，结合本省实际，制定本条例。
并列立法目的与制定依据
-/
def check_27fb002d2d23_1 : Rule :=
  ⟨"全面实施乡村振兴战略", "促进甘肃农业全面升级、农村全面进步、农民全面发展", ["加快农业农村现代化"], (some "根据《中华人民共和国乡村振兴促进法》等法律、行政法规"), (some "结合本省实际")⟩
theorem rule_27fb002d2d23_1 (e : Evidence) :
    review check_27fb002d2d23_1 e = .allSupported ↔ aligned check_27fb002d2d23_1 e :=
  allSupported_iff check_27fb002d2d23_1 e
example : tests check_27fb002d2d23_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《甘肃省乡镇人民代表大会工作条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b3aa019f021828916f4e
原文节选
第一条（节选）　为了加强乡、民族乡、镇（以下简称乡镇）人民代表大会的工作和制度建设，保障和规范其行使职权，根据《中华人民共和国地方各级人民代表大会和地方各级人民政府组织法》《中华人民共和国全国人民代表大会和地方各级人民代表大会选举法》《中华人民共和国全国人民代表大会和地方各级人民代表大会代表法》等有关法律，结合本省实际，制定本条例。
并列立法目的与制定依据
-/
def check_1c91a4cc3275_1 : Rule :=
  ⟨"加强乡、民族乡、镇（以下简称乡镇）人民代表大会的工作和制度建设", "保障和规范其行使职权", [], (some "根据《中华人民共和国地方各级人民代表大会和地方各级人民政府组织法》《中华人民共和国全国人民代表大会和地方各级人民代表大会选举法》《中华人民共和国全国人民代表大会和地方各级人民代表大会代表法》等有关法律"), (some "结合本省实际")⟩
theorem rule_1c91a4cc3275_1 (e : Evidence) :
    review check_1c91a4cc3275_1 e = .allSupported ↔ aligned check_1c91a4cc3275_1 e :=
  allSupported_iff check_1c91a4cc3275_1 e
example : tests check_1c91a4cc3275_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《甘肃省产品质量监督管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818a1cb546018a2bed0d363e6c
原文节选
第一条（节选）　为了加强对产品质量的监督管理，提高产品质量水平，明确产品质量责任，保护消费者的合法权益，维护社会经济秩序，根据《中华人民共和国产品质量法》等法律、行政法规，结合本省实际，制定本条例。
并列立法目的与制定依据
-/
def check_23e5babcda3f_1 : Rule :=
  ⟨"加强对产品质量的监督管理", "提高产品质量水平", ["明确产品质量责任", "保护消费者的合法权益", "维护社会经济秩序"], (some "根据《中华人民共和国产品质量法》等法律、行政法规"), (some "结合本省实际")⟩
theorem rule_23e5babcda3f_1 (e : Evidence) :
    review check_23e5babcda3f_1 e = .allSupported ↔ aligned check_23e5babcda3f_1 e :=
  allSupported_iff check_23e5babcda3f_1 e
example : tests check_23e5babcda3f_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《甘肃省优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0193fb8cca7e6ae6
原文节选
第一条（节选）　为了持续优化营商环境，激发市场活力，保护经营主体合法权益，促进经济社会高质量发展，推进中国式现代化甘肃实践，根据国务院《优化营商环境条例》等法律、行政法规，结合本省实际，制定本条例。
并列立法目的与制定依据
-/
def check_b04f1925291a_1 : Rule :=
  ⟨"持续优化营商环境", "激发市场活力", ["保护经营主体合法权益", "促进经济社会高质量发展", "推进中国式现代化甘肃实践"], (some "根据国务院《优化营商环境条例》等法律、行政法规"), (some "结合本省实际")⟩
theorem rule_b04f1925291a_1 (e : Evidence) :
    review check_b04f1925291a_1 e = .allSupported ↔ aligned check_b04f1925291a_1 e :=
  allSupported_iff check_b04f1925291a_1 e
example : tests check_b04f1925291a_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《甘肃省供用电条例》
https://flk.npc.gov.cn/detail?id=ff8081818793d50d0187a1ac5fad73c3
原文节选
第一条（节选）　为了加强电力供应与使用管理，维护供电用电秩序，确保安全、经济、合理供电用电，保障电力供应与使用双方的合法权益，根据《中华人民共和国电力法》、国务院《电力供应与使用条例》等法律、行政法规，结合本省实际，制定本条例。
并列立法目的与制定依据
-/
def check_ceb74e470c72_1 : Rule :=
  ⟨"加强电力供应与使用管理", "维护供电用电秩序", ["确保安全、经济、合理供电用电", "保障电力供应与使用双方的合法权益"], (some "根据《中华人民共和国电力法》、国务院《电力供应与使用条例》等法律、行政法规"), (some "结合本省实际")⟩
theorem rule_ceb74e470c72_1 (e : Evidence) :
    review check_ceb74e470c72_1 e = .allSupported ↔ aligned check_ceb74e470c72_1 e :=
  allSupported_iff check_ceb74e470c72_1 e
example : tests check_ceb74e470c72_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《甘肃省全民健身条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24e05b018ca0117af65f0e
原文节选
第一条（节选）　为了推动体育强省和健康甘肃建设，促进全民健身活动的开展，构建全民健身公共服务体系，保障公民参加健身活动的合法权益，提高全民身体素质，根据《中华人民共和国体育法》、国务院《全民健身条例》等法律、行政法规，结合本省实际，制定本条例。
并列立法目的与制定依据
-/
def check_646e60b1800d_1 : Rule :=
  ⟨"推动体育强省和健康甘肃建设", "促进全民健身活动的开展", ["构建全民健身公共服务体系", "保障公民参加健身活动的合法权益", "提高全民身体素质"], (some "根据《中华人民共和国体育法》、国务院《全民健身条例》等法律、行政法规"), (some "结合本省实际")⟩
theorem rule_646e60b1800d_1 (e : Evidence) :
    review check_646e60b1800d_1 e = .allSupported ↔ aligned check_646e60b1800d_1 e :=
  allSupported_iff check_646e60b1800d_1 e
example : tests check_646e60b1800d_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《甘肃省公众参与制定地方性法规办法》
https://flk.npc.gov.cn/detail?id=ff808181844232f70184646c52455b71
原文节选
第一条（节选）　为了促进、保障和规范公众有效参与地方性法规制定活动，推进科学立法、民主立法、依法立法，提高地方立法质量，根据《中华人民共和国立法法》等有关法律的规定，结合本省实际，制定本办法。
并列立法目的与制定依据
-/
def check_cd1a8c50214a_1 : Rule :=
  ⟨"促进、保障和规范公众有效参与地方性法规制定活动", "推进科学立法、民主立法、依法立法", ["提高地方立法质量"], (some "根据《中华人民共和国立法法》等有关法律的规定"), (some "结合本省实际")⟩
theorem rule_cd1a8c50214a_1 (e : Evidence) :
    review check_cd1a8c50214a_1 e = .allSupported ↔ aligned check_cd1a8c50214a_1 e :=
  allSupported_iff check_cd1a8c50214a_1 e
example : tests check_cd1a8c50214a_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《甘肃省公共图书馆条例》
https://flk.npc.gov.cn/detail?id=ff8081818a1cb546018a2bd976d83c2c
原文节选
第一条（节选）　为了促进公共图书馆事业高质量发展，保障公民基本文化权益，提高公民科学文化素质和社会文明程度，坚定文化自信，根据《中华人民共和国公共图书馆法》《中华人民共和国公共文化服务保障法》和国务院《公共文化体育设施条例》等法律、行政法规，结合本省实际，制定本条例。
并列立法目的与制定依据
-/
def check_096982c4a34c_1 : Rule :=
  ⟨"促进公共图书馆事业高质量发展", "保障公民基本文化权益", ["提高公民科学文化素质和社会文明程度", "坚定文化自信"], (some "根据《中华人民共和国公共图书馆法》《中华人民共和国公共文化服务保障法》和国务院《公共文化体育设施条例》等法律、行政法规"), (some "结合本省实际")⟩
theorem rule_096982c4a34c_1 (e : Evidence) :
    review check_096982c4a34c_1 e = .allSupported ↔ aligned check_096982c4a34c_1 e :=
  allSupported_iff check_096982c4a34c_1 e
example : tests check_096982c4a34c_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《甘肃省公共文化服务保障条例》
https://flk.npc.gov.cn/detail?id=ff80818181951e170181a933e75967dc
原文节选
第一条（节选）　为了加强公共文化服务体系建设，保障人民群众基本文化权益，丰富人民群众精神文化生活，传承中华优秀传统文化，弘扬社会主义核心价值观，坚定文化自信，促进中国特色社会主义文化繁荣发展，根据《中华人民共和国公共文化服务保障法》等法律、行政法规，结合本省实际，制定本条例。
并列立法目的与制定依据
-/
def check_099eb5788a1e_1 : Rule :=
  ⟨"加强公共文化服务体系建设", "保障人民群众基本文化权益", ["丰富人民群众精神文化生活", "传承中华优秀传统文化", "弘扬社会主义核心价值观", "坚定文化自信", "促进中国特色社会主义文化繁荣发展"], (some "根据《中华人民共和国公共文化服务保障法》等法律、行政法规"), (some "结合本省实际")⟩
theorem rule_099eb5788a1e_1 (e : Evidence) :
    review check_099eb5788a1e_1 e = .allSupported ↔ aligned check_099eb5788a1e_1 e :=
  allSupported_iff check_099eb5788a1e_1 e
example : tests check_099eb5788a1e_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《甘肃省公路条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24da9e018ca8c8da027ec2
原文节选
第一条（节选）　为了加强公路的建设、保护和管理，保障公路完好、安全和畅通，提高公路服务水平，促进公路事业高质量发展，根据《中华人民共和国公路法》、国务院《公路安全保护条例》等法律、行政法规，结合本省实际，制定本条例。
并列立法目的与制定依据
-/
def check_85b302223cfa_1 : Rule :=
  ⟨"加强公路的建设、保护和管理", "保障公路完好、安全和畅通", ["提高公路服务水平", "促进公路事业高质量发展"], (some "根据《中华人民共和国公路法》、国务院《公路安全保护条例》等法律、行政法规"), (some "结合本省实际")⟩
theorem rule_85b302223cfa_1 (e : Evidence) :
    review check_85b302223cfa_1 e = .allSupported ↔ aligned check_85b302223cfa_1 e :=
  allSupported_iff check_85b302223cfa_1 e
example : tests check_85b302223cfa_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《甘肃省兰州白银国家自主创新示范区条例》
https://flk.npc.gov.cn/detail?id=ff80818182cee92a0182d3d8df300fe2
原文节选
第一条（节选）　为了全面实施国家创新驱动发展战略，促进和保障兰州白银国家自主创新示范区建设，提升自主创新能力，发挥示范引领和辐射带动作用，推动高质量发展，根据有关法律、行政法规，结合本省实际，制定本条例。
并列立法目的与制定依据
-/
def check_32685eeb93e6_1 : Rule :=
  ⟨"全面实施国家创新驱动发展战略", "促进和保障兰州白银国家自主创新示范区建设", ["提升自主创新能力", "发挥示范引领和辐射带动作用", "推动高质量发展"], (some "根据有关法律、行政法规"), (some "结合本省实际")⟩
theorem rule_32685eeb93e6_1 (e : Evidence) :
    review check_32685eeb93e6_1 e = .allSupported ↔ aligned check_32685eeb93e6_1 e :=
  allSupported_iff check_32685eeb93e6_1 e
example : tests check_32685eeb93e6_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《甘肃省养老服务条例》
https://flk.npc.gov.cn/detail?id=ff80808171e9e1810171f205e06a0e2e
原文节选
第一条（节选）　为了应对人口老龄化，规范养老服务工作，维护老年人合法权益，促进养老服务事业健康发展，根据《中华人民共和国老年人权益保障法》等法律、行政法规，结合本省实际，制定本条例。
并列立法目的与制定依据
-/
def check_cc23b9ca1c1b_1 : Rule :=
  ⟨"应对人口老龄化", "规范养老服务工作", ["维护老年人合法权益", "促进养老服务事业健康发展"], (some "根据《中华人民共和国老年人权益保障法》等法律、行政法规"), (some "结合本省实际")⟩
theorem rule_cc23b9ca1c1b_1 (e : Evidence) :
    review check_cc23b9ca1c1b_1 e = .allSupported ↔ aligned check_cc23b9ca1c1b_1 e :=
  allSupported_iff check_cc23b9ca1c1b_1 e
example : tests check_cc23b9ca1c1b_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《甘肃省农业机械管理条例》
https://flk.npc.gov.cn/detail?id=ff808181842c261c0184643b963c13dc
原文节选
第一条（节选）　为了全面实施乡村振兴战略，加强农业机械管理，保障农业机械安全生产，提升农业机械化水平，推进农业现代化发展，根据《中华人民共和国农业机械化促进法》、国务院《农业机械安全监督管理条例》等法律、行政法规，结合本省实际，制定本条例。
并列立法目的与制定依据
-/
def check_34baffc9cf3a_1 : Rule :=
  ⟨"全面实施乡村振兴战略", "加强农业机械管理", ["保障农业机械安全生产", "提升农业机械化水平", "推进农业现代化发展"], (some "根据《中华人民共和国农业机械化促进法》、国务院《农业机械安全监督管理条例》等法律、行政法规"), (some "结合本省实际")⟩
theorem rule_34baffc9cf3a_1 (e : Evidence) :
    review check_34baffc9cf3a_1 e = .allSupported ↔ aligned check_34baffc9cf3a_1 e :=
  allSupported_iff check_34baffc9cf3a_1 e
example : tests check_34baffc9cf3a_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《甘肃省农产品质量安全条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb6a291f86016a520257d103d7
原文节选
第一条（节选）　为了保障农产品质量安全，维护公众身体健康和生命安全，促进农业和农村经济发展，根据《中华人民共和国农产品质量安全法》《中华人民共和国食品安全法》等有关法律和行政法规，结合本省实际，制定本条例。
并列立法目的与制定依据
-/
def check_f553e5b81196_1 : Rule :=
  ⟨"保障农产品质量安全", "维护公众身体健康和生命安全", ["促进农业和农村经济发展"], (some "根据《中华人民共和国农产品质量安全法》《中华人民共和国食品安全法》等有关法律和行政法规"), (some "结合本省实际")⟩
theorem rule_f553e5b81196_1 (e : Evidence) :
    review check_f553e5b81196_1 e = .allSupported ↔ aligned check_f553e5b81196_1 e :=
  allSupported_iff check_f553e5b81196_1 e
example : tests check_f553e5b81196_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《甘肃省农村扶贫开发条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161288fd75a4675
原文节选
第一条（节选）　为了规范农村扶贫开发工作，推进精准扶贫精准脱贫，促进农村贫困人口脱贫致富，加快贫困地区经济社会发展，实现与全国一道全面建成小康社会目标，结合本省实际，制定本条例。
并列立法目的及地方背景
-/
def check_d2f1038df957_1 : Rule :=
  ⟨"规范农村扶贫开发工作", "推进精准扶贫精准脱贫", ["促进农村贫困人口脱贫致富", "加快贫困地区经济社会发展", "实现与全国一道全面建成小康社会目标"], none, (some "结合本省实际")⟩
theorem rule_d2f1038df957_1 (e : Evidence) :
    review check_d2f1038df957_1 e = .allSupported ↔ aligned check_d2f1038df957_1 e :=
  allSupported_iff check_d2f1038df957_1 e
example : tests check_d2f1038df957_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .allSupported, .allSupported, .wrongLocality, .pending] := by rfl

/- 《甘肃省农村生活垃圾管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a0650014690ad1
原文节选
第一条（节选）　为了加强和规范农村生活垃圾管理，保护和改善农村人居环境，推进乡村振兴战略实施，根据《中华人民共和国生态环境法典》等法律、行政法规，结合本省实际，制定本条例。
并列立法目的与制定依据
-/
def check_fb350007d8fa_1 : Rule :=
  ⟨"加强和规范农村生活垃圾管理", "保护和改善农村人居环境", ["推进乡村振兴战略实施"], (some "根据《中华人民共和国生态环境法典》等法律、行政法规"), (some "结合本省实际")⟩
theorem rule_fb350007d8fa_1 (e : Evidence) :
    review check_fb350007d8fa_1 e = .allSupported ↔ aligned check_fb350007d8fa_1 e :=
  allSupported_iff check_fb350007d8fa_1 e
example : tests check_fb350007d8fa_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《甘肃省农村能源条例》
https://flk.npc.gov.cn/detail?id=ff80818181951ad50181b23d69742b9f
原文节选
第一条（节选）　为了合理开发、利用、节约农村能源，加强农村能源建设和管理，推进乡村振兴战略实施，根据《中华人民共和国农业法》《中华人民共和国可再生能源法》《中华人民共和国节约能源法》等法律、行政法规，结合本省实际，制定本条例。
并列立法目的与制定依据
-/
def check_81a17cc5c82d_1 : Rule :=
  ⟨"合理开发、利用、节约农村能源", "加强农村能源建设和管理", ["推进乡村振兴战略实施"], (some "根据《中华人民共和国农业法》《中华人民共和国可再生能源法》《中华人民共和国节约能源法》等法律、行政法规"), (some "结合本省实际")⟩
theorem rule_81a17cc5c82d_1 (e : Evidence) :
    review check_81a17cc5c82d_1 e = .allSupported ↔ aligned check_81a17cc5c82d_1 e :=
  allSupported_iff check_81a17cc5c82d_1 e
example : tests check_81a17cc5c82d_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《甘肃省农村集体财产管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd759019b50309fbf550b
原文节选
第一条（节选）　为了加强农村集体财产管理，实现农村集体财产管理制度化、规范化和信息化，维护农村集体经济组织及其成员的合法权益，促进新型农村集体经济高质量发展，推进乡村全面振兴，根据《中华人民共和国农村集体经济组织法》等法律、行政法规，结合本省实际，制定本条例。
并列立法目的与制定依据
-/
def check_2af2d57af4c8_1 : Rule :=
  ⟨"加强农村集体财产管理", "实现农村集体财产管理制度化、规范化和信息化", ["维护农村集体经济组织及其成员的合法权益", "促进新型农村集体经济高质量发展", "推进乡村全面振兴"], (some "根据《中华人民共和国农村集体经济组织法》等法律、行政法规"), (some "结合本省实际")⟩
theorem rule_2af2d57af4c8_1 (e : Evidence) :
    review check_2af2d57af4c8_1 e = .allSupported ↔ aligned check_2af2d57af4c8_1 e :=
  allSupported_iff check_2af2d57af4c8_1 e
example : tests check_2af2d57af4c8_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《甘肃省农村饮用水供水管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a0420775d909d8
原文节选
第一条（节选）　为了加强农村饮用水供水管理，保障农村饮用水安全，维护供水用水双方合法权益，推进乡村振兴战略实施，根据《中华人民共和国水法》、《中华人民共和国乡村振兴促进法》等法律、行政法规，结合本省实际，制定本条例。
并列立法目的与制定依据
-/
def check_8a8a1fd97796_1 : Rule :=
  ⟨"加强农村饮用水供水管理", "保障农村饮用水安全", ["维护供水用水双方合法权益", "推进乡村振兴战略实施"], (some "根据《中华人民共和国水法》、《中华人民共和国乡村振兴促进法》等法律、行政法规"), (some "结合本省实际")⟩
theorem rule_8a8a1fd97796_1 (e : Evidence) :
    review check_8a8a1fd97796_1 e = .allSupported ↔ aligned check_8a8a1fd97796_1 e :=
  allSupported_iff check_8a8a1fd97796_1 e
example : tests check_8a8a1fd97796_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《甘肃省农民教育培训条例》
https://flk.npc.gov.cn/detail?id=ff80818182d3e4cf0182d408b63c0114
原文节选
第一条（节选）　为了促进和规范农民教育培训工作，提高农民科学文化素质和从业能力，推进乡村振兴战略实施，根据《中华人民共和国农业法》《中华人民共和国乡村振兴促进法》等法律、行政法规，结合本省实际，制定本条例。
并列立法目的与制定依据
-/
def check_5eb2087f7e16_1 : Rule :=
  ⟨"促进和规范农民教育培训工作", "提高农民科学文化素质和从业能力", ["推进乡村振兴战略实施"], (some "根据《中华人民共和国农业法》《中华人民共和国乡村振兴促进法》等法律、行政法规"), (some "结合本省实际")⟩
theorem rule_5eb2087f7e16_1 (e : Evidence) :
    review check_5eb2087f7e16_1 e = .allSupported ↔ aligned check_5eb2087f7e16_1 e :=
  allSupported_iff check_5eb2087f7e16_1 e
example : tests check_5eb2087f7e16_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《甘肃省单用途预付消费卡管理条例》
https://flk.npc.gov.cn/detail?id=ff80818181a938250181b250c5ee56b2
原文节选
第一条（节选）　为了加强单用途预付消费卡管理，保护消费者合法权益，规范预付卡消费市场秩序，根据《中华人民共和国消费者权益保护法》等法律、行政法规，结合本省实际，制定本条例。
并列立法目的与制定依据
-/
def check_15dd48d27e6a_1 : Rule :=
  ⟨"加强单用途预付消费卡管理", "保护消费者合法权益", ["规范预付卡消费市场秩序"], (some "根据《中华人民共和国消费者权益保护法》等法律、行政法规"), (some "结合本省实际")⟩
theorem rule_15dd48d27e6a_1 (e : Evidence) :
    review check_15dd48d27e6a_1 e = .allSupported ↔ aligned check_15dd48d27e6a_1 e :=
  allSupported_iff check_15dd48d27e6a_1 e
example : tests check_15dd48d27e6a_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《甘肃省厂务公开条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280f0c184f6c
原文节选
第一条（节选）　为了加强企业、事业单位民主管理，保障职工民主监督的权利，维护职工合法权益，促进企业、事业单位发展，根据有关法律、法规，结合本省实际，制定本条例。
并列立法目的与制定依据
-/
def check_f0ab8200a442_1 : Rule :=
  ⟨"加强企业、事业单位民主管理", "保障职工民主监督的权利", ["维护职工合法权益", "促进企业、事业单位发展"], (some "根据有关法律、法规"), (some "结合本省实际")⟩
theorem rule_f0ab8200a442_1 (e : Evidence) :
    review check_f0ab8200a442_1 e = .allSupported ↔ aligned check_f0ab8200a442_1 e :=
  allSupported_iff check_f0ab8200a442_1 e
example : tests check_f0ab8200a442_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《甘肃省各级人民代表大会常务委员会规范性文件备案审查条例》
https://flk.npc.gov.cn/detail?id=ff808181927f09310193fb90a58a62d1
原文节选
第一条（节选）　为了规范各级人民代表大会常务委员会规范性文件备案审查工作，加强对规范性文件的监督，提高规范性文件质量，维护宪法、法律权威，维护国家法制统一，根据宪法、《中华人民共和国立法法》《中华人民共和国各级人民代表大会常务委员会监督法》等法律和《全国人民代表大会常务委员会关于完善和加强备案审查制度的决定》，结合本省实际，制定本条例。
并列立法目的与制定依据
-/
def check_d8449a05defa_1 : Rule :=
  ⟨"规范各级人民代表大会常务委员会规范性文件备案审查工作", "加强对规范性文件的监督", ["提高规范性文件质量", "维护宪法、法律权威", "维护国家法制统一"], (some "根据宪法、《中华人民共和国立法法》《中华人民共和国各级人民代表大会常务委员会监督法》等法律和《全国人民代表大会常务委员会关于完善和加强备案审查制度的决定》"), (some "结合本省实际")⟩
theorem rule_d8449a05defa_1 (e : Evidence) :
    review check_d8449a05defa_1 e = .allSupported ↔ aligned check_d8449a05defa_1 e :=
  allSupported_iff check_d8449a05defa_1 e
example : tests check_d8449a05defa_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《甘肃省合同监督管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161286ca8b82b0e
原文节选
第一条（节选）　为保护国家利益、社会公共利益和合同当事人的合法权益，维护市场经济秩序，根据《中华人民共和国合同法》和其他有关法律、法规，结合本省实际，制定本条例。
并列立法目的与制定依据
-/
def check_997b5354c23e_1 : Rule :=
  ⟨"保护国家利益、社会公共利益和合同当事人的合法权益", "维护市场经济秩序", [], (some "根据《中华人民共和国合同法》和其他有关法律、法规"), (some "结合本省实际")⟩
theorem rule_997b5354c23e_1 (e : Evidence) :
    review check_997b5354c23e_1 e = .allSupported ↔ aligned check_997b5354c23e_1 e :=
  allSupported_iff check_997b5354c23e_1 e
example : tests check_997b5354c23e_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《甘肃省噪声污染防治若干规定》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a041fe95854f24
原文节选
第一条（节选）　为了防治噪声污染，保障公众健康和生态环境权益，保护和改善生活环境，维护社会和谐安宁，推进生态文明建设，促进经济社会可持续发展，根据《中华人民共和国生态环境法典》等法律、行政法规，结合本省实际，制定本规定。
并列立法目的与制定依据
-/
def check_cf53ef22d39b_1 : Rule :=
  ⟨"防治噪声污染", "保障公众健康和生态环境权益", ["保护和改善生活环境", "维护社会和谐安宁", "推进生态文明建设", "促进经济社会可持续发展"], (some "根据《中华人民共和国生态环境法典》等法律、行政法规"), (some "结合本省实际")⟩
theorem rule_cf53ef22d39b_1 (e : Evidence) :
    review check_cf53ef22d39b_1 e = .allSupported ↔ aligned check_cf53ef22d39b_1 e :=
  allSupported_iff check_cf53ef22d39b_1 e
example : tests check_cf53ef22d39b_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《甘肃省国家通用语言文字条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f9151539c1
原文节选
第一条（节选）　为推动国家通用语言文字的规范化、标准化及其健康发展，发挥国家通用语言文字在经济社会交流中的作用，根据《中华人民共和国国家通用语言文字法》及有关法律、行政法规，结合本省实际，制定本条例。
并列立法目的与制定依据
-/
def check_539e7d7ce588_1 : Rule :=
  ⟨"推动国家通用语言文字的规范化、标准化及其健康发展", "发挥国家通用语言文字在经济社会交流中的作用", [], (some "根据《中华人民共和国国家通用语言文字法》及有关法律、行政法规"), (some "结合本省实际")⟩
theorem rule_539e7d7ce588_1 (e : Evidence) :
    review check_539e7d7ce588_1 e = .allSupported ↔ aligned check_539e7d7ce588_1 e :=
  allSupported_iff check_539e7d7ce588_1 e
example : tests check_539e7d7ce588_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《甘肃省地方立法条例》
https://flk.npc.gov.cn/detail?id=ff8081818a1cb546018a2c008772415d
原文节选
第一条（节选）　为了规范立法活动，健全完善立法工作机制，推进科学立法、民主立法、依法立法，提高立法质量，发挥立法的引领和推动作用，根据《中华人民共和国宪法》《中华人民共和国地方各级人民代表大会和地方各级人民政府组织法》《中华人民共和国立法法》和其他有关法律，结合本省实际，制定本条例。
并列立法目的与制定依据
-/
def check_32091514bb1a_1 : Rule :=
  ⟨"规范立法活动", "健全完善立法工作机制", ["推进科学立法、民主立法、依法立法", "提高立法质量", "发挥立法的引领和推动作用"], (some "根据《中华人民共和国宪法》《中华人民共和国地方各级人民代表大会和地方各级人民政府组织法》《中华人民共和国立法法》和其他有关法律"), (some "结合本省实际")⟩
theorem rule_32091514bb1a_1 (e : Evidence) :
    review check_32091514bb1a_1 e = .allSupported ↔ aligned check_32091514bb1a_1 e :=
  allSupported_iff check_32091514bb1a_1 e
example : tests check_32091514bb1a_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《甘肃省城市房地产管理条例》
https://flk.npc.gov.cn/detail?id=ff80818182cee92a0182d3c9a7800eb0
原文节选
第一条（节选）　为了加强城市房地产管理，维护房地产市场秩序，保障房地产权利人的合法权益，促进房地产业健康发展，根据《中华人民共和国城市房地产管理法》、国务院《城市房地产开发经营管理条例》《建设工程质量管理条例》等法律、行政法规，结合本省实际，制定本条例。
并列立法目的与制定依据
-/
def check_bd49e22160c2_1 : Rule :=
  ⟨"加强城市房地产管理", "维护房地产市场秩序", ["保障房地产权利人的合法权益", "促进房地产业健康发展"], (some "根据《中华人民共和国城市房地产管理法》、国务院《城市房地产开发经营管理条例》《建设工程质量管理条例》等法律、行政法规"), (some "结合本省实际")⟩
theorem rule_bd49e22160c2_1 (e : Evidence) :
    review check_bd49e22160c2_1 e = .allSupported ↔ aligned check_bd49e22160c2_1 e :=
  allSupported_iff check_bd49e22160c2_1 e
example : tests check_bd49e22160c2_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《甘肃省奖励和保护见义勇为人员条例》
https://flk.npc.gov.cn/detail?id=ff808181844230ec01846462ec5e7b6e
原文节选
第一条（节选）　为了弘扬社会主义核心价值观，维护见义勇为人员的合法权益，根据有关法律、行政法规，结合本省实际，制定本条例。
并列立法目的与制定依据
-/
def check_17d1838a5481_1 : Rule :=
  ⟨"弘扬社会主义核心价值观", "维护见义勇为人员的合法权益", [], (some "根据有关法律、行政法规"), (some "结合本省实际")⟩
theorem rule_17d1838a5481_1 (e : Evidence) :
    review check_17d1838a5481_1 e = .allSupported ↔ aligned check_17d1838a5481_1 e :=
  allSupported_iff check_17d1838a5481_1 e
example : tests check_17d1838a5481_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《甘肃省妇女权益保障条例》
https://flk.npc.gov.cn/detail?id=ff808181971b89730197a0e571457f2f
原文节选
第一条（节选）　为了保障妇女的合法权益，促进男女平等和妇女全面发展，充分发挥妇女在全面建设社会主义现代化国家中的作用，弘扬社会主义核心价值观，根据《中华人民共和国妇女权益保障法》等法律、行政法规，结合本省实际，制定本条例。
并列立法目的与制定依据
-/
def check_572ccde5d809_1 : Rule :=
  ⟨"保障妇女的合法权益", "促进男女平等和妇女全面发展", ["充分发挥妇女在全面建设社会主义现代化国家中的作用", "弘扬社会主义核心价值观"], (some "根据《中华人民共和国妇女权益保障法》等法律、行政法规"), (some "结合本省实际")⟩
theorem rule_572ccde5d809_1 (e : Evidence) :
    review check_572ccde5d809_1 e = .allSupported ↔ aligned check_572ccde5d809_1 e :=
  allSupported_iff check_572ccde5d809_1 e
example : tests check_572ccde5d809_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《甘肃省安全生产条例》
https://flk.npc.gov.cn/detail?id=ff808181844230ec018533c73cf31c10
原文节选
第一条（节选）　为了加强安全生产工作，防止和减少生产安全事故，保障人民群众生命和财产安全，促进经济社会高质量发展，根据《中华人民共和国安全生产法》等法律、行政法规，结合本省实际，制定本条例。
并列立法目的与制定依据
-/
def check_2c9bd9d35166_1 : Rule :=
  ⟨"加强安全生产工作", "防止和减少生产安全事故", ["保障人民群众生命和财产安全", "促进经济社会高质量发展"], (some "根据《中华人民共和国安全生产法》等法律、行政法规"), (some "结合本省实际")⟩
theorem rule_2c9bd9d35166_1 (e : Evidence) :
    review check_2c9bd9d35166_1 e = .allSupported ↔ aligned check_2c9bd9d35166_1 e :=
  allSupported_iff check_2c9bd9d35166_1 e
example : tests check_2c9bd9d35166_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《甘肃省宗教事务条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016a521d10b3044c
原文节选
第一条（节选）　为了保障公民宗教信仰自由，维护宗教和睦与社会和谐，规范宗教事务管理，提高宗教工作法治化水平，根据宪法、国务院《宗教事务条例》和其他有关法律、行政法规，结合本省实际，制定本条例。
并列立法目的与制定依据
-/
def check_4bc68c1b298e_1 : Rule :=
  ⟨"保障公民宗教信仰自由", "维护宗教和睦与社会和谐", ["规范宗教事务管理", "提高宗教工作法治化水平"], (some "根据宪法、国务院《宗教事务条例》和其他有关法律、行政法规"), (some "结合本省实际")⟩
theorem rule_4bc68c1b298e_1 (e : Evidence) :
    review check_4bc68c1b298e_1 e = .allSupported ↔ aligned check_4bc68c1b298e_1 e :=
  allSupported_iff check_4bc68c1b298e_1 e
example : tests check_4bc68c1b298e_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《甘肃省实施《中华人民共和国各级人民代表大会常务委员会监督法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819aedd759019b503e576e5583
原文节选
第一条（节选）　为了实施《中华人民共和国各级人民代表大会常务委员会监督法》（以下简称监督法），保障本省各级人民代表大会常务委员会（以下简称常务委员会）依法行使监督职权，坚持好、完善好、运行好人民代表大会制度，结合本省实际，制定本办法。
并列立法目的及地方背景
-/
def check_e774851a4655_1 : Rule :=
  ⟨"实施《中华人民共和国各级人民代表大会常务委员会监督法》（以下简称监督法）", "保障本省各级人民代表大会常务委员会（以下简称常务委员会）依法行使监督职权", ["坚持好、完善好、运行好人民代表大会制度"], none, (some "结合本省实际")⟩
theorem rule_e774851a4655_1 (e : Evidence) :
    review check_e774851a4655_1 e = .allSupported ↔ aligned check_e774851a4655_1 e :=
  allSupported_iff check_e774851a4655_1 e
example : tests check_e774851a4655_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .allSupported, .allSupported, .wrongLocality, .pending] := by rfl

/- 《甘肃省实施《中华人民共和国土地管理法》办法》
https://flk.npc.gov.cn/detail?id=ff8081817dc68c03017de106506c2ae6
原文节选
第一条（节选）　为了加强土地管理，保护和合理利用土地资源，切实保护耕地，促进经济和社会的可持续发展，根据《中华人民共和国土地管理法》《中华人民共和国土地管理法实施条例》等法律、行政法规，结合本省实际，制定本办法。
并列立法目的与制定依据
-/
def check_b31370d62281_1 : Rule :=
  ⟨"加强土地管理", "保护和合理利用土地资源", ["切实保护耕地", "促进经济和社会的可持续发展"], (some "根据《中华人民共和国土地管理法》《中华人民共和国土地管理法实施条例》等法律、行政法规"), (some "结合本省实际")⟩
theorem rule_b31370d62281_1 (e : Evidence) :
    review check_b31370d62281_1 e = .allSupported ↔ aligned check_b31370d62281_1 e :=
  allSupported_iff check_b31370d62281_1 e
example : tests check_b31370d62281_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《甘肃省实施《中华人民共和国未成年人保护法》办法》
https://flk.npc.gov.cn/detail?id=ff8081817ddb134a017de024c961076b
原文节选
第一条（节选）　为了保护未成年人身心健康，保障未成年人合法权益，促进未成年人德智体美劳全面发展，根据《中华人民共和国未成年人保护法》和有关法律、行政法规，结合本省实际，制定本办法。
并列立法目的与制定依据
-/
def check_48f5db816f89_1 : Rule :=
  ⟨"保护未成年人身心健康", "保障未成年人合法权益", ["促进未成年人德智体美劳全面发展"], (some "根据《中华人民共和国未成年人保护法》和有关法律、行政法规"), (some "结合本省实际")⟩
theorem rule_48f5db816f89_1 (e : Evidence) :
    review check_48f5db816f89_1 e = .allSupported ↔ aligned check_48f5db816f89_1 e :=
  allSupported_iff check_48f5db816f89_1 e
example : tests check_48f5db816f89_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《甘肃省实施《中华人民共和国渔业法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819014e99a01905283a59b50a5
原文节选
第一条（节选）　为了加强渔业资源的保护、增殖、开发和合理利用，发展人工养殖，保障渔业生产者的合法权益，促进渔业可持续发展，根据《中华人民共和国渔业法》等有关法律、行政法规，结合本省实际，制定本办法。
并列立法目的与制定依据
-/
def check_390c586843c6_1 : Rule :=
  ⟨"加强渔业资源的保护、增殖、开发和合理利用", "发展人工养殖", ["保障渔业生产者的合法权益", "促进渔业可持续发展"], (some "根据《中华人民共和国渔业法》等有关法律、行政法规"), (some "结合本省实际")⟩
theorem rule_390c586843c6_1 (e : Evidence) :
    review check_390c586843c6_1 e = .allSupported ↔ aligned check_390c586843c6_1 e :=
  allSupported_iff check_390c586843c6_1 e
example : tests check_390c586843c6_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《甘肃省实施《中华人民共和国矿山安全法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127ff786940b1
原文节选
第一条（节选）　为了保障矿山生产安全，保护矿山职工的人身安全，促进采矿业的发展，根据《中华人民共和国矿山安全法》（以下简称《矿山安全法》）和《中华人民共和国矿山安全法实施条例》（以下简称《实施条例》），结合本省实际，制定本办法。
并列立法目的与制定依据
-/
def check_921601252106_1 : Rule :=
  ⟨"保障矿山生产安全", "保护矿山职工的人身安全", ["促进采矿业的发展"], (some "根据《中华人民共和国矿山安全法》（以下简称《矿山安全法》）和《中华人民共和国矿山安全法实施条例》（以下简称《实施条例》）"), (some "结合本省实际")⟩
theorem rule_921601252106_1 (e : Evidence) :
    review check_921601252106_1 e = .allSupported ↔ aligned check_921601252106_1 e :=
  allSupported_iff check_921601252106_1 e
example : tests check_921601252106_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《甘肃省实施《集会游行示威法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f99c143a58
原文节选
第一条（节选）　为了保障公民依法行使集会、游行、示威的权利，维护社会安定和公共秩序，根据《中华人民共和国集会游行示威法》（以下简称集会游行示威法），结合本省实际，制定本办法。
并列立法目的与制定依据
-/
def check_2076942d25df_1 : Rule :=
  ⟨"保障公民依法行使集会、游行、示威的权利", "维护社会安定和公共秩序", [], (some "根据《中华人民共和国集会游行示威法》（以下简称集会游行示威法）"), (some "结合本省实际")⟩
theorem rule_2076942d25df_1 (e : Evidence) :
    review check_2076942d25df_1 e = .allSupported ↔ aligned check_2076942d25df_1 e :=
  allSupported_iff check_2076942d25df_1 e
example : tests check_2076942d25df_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《甘肃省就业促进条例》
https://flk.npc.gov.cn/detail?id=ff8081817c92ddac017c96209d290419
原文节选
第一条（节选）　为了促进就业，实现经济发展与扩大就业相协调，维护社会和谐稳定，根据《中华人民共和国就业促进法》和有关法律、行政法规，结合本省实际，制定本条例。
并列立法目的与制定依据
-/
def check_dfe0c77d9a1e_1 : Rule :=
  ⟨"促进就业", "实现经济发展与扩大就业相协调", ["维护社会和谐稳定"], (some "根据《中华人民共和国就业促进法》和有关法律、行政法规"), (some "结合本省实际")⟩
theorem rule_dfe0c77d9a1e_1 (e : Evidence) :
    review check_dfe0c77d9a1e_1 e = .allSupported ↔ aligned check_dfe0c77d9a1e_1 e :=
  allSupported_iff check_dfe0c77d9a1e_1 e
example : tests check_dfe0c77d9a1e_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《甘肃省居民委员会选举办法》
https://flk.npc.gov.cn/detail?id=ff8081819aedd494019b506db251505e
原文节选
第一条（节选）　为了规范居民委员会选举工作，保障居民依法行使民主权利，根据《中华人民共和国城市居民委员会组织法》等法律、行政法规，结合本省实际，制定本办法。
并列立法目的与制定依据
-/
def check_844369fb9bf6_1 : Rule :=
  ⟨"规范居民委员会选举工作", "保障居民依法行使民主权利", [], (some "根据《中华人民共和国城市居民委员会组织法》等法律、行政法规"), (some "结合本省实际")⟩
theorem rule_844369fb9bf6_1 (e : Evidence) :
    review check_844369fb9bf6_1 e = .allSupported ↔ aligned check_844369fb9bf6_1 e :=
  allSupported_iff check_844369fb9bf6_1 e
example : tests check_844369fb9bf6_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《甘肃省平安建设条例》
https://flk.npc.gov.cn/detail?id=ff8081818b287dfc018b69d08e285d0e
原文节选
第一条（节选）　为了提高社会治理现代化水平，建设更高水平的平安甘肃，保障经济社会高质量发展，根据有关法律、行政法规，结合本省实际，制定本条例。
并列立法目的与制定依据
-/
def check_977271dc10d2_1 : Rule :=
  ⟨"提高社会治理现代化水平", "建设更高水平的平安甘肃", ["保障经济社会高质量发展"], (some "根据有关法律、行政法规"), (some "结合本省实际")⟩
theorem rule_977271dc10d2_1 (e : Evidence) :
    review check_977271dc10d2_1 e = .allSupported ↔ aligned check_977271dc10d2_1 e :=
  allSupported_iff check_977271dc10d2_1 e
example : tests check_977271dc10d2_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《甘肃省广告条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba65c68cf70167edb805ee4a49
原文节选
第一条（节选）　为了规范广告活动，保护消费者合法权益，促进广告业健康发展，维护社会经济秩序，根据《中华人民共和国广告法》和有关法律、行政法规的规定，结合本省实际，制定本条例。
并列立法目的与制定依据
-/
def check_78669e779933_1 : Rule :=
  ⟨"规范广告活动", "保护消费者合法权益", ["促进广告业健康发展", "维护社会经济秩序"], (some "根据《中华人民共和国广告法》和有关法律、行政法规的规定"), (some "结合本省实际")⟩
theorem rule_78669e779933_1 (e : Evidence) :
    review check_78669e779933_1 e = .allSupported ↔ aligned check_78669e779933_1 e :=
  allSupported_iff check_78669e779933_1 e
example : tests check_78669e779933_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《甘肃省广播电视管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127fb983b3c86
原文节选
第一条（节选）　为规范广播电视管理，发展广播电视事业，根据国家有关法律法规，结合本省实际，制定本条例。
并列立法目的与制定依据
-/
def check_f2d1f22e0c42_1 : Rule :=
  ⟨"规范广播电视管理", "发展广播电视事业", [], (some "根据国家有关法律法规"), (some "结合本省实际")⟩
theorem rule_f2d1f22e0c42_1 (e : Evidence) :
    review check_f2d1f22e0c42_1 e = .allSupported ↔ aligned check_f2d1f22e0c42_1 e :=
  allSupported_iff check_f2d1f22e0c42_1 e
example : tests check_f2d1f22e0c42_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《甘肃省废旧农膜回收利用条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a0420ab3d05bf9
原文节选
第一条（节选）　为了防治农膜污染，推进农膜科学使用和废旧农膜回收利用，保护和改善农业生态环境，促进农业绿色高质量发展，根据《中华人民共和国生态环境法典》等法律、行政法规，结合本省实际，制定本条例。
并列立法目的与制定依据
-/
def check_ca489e241d4b_1 : Rule :=
  ⟨"防治农膜污染", "推进农膜科学使用和废旧农膜回收利用", ["保护和改善农业生态环境", "促进农业绿色高质量发展"], (some "根据《中华人民共和国生态环境法典》等法律、行政法规"), (some "结合本省实际")⟩
theorem rule_ca489e241d4b_1 (e : Evidence) :
    review check_ca489e241d4b_1 e = .allSupported ↔ aligned check_ca489e241d4b_1 e :=
  allSupported_iff check_ca489e241d4b_1 e
example : tests check_ca489e241d4b_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《甘肃省建筑市场管理条例》
https://flk.npc.gov.cn/detail?id=ff808081736ba74201737fa3e84f0eeb
原文节选
第一条（节选）　为加强建筑市场监督管理，规范建筑市场秩序，保障建筑工程质量安全，维护建筑活动当事人的合法权益，根据《中华人民共和国建筑法》《中华人民共和国招标投标法》和国务院《建设工程质量管理条例》等法律、行政法规，结合本省实际，制定本条例。
并列立法目的与制定依据
-/
def check_29f5b95a65f5_1 : Rule :=
  ⟨"加强建筑市场监督管理", "规范建筑市场秩序", ["保障建筑工程质量安全", "维护建筑活动当事人的合法权益"], (some "根据《中华人民共和国建筑法》《中华人民共和国招标投标法》和国务院《建设工程质量管理条例》等法律、行政法规"), (some "结合本省实际")⟩
theorem rule_29f5b95a65f5_1 (e : Evidence) :
    review check_29f5b95a65f5_1 e = .allSupported ↔ aligned check_29f5b95a65f5_1 e :=
  allSupported_iff check_29f5b95a65f5_1 e
example : tests check_29f5b95a65f5_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《甘肃省建设工程勘察设计管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96c128b4c016c8f1149ba0cd4
原文节选
第一条（节选）　为了规范建设工程勘察设计市场秩序，加强建设工程勘察、设计管理，根据《中华人民共和国建筑法》《建设工程勘察设计管理条例》《建设工程质量管理条例》等法律、行政法规，结合本省实际，制定本条例。
并列立法目的与制定依据
-/
def check_87475d177329_1 : Rule :=
  ⟨"规范建设工程勘察设计市场秩序", "加强建设工程勘察、设计管理", [], (some "根据《中华人民共和国建筑法》《建设工程勘察设计管理条例》《建设工程质量管理条例》等法律、行政法规"), (some "结合本省实际")⟩
theorem rule_87475d177329_1 (e : Evidence) :
    review check_87475d177329_1 e = .allSupported ↔ aligned check_87475d177329_1 e :=
  allSupported_iff check_87475d177329_1 e
example : tests check_87475d177329_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《甘肃省建设工程质量和建设工程安全生产管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817c26c71c017c3487a7973150
原文节选
第一条（节选）　为了加强建设工程质量和建设工程安全生产管理，保障人民生命和财产安全，根据《中华人民共和国建筑法》《中华人民共和国安全生产法》和国务院《建设工程质量管理条例》《建设工程安全生产管理条例》等有关法律、行政法规，结合本省实际，制定本条例。
并列立法目的与制定依据
-/
def check_40eb5e28222a_1 : Rule :=
  ⟨"加强建设工程质量和建设工程安全生产管理", "保障人民生命和财产安全", [], (some "根据《中华人民共和国建筑法》《中华人民共和国安全生产法》和国务院《建设工程质量管理条例》《建设工程安全生产管理条例》等有关法律、行政法规"), (some "结合本省实际")⟩
theorem rule_40eb5e28222a_1 (e : Evidence) :
    review check_40eb5e28222a_1 e = .allSupported ↔ aligned check_40eb5e28222a_1 e :=
  allSupported_iff check_40eb5e28222a_1 e
example : tests check_40eb5e28222a_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《甘肃省开发区条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd759019b501d88085490
原文节选
第一条（节选）　为了深化开发区管理制度改革，促进开发区高质量发展，根据有关法律、行政法规，结合本省实际，制定本条例。
并列立法目的与制定依据
-/
def check_a2f21c192f35_1 : Rule :=
  ⟨"深化开发区管理制度改革", "促进开发区高质量发展", [], (some "根据有关法律、行政法规"), (some "结合本省实际")⟩
theorem rule_a2f21c192f35_1 (e : Evidence) :
    review check_a2f21c192f35_1 e = .allSupported ↔ aligned check_a2f21c192f35_1 e :=
  allSupported_iff check_a2f21c192f35_1 e
example : tests check_a2f21c192f35_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《甘肃省技术市场条例》
https://flk.npc.gov.cn/detail?id=ff8081817dc68c03017ddfd889882657
原文节选
第一条（节选）　为了促进技术交易，维护技术市场秩序，保障技术交易当事人的合法权益，推动科技进步和经济发展，根据《中华人民共和国民法典》《中华人民共和国促进科技成果转化法》等法律、行政法规，结合本省实际，制定本条例。
并列立法目的与制定依据
-/
def check_ee87960ac23f_1 : Rule :=
  ⟨"促进技术交易", "维护技术市场秩序", ["保障技术交易当事人的合法权益", "推动科技进步和经济发展"], (some "根据《中华人民共和国民法典》《中华人民共和国促进科技成果转化法》等法律、行政法规"), (some "结合本省实际")⟩
theorem rule_ee87960ac23f_1 (e : Evidence) :
    review check_ee87960ac23f_1 e = .allSupported ↔ aligned check_ee87960ac23f_1 e :=
  allSupported_iff check_ee87960ac23f_1 e
example : tests check_ee87960ac23f_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《甘肃省招标投标条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb65c68cfd01679b0e7b401e54
原文节选
第一条（节选）　为了规范招标投标活动，保护国家利益、社会公共利益和招标投标活动当事人的合法权益，根据《中华人民共和国招标投标法》《中华人民共和国招标投标法实施条例》等法律、行政法规，结合本省实际，制定本条例。
并列立法目的与制定依据
-/
def check_bbe0c75b8c95_1 : Rule :=
  ⟨"规范招标投标活动", "保护国家利益、社会公共利益和招标投标活动当事人的合法权益", [], (some "根据《中华人民共和国招标投标法》《中华人民共和国招标投标法实施条例》等法律、行政法规"), (some "结合本省实际")⟩
theorem rule_bbe0c75b8c95_1 (e : Evidence) :
    review check_bbe0c75b8c95_1 e = .allSupported ↔ aligned check_bbe0c75b8c95_1 e :=
  allSupported_iff check_bbe0c75b8c95_1 e
example : tests check_bbe0c75b8c95_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《甘肃省数据条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72c4f019a10b375f429f0
原文节选
第一条（节选）　为了加强数据资源管理，保护数据权益，保障数据安全，促进数据资源有序流通和应用，发挥数据的基础资源和创新引擎作用，推动数据要素赋能经济社会高质量发展，根据《中华人民共和国数据安全法》《中华人民共和国个人信息保护法》等法律、行政法规，结合本省实际，制定本条例。
并列立法目的与制定依据
-/
def check_178da1c14f8d_1 : Rule :=
  ⟨"加强数据资源管理", "保护数据权益", ["保障数据安全", "促进数据资源有序流通和应用", "发挥数据的基础资源和创新引擎作用", "推动数据要素赋能经济社会高质量发展"], (some "根据《中华人民共和国数据安全法》《中华人民共和国个人信息保护法》等法律、行政法规"), (some "结合本省实际")⟩
theorem rule_178da1c14f8d_1 (e : Evidence) :
    review check_178da1c14f8d_1 e = .allSupported ↔ aligned check_178da1c14f8d_1 e :=
  allSupported_iff check_178da1c14f8d_1 e
example : tests check_178da1c14f8d_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《甘肃省旅游条例》
https://flk.npc.gov.cn/detail?id=ff8081817c26c8b2017c34a05c3d36aa
原文节选
第一条（节选）　为了有效保护和合理利用旅游资源，规范旅游市场秩序，保障旅游者、旅游经营者的合法权益，促进旅游业高质量发展，根据《中华人民共和国旅游法》和有关法律、行政法规，结合本省实际，制定本条例。
并列立法目的与制定依据
-/
def check_00a1e21648f1_1 : Rule :=
  ⟨"有效保护和合理利用旅游资源", "规范旅游市场秩序", ["保障旅游者、旅游经营者的合法权益", "促进旅游业高质量发展"], (some "根据《中华人民共和国旅游法》和有关法律、行政法规"), (some "结合本省实际")⟩
theorem rule_00a1e21648f1_1 (e : Evidence) :
    review check_00a1e21648f1_1 e = .allSupported ↔ aligned check_00a1e21648f1_1 e :=
  allSupported_iff check_00a1e21648f1_1 e
example : tests check_00a1e21648f1_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《甘肃省村民委员会选举办法》
https://flk.npc.gov.cn/detail?id=ff8081819aedd759019b50503d2c55e1
原文节选
第一条（节选）　为了规范村民委员会选举工作，保障村民依法行使民主权利，根据《中华人民共和国村民委员会组织法》等法律、行政法规，结合本省实际，制定本办法。
并列立法目的与制定依据
-/
def check_6171613955d9_1 : Rule :=
  ⟨"规范村民委员会选举工作", "保障村民依法行使民主权利", [], (some "根据《中华人民共和国村民委员会组织法》等法律、行政法规"), (some "结合本省实际")⟩
theorem rule_6171613955d9_1 (e : Evidence) :
    review check_6171613955d9_1 e = .allSupported ↔ aligned check_6171613955d9_1 e :=
  allSupported_iff check_6171613955d9_1 e
example : tests check_6171613955d9_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《甘肃省林木种苗管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb64fa831301657e01d9510cc3
原文节选
第一条（节选）　为了规范林木种苗的生产、经营和管理，维护林木种苗选育者、生产者、经营者和使用者的合法权益，加快林木良种化、标准化、产业化进程，支持种业科技创新，促进林业发展，根据《中华人民共和国农业法》《中华人民共和国种子法》等有关法律、行政法规，结合本省实际，制定本条例。
并列立法目的与制定依据
-/
def check_72699bfb0296_1 : Rule :=
  ⟨"规范林木种苗的生产、经营和管理", "维护林木种苗选育者、生产者、经营者和使用者的合法权益", ["加快林木良种化、标准化、产业化进程", "支持种业科技创新", "促进林业发展"], (some "根据《中华人民共和国农业法》《中华人民共和国种子法》等有关法律、行政法规"), (some "结合本省实际")⟩
theorem rule_72699bfb0296_1 (e : Evidence) :
    review check_72699bfb0296_1 e = .allSupported ↔ aligned check_72699bfb0296_1 e :=
  allSupported_iff check_72699bfb0296_1 e
example : tests check_72699bfb0296_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《甘肃省标准化条例》
https://flk.npc.gov.cn/detail?id=ff8081817ddb1774017de0fec2fb09bc
原文节选
第一条（节选）　为了加强标准化工作，提升产品和服务质量，促进科技进步和技术创新，保障人身健康和生命财产安全，维护国家安全、生态环境安全，提高经济社会发展水平，根据《中华人民共和国标准化法》等法律、行政法规，结合本省实际，制定本条例。
并列立法目的与制定依据
-/
def check_b3cc62ac21d0_1 : Rule :=
  ⟨"加强标准化工作", "提升产品和服务质量", ["促进科技进步和技术创新", "保障人身健康和生命财产安全", "维护国家安全、生态环境安全", "提高经济社会发展水平"], (some "根据《中华人民共和国标准化法》等法律、行政法规"), (some "结合本省实际")⟩
theorem rule_b3cc62ac21d0_1 (e : Evidence) :
    review check_b3cc62ac21d0_1 e = .allSupported ↔ aligned check_b3cc62ac21d0_1 e :=
  allSupported_iff check_b3cc62ac21d0_1 e
example : tests check_b3cc62ac21d0_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《甘肃省气候资源保护和开发利用条例》
https://flk.npc.gov.cn/detail?id=ff80818198a7eafa0199084f8d83270a
原文节选
第一条（节选）　为了有效保护和合理开发利用气候资源，提升应对气候变化能力，促进生态文明建设和经济社会高质量发展，根据《中华人民共和国气象法》《中华人民共和国可再生能源法》等法律、行政法规，结合本省实际，制定本条例。
并列立法目的与制定依据
-/
def check_b51748c5ba90_1 : Rule :=
  ⟨"有效保护和合理开发利用气候资源", "提升应对气候变化能力", ["促进生态文明建设和经济社会高质量发展"], (some "根据《中华人民共和国气象法》《中华人民共和国可再生能源法》等法律、行政法规"), (some "结合本省实际")⟩
theorem rule_b51748c5ba90_1 (e : Evidence) :
    review check_b51748c5ba90_1 e = .allSupported ↔ aligned check_b51748c5ba90_1 e :=
  allSupported_iff check_b51748c5ba90_1 e
example : tests check_b51748c5ba90_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《甘肃省气象条例》
https://flk.npc.gov.cn/detail?id=ff80818181951ad50181b24937572ca5
原文节选
第一条（节选）　为了规范气象工作，发展气象事业，提高气象预报服务水平，防御气象灾害，合理开发利用和保护气候资源，保障人民生命财产安全，促进经济和社会可持续发展，根据《中华人民共和国气象法》等法律、行政法规的规定，结合本省实际，制定本条例。
并列立法目的与制定依据
-/
def check_5b1655f14cd9_1 : Rule :=
  ⟨"规范气象工作", "发展气象事业", ["提高气象预报服务水平", "防御气象灾害", "合理开发利用和保护气候资源", "保障人民生命财产安全", "促进经济和社会可持续发展"], (some "根据《中华人民共和国气象法》等法律、行政法规的规定"), (some "结合本省实际")⟩
theorem rule_5b1655f14cd9_1 (e : Evidence) :
    review check_5b1655f14cd9_1 e = .allSupported ↔ aligned check_5b1655f14cd9_1 e :=
  allSupported_iff check_5b1655f14cd9_1 e
example : tests check_5b1655f14cd9_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《甘肃省水利工程设施管理保护条例》
https://flk.npc.gov.cn/detail?id=ff80818181a938250181b2403e65548e
原文节选
第一条（节选）　为了加强水利工程设施的管理保护，保障工程安全运行和功能效益发挥，保护人民生命财产安全，根据《中华人民共和国水法》等法律、行政法规，结合本省实际，制定本条例。
并列立法目的与制定依据
-/
def check_a3309b8c371f_1 : Rule :=
  ⟨"加强水利工程设施的管理保护", "保障工程安全运行和功能效益发挥", ["保护人民生命财产安全"], (some "根据《中华人民共和国水法》等法律、行政法规"), (some "结合本省实际")⟩
theorem rule_a3309b8c371f_1 (e : Evidence) :
    review check_a3309b8c371f_1 e = .allSupported ↔ aligned check_a3309b8c371f_1 e :=
  allSupported_iff check_a3309b8c371f_1 e
example : tests check_a3309b8c371f_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《甘肃省水路交通管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817cea682c017cf939b7a62abb
原文节选
第一条（节选）　为了规范水路交通管理活动，保障水路交通安全、畅通，促进水路交通运输高质量发展，根据《中华人民共和国航道法》《中华人民共和国港口法》和国务院《国内水路运输管理条例》《中华人民共和国内河交通安全管理条例》等法律、行政法规，结合本省实际，制定本条例。
并列立法目的与制定依据
-/
def check_644bd831af48_1 : Rule :=
  ⟨"规范水路交通管理活动", "保障水路交通安全、畅通", ["促进水路交通运输高质量发展"], (some "根据《中华人民共和国航道法》《中华人民共和国港口法》和国务院《国内水路运输管理条例》《中华人民共和国内河交通安全管理条例》等法律、行政法规"), (some "结合本省实际")⟩
theorem rule_644bd831af48_1 (e : Evidence) :
    review check_644bd831af48_1 e = .allSupported ↔ aligned check_644bd831af48_1 e :=
  allSupported_iff check_644bd831af48_1 e
example : tests check_644bd831af48_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《甘肃省法律援助条例》
https://flk.npc.gov.cn/detail?id=ff8081818793dad60187a190a2c6140b
原文节选
第一条（节选）　为了规范和促进法律援助工作，保障公民和有关当事人的合法权益，保障法律正确实施，维护社会公平正义，根据《中华人民共和国法律援助法》等法律、行政法规，结合本省实际，制定本条例。
并列立法目的与制定依据
-/
def check_a6b504e9dcdb_1 : Rule :=
  ⟨"规范和促进法律援助工作", "保障公民和有关当事人的合法权益", ["保障法律正确实施", "维护社会公平正义"], (some "根据《中华人民共和国法律援助法》等法律、行政法规"), (some "结合本省实际")⟩
theorem rule_a6b504e9dcdb_1 (e : Evidence) :
    review check_a6b504e9dcdb_1 e = .allSupported ↔ aligned check_a6b504e9dcdb_1 e :=
  allSupported_iff check_a6b504e9dcdb_1 e
example : tests check_a6b504e9dcdb_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《甘肃省法治宣传教育若干规定》
https://flk.npc.gov.cn/detail?id=ff808181a144173201a161ed2da92e2b
原文节选
第一条（节选）　为了加强和改进法治宣传教育，提升全民法治素养和社会治理法治化水平，根据《中华人民共和国法治宣传教育法》等法律、行政法规，结合本省实际，制定本规定。
并列立法目的与制定依据
-/
def check_6c35e2814077_1 : Rule :=
  ⟨"加强和改进法治宣传教育", "提升全民法治素养和社会治理法治化水平", [], (some "根据《中华人民共和国法治宣传教育法》等法律、行政法规"), (some "结合本省实际")⟩
theorem rule_6c35e2814077_1 (e : Evidence) :
    review check_6c35e2814077_1 e = .allSupported ↔ aligned check_6c35e2814077_1 e :=
  allSupported_iff check_6c35e2814077_1 e
example : tests check_6c35e2814077_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《甘肃省消费者权益保护条例》
https://flk.npc.gov.cn/detail?id=ff80818181a9352f0181b24ba4577755
原文节选
第一条（节选）　为了保护消费者的合法权益，维护社会经济秩序，促进社会主义市场经济健康发展，根据《中华人民共和国消费者权益保护法》等法律、行政法规的规定，结合本省实际，制定本条例。
并列立法目的与制定依据
-/
def check_f0d85173c229_1 : Rule :=
  ⟨"保护消费者的合法权益", "维护社会经济秩序", ["促进社会主义市场经济健康发展"], (some "根据《中华人民共和国消费者权益保护法》等法律、行政法规的规定"), (some "结合本省实际")⟩
theorem rule_f0d85173c229_1 (e : Evidence) :
    review check_f0d85173c229_1 e = .allSupported ↔ aligned check_f0d85173c229_1 e :=
  allSupported_iff check_f0d85173c229_1 e
example : tests check_f0d85173c229_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《甘肃省消防条例》
https://flk.npc.gov.cn/detail?id=ff8081817c26c71c017c345a5ea730f7
原文节选
第一条（节选）　为了预防火灾和减少火灾危害，加强应急救援工作，保护人身、财产安全，维护公共安全，根据《中华人民共和国消防法》和有关法律、行政法规，结合本省实际，制定本条例。
并列立法目的与制定依据
-/
def check_94c68ecf1065_1 : Rule :=
  ⟨"预防火灾和减少火灾危害", "加强应急救援工作", ["保护人身、财产安全", "维护公共安全"], (some "根据《中华人民共和国消防法》和有关法律、行政法规"), (some "结合本省实际")⟩
theorem rule_94c68ecf1065_1 (e : Evidence) :
    review check_94c68ecf1065_1 e = .allSupported ↔ aligned check_94c68ecf1065_1 e :=
  allSupported_iff check_94c68ecf1065_1 e
example : tests check_94c68ecf1065_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《甘肃省燃气管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818e750883018f0dcaa6876203
原文节选
第一条（节选）　为了加强燃气管理，保障燃气供应，规范燃气经营服务和燃气使用，保障人民群众生命财产安全和公共安全，维护燃气经营者和燃气用户的合法权益，根据《中华人民共和国安全生产法》和国务院《城镇燃气管理条例》等法律、行政法规，结合本省实际，制定本条例。
并列立法目的与制定依据
-/
def check_35cd305b4b5f_1 : Rule :=
  ⟨"加强燃气管理", "保障燃气供应", ["规范燃气经营服务和燃气使用", "保障人民群众生命财产安全和公共安全", "维护燃气经营者和燃气用户的合法权益"], (some "根据《中华人民共和国安全生产法》和国务院《城镇燃气管理条例》等法律、行政法规"), (some "结合本省实际")⟩
theorem rule_35cd305b4b5f_1 (e : Evidence) :
    review check_35cd305b4b5f_1 e = .allSupported ↔ aligned check_35cd305b4b5f_1 e :=
  allSupported_iff check_35cd305b4b5f_1 e
example : tests check_35cd305b4b5f_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《甘肃省甘味农产品品牌培育管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760192b73a910e298f
原文节选
第一条（节选）　为了加强甘味农产品品牌培育管理，支持甘味农产品品牌建设，促进现代农业高质量发展，推动乡村产业振兴和富民增收，根据有关法律、行政法规，结合本省实际，制定本条例。
并列立法目的与制定依据
-/
def check_8507c6f5107d_1 : Rule :=
  ⟨"加强甘味农产品品牌培育管理", "支持甘味农产品品牌建设", ["促进现代农业高质量发展", "推动乡村产业振兴和富民增收"], (some "根据有关法律、行政法规"), (some "结合本省实际")⟩
theorem rule_8507c6f5107d_1 (e : Evidence) :
    review check_8507c6f5107d_1 e = .allSupported ↔ aligned check_8507c6f5107d_1 e :=
  allSupported_iff check_8507c6f5107d_1 e
example : tests check_8507c6f5107d_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《甘肃省电网建设与保护条例》
https://flk.npc.gov.cn/detail?id=ff8081818793dad60187a19cb7dd1465
原文节选
第一条（节选）　为了促进和保障电网建设，保护电网安全，维护社会公共利益，根据《中华人民共和国电力法》、国务院《电力设施保护条例》等法律、行政法规，结合本省实际，制定本条例。
并列立法目的与制定依据
-/
def check_24a561237054_1 : Rule :=
  ⟨"促进和保障电网建设", "保护电网安全", ["维护社会公共利益"], (some "根据《中华人民共和国电力法》、国务院《电力设施保护条例》等法律、行政法规"), (some "结合本省实际")⟩
theorem rule_24a561237054_1 (e : Evidence) :
    review check_24a561237054_1 e = .allSupported ↔ aligned check_24a561237054_1 e :=
  allSupported_iff check_24a561237054_1 e
example : tests check_24a561237054_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《甘肃省矛盾纠纷多元预防化解条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440bbc01a161e0cb840df3
原文节选
第一条（节选）　为了规范和加强矛盾纠纷多元预防化解工作，保障人民群众合法权益，提升社会治理效能，维护社会和谐稳定，建设更高水平的平安甘肃，根据有关法律、行政法规，结合本省实际，制定本条例。
并列立法目的与制定依据
-/
def check_0a64da2d4846_1 : Rule :=
  ⟨"规范和加强矛盾纠纷多元预防化解工作", "保障人民群众合法权益", ["提升社会治理效能", "维护社会和谐稳定", "建设更高水平的平安甘肃"], (some "根据有关法律、行政法规"), (some "结合本省实际")⟩
theorem rule_0a64da2d4846_1 (e : Evidence) :
    review check_0a64da2d4846_1 e = .allSupported ↔ aligned check_0a64da2d4846_1 e :=
  allSupported_iff check_0a64da2d4846_1 e
example : tests check_0a64da2d4846_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《甘肃省知识产权促进和保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a03d8388314904
原文节选
第一条（节选）　为了促进知识产权创造与运用，加强知识产权保护，激发社会创新活力，培育和发展新质生产力，促进经济社会高质量发展，根据有关法律、行政法规，结合本省实际，制定本条例。
并列立法目的与制定依据
-/
def check_564b468649c5_1 : Rule :=
  ⟨"促进知识产权创造与运用", "加强知识产权保护", ["激发社会创新活力", "培育和发展新质生产力", "促进经济社会高质量发展"], (some "根据有关法律、行政法规"), (some "结合本省实际")⟩
theorem rule_564b468649c5_1 (e : Evidence) :
    review check_564b468649c5_1 e = .allSupported ↔ aligned check_564b468649c5_1 e :=
  allSupported_iff check_564b468649c5_1 e
example : tests check_564b468649c5_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《甘肃省石羊河流域水资源管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a04205bde309c1
原文节选
第一条（节选）　为了加强石羊河流域水资源统一管理，推进流域水资源节约集约利用，推动高质量发展，根据《中华人民共和国水法》等法律、行政法规，结合石羊河流域实际，制定本条例。
并列立法目的与制定依据
-/
def check_ae6cbba6408a_1 : Rule :=
  ⟨"加强石羊河流域水资源统一管理", "推进流域水资源节约集约利用", ["推动高质量发展"], (some "根据《中华人民共和国水法》等法律、行政法规"), (some "结合石羊河流域实际")⟩
theorem rule_ae6cbba6408a_1 (e : Evidence) :
    review check_ae6cbba6408a_1 e = .allSupported ↔ aligned check_ae6cbba6408a_1 e :=
  allSupported_iff check_ae6cbba6408a_1 e
example : tests check_ae6cbba6408a_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《甘肃省社会救助条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127ff08194040
原文节选
第一条（节选）　为了加强社会救助，保障公民的基本生活，促进社会公平，维护社会和谐稳定，根据国务院《社会救助暂行办法》和有关法律法规，结合本省实际，制定本条例。
并列立法目的与制定依据
-/
def check_341d47226214_1 : Rule :=
  ⟨"加强社会救助", "保障公民的基本生活", ["促进社会公平", "维护社会和谐稳定"], (some "根据国务院《社会救助暂行办法》和有关法律法规"), (some "结合本省实际")⟩
theorem rule_341d47226214_1 (e : Evidence) :
    review check_341d47226214_1 e = .allSupported ↔ aligned check_341d47226214_1 e :=
  allSupported_iff check_341d47226214_1 e
example : tests check_341d47226214_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《甘肃省科学技术协会条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128615382206f
原文节选
第一条（节选）　为促进科技进步，发挥科技工作者在实施科教兴省战略和可持续发展战略中的重要作用，保障各级科学技术协会（以下简称科协）依法开展活动，根据《中华人民共和国宪法》、《中华人民共和国科学技术进步法》和有关法律、法规，结合本省实际，制定本条例。
并列立法目的与制定依据
-/
def check_084502eb7457_1 : Rule :=
  ⟨"促进科技进步", "发挥科技工作者在实施科教兴省战略和可持续发展战略中的重要作用", ["保障各级科学技术协会（以下简称科协）依法开展活动"], (some "根据《中华人民共和国宪法》、《中华人民共和国科学技术进步法》和有关法律、法规"), (some "结合本省实际")⟩
theorem rule_084502eb7457_1 (e : Evidence) :
    review check_084502eb7457_1 e = .allSupported ↔ aligned check_084502eb7457_1 e :=
  allSupported_iff check_084502eb7457_1 e
example : tests check_084502eb7457_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《甘肃省科学技术普及条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128101a7c507a
原文节选
第一条（节选）　为实施科教兴省战略和可持续发展战略，加强科学技术普及工作，提高公民的科学文化素质，增强自主创新能力，推动经济发展和社会进步，根据《中华人民共和国科学技术普及法》等有关法律、法规，结合本省实际，制定本条例。
并列立法目的与制定依据
-/
def check_2745e50a0608_1 : Rule :=
  ⟨"实施科教兴省战略和可持续发展战略", "加强科学技术普及工作", ["提高公民的科学文化素质", "增强自主创新能力", "推动经济发展和社会进步"], (some "根据《中华人民共和国科学技术普及法》等有关法律、法规"), (some "结合本省实际")⟩
theorem rule_2745e50a0608_1 (e : Evidence) :
    review check_2745e50a0608_1 e = .allSupported ↔ aligned check_2745e50a0608_1 e :=
  allSupported_iff check_2745e50a0608_1 e
example : tests check_2745e50a0608_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《甘肃省红十字会条例》
https://flk.npc.gov.cn/detail?id=ff8081817af6e6cd017b0463e6010863
原文节选
第一条（节选）　为了保护人的生命和健康，维护人的尊严，培育和践行社会主义核心价值观，弘扬人道主义精神，促进社会文明进步，保障和规范红十字会依法履行职责，根据《中华人民共和国红十字会法》等法律、行政法规，结合本省实际，制定本条例。
并列立法目的与制定依据
-/
def check_1fd4b000f950_1 : Rule :=
  ⟨"保护人的生命和健康", "维护人的尊严", ["培育和践行社会主义核心价值观", "弘扬人道主义精神", "促进社会文明进步", "保障和规范红十字会依法履行职责"], (some "根据《中华人民共和国红十字会法》等法律、行政法规"), (some "结合本省实际")⟩
theorem rule_1fd4b000f950_1 (e : Evidence) :
    review check_1fd4b000f950_1 e = .allSupported ↔ aligned check_1fd4b000f950_1 e :=
  allSupported_iff check_1fd4b000f950_1 e
example : tests check_1fd4b000f950_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《甘肃省老年人权益保障条例》
https://flk.npc.gov.cn/detail?id=ff80818182cee92a0182d3ba07ca0dd0
原文节选
第一条（节选）　为了保障老年人合法权益，促进老龄事业发展，贯彻落实积极应对人口老龄化国家战略，弘扬中华民族敬老、养老、助老的美德，根据《中华人民共和国老年人权益保障法》等法律、行政法规，结合本省实际，制定本条例。
并列立法目的与制定依据
-/
def check_7f384622ee36_1 : Rule :=
  ⟨"保障老年人合法权益", "促进老龄事业发展", ["贯彻落实积极应对人口老龄化国家战略", "弘扬中华民族敬老、养老、助老的美德"], (some "根据《中华人民共和国老年人权益保障法》等法律、行政法规"), (some "结合本省实际")⟩
theorem rule_7f384622ee36_1 (e : Evidence) :
    review check_7f384622ee36_1 e = .allSupported ↔ aligned check_7f384622ee36_1 e :=
  allSupported_iff check_7f384622ee36_1 e
example : tests check_7f384622ee36_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《甘肃省职工代表大会条例》
https://flk.npc.gov.cn/detail?id=ff808181844230ec0184645801a17ae0
原文节选
第一条（节选）　为了保障职工的民主权利，构建和谐稳定的劳动关系，促进企业、事业单位、社会组织发展，根据《中华人民共和国劳动法》《中华人民共和国工会法》《中华人民共和国公司法》等法律、行政法规，结合本省实际，制定本条例。
并列立法目的与制定依据
-/
def check_90463e8bf2b2_1 : Rule :=
  ⟨"保障职工的民主权利", "构建和谐稳定的劳动关系", ["促进企业、事业单位、社会组织发展"], (some "根据《中华人民共和国劳动法》《中华人民共和国工会法》《中华人民共和国公司法》等法律、行政法规"), (some "结合本省实际")⟩
theorem rule_90463e8bf2b2_1 (e : Evidence) :
    review check_90463e8bf2b2_1 e = .allSupported ↔ aligned check_90463e8bf2b2_1 e :=
  allSupported_iff check_90463e8bf2b2_1 e
example : tests check_90463e8bf2b2_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《甘肃省自然保护区条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb68882273016898a5707d027a
原文节选
第一条（节选）　为了保护生态环境和自然资源，加强自然保护区建设和管理，根据《中华人民共和国环境保护法》《中华人民共和国自然保护区条例》等有关法律、行政法规，结合本省实际，制定本条例。
并列立法目的与制定依据
-/
def check_a20a495ffee9_1 : Rule :=
  ⟨"保护生态环境和自然资源", "加强自然保护区建设和管理", [], (some "根据《中华人民共和国环境保护法》《中华人民共和国自然保护区条例》等有关法律、行政法规"), (some "结合本省实际")⟩
theorem rule_a20a495ffee9_1 (e : Evidence) :
    review check_a20a495ffee9_1 e = .allSupported ↔ aligned check_a20a495ffee9_1 e :=
  allSupported_iff check_a20a495ffee9_1 e
example : tests check_a20a495ffee9_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《甘肃省节约用水条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72aa4019a10ddf9473188
原文节选
第一条（节选）　为了促进全社会节约用水，提升全民节约用水文明素养，增强水资源保护意识，保障水安全，推进生态文明建设，推动高质量发展，根据《中华人民共和国水法》和国务院《节约用水条例》等法律、行政法规，结合本省实际，制定本条例。
并列立法目的与制定依据
-/
def check_6a8723e49c97_1 : Rule :=
  ⟨"促进全社会节约用水", "提升全民节约用水文明素养", ["增强水资源保护意识", "保障水安全", "推进生态文明建设", "推动高质量发展"], (some "根据《中华人民共和国水法》和国务院《节约用水条例》等法律、行政法规"), (some "结合本省实际")⟩
theorem rule_6a8723e49c97_1 (e : Evidence) :
    review check_6a8723e49c97_1 e = .allSupported ↔ aligned check_6a8723e49c97_1 e :=
  allSupported_iff check_6a8723e49c97_1 e
example : tests check_6a8723e49c97_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《甘肃省节约能源条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612804c7104668
原文节选
第一条（节选）　为了推进全社会节约能源，提高能源利用效率，保护和改善环境，促进经济社会全面协调可持续发展，根据《中华人民共和国节约能源法》和有关法律、行政法规，结合本省实际，制定本条例。
并列立法目的与制定依据
-/
def check_458f84237c09_1 : Rule :=
  ⟨"推进全社会节约能源", "提高能源利用效率", ["保护和改善环境", "促进经济社会全面协调可持续发展"], (some "根据《中华人民共和国节约能源法》和有关法律、行政法规"), (some "结合本省实际")⟩
theorem rule_458f84237c09_1 (e : Evidence) :
    review check_458f84237c09_1 e = .allSupported ↔ aligned check_458f84237c09_1 e :=
  allSupported_iff check_458f84237c09_1 e
example : tests check_458f84237c09_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《甘肃省草原条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a0420b8e6b4f91
原文节选
第一条（节选）　为了保护、建设和合理利用草原，发展现代畜牧业，促进草原生态系统良性循环和可持续发展，根据《中华人民共和国草原法》和有关法律、行政法规，结合本省实际，制定本条例。
并列立法目的与制定依据
-/
def check_5b8b8f54d7cc_1 : Rule :=
  ⟨"保护、建设和合理利用草原", "发展现代畜牧业", ["促进草原生态系统良性循环和可持续发展"], (some "根据《中华人民共和国草原法》和有关法律、行政法规"), (some "结合本省实际")⟩
theorem rule_5b8b8f54d7cc_1 (e : Evidence) :
    review check_5b8b8f54d7cc_1 e = .allSupported ↔ aligned check_5b8b8f54d7cc_1 e :=
  allSupported_iff check_5b8b8f54d7cc_1 e
example : tests check_5b8b8f54d7cc_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《甘肃省辐射污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a041fd03f74f1d
原文节选
第一条（节选）　为了防治辐射污染，保障公众和从业人员的安全与健康，保护生态环境，根据《中华人民共和国生态环境法典》、《中华人民共和国核安全法》等法律、行政法规，结合本省实际，制定本条例。
并列立法目的与制定依据
-/
def check_45366ff3a45e_1 : Rule :=
  ⟨"防治辐射污染", "保障公众和从业人员的安全与健康", ["保护生态环境"], (some "根据《中华人民共和国生态环境法典》、《中华人民共和国核安全法》等法律、行政法规"), (some "结合本省实际")⟩
theorem rule_45366ff3a45e_1 (e : Evidence) :
    review check_45366ff3a45e_1 e = .allSupported ↔ aligned check_45366ff3a45e_1 e :=
  allSupported_iff check_45366ff3a45e_1 e
example : tests check_45366ff3a45e_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《甘肃省边境管理条例》
https://flk.npc.gov.cn/detail?id=ff808181844232f7018533d673167da3
原文节选
第一条（节选）　为了加强边境管理，维护国家主权和边境的安全稳定，促进边境地区经济社会发展，根据《中华人民共和国陆地国界法》等法律、行政法规，结合本省实际，制定本条例。
并列立法目的与制定依据
-/
def check_1ee18854a5aa_1 : Rule :=
  ⟨"加强边境管理", "维护国家主权和边境的安全稳定", ["促进边境地区经济社会发展"], (some "根据《中华人民共和国陆地国界法》等法律、行政法规"), (some "结合本省实际")⟩
theorem rule_1ee18854a5aa_1 (e : Evidence) :
    review check_1ee18854a5aa_1 e = .allSupported ↔ aligned check_1ee18854a5aa_1 e :=
  allSupported_iff check_1ee18854a5aa_1 e
example : tests check_1ee18854a5aa_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《甘肃省道路交通安全条例》
https://flk.npc.gov.cn/detail?id=ff8080817208270701726dbe6e982fab
原文节选
第一条（节选）　为了维护道路交通秩序，预防和减少交通事故，保护人身安全，保护公民、法人和其他组织的财产安全及其他合法权益，提高通行效率，根据《中华人民共和国道路交通安全法》和《中华人民共和国道路交通安全法实施条例》等法律、行政法规，结合本省实际，制定本条例。
并列立法目的与制定依据
-/
def check_00d78b626194_1 : Rule :=
  ⟨"维护道路交通秩序", "预防和减少交通事故", ["保护人身安全", "保护公民、法人和其他组织的财产安全及其他合法权益", "提高通行效率"], (some "根据《中华人民共和国道路交通安全法》和《中华人民共和国道路交通安全法实施条例》等法律、行政法规"), (some "结合本省实际")⟩
theorem rule_00d78b626194_1 (e : Evidence) :
    review check_00d78b626194_1 e = .allSupported ↔ aligned check_00d78b626194_1 e :=
  allSupported_iff check_00d78b626194_1 e
example : tests check_00d78b626194_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《甘肃省道路运输条例》
https://flk.npc.gov.cn/detail?id=ff808181809e38220180a68655fe1570
原文节选
第一条（节选）　为了维护道路运输市场秩序，保障道路运输安全，保护道路运输各方当事人的合法权益，促进道路运输业健康发展，根据《中华人民共和国道路运输条例》等法律、行政法规，结合本省实际，制定本条例。
并列立法目的与制定依据
-/
def check_1e792596ecdc_1 : Rule :=
  ⟨"维护道路运输市场秩序", "保障道路运输安全", ["保护道路运输各方当事人的合法权益", "促进道路运输业健康发展"], (some "根据《中华人民共和国道路运输条例》等法律、行政法规"), (some "结合本省实际")⟩
theorem rule_1e792596ecdc_1 (e : Evidence) :
    review check_1e792596ecdc_1 e = .allSupported ↔ aligned check_1e792596ecdc_1 e :=
  allSupported_iff check_1e792596ecdc_1 e
example : tests check_1e792596ecdc_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《甘肃省邮政条例》
https://flk.npc.gov.cn/detail?id=ff808181842c261c01853c98aa3945bf
原文节选
第一条（节选）　为了保障邮政普遍服务，加强对邮政市场的监督管理，维护邮政通信与信息安全、寄递安全，保护通信自由和通信秘密，保护用户合法权益，促进邮政业健康发展，适应经济社会发展和人民生活需要，根据《中华人民共和国邮政法》等法律、行政法规，结合本省实际，制定本条例。
并列立法目的与制定依据
-/
def check_8bdce6e75612_1 : Rule :=
  ⟨"保障邮政普遍服务", "加强对邮政市场的监督管理", ["维护邮政通信与信息安全、寄递安全", "保护通信自由和通信秘密", "保护用户合法权益", "促进邮政业健康发展", "适应经济社会发展和人民生活需要"], (some "根据《中华人民共和国邮政法》等法律、行政法规"), (some "结合本省实际")⟩
theorem rule_8bdce6e75612_1 (e : Evidence) :
    review check_8bdce6e75612_1 e = .allSupported ↔ aligned check_8bdce6e75612_1 e :=
  allSupported_iff check_8bdce6e75612_1 e
example : tests check_8bdce6e75612_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《甘肃省陇剧保护传承条例》
https://flk.npc.gov.cn/detail?id=ff8081819150458d01917ccea9f77378
原文节选
第一条（节选）　为了保护传承陇剧，继承和弘扬中华优秀传统文化，促进陇剧创新发展，根据《中华人民共和国非物质文化遗产法》《中华人民共和国公共文化服务保障法》等法律、行政法规，结合本省实际，制定本条例。
并列立法目的与制定依据
-/
def check_41afca0ff24d_1 : Rule :=
  ⟨"保护传承陇剧", "继承和弘扬中华优秀传统文化", ["促进陇剧创新发展"], (some "根据《中华人民共和国非物质文化遗产法》《中华人民共和国公共文化服务保障法》等法律、行政法规"), (some "结合本省实际")⟩
theorem rule_41afca0ff24d_1 (e : Evidence) :
    review check_41afca0ff24d_1 e = .allSupported ↔ aligned check_41afca0ff24d_1 e :=
  allSupported_iff check_41afca0ff24d_1 e
example : tests check_41afca0ff24d_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《甘肃省集体合同条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128121bc952a7
原文节选
第一条（节选）　为了促进和保障集体合同制度的实施，明确集体合同双方当事人的权利义务，维护劳动者和用人单位的合法权益，构建和谐稳定的劳动关系，根据《中华人民共和国劳动法》、《中华人民共和国工会法》、《中华人民共和国劳动合同法》和其他法律、行政法规的有关规定，结合本省实际，制定本条例。
并列立法目的与制定依据
-/
def check_b260650b176f_1 : Rule :=
  ⟨"促进和保障集体合同制度的实施", "明确集体合同双方当事人的权利义务", ["维护劳动者和用人单位的合法权益", "构建和谐稳定的劳动关系"], (some "根据《中华人民共和国劳动法》、《中华人民共和国工会法》、《中华人民共和国劳动合同法》和其他法律、行政法规的有关规定"), (some "结合本省实际")⟩
theorem rule_b260650b176f_1 (e : Evidence) :
    review check_b260650b176f_1 e = .allSupported ↔ aligned check_b260650b176f_1 e :=
  allSupported_iff check_b260650b176f_1 e
example : tests check_b260650b176f_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《甘肃省非物质文化遗产条例》
https://flk.npc.gov.cn/detail?id=ff80818181951e170181a93048016615
原文节选
第一条（节选）　为了继承和弘扬中华民族优秀传统文化，加强非物质文化遗产保护、保存工作，推动华夏文明传承创新，推进文化强省建设，根据《中华人民共和国非物质文化遗产法》等法律、行政法规，结合本省实际，制定本条例。
并列立法目的与制定依据
-/
def check_3ff8b573fae6_1 : Rule :=
  ⟨"继承和弘扬中华民族优秀传统文化", "加强非物质文化遗产保护、保存工作", ["推动华夏文明传承创新", "推进文化强省建设"], (some "根据《中华人民共和国非物质文化遗产法》等法律、行政法规"), (some "结合本省实际")⟩
theorem rule_3ff8b573fae6_1 (e : Evidence) :
    review check_3ff8b573fae6_1 e = .allSupported ↔ aligned check_3ff8b573fae6_1 e :=
  allSupported_iff check_3ff8b573fae6_1 e
example : tests check_3ff8b573fae6_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《甘肃省风景名胜区条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a04210aeba0a51
原文节选
第一条（节选）　为了加强对风景名胜区的管理，有效保护和合理利用风景名胜资源，根据国务院《风景名胜区条例》和有关法律法规，结合本省实际，制定本条例。
并列立法目的与制定依据
-/
def check_32153ea0e1b6_1 : Rule :=
  ⟨"加强对风景名胜区的管理", "有效保护和合理利用风景名胜资源", [], (some "根据国务院《风景名胜区条例》和有关法律法规"), (some "结合本省实际")⟩
theorem rule_32153ea0e1b6_1 (e : Evidence) :
    review check_32153ea0e1b6_1 e = .allSupported ↔ aligned check_32153ea0e1b6_1 e :=
  allSupported_iff check_32153ea0e1b6_1 e
example : tests check_32153ea0e1b6_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《甘肃省高标准农田建设管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a04209ad9a0a04
原文节选
第一条（节选）　为了加强高标准农田规划、建设、管护工作，提升高标准农田建设质量和管理水平，提高粮食综合生产能力，保障粮食稳定安全供给，根据《中华人民共和国农业法》《中华人民共和国粮食安全保障法》《中华人民共和国土地管理法》和国务院《基本农田保护条例》等法律、行政法规，结合本省实际，制定本条例。
并列立法目的与制定依据
-/
def check_49d6357abb60_1 : Rule :=
  ⟨"加强高标准农田规划、建设、管护工作", "提升高标准农田建设质量和管理水平", ["提高粮食综合生产能力", "保障粮食稳定安全供给"], (some "根据《中华人民共和国农业法》《中华人民共和国粮食安全保障法》《中华人民共和国土地管理法》和国务院《基本农田保护条例》等法律、行政法规"), (some "结合本省实际")⟩
theorem rule_49d6357abb60_1 (e : Evidence) :
    review check_49d6357abb60_1 e = .allSupported ↔ aligned check_49d6357abb60_1 e :=
  allSupported_iff check_49d6357abb60_1 e
example : tests check_49d6357abb60_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《甘肃省麦积山风景名胜区条例》
https://flk.npc.gov.cn/detail?id=2c90e5b965c6ae130166bd86f7000960
原文节选
第一条（节选）　为了加强麦积山风景名胜区的管理，有效保护和合理利用风景名胜资源，根据《中华人民共和国环境保护法》《中华人民共和国森林法》《中华人民共和国文物保护法》和国务院《风景名胜区条例》等有关法律、行政法规，结合麦积山风景名胜区实际，制定本条例。
并列立法目的与制定依据
-/
def check_d24f97614274_1 : Rule :=
  ⟨"加强麦积山风景名胜区的管理", "有效保护和合理利用风景名胜资源", [], (some "根据《中华人民共和国环境保护法》《中华人民共和国森林法》《中华人民共和国文物保护法》和国务院《风景名胜区条例》等有关法律、行政法规"), (some "结合麦积山风景名胜区实际")⟩
theorem rule_d24f97614274_1 (e : Evidence) :
    review check_d24f97614274_1 e = .allSupported ↔ aligned check_d24f97614274_1 e :=
  allSupported_iff check_d24f97614274_1 e
example : tests check_d24f97614274_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

end LocalLaw.Supplement

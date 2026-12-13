import LocalLaw.StatedAims

/- 第一条的立法目的按并列短语分项建模，不给目的排序或赋权。
制定依据和地方实际另列为背景。给定同一方案对各目的的影响，区分支持、冲突和证据不足。
这只是目的对照，不由此认定具体义务、效力或方案合法性。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.StatedAims

/- 《江西省三清山风景名胜区管理条例》
https://flk.npc.gov.cn/detail?id=ff80818191d60d410191d9d6426c0b33
原文节选
第一条（节选）　为了加强三清山风景名胜区的保护和管理，合理利用风景名胜资源，根据有关法律、行政法规的规定，结合三清山风景名胜区实际，制定本条例。
并列立法目的与制定依据
-/
def check_ecad950d4b36_1 : Rule :=
  ⟨"加强三清山风景名胜区的保护和管理", "合理利用风景名胜资源", [], (some "根据有关法律、行政法规的规定"), (some "结合三清山风景名胜区实际")⟩
theorem rule_ecad950d4b36_1 (e : Evidence) :
    review check_ecad950d4b36_1 e = .allSupported ↔ aligned check_ecad950d4b36_1 e :=
  allSupported_iff check_ecad950d4b36_1 e
example : tests check_ecad950d4b36_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《江西省专利促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697220019bc4de32681496
原文节选
第一条（节选）　为了鼓励发明创造，促进专利运用，保护专利权人的合法权益，推进创新型江西建设，根据《中华人民共和国专利法》及其他有关法律、行政法规的规定，结合本省实际，制定本条例。
并列立法目的与制定依据
-/
def check_a0df11f840b3_1 : Rule :=
  ⟨"鼓励发明创造", "促进专利运用", ["保护专利权人的合法权益", "推进创新型江西建设"], (some "根据《中华人民共和国专利法》及其他有关法律、行政法规的规定"), (some "结合本省实际")⟩
theorem rule_a0df11f840b3_1 (e : Evidence) :
    review check_a0df11f840b3_1 e = .allSupported ↔ aligned check_a0df11f840b3_1 e :=
  allSupported_iff check_a0df11f840b3_1 e
example : tests check_a0df11f840b3_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《江西省义务教育条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128127ccf530c
原文节选
第一条（节选）　为了保障适龄儿童、少年接受义务教育的权利，保证义务教育的实施，提高公民素质，根据《中华人民共和国义务教育法》等有关法律、行政法规的规定，结合本省实际，制定本条例。
并列立法目的与制定依据
-/
def check_2df52d3c7884_1 : Rule :=
  ⟨"保障适龄儿童、少年接受义务教育的权利", "保证义务教育的实施", ["提高公民素质"], (some "根据《中华人民共和国义务教育法》等有关法律、行政法规的规定"), (some "结合本省实际")⟩
theorem rule_2df52d3c7884_1 (e : Evidence) :
    review check_2df52d3c7884_1 e = .allSupported ↔ aligned check_2df52d3c7884_1 e :=
  allSupported_iff check_2df52d3c7884_1 e
example : tests check_2df52d3c7884_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《江西省井冈山风景名胜区管理条例》
https://flk.npc.gov.cn/detail?id=ff80818191d616940191d9d4763d0b1d
原文节选
第一条（节选）　为了加强井冈山风景名胜区的管理，有效保护和合理利用风景名胜资源，根据国务院《风景名胜区条例》和其他有关法律、行政法规的规定，结合井冈山风景名胜区实际，制定本条例。
并列立法目的与制定依据
-/
def check_764ab554921e_1 : Rule :=
  ⟨"加强井冈山风景名胜区的管理", "有效保护和合理利用风景名胜资源", [], (some "根据国务院《风景名胜区条例》和其他有关法律、行政法规的规定"), (some "结合井冈山风景名胜区实际")⟩
theorem rule_764ab554921e_1 (e : Evidence) :
    review check_764ab554921e_1 e = .allSupported ↔ aligned check_764ab554921e_1 e :=
  allSupported_iff check_764ab554921e_1 e
example : tests check_764ab554921e_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《江西省交通建设工程质量与安全生产监督管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818bd2739d018bdc0d50ba33d6
原文节选
第一条（节选）　为了加强交通建设工程质量与安全生产的监督管理，保护公民生命和财产安全，根据《中华人民共和国公路法》《中华人民共和国安全生产法》和国务院《建设工程质量管理条例》等有关法律、行政法规的规定，结合本省实际，制定本条例。
并列立法目的与制定依据
-/
def check_27bf1934bd0d_1 : Rule :=
  ⟨"加强交通建设工程质量与安全生产的监督管理", "保护公民生命和财产安全", [], (some "根据《中华人民共和国公路法》《中华人民共和国安全生产法》和国务院《建设工程质量管理条例》等有关法律、行政法规的规定"), (some "结合本省实际")⟩
theorem rule_27bf1934bd0d_1 (e : Evidence) :
    review check_27bf1934bd0d_1 e = .allSupported ↔ aligned check_27bf1934bd0d_1 e :=
  allSupported_iff check_27bf1934bd0d_1 e
example : tests check_27bf1934bd0d_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《江西省产品质量监督管理条例》
https://flk.npc.gov.cn/detail?id=ff80818191d60d410191d9950edf0872
原文节选
第一条（节选）　为了加强对产品质量的监督管理，明确产品质量责任，保护用户、消费者的合法权益，维护社会经济秩序，根据《中华人民共和国产品质量法》（以下简称《产品质量法》）和其他有关法律、法规的规定，结合本省实际，制定本条例。
并列立法目的与制定依据
-/
def check_4fa737f7272e_1 : Rule :=
  ⟨"加强对产品质量的监督管理", "明确产品质量责任", ["保护用户、消费者的合法权益", "维护社会经济秩序"], (some "根据《中华人民共和国产品质量法》（以下简称《产品质量法》）和其他有关法律、法规的规定"), (some "结合本省实际")⟩
theorem rule_4fa737f7272e_1 (e : Evidence) :
    review check_4fa737f7272e_1 e = .allSupported ↔ aligned check_4fa737f7272e_1 e :=
  allSupported_iff check_4fa737f7272e_1 e
example : tests check_4fa737f7272e_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《江西省人力资源市场条例》
https://flk.npc.gov.cn/detail?id=ff808181864a5d9101864a6709ac0025
原文节选
第一条（节选）　为了规范人力资源市场活动，培育和完善人力资源市场，促进人力资源合理流动和优化配置，促进就业创业，推动经济社会高质量跨越式发展，根据《中华人民共和国就业促进法》《人力资源市场暂行条例》等有关法律、行政法规，结合本省实际，制定本条例。
并列立法目的与制定依据
-/
def check_c2c209d22cd7_1 : Rule :=
  ⟨"规范人力资源市场活动", "培育和完善人力资源市场", ["促进人力资源合理流动和优化配置", "促进就业创业", "推动经济社会高质量跨越式发展"], (some "根据《中华人民共和国就业促进法》《人力资源市场暂行条例》等有关法律、行政法规"), (some "结合本省实际")⟩
theorem rule_c2c209d22cd7_1 (e : Evidence) :
    review check_c2c209d22cd7_1 e = .allSupported ↔ aligned check_c2c209d22cd7_1 e :=
  allSupported_iff check_c2c209d22cd7_1 e
example : tests check_c2c209d22cd7_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《江西省人民代表大会常务委员会组成人员守则》
https://flk.npc.gov.cn/detail?id=ff80818191d60d4101920aa60c153b76
原文节选
第一条（节选）　为了加强和完善省人民代表大会常务委员会（以下简称常委会）组织制度建设，保证常委会组成人员依法履行职责，根据宪法、法律和法规的有关规定，结合常委会的工作实际，制定本守则。
并列立法目的与制定依据
-/
def check_5ba45952ac7b_1 : Rule :=
  ⟨"加强和完善省人民代表大会常务委员会（以下简称常委会）组织制度建设", "保证常委会组成人员依法履行职责", [], (some "根据宪法、法律和法规的有关规定"), (some "结合常委会的工作实际")⟩
theorem rule_5ba45952ac7b_1 (e : Evidence) :
    review check_5ba45952ac7b_1 e = .allSupported ↔ aligned check_5ba45952ac7b_1 e :=
  allSupported_iff check_5ba45952ac7b_1 e
example : tests check_5ba45952ac7b_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《江西省企业工会工作条例》
https://flk.npc.gov.cn/detail?id=ff8081818364d9f6018369a86bc71072
原文节选
第一条（节选）　为了保障企业工会依法履行职责，维护企业职工合法权益，构建和谐劳动关系，促进企业健康发展，根据《中华人民共和国工会法》《中华人民共和国劳动法》《中华人民共和国劳动合同法》等有关法律、行政法规的规定，结合本省实际，制定本条例。
并列立法目的与制定依据
-/
def check_12f2dd1ceadb_1 : Rule :=
  ⟨"保障企业工会依法履行职责", "维护企业职工合法权益", ["构建和谐劳动关系", "促进企业健康发展"], (some "根据《中华人民共和国工会法》《中华人民共和国劳动法》《中华人民共和国劳动合同法》等有关法律、行政法规的规定"), (some "结合本省实际")⟩
theorem rule_12f2dd1ceadb_1 (e : Evidence) :
    review check_12f2dd1ceadb_1 e = .allSupported ↔ aligned check_12f2dd1ceadb_1 e :=
  allSupported_iff check_12f2dd1ceadb_1 e
example : tests check_12f2dd1ceadb_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《江西省企业权益保护条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760194a554b9811872
原文节选
第一条（节选）　为了保护企业权益，优化企业生产经营环境，促进经济社会发展，根据有关法律、行政法规的规定，结合本省实际，制定本条例。
并列立法目的与制定依据
-/
def check_0b1dfaaef8bd_1 : Rule :=
  ⟨"保护企业权益", "优化企业生产经营环境", ["促进经济社会发展"], (some "根据有关法律、行政法规的规定"), (some "结合本省实际")⟩
theorem rule_0b1dfaaef8bd_1 (e : Evidence) :
    review check_0b1dfaaef8bd_1 e = .allSupported ↔ aligned check_0b1dfaaef8bd_1 e :=
  allSupported_iff check_0b1dfaaef8bd_1 e
example : tests check_0b1dfaaef8bd_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《江西省企业负担监督管理条例》
https://flk.npc.gov.cn/detail?id=ff80818191d6169401920ad7d2c50d10
原文节选
第一条（节选）　为了加强对企业负担的监督管理，维护企业的合法权益，优化企业的生产经营环境，促进经济社会和谐发展，根据有关法律、行政法规的规定，结合本省实际，制定本条例。
并列立法目的与制定依据
-/
def check_9c6fca3bdf23_1 : Rule :=
  ⟨"加强对企业负担的监督管理", "维护企业的合法权益", ["优化企业的生产经营环境", "促进经济社会和谐发展"], (some "根据有关法律、行政法规的规定"), (some "结合本省实际")⟩
theorem rule_9c6fca3bdf23_1 (e : Evidence) :
    review check_9c6fca3bdf23_1 e = .allSupported ↔ aligned check_9c6fca3bdf23_1 e :=
  allSupported_iff check_9c6fca3bdf23_1 e
example : tests check_9c6fca3bdf23_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《江西省优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd40176647cb2026de8
原文节选
第一条（节选）　为了优化营商环境，激发市场主体活力，维护市场主体合法权益，加快建设现代化经济体系，促进高质量跨越式发展，根据国务院《优化营商环境条例》和有关法律、行政法规的规定，结合本省实际，制定本条例。
并列立法目的与制定依据
-/
def check_abfeea60a4d5_1 : Rule :=
  ⟨"优化营商环境", "激发市场主体活力", ["维护市场主体合法权益", "加快建设现代化经济体系", "促进高质量跨越式发展"], (some "根据国务院《优化营商环境条例》和有关法律、行政法规的规定"), (some "结合本省实际")⟩
theorem rule_abfeea60a4d5_1 (e : Evidence) :
    review check_abfeea60a4d5_1 e = .allSupported ↔ aligned check_abfeea60a4d5_1 e :=
  allSupported_iff check_abfeea60a4d5_1 e
example : tests check_abfeea60a4d5_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《江西省传统村落保护条例》
https://flk.npc.gov.cn/detail?id=ff80818191d616940191d9d2a0330b09
原文节选
第一条（节选）　为了保护传统村落，继承优秀历史文化遗产，建设美丽乡村，根据有关法律、法规的规定，结合本省实际，制定本条例。
并列立法目的与制定依据
-/
def check_ec49ceb88006_1 : Rule :=
  ⟨"保护传统村落", "继承优秀历史文化遗产", ["建设美丽乡村"], (some "根据有关法律、法规的规定"), (some "结合本省实际")⟩
theorem rule_ec49ceb88006_1 (e : Evidence) :
    review check_ec49ceb88006_1 e = .allSupported ↔ aligned check_ec49ceb88006_1 e :=
  allSupported_iff check_ec49ceb88006_1 e
example : tests check_ec49ceb88006_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《江西省促进发展新型墙体材料条例》
https://flk.npc.gov.cn/detail?id=ff80818191d62db00191d9959d7e07bd
原文节选
第一条（节选）　为了促进新型墙体材料的发展，保护土地资源和生态环境，节约能源，促进全省经济和社会可持续发展，根据有关法律、行政法规的规定，结合本省实际，制定本条例。
并列立法目的与制定依据
-/
def check_5d2f0703a737_1 : Rule :=
  ⟨"促进新型墙体材料的发展", "保护土地资源和生态环境", ["节约能源", "促进全省经济和社会可持续发展"], (some "根据有关法律、行政法规的规定"), (some "结合本省实际")⟩
theorem rule_5d2f0703a737_1 (e : Evidence) :
    review check_5d2f0703a737_1 e = .allSupported ↔ aligned check_5d2f0703a737_1 e :=
  allSupported_iff check_5d2f0703a737_1 e
example : tests check_5d2f0703a737_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《江西省促进散装水泥和预拌混凝土发展条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697249019bc4bbd3573463
原文节选
第一条（节选）　为了促进散装水泥和预拌混凝土发展，节约资源，保护和改善环境，根据《中华人民共和国清洁生产促进法》等有关法律、行政法规的规定，结合本省实际，制定本条例。
并列立法目的与制定依据
-/
def check_e9342f51833b_1 : Rule :=
  ⟨"促进散装水泥和预拌混凝土发展", "节约资源", ["保护和改善环境"], (some "根据《中华人民共和国清洁生产促进法》等有关法律、行政法规的规定"), (some "结合本省实际")⟩
theorem rule_e9342f51833b_1 (e : Evidence) :
    review check_e9342f51833b_1 e = .allSupported ↔ aligned check_e9342f51833b_1 e :=
  allSupported_iff check_e9342f51833b_1 e
example : tests check_e9342f51833b_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《江西省促进科技成果转化条例》
https://flk.npc.gov.cn/detail?id=ff80818191d62db001920ac73a9f2496
原文节选
第一条（节选）　为了促进科学技术成果转化为现实生产力，规范科技成果转化活动，推动经济建设和社会发展，根据《中华人民共和国促进科技成果转化法》和其他有关法律、法规的规定，结合本省实际，制定本条例。
并列立法目的与制定依据
-/
def check_496b06ea21d0_1 : Rule :=
  ⟨"促进科学技术成果转化为现实生产力", "规范科技成果转化活动", ["推动经济建设和社会发展"], (some "根据《中华人民共和国促进科技成果转化法》和其他有关法律、法规的规定"), (some "结合本省实际")⟩
theorem rule_496b06ea21d0_1 (e : Evidence) :
    review check_496b06ea21d0_1 e = .allSupported ↔ aligned check_496b06ea21d0_1 e :=
  allSupported_iff check_496b06ea21d0_1 e
example : tests check_496b06ea21d0_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《江西省保护公民举报权利条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161286e043f2c49
原文节选
第一条（节选）　为保障公民依法行使举报权利，维护其合法权益，根据宪法和有关法律、法规的规定，结合本省实际，制定本条例。
并列立法目的与制定依据
-/
def check_a748fcf009d4_1 : Rule :=
  ⟨"保障公民依法行使举报权利", "维护其合法权益", [], (some "根据宪法和有关法律、法规的规定"), (some "结合本省实际")⟩
theorem rule_a748fcf009d4_1 (e : Evidence) :
    review check_a748fcf009d4_1 e = .allSupported ↔ aligned check_a748fcf009d4_1 e :=
  allSupported_iff check_a748fcf009d4_1 e
example : tests check_a748fcf009d4_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《江西省公共文化服务保障条例》
https://flk.npc.gov.cn/detail?id=ff8081817b5e8676017b62bfed9b0a4e
原文节选
第一条（节选）　为了加强文化强省和现代公共文化服务体系建设，丰富人民群众精神文化生活，传承中华优秀传统文化、红色文化，弘扬社会主义核心价值观，坚定文化自信，发展中国特色社会主义文化，提高人民群众文明素质，根据《中华人民共和国公共文化服务保障法》等有关法律、行政法规，结合本省实际，制定本条例。
并列立法目的与制定依据
-/
def check_4043d8a9983f_1 : Rule :=
  ⟨"加强文化强省和现代公共文化服务体系建设", "丰富人民群众精神文化生活", ["传承中华优秀传统文化、红色文化", "弘扬社会主义核心价值观", "坚定文化自信", "发展中国特色社会主义文化", "提高人民群众文明素质"], (some "根据《中华人民共和国公共文化服务保障法》等有关法律、行政法规"), (some "结合本省实际")⟩
theorem rule_4043d8a9983f_1 (e : Evidence) :
    review check_4043d8a9983f_1 e = .allSupported ↔ aligned check_4043d8a9983f_1 e :=
  allSupported_iff check_4043d8a9983f_1 e
example : tests check_4043d8a9983f_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《江西省公民义务植树条例》
https://flk.npc.gov.cn/detail?id=ff80818191d616940191d999085c0873
原文节选
第一条（节选）　为增强公民绿化意识，推动公民义务植树活动的开展，保护和改善生态环境，根据国家有关法律、法规，结合本省实际，制定本条例。
并列立法目的与制定依据
-/
def check_2928b3afe208_1 : Rule :=
  ⟨"增强公民绿化意识", "推动公民义务植树活动的开展", ["保护和改善生态环境"], (some "根据国家有关法律、法规"), (some "结合本省实际")⟩
theorem rule_2928b3afe208_1 (e : Evidence) :
    review check_2928b3afe208_1 e = .allSupported ↔ aligned check_2928b3afe208_1 e :=
  allSupported_iff check_2928b3afe208_1 e
example : tests check_2928b3afe208_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《江西省公路条例》
https://flk.npc.gov.cn/detail?id=ff808181927f1276019556d74576451e
原文节选
第一条（节选）　为了加强公路建设和管理，促进公路事业高质量发展，根据《中华人民共和国公路法》等有关法律、行政法规，结合本省实际，制定本条例。
并列立法目的与制定依据
-/
def check_831da815302e_1 : Rule :=
  ⟨"加强公路建设和管理", "促进公路事业高质量发展", [], (some "根据《中华人民共和国公路法》等有关法律、行政法规"), (some "结合本省实际")⟩
theorem rule_831da815302e_1 (e : Evidence) :
    review check_831da815302e_1 e = .allSupported ↔ aligned check_831da815302e_1 e :=
  allSupported_iff check_831da815302e_1 e
example : tests check_831da815302e_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《江西省公路路政管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818bd27b26018bdc0cdb373adb
原文节选
第一条（节选）　为了加强公路路政管理，保障公路完好、安全和畅通，根据《中华人民共和国公路法》（以下简称公路法）等有关法律、行政法规，结合本省实际，制定本条例。
并列立法目的与制定依据
-/
def check_ce5dd1c93fb7_1 : Rule :=
  ⟨"加强公路路政管理", "保障公路完好、安全和畅通", [], (some "根据《中华人民共和国公路法》（以下简称公路法）等有关法律、行政法规"), (some "结合本省实际")⟩
theorem rule_ce5dd1c93fb7_1 (e : Evidence) :
    review check_ce5dd1c93fb7_1 e = .allSupported ↔ aligned check_ce5dd1c93fb7_1 e :=
  allSupported_iff check_ce5dd1c93fb7_1 e
example : tests check_ce5dd1c93fb7_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《江西省农业机械管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818364d9030183776bddf520d2
原文节选
第一条（节选）　为加强农业机械管理，保障农业机械所有者、经营者、使用者的合法权益，加快农业现代化步伐，促进农村经济发展，根据《中华人民共和国农业法》《中华人民共和国农业机械化促进法》《中华人民共和国道路交通安全法》及其他有关法律、行政法规的规定，结合本省实际，制定本条例。
并列立法目的与制定依据
-/
def check_da1a1e9ed21e_1 : Rule :=
  ⟨"加强农业机械管理", "保障农业机械所有者、经营者、使用者的合法权益", ["加快农业现代化步伐", "促进农村经济发展"], (some "根据《中华人民共和国农业法》《中华人民共和国农业机械化促进法》《中华人民共和国道路交通安全法》及其他有关法律、行政法规的规定"), (some "结合本省实际")⟩
theorem rule_da1a1e9ed21e_1 (e : Evidence) :
    review check_da1a1e9ed21e_1 e = .allSupported ↔ aligned check_da1a1e9ed21e_1 e :=
  allSupported_iff check_da1a1e9ed21e_1 e
example : tests check_da1a1e9ed21e_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《江西省农业生态环境保护条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb6200722a01644f0198ed78bc
原文节选
第一条（节选）　为了保护和改善农业生态环境，保障农产品质量安全和公众健康，促进农业可持续发展，推动本省国家生态文明试验区建设，根据《中华人民共和国环境保护法》《中华人民共和国农业法》等有关法律、行政法规的规定，结合本省实际，制定本条例。
并列立法目的与制定依据
-/
def check_9daca2d18a89_1 : Rule :=
  ⟨"保护和改善农业生态环境", "保障农产品质量安全和公众健康", ["促进农业可持续发展", "推动本省国家生态文明试验区建设"], (some "根据《中华人民共和国环境保护法》《中华人民共和国农业法》等有关法律、行政法规的规定"), (some "结合本省实际")⟩
theorem rule_9daca2d18a89_1 (e : Evidence) :
    review check_9daca2d18a89_1 e = .allSupported ↔ aligned check_9daca2d18a89_1 e :=
  allSupported_iff check_9daca2d18a89_1 e
example : tests check_9daca2d18a89_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《江西省农作物种子条例》
https://flk.npc.gov.cn/detail?id=ff8081818d6d9042018d71f4a72c09ad
原文节选
第一条（节选）　为了实施《中华人民共和国种子法》，促进现代种业高质量发展，保障粮食和重要农产品稳定安全供给，结合本省实际，制定本条例。
并列立法目的及地方背景
-/
def check_71ae564d8fc3_1 : Rule :=
  ⟨"实施《中华人民共和国种子法》", "促进现代种业高质量发展", ["保障粮食和重要农产品稳定安全供给"], none, (some "结合本省实际")⟩
theorem rule_71ae564d8fc3_1 (e : Evidence) :
    review check_71ae564d8fc3_1 e = .allSupported ↔ aligned check_71ae564d8fc3_1 e :=
  allSupported_iff check_71ae564d8fc3_1 e
example : tests check_71ae564d8fc3_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .allSupported, .allSupported, .wrongLocality, .pending] := by rfl

/- 《江西省农民负担监督管理条例》
https://flk.npc.gov.cn/detail?id=ff80818191d616940191d9a1ac4a08c7
原文节选
第一条（节选）　为了加强对农民负担的监督管理，维护农民的合法权益，促进社会主义新农村建设和农村社会和谐稳定，根据《中华人民共和国农业法》《中华人民共和国村民委员会组织法》和其他有关法律、行政法规的规定，结合本省实际，制定本条例。
并列立法目的与制定依据
-/
def check_56059db365a8_1 : Rule :=
  ⟨"加强对农民负担的监督管理", "维护农民的合法权益", ["促进社会主义新农村建设和农村社会和谐稳定"], (some "根据《中华人民共和国农业法》《中华人民共和国村民委员会组织法》和其他有关法律、行政法规的规定"), (some "结合本省实际")⟩
theorem rule_56059db365a8_1 (e : Evidence) :
    review check_56059db365a8_1 e = .allSupported ↔ aligned check_56059db365a8_1 e :=
  allSupported_iff check_56059db365a8_1 e
example : tests check_56059db365a8_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《江西省农田水利条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127fd08e63e0b
原文节选
第一条（节选）　为了促进农田水利发展，规范农田水利建设和管理，改善农业生产条件，提高农业综合生产能力，根据《中华人民共和国水法》等有关法律、法规的规定，结合本省实际，制定本条例。
并列立法目的与制定依据
-/
def check_be3134af0827_1 : Rule :=
  ⟨"促进农田水利发展", "规范农田水利建设和管理", ["改善农业生产条件", "提高农业综合生产能力"], (some "根据《中华人民共和国水法》等有关法律、法规的规定"), (some "结合本省实际")⟩
theorem rule_be3134af0827_1 (e : Evidence) :
    review check_be3134af0827_1 e = .allSupported ↔ aligned check_be3134af0827_1 e :=
  allSupported_iff check_be3134af0827_1 e
example : tests check_be3134af0827_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《江西省出版监督管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280d4bd24dc0
原文节选
第一条（节选）　为了加强对出版活动的监督管理，繁荣出版事业，发展出版产业，维护出版业经营者的合法权益和社会公共利益，促进社会主义物质文明、政治文明和精神文明建设，根据有关法律和《出版管理条例》《印刷业管理条例》《音像制品管理条例》等行政法规的规定，结合本省实际，制定本条例。
并列立法目的与制定依据
-/
def check_246ea1019564_1 : Rule :=
  ⟨"加强对出版活动的监督管理", "繁荣出版事业", ["发展出版产业", "维护出版业经营者的合法权益和社会公共利益", "促进社会主义物质文明、政治文明和精神文明建设"], (some "根据有关法律和《出版管理条例》《印刷业管理条例》《音像制品管理条例》等行政法规的规定"), (some "结合本省实际")⟩
theorem rule_246ea1019564_1 (e : Evidence) :
    review check_246ea1019564_1 e = .allSupported ↔ aligned check_246ea1019564_1 e :=
  allSupported_iff check_246ea1019564_1 e
example : tests check_246ea1019564_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《江西省劳动保障监察条例》
https://flk.npc.gov.cn/detail?id=ff80818191d60d4101920ad7b1493c06
原文节选
第一条（节选）　为规范和加强劳动保障监察工作，保护劳动者的合法权益，促进经济发展和社会稳定，根据《中华人民共和国劳动法》和其他有关法律、行政法规的规定，结合本省实际，制定本条例。
并列立法目的与制定依据
-/
def check_03cd4416a7de_1 : Rule :=
  ⟨"规范和加强劳动保障监察工作", "保护劳动者的合法权益", ["促进经济发展和社会稳定"], (some "根据《中华人民共和国劳动法》和其他有关法律、行政法规的规定"), (some "结合本省实际")⟩
theorem rule_03cd4416a7de_1 (e : Evidence) :
    review check_03cd4416a7de_1 e = .allSupported ↔ aligned check_03cd4416a7de_1 e :=
  allSupported_iff check_03cd4416a7de_1 e
example : tests check_03cd4416a7de_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《江西省厂务公开条例》
https://flk.npc.gov.cn/detail?id=ff80818191d60d4101920aa3cb4b3b57
原文节选
第一条（节选）　为了加强基层民主政治建设，保障职工依法行使民主权利，维护职工合法权益，促进企业、事业单位和民办非企业单位健康发展，根据《中华人民共和国劳动法》和《中华人民共和国工会法》等有关法律、法规的规定，结合本省实际，制定本条例。
并列立法目的与制定依据
-/
def check_414b86f3c3b1_1 : Rule :=
  ⟨"加强基层民主政治建设", "保障职工依法行使民主权利", ["维护职工合法权益", "促进企业、事业单位和民办非企业单位健康发展"], (some "根据《中华人民共和国劳动法》和《中华人民共和国工会法》等有关法律、法规的规定"), (some "结合本省实际")⟩
theorem rule_414b86f3c3b1_1 (e : Evidence) :
    review check_414b86f3c3b1_1 e = .allSupported ↔ aligned check_414b86f3c3b1_1 e :=
  allSupported_iff check_414b86f3c3b1_1 e
example : tests check_414b86f3c3b1_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《江西省县级以上地方各级人民代表大会代表建议、批评和意见办理规定》
https://flk.npc.gov.cn/detail?id=ff808081752b7d430176adbb98f73947
原文节选
第一条（节选）　为了保障本省县级以上地方各级人民代表大会代表依法行使提出建议、批评和意见的权利，提高代表建议、批评和意见办理工作质量，更好发挥代表作用，根据《中华人民共和国地方各级人民代表大会和地方各级人民政府组织法》《中华人民共和国全国人民代表大会和地方各级人民代表大会代表法》，结合本省实际，制定本规定。
并列立法目的与制定依据
-/
def check_69e05ddb7c53_1 : Rule :=
  ⟨"保障本省县级以上地方各级人民代表大会代表依法行使提出建议、批评和意见的权利", "提高代表建议、批评和意见办理工作质量", ["更好发挥代表作用"], (some "根据《中华人民共和国地方各级人民代表大会和地方各级人民政府组织法》《中华人民共和国全国人民代表大会和地方各级人民代表大会代表法》"), (some "结合本省实际")⟩
theorem rule_69e05ddb7c53_1 (e : Evidence) :
    review check_69e05ddb7c53_1 e = .allSupported ↔ aligned check_69e05ddb7c53_1 e :=
  allSupported_iff check_69e05ddb7c53_1 e
example : tests check_69e05ddb7c53_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《江西省反不正当竞争条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440bbc01a1aaa655215c0b
原文节选
第一条（节选）　为了实施《中华人民共和国反不正当竞争法》（以下简称反不正当竞争法），维护市场公平竞争秩序，结合本省实际，制定本条例。
并列立法目的及地方背景
-/
def check_d7b7cc1a341d_1 : Rule :=
  ⟨"实施《中华人民共和国反不正当竞争法》（以下简称反不正当竞争法）", "维护市场公平竞争秩序", [], none, (some "结合本省实际")⟩
theorem rule_d7b7cc1a341d_1 (e : Evidence) :
    review check_d7b7cc1a341d_1 e = .allSupported ↔ aligned check_d7b7cc1a341d_1 e :=
  allSupported_iff check_d7b7cc1a341d_1 e
example : tests check_d7b7cc1a341d_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .allSupported, .allSupported, .wrongLocality, .pending] := by rfl

/- 《江西省发展个体私营经济条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161286e5dd32c9c
原文节选
第一条（节选）　为促进个体私营经济发展，保护个体工商户、私营企业的合法权益，根据有关法律、法规的规定，结合本省实际，制定本条例。
并列立法目的与制定依据
-/
def check_68b5880eb965_1 : Rule :=
  ⟨"促进个体私营经济发展", "保护个体工商户、私营企业的合法权益", [], (some "根据有关法律、法规的规定"), (some "结合本省实际")⟩
theorem rule_68b5880eb965_1 (e : Evidence) :
    review check_68b5880eb965_1 e = .allSupported ↔ aligned check_68b5880eb965_1 e :=
  allSupported_iff check_68b5880eb965_1 e
example : tests check_68b5880eb965_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《江西省古树名木保护条例》
https://flk.npc.gov.cn/detail?id=ff80818191d616940191d999beed0875
原文节选
第一条（节选）　为加强对古树名木的保护，促进生态环境建设和经济社会的协调发展，根据《中华人民共和国森林法》《中华人民共和国野生植物保护条例》和《城市绿化条例》等有关法律、行政法规的规定，结合本省实际，制定本条例。
并列立法目的与制定依据
-/
def check_eebe8a9883e1_1 : Rule :=
  ⟨"加强对古树名木的保护", "促进生态环境建设和经济社会的协调发展", [], (some "根据《中华人民共和国森林法》《中华人民共和国野生植物保护条例》和《城市绿化条例》等有关法律、行政法规的规定"), (some "结合本省实际")⟩
theorem rule_eebe8a9883e1_1 (e : Evidence) :
    review check_eebe8a9883e1_1 e = .allSupported ↔ aligned check_eebe8a9883e1_1 e :=
  allSupported_iff check_eebe8a9883e1_1 e
example : tests check_eebe8a9883e1_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《江西省司法鉴定条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016e1539723e09f2
原文节选
第一条（节选）　为了规范司法鉴定活动，保障司法鉴定客观、科学、公正，根据《全国人民代表大会常务委员会关于司法鉴定管理问题的决定》和有关法律、行政法规的规定，结合本省实际，制定本条例。
并列立法目的与制定依据
-/
def check_f31bf9506cb9_1 : Rule :=
  ⟨"规范司法鉴定活动", "保障司法鉴定客观、科学、公正", [], (some "根据《全国人民代表大会常务委员会关于司法鉴定管理问题的决定》和有关法律、行政法规的规定"), (some "结合本省实际")⟩
theorem rule_f31bf9506cb9_1 (e : Evidence) :
    review check_f31bf9506cb9_1 e = .allSupported ↔ aligned check_f31bf9506cb9_1 e :=
  allSupported_iff check_f31bf9506cb9_1 e
example : tests check_f31bf9506cb9_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《江西省各级人民代表大会常务委员会规范性文件备案审查条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128071ad848de
原文节选
第一条（节选）　为了加强规范性文件备案审查工作，维护国家法制统一，保障公民、法人和其他组织的合法权益，根据《中华人民共和国立法法》《中华人民共和国各级人民代表大会常务委员会监督法》等有关法律规定，结合本省实际，制定本条例。
并列立法目的与制定依据
-/
def check_19dd859fe38f_1 : Rule :=
  ⟨"加强规范性文件备案审查工作", "维护国家法制统一", ["保障公民、法人和其他组织的合法权益"], (some "根据《中华人民共和国立法法》《中华人民共和国各级人民代表大会常务委员会监督法》等有关法律规定"), (some "结合本省实际")⟩
theorem rule_19dd859fe38f_1 (e : Evidence) :
    review check_19dd859fe38f_1 e = .allSupported ↔ aligned check_19dd859fe38f_1 e :=
  allSupported_iff check_19dd859fe38f_1 e
example : tests check_19dd859fe38f_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《江西省各级人民代表大会常务委员会讨论、决定重大事项的规定》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127ee26c52df2
原文节选
第一条（节选）　为了保证宪法、法律、法规和上级人民代表大会及其常务委员会决议、决定的遵守和执行，保障和规范本省各级人民代表大会常务委员会依法行使讨论、决定重大事项的职权，根据《中华人民共和国宪法》《中华人民共和国地方各级人民代表大会和地方各级人民政府组织法》《中华人民共和国各级人民代表大会常务委员会监督法》等有关法律的规定，结合本省实际，制定本规定。
并列立法目的与制定依据
-/
def check_fb2e093ab1c9_1 : Rule :=
  ⟨"保证宪法、法律、法规和上级人民代表大会及其常务委员会决议、决定的遵守和执行", "保障和规范本省各级人民代表大会常务委员会依法行使讨论、决定重大事项的职权", [], (some "根据《中华人民共和国宪法》《中华人民共和国地方各级人民代表大会和地方各级人民政府组织法》《中华人民共和国各级人民代表大会常务委员会监督法》等有关法律的规定"), (some "结合本省实际")⟩
theorem rule_fb2e093ab1c9_1 (e : Evidence) :
    review check_fb2e093ab1c9_1 e = .allSupported ↔ aligned check_fb2e093ab1c9_1 e :=
  allSupported_iff check_fb2e093ab1c9_1 e
example : tests check_fb2e093ab1c9_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《江西省城乡规划条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612874b4a3329d
原文节选
第一条（节选）　为了加强城乡规划管理，协调城乡空间布局，改善人居环境，促进城乡经济社会全面协调可持续发展，根据《中华人民共和国城乡规划法》和有关法律、行政法规的规定，结合本省实际，制定本条例。
并列立法目的与制定依据
-/
def check_e1b3cf9d3cad_1 : Rule :=
  ⟨"加强城乡规划管理", "协调城乡空间布局", ["改善人居环境", "促进城乡经济社会全面协调可持续发展"], (some "根据《中华人民共和国城乡规划法》和有关法律、行政法规的规定"), (some "结合本省实际")⟩
theorem rule_e1b3cf9d3cad_1 (e : Evidence) :
    review check_e1b3cf9d3cad_1 e = .allSupported ↔ aligned check_e1b3cf9d3cad_1 e :=
  allSupported_iff check_e1b3cf9d3cad_1 e
example : tests check_e1b3cf9d3cad_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《江西省城市和镇控制性详细规划管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280637b847e9
原文节选
第一条（节选）　为了规范城市和镇控制性详细规划的编制和审批，保障城市规划、镇规划的有效实施，促进经济社会全面、协调、可持续发展，根据《中华人民共和国城乡规划法》等有关法律、行政法规的规定，结合本省实际，制定本条例。
并列立法目的与制定依据
-/
def check_466bca7dd46a_1 : Rule :=
  ⟨"规范城市和镇控制性详细规划的编制和审批", "保障城市规划、镇规划的有效实施", ["促进经济社会全面、协调、可持续发展"], (some "根据《中华人民共和国城乡规划法》等有关法律、行政法规的规定"), (some "结合本省实际")⟩
theorem rule_466bca7dd46a_1 (e : Evidence) :
    review check_466bca7dd46a_1 e = .allSupported ↔ aligned check_466bca7dd46a_1 e :=
  allSupported_iff check_466bca7dd46a_1 e
example : tests check_466bca7dd46a_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《江西省城市国有土地使用权出让和划拨管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161286f1f962d4f
原文节选
第一条（节选）　为加强城市国有土地使用权的管理，发挥国有土地的经济效益，根据国家有关土地、城市规划、房地产管理方面的法律、法规的规定，结合本省实际，制定本条例。
并列立法目的与制定依据
-/
def check_0a05f7f7fd9a_1 : Rule :=
  ⟨"加强城市国有土地使用权的管理", "发挥国有土地的经济效益", [], (some "根据国家有关土地、城市规划、房地产管理方面的法律、法规的规定"), (some "结合本省实际")⟩
theorem rule_0a05f7f7fd9a_1 (e : Evidence) :
    review check_0a05f7f7fd9a_1 e = .allSupported ↔ aligned check_0a05f7f7fd9a_1 e :=
  allSupported_iff check_0a05f7f7fd9a_1 e
example : tests check_0a05f7f7fd9a_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《江西省城市房地产开发管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161286f23a12d54
原文节选
第一条（节选）　为加强房地产开发管理，促进房地产业健康发展，根据《中华人民共和国城市房地产管理法》和国家其他有关法律、行政法规的规定，结合本省实际，制定本条例。
并列立法目的与制定依据
-/
def check_8f8537c30b88_1 : Rule :=
  ⟨"加强房地产开发管理", "促进房地产业健康发展", [], (some "根据《中华人民共和国城市房地产管理法》和国家其他有关法律、行政法规的规定"), (some "结合本省实际")⟩
theorem rule_8f8537c30b88_1 (e : Evidence) :
    review check_8f8537c30b88_1 e = .allSupported ↔ aligned check_8f8537c30b88_1 e :=
  allSupported_iff check_8f8537c30b88_1 e
example : tests check_8f8537c30b88_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《江西省大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff808181905e6917019072bfd0753c9b
原文节选
第一条（节选）　为了防治大气污染，保护和改善环境，保障公众健康，推进生态文明建设，促进经济社会可持续发展，根据《中华人民共和国环境保护法》《中华人民共和国大气污染防治法》等有关法律、行政法规的规定，结合本省实际，制定本条例。
并列立法目的与制定依据
-/
def check_22c0a992b1de_1 : Rule :=
  ⟨"防治大气污染", "保护和改善环境", ["保障公众健康", "推进生态文明建设", "促进经济社会可持续发展"], (some "根据《中华人民共和国环境保护法》《中华人民共和国大气污染防治法》等有关法律、行政法规的规定"), (some "结合本省实际")⟩
theorem rule_22c0a992b1de_1 (e : Evidence) :
    review check_22c0a992b1de_1 e = .allSupported ↔ aligned check_22c0a992b1de_1 e :=
  allSupported_iff check_22c0a992b1de_1 e
example : tests check_22c0a992b1de_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《江西省安全生产条例》
https://flk.npc.gov.cn/detail?id=ff8081818a1cb546018a4e9a020d595d
原文节选
第一条（节选）　为了加强安全生产工作，防止和减少生产安全事故，保障人民群众生命和财产安全，促进经济社会高质量发展，根据《中华人民共和国安全生产法》等法律、行政法规，结合本省实际，制定本条例。
并列立法目的与制定依据
-/
def check_3dc590c7f321_1 : Rule :=
  ⟨"加强安全生产工作", "防止和减少生产安全事故", ["保障人民群众生命和财产安全", "促进经济社会高质量发展"], (some "根据《中华人民共和国安全生产法》等法律、行政法规"), (some "结合本省实际")⟩
theorem rule_3dc590c7f321_1 (e : Evidence) :
    review check_3dc590c7f321_1 e = .allSupported ↔ aligned check_3dc590c7f321_1 e :=
  allSupported_iff check_3dc590c7f321_1 e
example : tests check_3dc590c7f321_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《江西省宗教事务条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128630f71221b
原文节选
第一条（节选）　为了保障公民宗教信仰自由，维护宗教和睦与社会和谐，规范宗教事务管理，根据国务院《宗教事务条例》及其他有关法律、行政法规的规定，结合本省实际，制定本条例。
并列立法目的与制定依据
-/
def check_6d7e5fd787dc_1 : Rule :=
  ⟨"保障公民宗教信仰自由", "维护宗教和睦与社会和谐", ["规范宗教事务管理"], (some "根据国务院《宗教事务条例》及其他有关法律、行政法规的规定"), (some "结合本省实际")⟩
theorem rule_6d7e5fd787dc_1 (e : Evidence) :
    review check_6d7e5fd787dc_1 e = .allSupported ↔ aligned check_6d7e5fd787dc_1 e :=
  allSupported_iff check_6d7e5fd787dc_1 e
example : tests check_6d7e5fd787dc_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《江西省实施《中华人民共和国台湾同胞投资保护法》办法》
https://flk.npc.gov.cn/detail?id=ff80818199e72d6e0199eaad349206ba
原文节选
第一条（节选）　为了保护和鼓励台湾同胞在本省投资，促进本省与台湾地区经济交流和融合发展，根据《中华人民共和国台湾同胞投资保护法》等有关法律、行政法规，结合本省实际，制定本办法。
并列立法目的与制定依据
-/
def check_287fae14f6aa_1 : Rule :=
  ⟨"保护和鼓励台湾同胞在本省投资", "促进本省与台湾地区经济交流和融合发展", [], (some "根据《中华人民共和国台湾同胞投资保护法》等有关法律、行政法规"), (some "结合本省实际")⟩
theorem rule_287fae14f6aa_1 (e : Evidence) :
    review check_287fae14f6aa_1 e = .allSupported ↔ aligned check_287fae14f6aa_1 e :=
  allSupported_iff check_287fae14f6aa_1 e
example : tests check_287fae14f6aa_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《江西省实施《中华人民共和国各级人民代表大会常务委员会监督法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819b697220019b738836e20dff
原文节选
第一条（节选）　为了保障本省各级人民代表大会常务委员会（以下简称常务委员会）依法行使监督职权，坚持好、完善好、运行好人民代表大会制度，发展社会主义民主政治，根据《中华人民共和国各级人民代表大会常务委员会监督法》（以下简称监督法）和其他有关法律，结合本省实际，制定本办法。
并列立法目的与制定依据
-/
def check_269aa5382a83_1 : Rule :=
  ⟨"保障本省各级人民代表大会常务委员会（以下简称常务委员会）依法行使监督职权", "坚持好、完善好、运行好人民代表大会制度", ["发展社会主义民主政治"], (some "根据《中华人民共和国各级人民代表大会常务委员会监督法》（以下简称监督法）和其他有关法律"), (some "结合本省实际")⟩
theorem rule_269aa5382a83_1 (e : Evidence) :
    review check_269aa5382a83_1 e = .allSupported ↔ aligned check_269aa5382a83_1 e :=
  allSupported_iff check_269aa5382a83_1 e
example : tests check_269aa5382a83_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《江西省实施《中华人民共和国土地管理法》办法》
https://flk.npc.gov.cn/detail?id=ff808181864a5e45018652a99f573a3a
原文节选
第一条（节选）　为了加强土地管理，促进经济社会可持续发展，根据《中华人民共和国土地管理法》（以下简称《土地管理法》）和《中华人民共和国土地管理法实施条例》（以下简称《土地管理法实施条例》）等法律、行政法规，结合本省实际，制定本办法。
并列立法目的与制定依据
-/
def check_a99591739121_1 : Rule :=
  ⟨"加强土地管理", "促进经济社会可持续发展", [], (some "根据《中华人民共和国土地管理法》（以下简称《土地管理法》）和《中华人民共和国土地管理法实施条例》（以下简称《土地管理法实施条例》）等法律、行政法规"), (some "结合本省实际")⟩
theorem rule_a99591739121_1 (e : Evidence) :
    review check_a99591739121_1 e = .allSupported ↔ aligned check_a99591739121_1 e :=
  allSupported_iff check_a99591739121_1 e
example : tests check_a99591739121_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《江西省实施《中华人民共和国妇女权益保障法》办法》
https://flk.npc.gov.cn/detail?id=ff80818194a5cf2901953c5428fb6886
原文节选
第一条（节选）　为了保障妇女的合法权益，促进男女平等和妇女全面发展，充分发挥妇女在全面建设社会主义现代化国家中的作用，弘扬社会主义核心价值观，根据《中华人民共和国妇女权益保障法》等法律、行政法规，结合本省实际，制定本办法。
并列立法目的与制定依据
-/
def check_59500a935225_1 : Rule :=
  ⟨"保障妇女的合法权益", "促进男女平等和妇女全面发展", ["充分发挥妇女在全面建设社会主义现代化国家中的作用", "弘扬社会主义核心价值观"], (some "根据《中华人民共和国妇女权益保障法》等法律、行政法规"), (some "结合本省实际")⟩
theorem rule_59500a935225_1 (e : Evidence) :
    review check_59500a935225_1 e = .allSupported ↔ aligned check_59500a935225_1 e :=
  allSupported_iff check_59500a935225_1 e
example : tests check_59500a935225_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《江西省实施《中华人民共和国工会法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161286c599e2ac3
原文节选
第一条（节选）　为贯彻实施《中华人民共和国工会法》，发挥工会在社会主义现代化建设中的作用，根据国家有关法律、行政法规的规定，结合本省实际，制定本办法。
并列立法目的与制定依据
-/
def check_3d0fd4af6e80_1 : Rule :=
  ⟨"贯彻实施《中华人民共和国工会法》", "发挥工会在社会主义现代化建设中的作用", [], (some "根据国家有关法律、行政法规的规定"), (some "结合本省实际")⟩
theorem rule_3d0fd4af6e80_1 (e : Evidence) :
    review check_3d0fd4af6e80_1 e = .allSupported ↔ aligned check_3d0fd4af6e80_1 e :=
  allSupported_iff check_3d0fd4af6e80_1 e
example : tests check_3d0fd4af6e80_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《江西省实施《中华人民共和国教师法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161285ebfae1df2
原文节选
第一条（节选）　为保障教师合法权益，加强教师队伍建设，促进本省教育事业发展，根据《中华人民共和国教师法》（以下简称《教师法》），结合本省实际，制定本办法。
并列立法目的与制定依据
-/
def check_653be1cb680f_1 : Rule :=
  ⟨"保障教师合法权益", "加强教师队伍建设", ["促进本省教育事业发展"], (some "根据《中华人民共和国教师法》（以下简称《教师法》）"), (some "结合本省实际")⟩
theorem rule_653be1cb680f_1 (e : Evidence) :
    review check_653be1cb680f_1 e = .allSupported ↔ aligned check_653be1cb680f_1 e :=
  allSupported_iff check_653be1cb680f_1 e
example : tests check_653be1cb680f_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《江西省实施《中华人民共和国母婴保健法》办法》
https://flk.npc.gov.cn/detail?id=ff808181905e6917019072c2ca163ccd
原文节选
第一条（节选）　为了保障母亲和婴儿健康，提高出生人口素质，根据《中华人民共和国母婴保健法》，结合本省实际，制定本办法。
并列立法目的与制定依据
-/
def check_930992925cd6_1 : Rule :=
  ⟨"保障母亲和婴儿健康", "提高出生人口素质", [], (some "根据《中华人民共和国母婴保健法》"), (some "结合本省实际")⟩
theorem rule_930992925cd6_1 (e : Evidence) :
    review check_930992925cd6_1 e = .allSupported ↔ aligned check_930992925cd6_1 e :=
  allSupported_iff check_930992925cd6_1 e
example : tests check_930992925cd6_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《江西省实施《中华人民共和国消费者权益保护法》办法》
https://flk.npc.gov.cn/detail?id=ff80818191d6169401920ac946c00cd2
原文节选
第一条（节选）　为了保护消费者的合法权益，维护社会经济秩序，促进社会主义市场经济健康发展，根据《中华人民共和国消费者权益保护法》（以下简称消费者权益保护法）和有关法律、行政法规的规定，结合本省实际，制定本办法。
并列立法目的与制定依据
-/
def check_35382b1984c0_1 : Rule :=
  ⟨"保护消费者的合法权益", "维护社会经济秩序", ["促进社会主义市场经济健康发展"], (some "根据《中华人民共和国消费者权益保护法》（以下简称消费者权益保护法）和有关法律、行政法规的规定"), (some "结合本省实际")⟩
theorem rule_35382b1984c0_1 (e : Evidence) :
    review check_35382b1984c0_1 e = .allSupported ↔ aligned check_35382b1984c0_1 e :=
  allSupported_iff check_35382b1984c0_1 e
example : tests check_35382b1984c0_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《江西省实施《中华人民共和国煤炭法》办法》
https://flk.npc.gov.cn/detail?id=ff80818191d62db00191d9a8d36108cb
原文节选
第一条（节选）　为了合理开发利用和保护煤炭资源，规范煤炭生产、经营活动，促进和保障煤炭行业的发展，根据《中华人民共和国煤炭法》（以下简称《煤炭法》）的规定，结合本省实际，制定本办法。
并列立法目的与制定依据
-/
def check_837e4969f6ce_1 : Rule :=
  ⟨"合理开发利用和保护煤炭资源", "规范煤炭生产、经营活动", ["促进和保障煤炭行业的发展"], (some "根据《中华人民共和国煤炭法》（以下简称《煤炭法》）的规定"), (some "结合本省实际")⟩
theorem rule_837e4969f6ce_1 (e : Evidence) :
    review check_837e4969f6ce_1 e = .allSupported ↔ aligned check_837e4969f6ce_1 e :=
  allSupported_iff check_837e4969f6ce_1 e
example : tests check_837e4969f6ce_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《江西省实施《中华人民共和国矿山安全法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128689441273b
原文节选
第一条（节选）　为了保障矿山生产安全，防止矿山事故，保护矿山职工人身安全，促进采矿业的发展，根据《中华人民共和国矿山安全法》（以下简称《矿山安全法》）和其他有关法律、法规，结合本省实际，制定本办法。
并列立法目的与制定依据
-/
def check_ff68e9000a86_1 : Rule :=
  ⟨"保障矿山生产安全", "防止矿山事故", ["保护矿山职工人身安全", "促进采矿业的发展"], (some "根据《中华人民共和国矿山安全法》（以下简称《矿山安全法》）和其他有关法律、法规"), (some "结合本省实际")⟩
theorem rule_ff68e9000a86_1 (e : Evidence) :
    review check_ff68e9000a86_1 e = .allSupported ↔ aligned check_ff68e9000a86_1 e :=
  allSupported_iff check_ff68e9000a86_1 e
example : tests check_ff68e9000a86_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《江西省实施《中华人民共和国老年人权益保障法》办法》
https://flk.npc.gov.cn/detail?id=ff80818191d60d410191d9a7fc890958
原文节选
第一条（节选）　为了保障老年人合法权益，发展老龄事业，弘扬中华民族敬老、养老、助老的传统美德，积极应对人口老龄化，促进社会和谐发展，根据《中华人民共和国老年人权益保障法》和其他有关法律、法规，结合本省实际，制定本办法。
并列立法目的与制定依据
-/
def check_a0a3e8b3a550_1 : Rule :=
  ⟨"保障老年人合法权益", "发展老龄事业", ["弘扬中华民族敬老、养老、助老的传统美德", "积极应对人口老龄化", "促进社会和谐发展"], (some "根据《中华人民共和国老年人权益保障法》和其他有关法律、法规"), (some "结合本省实际")⟩
theorem rule_a0a3e8b3a550_1 (e : Evidence) :
    review check_a0a3e8b3a550_1 e = .allSupported ↔ aligned check_a0a3e8b3a550_1 e :=
  allSupported_iff check_a0a3e8b3a550_1 e
example : tests check_a0a3e8b3a550_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《江西省实施《中华人民共和国节约能源法》办法》
https://flk.npc.gov.cn/detail?id=ff80818191d60d410191d9a74366094c
原文节选
第一条（节选）　为了推动全社会节约能源，提高能源利用效率，保护和改善环境，促进生态文明建设和经济社会全面协调可持续发展，根据《中华人民共和国节约能源法》和其他有关法律、行政法规的规定，结合本省实际，制定本办法。
并列立法目的与制定依据
-/
def check_c18e0e5a40f5_1 : Rule :=
  ⟨"推动全社会节约能源", "提高能源利用效率", ["保护和改善环境", "促进生态文明建设和经济社会全面协调可持续发展"], (some "根据《中华人民共和国节约能源法》和其他有关法律、行政法规的规定"), (some "结合本省实际")⟩
theorem rule_c18e0e5a40f5_1 (e : Evidence) :
    review check_c18e0e5a40f5_1 e = .allSupported ↔ aligned check_c18e0e5a40f5_1 e :=
  allSupported_iff check_c18e0e5a40f5_1 e
example : tests check_c18e0e5a40f5_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《江西省实施《中华人民共和国道路交通安全法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819222d4750192237540890ca1
原文节选
第一条（节选）　为了维护道路交通秩序，预防和减少交通事故，保护人身安全，保护公民、法人和其他组织的财产安全及其他合法权益，提高通行效率，根据《中华人民共和国道路交通安全法》《中华人民共和国道路交通安全法实施条例》等有关法律、行政法规的规定，结合本省实际，制定本办法。
并列立法目的与制定依据
-/
def check_618dfc6ecd17_1 : Rule :=
  ⟨"维护道路交通秩序", "预防和减少交通事故", ["保护人身安全", "保护公民、法人和其他组织的财产安全及其他合法权益", "提高通行效率"], (some "根据《中华人民共和国道路交通安全法》《中华人民共和国道路交通安全法实施条例》等有关法律、行政法规的规定"), (some "结合本省实际")⟩
theorem rule_618dfc6ecd17_1 (e : Evidence) :
    review check_618dfc6ecd17_1 e = .allSupported ↔ aligned check_618dfc6ecd17_1 e :=
  allSupported_iff check_618dfc6ecd17_1 e
example : tests check_618dfc6ecd17_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《江西省实施河长制湖长制条例》
https://flk.npc.gov.cn/detail?id=ff8081818364d9f60183776ea21420b5
原文节选
第一条（节选）　为了实施河长制湖长制，推进生态文明建设，根据《中华人民共和国水污染防治法》等法律、行政法规和国家有关规定，结合本省实际，制定本条例。
并列立法目的与制定依据
-/
def check_87b30ca91a15_1 : Rule :=
  ⟨"实施河长制湖长制", "推进生态文明建设", [], (some "根据《中华人民共和国水污染防治法》等法律、行政法规和国家有关规定"), (some "结合本省实际")⟩
theorem rule_87b30ca91a15_1 (e : Evidence) :
    review check_87b30ca91a15_1 e = .allSupported ↔ aligned check_87b30ca91a15_1 e :=
  allSupported_iff check_87b30ca91a15_1 e
example : tests check_87b30ca91a15_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《江西省家畜屠宰管理条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72c4f019a2ec046f2258e
原文节选
第一条（节选）　为了加强家畜屠宰管理，保证家畜产品质量安全，保障公众身体健康，促进家畜屠宰行业高质量发展，根据《中华人民共和国畜牧法》、《生猪屠宰管理条例》等法律、行政法规，结合本省实际，制定本条例。
并列立法目的与制定依据
-/
def check_8049c53ef6ec_1 : Rule :=
  ⟨"加强家畜屠宰管理", "保证家畜产品质量安全", ["保障公众身体健康", "促进家畜屠宰行业高质量发展"], (some "根据《中华人民共和国畜牧法》、《生猪屠宰管理条例》等法律、行政法规"), (some "结合本省实际")⟩
theorem rule_8049c53ef6ec_1 (e : Evidence) :
    review check_8049c53ef6ec_1 e = .allSupported ↔ aligned check_8049c53ef6ec_1 e :=
  allSupported_iff check_8049c53ef6ec_1 e
example : tests check_8049c53ef6ec_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《江西省少数民族权益保障条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612861c53520d8
原文节选
第一条（节选）　为了保障少数民族的合法权益，维护和发展平等、团结、互助的社会主义民族关系，促进各民族共同繁荣进步，根据《中华人民共和国宪法》和有关法律、法规的规定，结合本省实际，制定本条例。
并列立法目的与制定依据
-/
def check_6cb481994a2c_1 : Rule :=
  ⟨"保障少数民族的合法权益", "维护和发展平等、团结、互助的社会主义民族关系", ["促进各民族共同繁荣进步"], (some "根据《中华人民共和国宪法》和有关法律、法规的规定"), (some "结合本省实际")⟩
theorem rule_6cb481994a2c_1 (e : Evidence) :
    review check_6cb481994a2c_1 e = .allSupported ↔ aligned check_6cb481994a2c_1 e :=
  allSupported_iff check_6cb481994a2c_1 e
example : tests check_6cb481994a2c_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《江西省就业促进条例》
https://flk.npc.gov.cn/detail?id=ff80818191d62db001920ac8c62b249d
原文节选
第一条（节选）　为了促进就业，促进经济发展与扩大就业相协调，促进社会和谐稳定，根据《中华人民共和国就业促进法》等有关法律、行政法规的规定，结合本省实际，制定本条例。
并列立法目的与制定依据
-/
def check_57e3d3b5b0ff_1 : Rule :=
  ⟨"促进就业", "促进经济发展与扩大就业相协调", ["促进社会和谐稳定"], (some "根据《中华人民共和国就业促进法》等有关法律、行政法规的规定"), (some "结合本省实际")⟩
theorem rule_57e3d3b5b0ff_1 (e : Evidence) :
    review check_57e3d3b5b0ff_1 e = .allSupported ↔ aligned check_57e3d3b5b0ff_1 e :=
  allSupported_iff check_57e3d3b5b0ff_1 e
example : tests check_57e3d3b5b0ff_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《江西省山林权属争议调解处理办法》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0193ddd270a90e76
原文节选
第一条（节选）　为保护山林所有者、使用者或经营者的合法权益，维护山林权属争议地区的安定团结，促进林业发展，根据《中华人民共和国森林法》和国家有关政策，结合本省实际情况，制定本办法。
并列立法目的与制定依据
-/
def check_a044e6e804ab_1 : Rule :=
  ⟨"保护山林所有者、使用者或经营者的合法权益", "维护山林权属争议地区的安定团结", ["促进林业发展"], (some "根据《中华人民共和国森林法》和国家有关政策"), (some "结合本省实际情况")⟩
theorem rule_a044e6e804ab_1 (e : Evidence) :
    review check_a044e6e804ab_1 e = .allSupported ↔ aligned check_a044e6e804ab_1 e :=
  allSupported_iff check_a044e6e804ab_1 e
example : tests check_a044e6e804ab_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《江西省平安建设条例》
https://flk.npc.gov.cn/detail?id=ff808181864a5e45018652b09ebf3ac8
原文节选
第一条（节选）　为了建设更高水平的平安江西，提高社会治理能力，维护社会长治久安，推进经济社会高质量发展，根据有关法律、行政法规，结合本省实际，制定本条例。
并列立法目的与制定依据
-/
def check_27be0a16f300_1 : Rule :=
  ⟨"建设更高水平的平安江西", "提高社会治理能力", ["维护社会长治久安", "推进经济社会高质量发展"], (some "根据有关法律、行政法规"), (some "结合本省实际")⟩
theorem rule_27be0a16f300_1 (e : Evidence) :
    review check_27be0a16f300_1 e = .allSupported ↔ aligned check_27be0a16f300_1 e :=
  allSupported_iff check_27be0a16f300_1 e
example : tests check_27be0a16f300_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《江西省广播电视管理条例》
https://flk.npc.gov.cn/detail?id=ff80818191d60d410191d999ff6208ac
原文节选
第一条（节选）　为加强广播电视的管理，繁荣与发展广播电视事业，发挥广播电视在社会主义物质文明和精神文明建设中的作用，根据宪法及有关法律、行政法规的规定，结合本省实际，制定本条例。
并列立法目的与制定依据
-/
def check_3c7c0a43d31e_1 : Rule :=
  ⟨"加强广播电视的管理", "繁荣与发展广播电视事业", ["发挥广播电视在社会主义物质文明和精神文明建设中的作用"], (some "根据宪法及有关法律、行政法规的规定"), (some "结合本省实际")⟩
theorem rule_3c7c0a43d31e_1 (e : Evidence) :
    review check_3c7c0a43d31e_1 e = .allSupported ↔ aligned check_3c7c0a43d31e_1 e :=
  allSupported_iff check_3c7c0a43d31e_1 e
example : tests check_3c7c0a43d31e_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《江西省庐山风景名胜区管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818d1708e0018d2f92e61d60dc
原文节选
第一条（节选）　为了加强庐山风景名胜区管理，有效保护和合理开发利用风景名胜资源，根据国务院《风景名胜区条例》和有关法律、法规的规定，结合庐山风景名胜区实际，制定本条例。
并列立法目的与制定依据
-/
def check_7ccb75805a56_1 : Rule :=
  ⟨"加强庐山风景名胜区管理", "有效保护和合理开发利用风景名胜资源", [], (some "根据国务院《风景名胜区条例》和有关法律、法规的规定"), (some "结合庐山风景名胜区实际")⟩
theorem rule_7ccb75805a56_1 (e : Evidence) :
    review check_7ccb75805a56_1 e = .allSupported ↔ aligned check_7ccb75805a56_1 e :=
  allSupported_iff check_7ccb75805a56_1 e
example : tests check_7ccb75805a56_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《江西省建筑管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f09310194a54e59c54e61
原文节选
第一条（节选）　为加强对建筑活动的监督管理，维护建筑市场秩序，保证建筑工程质量和安全，促进建筑业健康发展，根据《中华人民共和国建筑法》《中华人民共和国招标投标法》及其他有关法律、法规，结合本省实际，制定本条例。
并列立法目的与制定依据
-/
def check_8d837087e819_1 : Rule :=
  ⟨"加强对建筑活动的监督管理", "维护建筑市场秩序", ["保证建筑工程质量和安全", "促进建筑业健康发展"], (some "根据《中华人民共和国建筑法》《中华人民共和国招标投标法》及其他有关法律、法规"), (some "结合本省实际")⟩
theorem rule_8d837087e819_1 (e : Evidence) :
    review check_8d837087e819_1 e = .allSupported ↔ aligned check_8d837087e819_1 e :=
  allSupported_iff check_8d837087e819_1 e
example : tests check_8d837087e819_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《江西省开发区条例》
https://flk.npc.gov.cn/detail?id=ff808181864a5e9701864a62a24d000e
原文节选
第一条（节选）　为了加强开发区建设，规范开发区管理和服务，促进开发区体制机制创新，发挥开发区功能优势和开放引领作用，促进区域经济社会高质量发展，根据有关法律、行政法规和国务院有关规定，结合本省实际，制定本条例。
并列立法目的与制定依据
-/
def check_6acfc96cd556_1 : Rule :=
  ⟨"加强开发区建设", "规范开发区管理和服务", ["促进开发区体制机制创新", "发挥开发区功能优势和开放引领作用", "促进区域经济社会高质量发展"], (some "根据有关法律、行政法规和国务院有关规定"), (some "结合本省实际")⟩
theorem rule_6acfc96cd556_1 (e : Evidence) :
    review check_6acfc96cd556_1 e = .allSupported ↔ aligned check_6acfc96cd556_1 e :=
  allSupported_iff check_6acfc96cd556_1 e
example : tests check_6acfc96cd556_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《江西省志愿服务条例》
https://flk.npc.gov.cn/detail?id=ff8081817ddb134a017ddbf1b5d9020e
原文节选
第一条（节选）　为了保障志愿者、志愿服务组织和志愿服务对象的合法权益，鼓励和规范志愿服务，发展志愿服务事业，培育和践行社会主义核心价值观，促进社会文明进步，根据有关法律和国务院《志愿服务条例》等行政法规，结合本省实际，制定本条例。
并列立法目的与制定依据
-/
def check_d543a621503f_1 : Rule :=
  ⟨"保障志愿者、志愿服务组织和志愿服务对象的合法权益", "鼓励和规范志愿服务", ["发展志愿服务事业", "培育和践行社会主义核心价值观", "促进社会文明进步"], (some "根据有关法律和国务院《志愿服务条例》等行政法规"), (some "结合本省实际")⟩
theorem rule_d543a621503f_1 (e : Evidence) :
    review check_d543a621503f_1 e = .allSupported ↔ aligned check_d543a621503f_1 e :=
  allSupported_iff check_d543a621503f_1 e
example : tests check_d543a621503f_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《江西省户外广告管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161286748712608
原文节选
第一条（节选）　为加强户外广告管理，规范户外广告活动，促进户外广告业的健康发展，根据《中华人民共和国广告法》和其他有关法律、法规的规定，结合本省实际，制定本条例。
并列立法目的与制定依据
-/
def check_c1007b3c4dc5_1 : Rule :=
  ⟨"加强户外广告管理", "规范户外广告活动", ["促进户外广告业的健康发展"], (some "根据《中华人民共和国广告法》和其他有关法律、法规的规定"), (some "结合本省实际")⟩
theorem rule_c1007b3c4dc5_1 (e : Evidence) :
    review check_c1007b3c4dc5_1 e = .allSupported ↔ aligned check_c1007b3c4dc5_1 e :=
  allSupported_iff check_c1007b3c4dc5_1 e
example : tests check_c1007b3c4dc5_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《江西省政府非税收入管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818bd2739d018bdc11cd86340a
原文节选
第一条（节选）　为了规范政府非税收入管理，完善预算管理制度，增强政府宏观调控和公共服务能力，保障经济和社会健康发展，根据有关法律、法规的规定，结合本省实际，制定本条例。
并列立法目的与制定依据
-/
def check_1034aad14dff_1 : Rule :=
  ⟨"规范政府非税收入管理", "完善预算管理制度", ["增强政府宏观调控和公共服务能力", "保障经济和社会健康发展"], (some "根据有关法律、法规的规定"), (some "结合本省实际")⟩
theorem rule_1034aad14dff_1 (e : Evidence) :
    review check_1034aad14dff_1 e = .allSupported ↔ aligned check_1034aad14dff_1 e :=
  allSupported_iff check_1034aad14dff_1 e
example : tests check_1034aad14dff_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《江西省数据应用条例》
https://flk.npc.gov.cn/detail?id=ff8081818d6d9042018d73064dba1244
原文节选
第一条（节选）　为了加强数据资源管理，规范数据处理活动，培育数据要素市场，促进数据应用，推动数字经济发展，根据《中华人民共和国数据安全法》《中华人民共和国个人信息保护法》等法律、行政法规，结合本省实际，制定本条例。
并列立法目的与制定依据
-/
def check_bd71bb2d39e5_1 : Rule :=
  ⟨"加强数据资源管理", "规范数据处理活动", ["培育数据要素市场", "促进数据应用", "推动数字经济发展"], (some "根据《中华人民共和国数据安全法》《中华人民共和国个人信息保护法》等法律、行政法规"), (some "结合本省实际")⟩
theorem rule_bd71bb2d39e5_1 (e : Evidence) :
    review check_bd71bb2d39e5_1 e = .allSupported ↔ aligned check_bd71bb2d39e5_1 e :=
  allSupported_iff check_bd71bb2d39e5_1 e
example : tests check_bd71bb2d39e5_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《江西省文物保护条例》
https://flk.npc.gov.cn/detail?id=ff80818191d60d410191d9ad1b2a098a
原文节选
第一条（节选）　为了加强对文物的保护，继承中华民族优秀的历史文化遗产，根据《中华人民共和国文物保护法》《中华人民共和国文物保护法实施条例》等有关法律、行政法规的规定，结合本省实际，制定本条例。
并列立法目的与制定依据
-/
def check_bd47c9e6c64a_1 : Rule :=
  ⟨"加强对文物的保护", "继承中华民族优秀的历史文化遗产", [], (some "根据《中华人民共和国文物保护法》《中华人民共和国文物保护法实施条例》等有关法律、行政法规的规定"), (some "结合本省实际")⟩
theorem rule_bd47c9e6c64a_1 (e : Evidence) :
    review check_bd47c9e6c64a_1 e = .allSupported ↔ aligned check_bd47c9e6c64a_1 e :=
  allSupported_iff check_bd47c9e6c64a_1 e
example : tests check_bd47c9e6c64a_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《江西省旅游条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697220019bc4d239ac13c5
原文节选
第一条（节选）　为了保障旅游者、旅游经营者及其从业人员的合法权益，保护和合理利用旅游资源，规范旅游市场秩序，促进旅游业持续健康发展，推动旅游强省建设，根据《中华人民共和国旅游法》和有关法律、行政法规的规定，结合本省实际，制定本条例。
并列立法目的与制定依据
-/
def check_d2e73a7c2a80_1 : Rule :=
  ⟨"保障旅游者、旅游经营者及其从业人员的合法权益", "保护和合理利用旅游资源", ["规范旅游市场秩序", "促进旅游业持续健康发展", "推动旅游强省建设"], (some "根据《中华人民共和国旅游法》和有关法律、行政法规的规定"), (some "结合本省实际")⟩
theorem rule_d2e73a7c2a80_1 (e : Evidence) :
    review check_d2e73a7c2a80_1 e = .allSupported ↔ aligned check_d2e73a7c2a80_1 e :=
  allSupported_iff check_d2e73a7c2a80_1 e
example : tests check_d2e73a7c2a80_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《江西省无线电管理条例》
https://flk.npc.gov.cn/detail?id=ff808181844232f701853ccefe09085f
原文节选
第一条（节选）　为了加强无线电管理，维护空中电波秩序，有效利用无线电频谱资源，促进经济社会高质量发展，根据《中华人民共和国无线电管理条例》和有关法律、行政法规，结合本省实际，制定本条例。
并列立法目的与制定依据
-/
def check_7afb6123e475_1 : Rule :=
  ⟨"加强无线电管理", "维护空中电波秩序", ["有效利用无线电频谱资源", "促进经济社会高质量发展"], (some "根据《中华人民共和国无线电管理条例》和有关法律、行政法规"), (some "结合本省实际")⟩
theorem rule_7afb6123e475_1 (e : Evidence) :
    review check_7afb6123e475_1 e = .allSupported ↔ aligned check_7afb6123e475_1 e :=
  allSupported_iff check_7afb6123e475_1 e
example : tests check_7afb6123e475_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《江西省无障碍环境建设条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440bbc01a1cee34ec10278
原文节选
第一条（节选）　为了实施《中华人民共和国无障碍环境建设法》及有关法律、行政法规，加强无障碍环境建设，结合本省实际，制定本条例。
并列立法目的及地方背景
-/
def check_5a223fca4f85_1 : Rule :=
  ⟨"实施《中华人民共和国无障碍环境建设法》及有关法律、行政法规", "加强无障碍环境建设", [], none, (some "结合本省实际")⟩
theorem rule_5a223fca4f85_1 (e : Evidence) :
    review check_5a223fca4f85_1 e = .allSupported ↔ aligned check_5a223fca4f85_1 e :=
  allSupported_iff check_5a223fca4f85_1 e
example : tests check_5a223fca4f85_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .allSupported, .allSupported, .wrongLocality, .pending] := by rfl

/- 《江西省机动车排气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff80818191d62db00191d9d364ec0a4c
原文节选
第一条（节选）　为了防治机动车排气污染，保护和改善大气环境，保障人体健康，根据《中华人民共和国大气污染防治法》《中华人民共和国道路交通安全法》等法律、行政法规的规定，结合本省实际，制定本条例。
并列立法目的与制定依据
-/
def check_3ba297b75882_1 : Rule :=
  ⟨"防治机动车排气污染", "保护和改善大气环境", ["保障人体健康"], (some "根据《中华人民共和国大气污染防治法》《中华人民共和国道路交通安全法》等法律、行政法规的规定"), (some "结合本省实际")⟩
theorem rule_3ba297b75882_1 (e : Evidence) :
    review check_3ba297b75882_1 e = .allSupported ↔ aligned check_3ba297b75882_1 e :=
  allSupported_iff check_3ba297b75882_1 e
example : tests check_3ba297b75882_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《江西省村民委员会选举办法》
https://flk.npc.gov.cn/detail?id=ff80818191d62db00191d996344f07c4
原文节选
第一条（节选）　为了规范村民委员会选举，保障村民依法行使民主权利，根据《中华人民共和国村民委员会组织法》和其他有关法律的规定，结合本省实际，制定本办法。
并列立法目的与制定依据
-/
def check_996a48c15d98_1 : Rule :=
  ⟨"规范村民委员会选举", "保障村民依法行使民主权利", [], (some "根据《中华人民共和国村民委员会组织法》和其他有关法律的规定"), (some "结合本省实际")⟩
theorem rule_996a48c15d98_1 (e : Evidence) :
    review check_996a48c15d98_1 e = .allSupported ↔ aligned check_996a48c15d98_1 e :=
  allSupported_iff check_996a48c15d98_1 e
example : tests check_996a48c15d98_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《江西省村镇规划建设管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128678b672642
原文节选
第一条（节选）　为加强村镇规划建设管理，改善村镇生产和生活环境，促进农村经济、社会和环境协调发展，加快本省城镇化进程，根据国家有关法律、法规，结合本省实际，制定本条例。
并列立法目的与制定依据
-/
def check_c1bc5351dba3_1 : Rule :=
  ⟨"加强村镇规划建设管理", "改善村镇生产和生活环境", ["促进农村经济、社会和环境协调发展", "加快本省城镇化进程"], (some "根据国家有关法律、法规"), (some "结合本省实际")⟩
theorem rule_c1bc5351dba3_1 (e : Evidence) :
    review check_c1bc5351dba3_1 e = .allSupported ↔ aligned check_c1bc5351dba3_1 e :=
  allSupported_iff check_c1bc5351dba3_1 e
example : tests check_c1bc5351dba3_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《江西省林产品质量安全条例》
https://flk.npc.gov.cn/detail?id=ff80818191d60d410191d99b640108b1
原文节选
第一条（节选）　为了保证林产品质量安全，保障公众身体健康，促进森林资源合理利用和林业产业可持续发展，根据《中华人民共和国森林法》《中华人民共和国农产品质量安全法》《中华人民共和国产品质量法》等有关法律、行政法规的规定，结合本省实际，制定本条例。
并列立法目的与制定依据
-/
def check_cf7acbb8e847_1 : Rule :=
  ⟨"保证林产品质量安全", "保障公众身体健康", ["促进森林资源合理利用和林业产业可持续发展"], (some "根据《中华人民共和国森林法》《中华人民共和国农产品质量安全法》《中华人民共和国产品质量法》等有关法律、行政法规的规定"), (some "结合本省实际")⟩
theorem rule_cf7acbb8e847_1 (e : Evidence) :
    review check_cf7acbb8e847_1 e = .allSupported ↔ aligned check_cf7acbb8e847_1 e :=
  allSupported_iff check_cf7acbb8e847_1 e
example : tests check_cf7acbb8e847_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《江西省标准化条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d430176ac4b3fc93719
原文节选
第一条（节选）　为了加强本省标准化工作，发挥标准在技术进步、经济发展、社会治理和生态环境保护中的规范、引领及推动作用，根据《中华人民共和国标准化法》等法律、行政法规的规定，结合本省实际，制定本条例。
并列立法目的与制定依据
-/
def check_21da0d8f9015_1 : Rule :=
  ⟨"加强本省标准化工作", "发挥标准在技术进步、经济发展、社会治理和生态环境保护中的规范、引领及推动作用", [], (some "根据《中华人民共和国标准化法》等法律、行政法规的规定"), (some "结合本省实际")⟩
theorem rule_21da0d8f9015_1 (e : Evidence) :
    review check_21da0d8f9015_1 e = .allSupported ↔ aligned check_21da0d8f9015_1 e :=
  allSupported_iff check_21da0d8f9015_1 e
example : tests check_21da0d8f9015_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《江西省档案条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72d6e019a382cbe9d4ded
原文节选
第一条（节选）　为了加强档案管理，规范档案收集、整理工作，有效保护和利用档案，提高档案信息化建设水平，推进档案事业现代化，服务保障经济社会高质量发展，根据《中华人民共和国档案法》、《中华人民共和国档案法实施条例》等法律、行政法规，结合本省实际，制定本条例。
并列立法目的与制定依据
-/
def check_df63097d177b_1 : Rule :=
  ⟨"加强档案管理", "规范档案收集、整理工作", ["有效保护和利用档案", "提高档案信息化建设水平", "推进档案事业现代化", "服务保障经济社会高质量发展"], (some "根据《中华人民共和国档案法》、《中华人民共和国档案法实施条例》等法律、行政法规"), (some "结合本省实际")⟩
theorem rule_df63097d177b_1 (e : Evidence) :
    review check_df63097d177b_1 e = .allSupported ↔ aligned check_df63097d177b_1 e :=
  allSupported_iff check_df63097d177b_1 e
example : tests check_df63097d177b_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《江西省森林公园条例》
https://flk.npc.gov.cn/detail?id=ff80818191d60d410191d9d702670b3c
原文节选
第一条（节选）　为了规范森林公园的建设和管理，有效保护和合理利用森林资源，发展森林旅游业，建设生态文明，根据《中华人民共和国森林法》等法律、行政法规的规定，结合本省实际，制定本条例。
并列立法目的与制定依据
-/
def check_afc61c98027f_1 : Rule :=
  ⟨"规范森林公园的建设和管理", "有效保护和合理利用森林资源", ["发展森林旅游业", "建设生态文明"], (some "根据《中华人民共和国森林法》等法律、行政法规的规定"), (some "结合本省实际")⟩
theorem rule_afc61c98027f_1 (e : Evidence) :
    review check_afc61c98027f_1 e = .allSupported ↔ aligned check_afc61c98027f_1 e :=
  allSupported_iff check_afc61c98027f_1 e
example : tests check_afc61c98027f_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《江西省森林条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612864bb8f23a9
原文节选
第一条（节选）　为了保护、培育和合理利用森林资源，充分发挥森林的生态效益、经济效益和社会效益，促进林业全面、协调、可持续发展，根据《中华人民共和国森林法》（以下简称《森林法》）、《中华人民共和国森林法实施条例》（以下简称《森林法实施条例》）等法律、行政法规的规定，结合本省实际，制定本条例。
并列立法目的与制定依据
-/
def check_793c1186639c_1 : Rule :=
  ⟨"保护、培育和合理利用森林资源", "充分发挥森林的生态效益、经济效益和社会效益", ["促进林业全面、协调、可持续发展"], (some "根据《中华人民共和国森林法》（以下简称《森林法》）、《中华人民共和国森林法实施条例》（以下简称《森林法实施条例》）等法律、行政法规的规定"), (some "结合本省实际")⟩
theorem rule_793c1186639c_1 (e : Evidence) :
    review check_793c1186639c_1 e = .allSupported ↔ aligned check_793c1186639c_1 e :=
  allSupported_iff check_793c1186639c_1 e
example : tests check_793c1186639c_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《江西省森林防火条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161285919651879
原文节选
第一条（节选）　为了有效预防和扑救森林火灾，保障人民生命财产安全，保护森林资源，维护生态安全，根据《中华人民共和国森林法》和国务院《森林防火条例》等有关法律、行政法规的规定，结合本省实际，制定本条例。
并列立法目的与制定依据
-/
def check_06fceebdb4c2_1 : Rule :=
  ⟨"有效预防和扑救森林火灾", "保障人民生命财产安全", ["保护森林资源", "维护生态安全"], (some "根据《中华人民共和国森林法》和国务院《森林防火条例》等有关法律、行政法规的规定"), (some "结合本省实际")⟩
theorem rule_06fceebdb4c2_1 (e : Evidence) :
    review check_06fceebdb4c2_1 e = .allSupported ↔ aligned check_06fceebdb4c2_1 e :=
  allSupported_iff check_06fceebdb4c2_1 e
example : tests check_06fceebdb4c2_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《江西省民办教育促进条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127fe77583f9f
原文节选
第一条（节选）　为促进民办教育事业健康发展，维护民办学校和受教育者的合法权益，根据《中华人民共和国民办教育促进法》和《中华人民共和国民办教育促进法实施条例》等有关法律、行政法规的规定，结合本省实际，制定本条例。
并列立法目的与制定依据
-/
def check_f367c1328ca0_1 : Rule :=
  ⟨"促进民办教育事业健康发展", "维护民办学校和受教育者的合法权益", [], (some "根据《中华人民共和国民办教育促进法》和《中华人民共和国民办教育促进法实施条例》等有关法律、行政法规的规定"), (some "结合本省实际")⟩
theorem rule_f367c1328ca0_1 (e : Evidence) :
    review check_f367c1328ca0_1 e = .allSupported ↔ aligned check_f367c1328ca0_1 e :=
  allSupported_iff check_f367c1328ca0_1 e
example : tests check_f367c1328ca0_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《江西省民营经济促进条例》
https://flk.npc.gov.cn/detail?id=ff808181a1cf04ce01a21c366b2a44a6
原文节选
第一条（节选）　为了实施《中华人民共和国民营经济促进法》，优化民营经济发展环境，发挥民营经济在推进社会主义现代化江西建设中的重要作用，结合本省实际，制定本条例。
并列立法目的及地方背景
-/
def check_5d38638ae8f6_1 : Rule :=
  ⟨"实施《中华人民共和国民营经济促进法》", "优化民营经济发展环境", ["发挥民营经济在推进社会主义现代化江西建设中的重要作用"], none, (some "结合本省实际")⟩
theorem rule_5d38638ae8f6_1 (e : Evidence) :
    review check_5d38638ae8f6_1 e = .allSupported ↔ aligned check_5d38638ae8f6_1 e :=
  allSupported_iff check_5d38638ae8f6_1 e
example : tests check_5d38638ae8f6_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .allSupported, .allSupported, .wrongLocality, .pending] := by rfl

/- 《江西省气候资源保护和利用条例》
https://flk.npc.gov.cn/detail?id=ff8081818364d9030183776c42cb20df
原文节选
第一条（节选）　为了有效保护和合理利用气候资源，推进生态文明建设，促进经济社会全面、协调、可持续发展，根据《中华人民共和国气象法》《中华人民共和国可再生能源法》和国务院《气象灾害防御条例》等法律、行政法规的规定，结合本省实际，制定本条例。
并列立法目的与制定依据
-/
def check_0e237a72c83b_1 : Rule :=
  ⟨"有效保护和合理利用气候资源", "推进生态文明建设", ["促进经济社会全面、协调、可持续发展"], (some "根据《中华人民共和国气象法》《中华人民共和国可再生能源法》和国务院《气象灾害防御条例》等法律、行政法规的规定"), (some "结合本省实际")⟩
theorem rule_0e237a72c83b_1 (e : Evidence) :
    review check_0e237a72c83b_1 e = .allSupported ↔ aligned check_0e237a72c83b_1 e :=
  allSupported_iff check_0e237a72c83b_1 e
example : tests check_0e237a72c83b_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《江西省水产种苗管理条例》
https://flk.npc.gov.cn/detail?id=ff80818191d616940191d9aad5d40964
原文节选
第一条（节选）　为保护和合理利用水产种质资源，加强水产种苗生产、经营管理，保障水产种苗质量，防止疫病传播，维护生产者、经营者和使用者的合法权益，促进水产业持续健康发展，根据《中华人民共和国渔业法》及其他有关法律、法规的规定，结合本省实际，制定本条例。
并列立法目的与制定依据
-/
def check_e4d6dc9cb056_1 : Rule :=
  ⟨"保护和合理利用水产种质资源", "加强水产种苗生产、经营管理", ["保障水产种苗质量", "防止疫病传播", "维护生产者、经营者和使用者的合法权益", "促进水产业持续健康发展"], (some "根据《中华人民共和国渔业法》及其他有关法律、法规的规定"), (some "结合本省实际")⟩
theorem rule_e4d6dc9cb056_1 (e : Evidence) :
    review check_e4d6dc9cb056_1 e = .allSupported ↔ aligned check_e4d6dc9cb056_1 e :=
  allSupported_iff check_e4d6dc9cb056_1 e
example : tests check_e4d6dc9cb056_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《江西省水利工程条例》
https://flk.npc.gov.cn/detail?id=ff80818191d616940191d9ab32ba0965
原文节选
第一条（节选）　为加强水利工程管理，保障水利工程的安全与正常运行，发挥水利工程的功能和效益，适应经济建设和社会发展的需要，根据《中华人民共和国水法》和其他有关法律、行政法规的规定，结合本省实际，制定本条例。
并列立法目的与制定依据
-/
def check_1719c6a94816_1 : Rule :=
  ⟨"加强水利工程管理", "保障水利工程的安全与正常运行", ["发挥水利工程的功能和效益", "适应经济建设和社会发展的需要"], (some "根据《中华人民共和国水法》和其他有关法律、行政法规的规定"), (some "结合本省实际")⟩
theorem rule_1719c6a94816_1 (e : Evidence) :
    review check_1719c6a94816_1 e = .allSupported ↔ aligned check_1719c6a94816_1 e :=
  allSupported_iff check_1719c6a94816_1 e
example : tests check_1719c6a94816_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《江西省水资源条例》
https://flk.npc.gov.cn/detail?id=ff8081818bd2739d018bdc1136eb3402
原文节选
第一条（节选）　为了合理开发、利用、节约、保护和管理水资源，防治水害，发挥水资源的综合效益，实现水资源的可持续利用，适应国民经济和社会发展的需要，促进水生态文明建设，根据《中华人民共和国水法》等有关法律、行政法规的规定，结合本省实际，制定本条例。
并列立法目的与制定依据
-/
def check_a0bbe7789089_1 : Rule :=
  ⟨"合理开发、利用、节约、保护和管理水资源", "防治水害", ["发挥水资源的综合效益", "实现水资源的可持续利用", "适应国民经济和社会发展的需要", "促进水生态文明建设"], (some "根据《中华人民共和国水法》等有关法律、行政法规的规定"), (some "结合本省实际")⟩
theorem rule_a0bbe7789089_1 (e : Evidence) :
    review check_a0bbe7789089_1 e = .allSupported ↔ aligned check_a0bbe7789089_1 e :=
  allSupported_iff check_a0bbe7789089_1 e
example : tests check_a0bbe7789089_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《江西省水路交通条例》
https://flk.npc.gov.cn/detail?id=ff8081818bd266a3018bdc0fd4163de9
原文节选
第一条（节选）　为了有效保护和合理利用水运资源，维护水路交通秩序，保障水路交通安全畅通，促进水路交通事业发展，根据《中华人民共和国航道法》《中华人民共和国港口法》《中华人民共和国内河交通安全管理条例》等法律、行政法规，结合本省实际，制定本条例。
并列立法目的与制定依据
-/
def check_44737141bb83_1 : Rule :=
  ⟨"有效保护和合理利用水运资源", "维护水路交通秩序", ["保障水路交通安全畅通", "促进水路交通事业发展"], (some "根据《中华人民共和国航道法》《中华人民共和国港口法》《中华人民共和国内河交通安全管理条例》等法律、行政法规"), (some "结合本省实际")⟩
theorem rule_44737141bb83_1 (e : Evidence) :
    review check_44737141bb83_1 e = .allSupported ↔ aligned check_44737141bb83_1 e :=
  allSupported_iff check_44737141bb83_1 e
example : tests check_44737141bb83_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《江西省污染源自动监测数据管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01960f2a513731ec
原文节选
第一条（节选）　为了加强污染源自动监测数据管理，提高自动监测数据质量，促进自动监测数据应用，推动污染源达标排放，改善生态环境，根据《中华人民共和国环境保护法》、《中华人民共和国水污染防治法》、《中华人民共和国大气污染防治法》和《排污许可管理条例》等法律、行政法规，结合本省实际，制定本条例。
并列立法目的与制定依据
-/
def check_323badb83ed1_1 : Rule :=
  ⟨"加强污染源自动监测数据管理", "提高自动监测数据质量", ["促进自动监测数据应用", "推动污染源达标排放", "改善生态环境"], (some "根据《中华人民共和国环境保护法》、《中华人民共和国水污染防治法》、《中华人民共和国大气污染防治法》和《排污许可管理条例》等法律、行政法规"), (some "结合本省实际")⟩
theorem rule_323badb83ed1_1 (e : Evidence) :
    review check_323badb83ed1_1 e = .allSupported ↔ aligned check_323badb83ed1_1 e :=
  allSupported_iff check_323badb83ed1_1 e
example : tests check_323badb83ed1_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《江西省河道管理条例》
https://flk.npc.gov.cn/detail?id=ff80818191d62db001920ad7799d24ce
原文节选
第一条（节选）　为加强河道管理，保障防洪安全，发挥江河湖泊的综合效益，根据《中华人民共和国水法》和《中华人民共和国河道管理条例》，结合本省实际，制定本条例。
并列立法目的与制定依据
-/
def check_228549236539_1 : Rule :=
  ⟨"加强河道管理", "保障防洪安全", ["发挥江河湖泊的综合效益"], (some "根据《中华人民共和国水法》和《中华人民共和国河道管理条例》"), (some "结合本省实际")⟩
theorem rule_228549236539_1 (e : Evidence) :
    review check_228549236539_1 e = .allSupported ↔ aligned check_228549236539_1 e :=
  allSupported_iff check_228549236539_1 e
example : tests check_228549236539_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《江西省河道采砂管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697249019bc4cdbb9035a0
原文节选
第一条（节选）　为了加强河道采砂管理，保护河道生态环境，保障防洪、通航和供水安全，发挥河道综合功能，根据《中华人民共和国水法》《中华人民共和国河道管理条例》等有关法律、行政法规的规定，结合本省实际，制定本条例。
并列立法目的与制定依据
-/
def check_7414f8ad09ff_1 : Rule :=
  ⟨"加强河道采砂管理", "保护河道生态环境", ["保障防洪、通航和供水安全", "发挥河道综合功能"], (some "根据《中华人民共和国水法》《中华人民共和国河道管理条例》等有关法律、行政法规的规定"), (some "结合本省实际")⟩
theorem rule_7414f8ad09ff_1 (e : Evidence) :
    review check_7414f8ad09ff_1 e = .allSupported ↔ aligned check_7414f8ad09ff_1 e :=
  allSupported_iff check_7414f8ad09ff_1 e
example : tests check_7414f8ad09ff_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《江西省法律援助条例》
https://flk.npc.gov.cn/detail?id=ff8081818bd266a3018bdc0b516f3db3
原文节选
第一条（节选）　为了规范和促进法律援助工作，保障公民和有关当事人的合法权益，维护社会公平正义，根据《中华人民共和国法律援助法》等法律、行政法规的规定，结合本省实际，制定本条例。
并列立法目的与制定依据
-/
def check_95320414b178_1 : Rule :=
  ⟨"规范和促进法律援助工作", "保障公民和有关当事人的合法权益", ["维护社会公平正义"], (some "根据《中华人民共和国法律援助法》等法律、行政法规的规定"), (some "结合本省实际")⟩
theorem rule_95320414b178_1 (e : Evidence) :
    review check_95320414b178_1 e = .allSupported ↔ aligned check_95320414b178_1 e :=
  allSupported_iff check_95320414b178_1 e
example : tests check_95320414b178_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《江西省消防条例》
https://flk.npc.gov.cn/detail?id=ff80818191d6169401920ac966740cd3
原文节选
第一条（节选）　为了预防火灾和减少火灾危害，加强应急救援工作，保护人身、财产安全，维护公共安全，根据《中华人民共和国消防法》和相关法律、行政法规的规定，结合本省实际，制定本条例。
并列立法目的与制定依据
-/
def check_af7a4912421b_1 : Rule :=
  ⟨"预防火灾和减少火灾危害", "加强应急救援工作", ["保护人身、财产安全", "维护公共安全"], (some "根据《中华人民共和国消防法》和相关法律、行政法规的规定"), (some "结合本省实际")⟩
theorem rule_af7a4912421b_1 (e : Evidence) :
    review check_af7a4912421b_1 e = .allSupported ↔ aligned check_af7a4912421b_1 e :=
  allSupported_iff check_af7a4912421b_1 e
example : tests check_af7a4912421b_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《江西省渔业条例》
https://flk.npc.gov.cn/detail?id=ff8081818364da1401837770fbec3da5
原文节选
第一条（节选）　为了加强渔业资源的保护、增殖、开发和合理利用，发展人工养殖，维护渔业生产者的合法权益，保障水产品质量安全，促进渔业的可持续发展，根据《中华人民共和国渔业法》等法律、行政法规的规定，结合本省实际，制定本条例。
并列立法目的与制定依据
-/
def check_1aa3b7c3a431_1 : Rule :=
  ⟨"加强渔业资源的保护、增殖、开发和合理利用", "发展人工养殖", ["维护渔业生产者的合法权益", "保障水产品质量安全", "促进渔业的可持续发展"], (some "根据《中华人民共和国渔业法》等法律、行政法规的规定"), (some "结合本省实际")⟩
theorem rule_1aa3b7c3a431_1 (e : Evidence) :
    review check_1aa3b7c3a431_1 e = .allSupported ↔ aligned check_1aa3b7c3a431_1 e :=
  allSupported_iff check_1aa3b7c3a431_1 e
example : tests check_1aa3b7c3a431_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《江西省湖泊保护条例》
https://flk.npc.gov.cn/detail?id=ff80818191d60d4101920ad794f93bfe
原文节选
第一条（节选）　为了加强湖泊保护，防止湖泊面积减少和水体污染，保障湖泊功能，维护和改善湖泊生态环境，合理利用湖泊资源，根据《中华人民共和国水法》《中华人民共和国环境保护法》《中华人民共和国水污染防治法》等有关法律、行政法规的规定，结合本省实际，制定本条例。
并列立法目的与制定依据
-/
def check_9fd83f97aa05_1 : Rule :=
  ⟨"加强湖泊保护", "防止湖泊面积减少和水体污染", ["保障湖泊功能", "维护和改善湖泊生态环境", "合理利用湖泊资源"], (some "根据《中华人民共和国水法》《中华人民共和国环境保护法》《中华人民共和国水污染防治法》等有关法律、行政法规的规定"), (some "结合本省实际")⟩
theorem rule_9fd83f97aa05_1 (e : Evidence) :
    review check_9fd83f97aa05_1 e = .allSupported ↔ aligned check_9fd83f97aa05_1 e :=
  allSupported_iff check_9fd83f97aa05_1 e
example : tests check_9fd83f97aa05_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《江西省烟草专卖条例》
https://flk.npc.gov.cn/detail?id=ff808181922891870192796cfcd31063
原文节选
第一条（节选）　为加强烟草专卖管理，提高烟草制品质量，维护消费者权益，保证国家和地方财政收入，根据《中华人民共和国烟草专卖法》和《中华人民共和国烟草专卖法实施条例》，结合本省实际，制定本条例。
并列立法目的与制定依据
-/
def check_e30e448815a4_1 : Rule :=
  ⟨"加强烟草专卖管理", "提高烟草制品质量", ["维护消费者权益", "保证国家和地方财政收入"], (some "根据《中华人民共和国烟草专卖法》和《中华人民共和国烟草专卖法实施条例》"), (some "结合本省实际")⟩
theorem rule_e30e448815a4_1 (e : Evidence) :
    review check_e30e448815a4_1 e = .allSupported ↔ aligned check_e30e448815a4_1 e :=
  allSupported_iff check_e30e448815a4_1 e
example : tests check_e30e448815a4_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《江西省物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697220019bc4daf9611464
原文节选
第一条（节选）　为了规范物业管理活动，维护业主和物业服务企业的合法权益，改善人民群众的生活和工作环境，根据《中华人民共和国民法典》和国务院《物业管理条例》等法律、行政法规的规定，结合本省实际，制定本条例。
并列立法目的与制定依据
-/
def check_6f620ce6e5e2_1 : Rule :=
  ⟨"规范物业管理活动", "维护业主和物业服务企业的合法权益", ["改善人民群众的生活和工作环境"], (some "根据《中华人民共和国民法典》和国务院《物业管理条例》等法律、行政法规的规定"), (some "结合本省实际")⟩
theorem rule_6f620ce6e5e2_1 (e : Evidence) :
    review check_6f620ce6e5e2_1 e = .allSupported ↔ aligned check_6f620ce6e5e2_1 e :=
  allSupported_iff check_6f620ce6e5e2_1 e
example : tests check_6f620ce6e5e2_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《江西省特种设备安全条例》
https://flk.npc.gov.cn/detail?id=ff80818191d62db00191d9acb03608ef
原文节选
第一条（节选）　为了加强特种设备安全工作，预防特种设备事故，保障人身和财产安全，促进经济社会发展，根据《中华人民共和国特种设备安全法》和其他有关法律、行政法规的规定，结合本省实际，制定本条例。
并列立法目的与制定依据
-/
def check_b111b306bc3f_1 : Rule :=
  ⟨"加强特种设备安全工作", "预防特种设备事故", ["保障人身和财产安全", "促进经济社会发展"], (some "根据《中华人民共和国特种设备安全法》和其他有关法律、行政法规的规定"), (some "结合本省实际")⟩
theorem rule_b111b306bc3f_1 (e : Evidence) :
    review check_b111b306bc3f_1 e = .allSupported ↔ aligned check_b111b306bc3f_1 e :=
  allSupported_iff check_b111b306bc3f_1 e
example : tests check_b111b306bc3f_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《江西省环境污染防治条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612853c2c91356
原文节选
第一条（节选）　为防治环境污染，保护和改善生活环境与生态环境，建设绿色生态江西，促进经济社会全面、协调、可持续发展，根据《中华人民共和国环境保护法》和其他有关法律、行政法规的规定，结合本省实际，制定本条例。
并列立法目的与制定依据
-/
def check_d9d8aef24565_1 : Rule :=
  ⟨"防治环境污染", "保护和改善生活环境与生态环境", ["建设绿色生态江西", "促进经济社会全面、协调、可持续发展"], (some "根据《中华人民共和国环境保护法》和其他有关法律、行政法规的规定"), (some "结合本省实际")⟩
theorem rule_d9d8aef24565_1 (e : Evidence) :
    review check_d9d8aef24565_1 e = .allSupported ↔ aligned check_d9d8aef24565_1 e :=
  allSupported_iff check_d9d8aef24565_1 e
example : tests check_d9d8aef24565_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《江西省生活垃圾管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817d7e729d017d7f3e58e50333
原文节选
第一条（节选）　为了加强生活垃圾管理，改善城乡人居环境，保障公众健康，推进生态文明建设，促进经济社会可持续发展，根据《中华人民共和国固体废物污染环境防治法》《中华人民共和国循环经济促进法》和国务院《城市市容和环境卫生管理条例》等法律、行政法规，结合本省实际，制定本条例。
并列立法目的与制定依据
-/
def check_65e1f07e5d9b_1 : Rule :=
  ⟨"加强生活垃圾管理", "改善城乡人居环境", ["保障公众健康", "推进生态文明建设", "促进经济社会可持续发展"], (some "根据《中华人民共和国固体废物污染环境防治法》《中华人民共和国循环经济促进法》和国务院《城市市容和环境卫生管理条例》等法律、行政法规"), (some "结合本省实际")⟩
theorem rule_65e1f07e5d9b_1 (e : Evidence) :
    review check_65e1f07e5d9b_1 e = .allSupported ↔ aligned check_65e1f07e5d9b_1 e :=
  allSupported_iff check_65e1f07e5d9b_1 e
example : tests check_65e1f07e5d9b_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《江西省电动自行车消防安全管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697220019bd44f06946a1f
原文节选
第一条（节选）　为了加强电动自行车消防安全管理，预防和减少电动自行车火灾事故发生，保障人民群众生命财产安全，维护公共安全，根据《中华人民共和国消防法》、《中华人民共和国产品质量法》等法律、行政法规，结合本省实际，制定本条例。
并列立法目的与制定依据
-/
def check_f06651661462_1 : Rule :=
  ⟨"加强电动自行车消防安全管理", "预防和减少电动自行车火灾事故发生", ["保障人民群众生命财产安全", "维护公共安全"], (some "根据《中华人民共和国消防法》、《中华人民共和国产品质量法》等法律、行政法规"), (some "结合本省实际")⟩
theorem rule_f06651661462_1 (e : Evidence) :
    review check_f06651661462_1 e = .allSupported ↔ aligned check_f06651661462_1 e :=
  allSupported_iff check_f06651661462_1 e
example : tests check_f06651661462_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《江西省矛盾纠纷多元化解条例》
https://flk.npc.gov.cn/detail?id=ff8081817dc68a44017ddb01c44922ce
原文节选
第一条（节选）　为了促进和规范矛盾纠纷多元化解工作，保障当事人合法权益，维护社会和谐稳定，完善社会治理体系，根据有关法律、行政法规，结合本省实际，制定本条例。
并列立法目的与制定依据
-/
def check_0c592052d1b8_1 : Rule :=
  ⟨"促进和规范矛盾纠纷多元化解工作", "保障当事人合法权益", ["维护社会和谐稳定", "完善社会治理体系"], (some "根据有关法律、行政法规"), (some "结合本省实际")⟩
theorem rule_0c592052d1b8_1 (e : Evidence) :
    review check_0c592052d1b8_1 e = .allSupported ↔ aligned check_0c592052d1b8_1 e :=
  allSupported_iff check_0c592052d1b8_1 e
example : tests check_0c592052d1b8_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《江西省矿产资源管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127ef13e72ee7
原文节选
第一条（节选）　为了加强矿产资源规划、勘查、开采和保护，促进矿业可持续发展，根据《中华人民共和国矿产资源法》等有关法律、行政法规的规定，结合本省实际，制定本条例。
并列立法目的与制定依据
-/
def check_bf45389dc0e3_1 : Rule :=
  ⟨"加强矿产资源规划、勘查、开采和保护", "促进矿业可持续发展", [], (some "根据《中华人民共和国矿产资源法》等有关法律、行政法规的规定"), (some "结合本省实际")⟩
theorem rule_bf45389dc0e3_1 (e : Evidence) :
    review check_bf45389dc0e3_1 e = .allSupported ↔ aligned check_bf45389dc0e3_1 e :=
  allSupported_iff check_bf45389dc0e3_1 e
example : tests check_bf45389dc0e3_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《江西省社会保障卡一卡通条例》
https://flk.npc.gov.cn/detail?id=ff808181864a5e4501864f28cabe1838
原文节选
第一条（节选）　为了推动社会保障卡综合应用，推进政务服务数字化、便民化，提升公共服务能力，根据国家有关规定，结合本省实际，制定本条例。
并列立法目的与制定依据
-/
def check_d885dd701812_1 : Rule :=
  ⟨"推动社会保障卡综合应用", "推进政务服务数字化、便民化", ["提升公共服务能力"], (some "根据国家有关规定"), (some "结合本省实际")⟩
theorem rule_d885dd701812_1 (e : Evidence) :
    review check_d885dd701812_1 e = .allSupported ↔ aligned check_d885dd701812_1 e :=
  allSupported_iff check_d885dd701812_1 e
example : tests check_d885dd701812_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《江西省社会科学普及条例》
https://flk.npc.gov.cn/detail?id=ff80818191d60d4101920aa654ac3b78
原文节选
第一条（节选）　为了加强和规范社会科学普及工作，提高全体公民的社会科学文化素质，促进人与社会的全面发展，根据有关法律、行政法规的规定，结合本省实际，制定本条例。
并列立法目的与制定依据
-/
def check_3812f88f3c4d_1 : Rule :=
  ⟨"加强和规范社会科学普及工作", "提高全体公民的社会科学文化素质", ["促进人与社会的全面发展"], (some "根据有关法律、行政法规的规定"), (some "结合本省实际")⟩
theorem rule_3812f88f3c4d_1 (e : Evidence) :
    review check_3812f88f3c4d_1 e = .allSupported ↔ aligned check_3812f88f3c4d_1 e :=
  allSupported_iff check_3812f88f3c4d_1 e
example : tests check_3812f88f3c4d_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《江西省科学技术普及条例》
https://flk.npc.gov.cn/detail?id=ff80818191d62db001920ac8a1eb249c
原文节选
第一条（节选）　为了实施科教兴赣战略和可持续发展战略，加强科学技术普及工作，提高公民的科学文化素质，增强自主创新能力，推动经济发展和社会进步，根据《中华人民共和国科学技术普及法》和其他有关法律、行政法规，结合本省实际，制定本条例。
并列立法目的与制定依据
-/
def check_3e9b7ef3c1a1_1 : Rule :=
  ⟨"实施科教兴赣战略和可持续发展战略", "加强科学技术普及工作", ["提高公民的科学文化素质", "增强自主创新能力", "推动经济发展和社会进步"], (some "根据《中华人民共和国科学技术普及法》和其他有关法律、行政法规"), (some "结合本省实际")⟩
theorem rule_3e9b7ef3c1a1_1 (e : Evidence) :
    review check_3e9b7ef3c1a1_1 e = .allSupported ↔ aligned check_3e9b7ef3c1a1_1 e :=
  allSupported_iff check_3e9b7ef3c1a1_1 e
example : tests check_3e9b7ef3c1a1_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《江西省科技创新促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818d170a71018d1a5d4e120877
原文节选
第一条（节选）　为了全面促进科技创新，增强自主创新能力，加快科技创新成果向现实生产力转化，推动科技创新支撑和引领经济社会高质量发展，根据《中华人民共和国科学技术进步法》等有关法律、行政法规，结合本省实际，制定本条例。
并列立法目的与制定依据
-/
def check_c0971a342a03_1 : Rule :=
  ⟨"全面促进科技创新", "增强自主创新能力", ["加快科技创新成果向现实生产力转化", "推动科技创新支撑和引领经济社会高质量发展"], (some "根据《中华人民共和国科学技术进步法》等有关法律、行政法规"), (some "结合本省实际")⟩
theorem rule_c0971a342a03_1 (e : Evidence) :
    review check_c0971a342a03_1 e = .allSupported ↔ aligned check_c0971a342a03_1 e :=
  allSupported_iff check_c0971a342a03_1 e
example : tests check_c0971a342a03_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《江西省税费保障条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72aa4019a32d6db084433
原文节选
第一条（节选）　为了加强税费服务和征管，保护纳税人、缴费人、扣缴义务人等税务行政相对人合法权益，提高税费治理能力，优化营商环境，推动经济社会高质量发展，根据《中华人民共和国税收征收管理法》、《中华人民共和国社会保险法》等有关法律、行政法规，结合本省实际，制定本条例。
并列立法目的与制定依据
-/
def check_10edd4804f41_1 : Rule :=
  ⟨"加强税费服务和征管", "保护纳税人、缴费人、扣缴义务人等税务行政相对人合法权益", ["提高税费治理能力", "优化营商环境", "推动经济社会高质量发展"], (some "根据《中华人民共和国税收征收管理法》、《中华人民共和国社会保险法》等有关法律、行政法规"), (some "结合本省实际")⟩
theorem rule_10edd4804f41_1 (e : Evidence) :
    review check_10edd4804f41_1 e = .allSupported ↔ aligned check_10edd4804f41_1 e :=
  allSupported_iff check_10edd4804f41_1 e
example : tests check_10edd4804f41_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《江西省突发事件应对条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a08a84c4b25336
原文节选
第一条（节选）　为了实施《中华人民共和国突发事件应对法》（以下简称突发事件应对法），推进平安江西建设，结合本省实际，制定本条例。
并列立法目的及地方背景
-/
def check_1732def05704_1 : Rule :=
  ⟨"实施《中华人民共和国突发事件应对法》（以下简称突发事件应对法）", "推进平安江西建设", [], none, (some "结合本省实际")⟩
theorem rule_1732def05704_1 (e : Evidence) :
    review check_1732def05704_1 e = .allSupported ↔ aligned check_1732def05704_1 e :=
  allSupported_iff check_1732def05704_1 e
example : tests check_1732def05704_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .allSupported, .allSupported, .wrongLocality, .pending] := by rfl

/- 《江西省立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01960f19f7e73062
原文节选
第一条（节选）　为了规范地方立法活动，提高立法质量，发挥立法的引领和推动作用，全面推进依法治省，建设法治江西，根据《中华人民共和国立法法》和有关法律，结合本省实际，制定本条例。
并列立法目的与制定依据
-/
def check_797d3d25c0f4_1 : Rule :=
  ⟨"规范地方立法活动", "提高立法质量", ["发挥立法的引领和推动作用", "全面推进依法治省", "建设法治江西"], (some "根据《中华人民共和国立法法》和有关法律"), (some "结合本省实际")⟩
theorem rule_797d3d25c0f4_1 (e : Evidence) :
    review check_797d3d25c0f4_1 e = .allSupported ↔ aligned check_797d3d25c0f4_1 e :=
  allSupported_iff check_797d3d25c0f4_1 e
example : tests check_797d3d25c0f4_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《江西省统计管理条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72d6e019a2f8ea4bc26ee
原文节选
第一条（节选）　为了加强统计管理，保障统计资料的真实性、准确性、完整性和及时性，根据《中华人民共和国统计法》《中华人民共和国统计法实施条例》等法律、行政法规，结合本省实际情况，制定本条例。
并列立法目的与制定依据
-/
def check_a56f8a6a5c0d_1 : Rule :=
  ⟨"加强统计管理", "保障统计资料的真实性、准确性、完整性和及时性", [], (some "根据《中华人民共和国统计法》《中华人民共和国统计法实施条例》等法律、行政法规"), (some "结合本省实际情况")⟩
theorem rule_a56f8a6a5c0d_1 (e : Evidence) :
    review check_a56f8a6a5c0d_1 e = .allSupported ↔ aligned check_a56f8a6a5c0d_1 e :=
  allSupported_iff check_a56f8a6a5c0d_1 e
example : tests check_a56f8a6a5c0d_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《江西省职业技能考核鉴定管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128266c2968f5
原文节选
第一条（节选）　为规范职业技能考核鉴定活动，推行职业资格证书制度，提高劳动者职业技能，根据《中华人民共和国劳动法》及其他有关法律、行政法规的规定，结合本省实际，制定本条例。
并列立法目的与制定依据
-/
def check_1ca409835cf5_1 : Rule :=
  ⟨"规范职业技能考核鉴定活动", "推行职业资格证书制度", ["提高劳动者职业技能"], (some "根据《中华人民共和国劳动法》及其他有关法律、行政法规的规定"), (some "结合本省实际")⟩
theorem rule_1ca409835cf5_1 (e : Evidence) :
    review check_1ca409835cf5_1 e = .allSupported ↔ aligned check_1ca409835cf5_1 e :=
  allSupported_iff check_1ca409835cf5_1 e
example : tests check_1ca409835cf5_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《江西省职工代表大会条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127eefd192ecf
原文节选
第一条（节选）　为加强基层民主政治建设，依法保障职工参与民主决策、民主管理、民主监督的权利，保护和调动广大职工的积极性、创造性，促进企业、事业单位以及其他组织健康发展，根据《中华人民共和国工会法》《中华人民共和国劳动法》和《中华人民共和国公司法》等有关法律、法规，结合本省实际，制定本条例。
并列立法目的与制定依据
-/
def check_e4717c4274ad_1 : Rule :=
  ⟨"加强基层民主政治建设", "依法保障职工参与民主决策、民主管理、民主监督的权利", ["保护和调动广大职工的积极性、创造性", "促进企业、事业单位以及其他组织健康发展"], (some "根据《中华人民共和国工会法》《中华人民共和国劳动法》和《中华人民共和国公司法》等有关法律、法规"), (some "结合本省实际")⟩
theorem rule_e4717c4274ad_1 (e : Evidence) :
    review check_e4717c4274ad_1 e = .allSupported ↔ aligned check_e4717c4274ad_1 e :=
  allSupported_iff check_e4717c4274ad_1 e
example : tests check_e4717c4274ad_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《江西省股份合作企业条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128701be42e38
原文节选
第一条（节选）　为适应社会主义市场经济体制，鼓励、引导和规范股份合作企业健康发展，保护其合法权益，根据国家有关法律、行政法规的规定，结合本省实际，制定本条例。
并列立法目的与制定依据
-/
def check_05dc7d1961b0_1 : Rule :=
  ⟨"适应社会主义市场经济体制", "鼓励、引导和规范股份合作企业健康发展", ["保护其合法权益"], (some "根据国家有关法律、行政法规的规定"), (some "结合本省实际")⟩
theorem rule_05dc7d1961b0_1 (e : Evidence) :
    review check_05dc7d1961b0_1 e = .allSupported ↔ aligned check_05dc7d1961b0_1 e :=
  allSupported_iff check_05dc7d1961b0_1 e
example : tests check_05dc7d1961b0_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《江西省自然资源监督检查条例》
https://flk.npc.gov.cn/detail?id=ff808181971b83ab0197c3abf12339d3
原文节选
第一条（节选）　为了加强自然资源监督检查工作，规范自然资源管理，根据《中华人民共和国土地管理法》、《中华人民共和国矿产资源法》、《中华人民共和国水法》等有关法律、行政法规，结合本省实际，制定本条例。
并列立法目的与制定依据
-/
def check_b5ac868be2cc_1 : Rule :=
  ⟨"加强自然资源监督检查工作", "规范自然资源管理", [], (some "根据《中华人民共和国土地管理法》、《中华人民共和国矿产资源法》、《中华人民共和国水法》等有关法律、行政法规"), (some "结合本省实际")⟩
theorem rule_b5ac868be2cc_1 (e : Evidence) :
    review check_b5ac868be2cc_1 e = .allSupported ↔ aligned check_b5ac868be2cc_1 e :=
  allSupported_iff check_b5ac868be2cc_1 e
example : tests check_b5ac868be2cc_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《江西省计量监督管理条例》
https://flk.npc.gov.cn/detail?id=ff80818191d60d410191d9d3c4a30b0e
原文节选
第一条（节选）　为加强计量监督管理，保障国家计量单位制的统一和量值准确可靠，保护消费者和经营者的合法权益，维护社会主义市场经济秩序，根据《中华人民共和国计量法》和其他有关法律、法规，结合本省实际，制定本条例。
并列立法目的与制定依据
-/
def check_43fb2cfbb66b_1 : Rule :=
  ⟨"加强计量监督管理", "保障国家计量单位制的统一和量值准确可靠", ["保护消费者和经营者的合法权益", "维护社会主义市场经济秩序"], (some "根据《中华人民共和国计量法》和其他有关法律、法规"), (some "结合本省实际")⟩
theorem rule_43fb2cfbb66b_1 (e : Evidence) :
    review check_43fb2cfbb66b_1 e = .allSupported ↔ aligned check_43fb2cfbb66b_1 e :=
  allSupported_iff check_43fb2cfbb66b_1 e
example : tests check_43fb2cfbb66b_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《江西省资源综合利用条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161286d2a322b88
原文节选
第一条（节选）　为了合理利用资源，提高资源综合利用效益，保护生态环境，促进经济和社会可持续发展，根据有关法律、法规，结合本省实际，制定本条例。
并列立法目的与制定依据
-/
def check_2df9c29578e6_1 : Rule :=
  ⟨"合理利用资源", "提高资源综合利用效益", ["保护生态环境", "促进经济和社会可持续发展"], (some "根据有关法律、法规"), (some "结合本省实际")⟩
theorem rule_2df9c29578e6_1 (e : Evidence) :
    review check_2df9c29578e6_1 e = .allSupported ↔ aligned check_2df9c29578e6_1 e :=
  allSupported_iff check_2df9c29578e6_1 e
example : tests check_2df9c29578e6_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《江西省道路运输条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161288c164f42b3
原文节选
第一条（节选）　为了维护道路运输市场秩序，保障道路运输安全，保护道路运输有关各方当事人的合法权益，促进道路运输业的健康发展，根据《中华人民共和国道路运输条例》和有关法律、行政法规的规定，结合本省实际，制定本条例。
并列立法目的与制定依据
-/
def check_27675f8628bd_1 : Rule :=
  ⟨"维护道路运输市场秩序", "保障道路运输安全", ["保护道路运输有关各方当事人的合法权益", "促进道路运输业的健康发展"], (some "根据《中华人民共和国道路运输条例》和有关法律、行政法规的规定"), (some "结合本省实际")⟩
theorem rule_27675f8628bd_1 (e : Evidence) :
    review check_27675f8628bd_1 e = .allSupported ↔ aligned check_27675f8628bd_1 e :=
  allSupported_iff check_27675f8628bd_1 e
example : tests check_27675f8628bd_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《江西省邮政条例》
https://flk.npc.gov.cn/detail?id=ff80818191d62db001920ad84c1224e2
原文节选
第一条（节选）　为了保障邮政普遍服务，加强对邮政市场的监督管理，维护邮政通信与信息安全，保护通信自由和通信秘密，保护用户合法权益，促进邮政业健康发展，适应经济社会发展和人民生活需要，根据《中华人民共和国邮政法》和其他有关法律、行政法规的规定，结合本省实际，制定本条例。
并列立法目的与制定依据
-/
def check_16f0dc247c9c_1 : Rule :=
  ⟨"保障邮政普遍服务", "加强对邮政市场的监督管理", ["维护邮政通信与信息安全", "保护通信自由和通信秘密", "保护用户合法权益", "促进邮政业健康发展", "适应经济社会发展和人民生活需要"], (some "根据《中华人民共和国邮政法》和其他有关法律、行政法规的规定"), (some "结合本省实际")⟩
theorem rule_16f0dc247c9c_1 (e : Evidence) :
    review check_16f0dc247c9c_1 e = .allSupported ↔ aligned check_16f0dc247c9c_1 e :=
  allSupported_iff check_16f0dc247c9c_1 e
example : tests check_16f0dc247c9c_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《江西省鄱阳湖流域总磷污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24e05b018ce85d9b1b6287
原文节选
第一条（节选）　为了加强总磷污染防治，保护和改善鄱阳湖流域生态环境，推进生态文明建设，根据《中华人民共和国水污染防治法》《中华人民共和国长江保护法》等有关法律、行政法规，结合实际，制定本条例。
并列立法目的与制定依据
-/
def check_cee3b18c0e6e_1 : Rule :=
  ⟨"加强总磷污染防治", "保护和改善鄱阳湖流域生态环境", ["推进生态文明建设"], (some "根据《中华人民共和国水污染防治法》《中华人民共和国长江保护法》等有关法律、行政法规"), (some "结合实际")⟩
theorem rule_cee3b18c0e6e_1 (e : Evidence) :
    review check_cee3b18c0e6e_1 e = .allSupported ↔ aligned check_cee3b18c0e6e_1 e :=
  allSupported_iff check_cee3b18c0e6e_1 e
example : tests check_cee3b18c0e6e_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《江西省采石取土管理办法》
https://flk.npc.gov.cn/detail?id=ff80818191d616940191d99424390835
原文节选
第一条（节选）　为加强采石取土的管理，合理利用资源，保护生态环境和自然景观，保护人民生命和财产安全，促进经济社会可持续发展，根据《中华人民共和国矿产资源法》《中华人民共和国水土保持法》和其他有关法律、法规的规定，结合本省实际，制定本办法。
并列立法目的与制定依据
-/
def check_def7f30fb3e0_1 : Rule :=
  ⟨"加强采石取土的管理", "合理利用资源", ["保护生态环境和自然景观", "保护人民生命和财产安全", "促进经济社会可持续发展"], (some "根据《中华人民共和国矿产资源法》《中华人民共和国水土保持法》和其他有关法律、法规的规定"), (some "结合本省实际")⟩
theorem rule_def7f30fb3e0_1 (e : Evidence) :
    review check_def7f30fb3e0_1 e = .allSupported ↔ aligned check_def7f30fb3e0_1 e :=
  allSupported_iff check_def7f30fb3e0_1 e
example : tests check_def7f30fb3e0_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《江西省长江船舶污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819dfcb2df019e163398d67bf2
原文节选
第一条（节选）　为了加强船舶污染防治，保护长江流域生态环境，推进生态文明建设，促进经济社会高质量发展，根据《中华人民共和国生态环境法典》、《中华人民共和国长江保护法》等法律、行政法规，结合本省实际，制定本条例。
并列立法目的与制定依据
-/
def check_9105903affcf_1 : Rule :=
  ⟨"加强船舶污染防治", "保护长江流域生态环境", ["推进生态文明建设", "促进经济社会高质量发展"], (some "根据《中华人民共和国生态环境法典》、《中华人民共和国长江保护法》等法律、行政法规"), (some "结合本省实际")⟩
theorem rule_9105903affcf_1 (e : Evidence) :
    review check_9105903affcf_1 e = .allSupported ↔ aligned check_9105903affcf_1 e :=
  allSupported_iff check_9105903affcf_1 e
example : tests check_9105903affcf_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《江西省非物质文化遗产条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127faa0003b71
原文节选
第一条（节选）　为了继承和弘扬优秀传统文化，加强非物质文化遗产保护、保存工作，根据《中华人民共和国非物质文化遗产法》和有关法律、行政法规的规定，结合本省实际，制定本条例。
并列立法目的与制定依据
-/
def check_116bace29055_1 : Rule :=
  ⟨"继承和弘扬优秀传统文化", "加强非物质文化遗产保护、保存工作", [], (some "根据《中华人民共和国非物质文化遗产法》和有关法律、行政法规的规定"), (some "结合本省实际")⟩
theorem rule_116bace29055_1 (e : Evidence) :
    review check_116bace29055_1 e = .allSupported ↔ aligned check_116bace29055_1 e :=
  allSupported_iff check_116bace29055_1 e
example : tests check_116bace29055_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《江西省非道路移动机械排气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff808181864a5e4501864f26209317ff
原文节选
第一条（节选）　为了防治非道路移动机械排气污染，保护和改善大气环境，保障公众健康，根据《中华人民共和国大气污染防治法》等法律、法规，结合本省实际，制定本条例。
并列立法目的与制定依据
-/
def check_272ee52d9bcb_1 : Rule :=
  ⟨"防治非道路移动机械排气污染", "保护和改善大气环境", ["保障公众健康"], (some "根据《中华人民共和国大气污染防治法》等法律、法规"), (some "结合本省实际")⟩
theorem rule_272ee52d9bcb_1 (e : Evidence) :
    review check_272ee52d9bcb_1 e = .allSupported ↔ aligned check_272ee52d9bcb_1 e :=
  allSupported_iff check_272ee52d9bcb_1 e
example : tests check_272ee52d9bcb_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《江西省食盐加碘消除碘缺乏危害管理条例》
https://flk.npc.gov.cn/detail?id=ff80818191d62db00191d9d7bbfb0a93
原文节选
第一条（节选）　为消除碘缺乏危害，保障公民的健康，提高人口素质，促进社会发展，根据国家有关法律、行政法规的规定，结合本省实际，制定本条例。
并列立法目的与制定依据
-/
def check_b01f28c022a5_1 : Rule :=
  ⟨"消除碘缺乏危害", "保障公民的健康", ["提高人口素质", "促进社会发展"], (some "根据国家有关法律、行政法规的规定"), (some "结合本省实际")⟩
theorem rule_b01f28c022a5_1 (e : Evidence) :
    review check_b01f28c022a5_1 e = .allSupported ↔ aligned check_b01f28c022a5_1 e :=
  allSupported_iff check_b01f28c022a5_1 e
example : tests check_b01f28c022a5_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《江西省龙虎山和龟峰风景名胜区条例》
https://flk.npc.gov.cn/detail?id=ff80818191d616940191d9a0d01b08c2
原文节选
第一条（节选）　为了加强对龙虎山风景名胜区和龟峰风景名胜区（统称龙虎山和龟峰风景名胜区）的管理，有效保护和合理利用风景名胜资源，根据国务院《风景名胜区条例》和其他有关法律、行政法规的规定，制定本条例。
并列立法目的与制定依据
-/
def check_f49e4e0b1b01_1 : Rule :=
  ⟨"加强对龙虎山风景名胜区和龟峰风景名胜区（统称龙虎山和龟峰风景名胜区）的管理", "有效保护和合理利用风景名胜资源", [], (some "根据国务院《风景名胜区条例》和其他有关法律、行政法规的规定"), none⟩
theorem rule_f49e4e0b1b01_1 (e : Evidence) :
    review check_f49e4e0b1b01_1 e = .allSupported ↔ aligned check_f49e4e0b1b01_1 e :=
  allSupported_iff check_f49e4e0b1b01_1 e
example : tests check_f49e4e0b1b01_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .allSupported, .allSupported] := by rfl

end LocalLaw.Supplement

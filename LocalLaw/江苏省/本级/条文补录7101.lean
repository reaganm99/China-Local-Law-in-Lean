import LocalLaw.StatedAims

/- 第一条的立法目的按并列短语分项建模，不给目的排序或赋权。
制定依据和地方实际另列为背景。给定同一方案对各目的的影响，区分支持、冲突和证据不足。
这只是目的对照，不由此认定具体义务、效力或方案合法性。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.StatedAims

/- 《中国（江苏）自由贸易试验区条例》
https://flk.npc.gov.cn/detail?id=ff808081777d07c501777f51a9fd0230
原文节选
第一条（节选）　为了推进和保障中国（江苏）自由贸易试验区建设，深化改革开放，推动经济高质量发展，根据有关法律、行政法规和国务院批准的《中国（江苏）自由贸易试验区总体方案》，结合本省实际，制定本条例。
并列立法目的与制定依据
-/
def check_3add263d9e0c_1 : Rule :=
  ⟨"推进和保障中国（江苏）自由贸易试验区建设", "深化改革开放", ["推动经济高质量发展"], (some "根据有关法律、行政法规和国务院批准的《中国（江苏）自由贸易试验区总体方案》"), (some "结合本省实际")⟩
theorem rule_3add263d9e0c_1 (e : Evidence) :
    review check_3add263d9e0c_1 e = .allSupported ↔ aligned check_3add263d9e0c_1 e :=
  allSupported_iff check_3add263d9e0c_1 e
example : tests check_3add263d9e0c_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《昆山深化两岸产业合作试验区条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b44c019eee3de5050105
原文节选
第一条（节选）　为了推进和保障昆山深化两岸产业合作试验区建设，促进两岸交流合作，深化两岸融合发展，根据有关法律、行政法规和国务院相关批复，结合实际，制定本条例。
并列立法目的与制定依据
-/
def check_7fc69fc23cde_1 : Rule :=
  ⟨"推进和保障昆山深化两岸产业合作试验区建设", "促进两岸交流合作", ["深化两岸融合发展"], (some "根据有关法律、行政法规和国务院相关批复"), (some "结合实际")⟩
theorem rule_7fc69fc23cde_1 (e : Evidence) :
    review check_7fc69fc23cde_1 e = .allSupported ↔ aligned check_7fc69fc23cde_1 e :=
  allSupported_iff check_7fc69fc23cde_1 e
example : tests check_7fc69fc23cde_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《江苏省12345热线条例》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f6cf019db47a527155ef
原文节选
第一条（节选）　为了加强和规范12345热线工作，提升服务群众、服务企业的质量和效率，推进治理体系和治理能力现代化，根据有关法律、行政法规，结合本省实际，制定本条例。
并列立法目的与制定依据
-/
def check_aa13687ab1fb_1 : Rule :=
  ⟨"加强和规范12345热线工作", "提升服务群众、服务企业的质量和效率", ["推进治理体系和治理能力现代化"], (some "根据有关法律、行政法规"), (some "结合本省实际")⟩
theorem rule_aa13687ab1fb_1 (e : Evidence) :
    review check_aa13687ab1fb_1 e = .allSupported ↔ aligned check_aa13687ab1fb_1 e :=
  allSupported_iff check_aa13687ab1fb_1 e
example : tests check_aa13687ab1fb_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《江苏省专业技术人员继续教育条例》
https://flk.npc.gov.cn/detail?id=ff8081817cbae136017ccb241c28512c
原文节选
第一条（节选）　为了发展专业技术人员继续教育事业，提高专业技术人员素质，促进经济和社会发展，根据《中华人民共和国教育法》、《中华人民共和国科学技术进步法》等法律、行政法规，结合本省实际，制定本条例。
并列立法目的与制定依据
-/
def check_f57fb986f099_1 : Rule :=
  ⟨"发展专业技术人员继续教育事业", "提高专业技术人员素质", ["促进经济和社会发展"], (some "根据《中华人民共和国教育法》、《中华人民共和国科学技术进步法》等法律、行政法规"), (some "结合本省实际")⟩
theorem rule_f57fb986f099_1 (e : Evidence) :
    review check_f57fb986f099_1 e = .allSupported ↔ aligned check_f57fb986f099_1 e :=
  allSupported_iff check_f57fb986f099_1 e
example : tests check_f57fb986f099_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《江苏省专利促进条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601953c25f04220cd
原文节选
第一条（节选）　为了鼓励和保护发明创造，培育自主知识产权，推动创新型省份建设，根据《中华人民共和国专利法》和其他有关法律、行政法规，结合本省实际，制定本条例。
并列立法目的与制定依据
-/
def check_7a93a91a588b_1 : Rule :=
  ⟨"鼓励和保护发明创造", "培育自主知识产权", ["推动创新型省份建设"], (some "根据《中华人民共和国专利法》和其他有关法律、行政法规"), (some "结合本省实际")⟩
theorem rule_7a93a91a588b_1 (e : Evidence) :
    review check_7a93a91a588b_1 e = .allSupported ↔ aligned check_7a93a91a588b_1 e :=
  allSupported_iff check_7a93a91a588b_1 e
example : tests check_7a93a91a588b_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《江苏省中小企业促进条例》
https://flk.npc.gov.cn/detail?id=ff8081817cbae136017cc5a7d001329d
原文节选
第一条（节选）　为了优化中小企业经营环境，保障中小企业公平参与市场竞争，维护中小企业合法权益，支持中小企业创业创新，促进中小企业健康发展，发挥中小企业在经济社会发展中的重要作用，根据《中华人民共和国中小企业促进法》等法律、行政法规，结合本省实际，制定本条例。
并列立法目的与制定依据
-/
def check_9d2013bf8d66_1 : Rule :=
  ⟨"优化中小企业经营环境", "保障中小企业公平参与市场竞争", ["维护中小企业合法权益", "支持中小企业创业创新", "促进中小企业健康发展", "发挥中小企业在经济社会发展中的重要作用"], (some "根据《中华人民共和国中小企业促进法》等法律、行政法规"), (some "结合本省实际")⟩
theorem rule_9d2013bf8d66_1 (e : Evidence) :
    review check_9d2013bf8d66_1 e = .allSupported ↔ aligned check_9d2013bf8d66_1 e :=
  allSupported_iff check_9d2013bf8d66_1 e
example : tests check_9d2013bf8d66_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《江苏省乡村振兴促进条例》
https://flk.npc.gov.cn/detail?id=ff808181857bca5e018584c27e641213
原文节选
第一条（节选）　为了全面实施乡村振兴战略，推进农业强省建设，加快农业农村现代化，建设农业强、农村美、农民富的新时代鱼米之乡，根据《中华人民共和国乡村振兴促进法》等法律、行政法规，结合本省实际，制定本条例。
并列立法目的与制定依据
-/
def check_5137605e8517_1 : Rule :=
  ⟨"全面实施乡村振兴战略", "推进农业强省建设", ["加快农业农村现代化", "建设农业强、农村美、农民富的新时代鱼米之乡"], (some "根据《中华人民共和国乡村振兴促进法》等法律、行政法规"), (some "结合本省实际")⟩
theorem rule_5137605e8517_1 (e : Evidence) :
    review check_5137605e8517_1 e = .allSupported ↔ aligned check_5137605e8517_1 e :=
  allSupported_iff check_5137605e8517_1 e
example : tests check_5137605e8517_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《江苏省云台山风景名胜区管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c5ee8606be
原文节选
第一条（节选）　为了加强云台山风景名胜区管理，有效保护和合理利用风景名胜资源，根据国务院《风景名胜区条例》和有关法律、行政法规，结合云台山风景名胜区实际，制定本条例。
并列立法目的与制定依据
-/
def check_e5b45b057b67_1 : Rule :=
  ⟨"加强云台山风景名胜区管理", "有效保护和合理利用风景名胜资源", [], (some "根据国务院《风景名胜区条例》和有关法律、行政法规"), (some "结合云台山风景名胜区实际")⟩
theorem rule_e5b45b057b67_1 (e : Evidence) :
    review check_e5b45b057b67_1 e = .allSupported ↔ aligned check_e5b45b057b67_1 e :=
  allSupported_iff check_e5b45b057b67_1 e
example : tests check_e5b45b057b67_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《江苏省交通建设工程质量和安全生产监督管理条例》
https://flk.npc.gov.cn/detail?id=ff808181842c27da018431e3551f0fda
原文节选
第一条（节选）　为了加强交通建设工程质量和安全生产监督管理，规范交通建设工程建设活动，保障交通建设工程质量和安全生产，保护人民群众生命和财产安全，根据《中华人民共和国安全生产法》和国务院《建设工程质量管理条例》《建设工程安全生产管理条例》等法律、行政法规，结合本省实际，制定本条例。
并列立法目的与制定依据
-/
def check_9b3bd28c1598_1 : Rule :=
  ⟨"加强交通建设工程质量和安全生产监督管理", "规范交通建设工程建设活动", ["保障交通建设工程质量和安全生产", "保护人民群众生命和财产安全"], (some "根据《中华人民共和国安全生产法》和国务院《建设工程质量管理条例》《建设工程安全生产管理条例》等法律、行政法规"), (some "结合本省实际")⟩
theorem rule_9b3bd28c1598_1 (e : Evidence) :
    review check_9b3bd28c1598_1 e = .allSupported ↔ aligned check_9b3bd28c1598_1 e :=
  allSupported_iff check_9b3bd28c1598_1 e
example : tests check_9b3bd28c1598_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《江苏省人力资源市场条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01967b6ec6a447d5
原文节选
第一条（节选）　为了健全统一开放、竞争有序的人力资源市场体系，规范人力资源市场活动，促进人力资源合理流动和优化配置，促进高质量充分就业，根据《中华人民共和国就业促进法》等法律、行政法规，结合本省实际，制定本条例。
并列立法目的与制定依据
-/
def check_4ca68e2d3199_1 : Rule :=
  ⟨"健全统一开放、竞争有序的人力资源市场体系", "规范人力资源市场活动", ["促进人力资源合理流动和优化配置", "促进高质量充分就业"], (some "根据《中华人民共和国就业促进法》等法律、行政法规"), (some "结合本省实际")⟩
theorem rule_4ca68e2d3199_1 (e : Evidence) :
    review check_4ca68e2d3199_1 e = .allSupported ↔ aligned check_4ca68e2d3199_1 e :=
  allSupported_iff check_4ca68e2d3199_1 e
example : tests check_4ca68e2d3199_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《江苏省人口与计划生育条例》
https://flk.npc.gov.cn/detail?id=ff8081817cbae136017cc5c625bc3449
原文节选
第一条（节选）　为了实现人口与经济、社会、资源、环境的协调发展，推行计划生育，维护公民的合法权益，促进家庭幸福、民族繁荣与社会进步，根据《中华人民共和国人口与计划生育法》和有关法律、行政法规，结合本省实际，制定本条例。
并列立法目的与制定依据
-/
def check_eb2e8e50a99c_1 : Rule :=
  ⟨"实现人口与经济、社会、资源、环境的协调发展", "推行计划生育", ["维护公民的合法权益", "促进家庭幸福、民族繁荣与社会进步"], (some "根据《中华人民共和国人口与计划生育法》和有关法律、行政法规"), (some "结合本省实际")⟩
theorem rule_eb2e8e50a99c_1 (e : Evidence) :
    review check_eb2e8e50a99c_1 e = .allSupported ↔ aligned check_eb2e8e50a99c_1 e :=
  allSupported_iff check_eb2e8e50a99c_1 e
example : tests check_eb2e8e50a99c_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《江苏省人民代表大会专门委员会工作条例（试行）》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c86a170949
原文节选
第一条（节选）　为了规范省人民代表大会专门委员会的工作，保障其依法履行职责，根据《中华人民共和国地方各级人民代表大会和地方各级人民政府组织法》和有关法律，结合本省实际，制定本条例。
并列立法目的与制定依据
-/
def check_e2fabd448f96_1 : Rule :=
  ⟨"规范省人民代表大会专门委员会的工作", "保障其依法履行职责", [], (some "根据《中华人民共和国地方各级人民代表大会和地方各级人民政府组织法》和有关法律"), (some "结合本省实际")⟩
theorem rule_e2fabd448f96_1 (e : Evidence) :
    review check_e2fabd448f96_1 e = .allSupported ↔ aligned check_e2fabd448f96_1 e :=
  allSupported_iff check_e2fabd448f96_1 e
example : tests check_e2fabd448f96_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《江苏省人民代表大会代表建议、批评和意见处理办法》
https://flk.npc.gov.cn/detail?id=ff80818182d99e0b0182edd685dd3aad
原文节选
第一条（节选）　为了保障省人民代表大会代表（以下简称代表）依法行使提出建议、批评和意见的权利，做好代表建议、批评和意见办理工作，根据《中华人民共和国地方各级人民代表大会和地方各级人民政府组织法》《中华人民共和国全国人民代表大会和地方各级人民代表大会代表法》等有关法律，结合本省实际情况，制定本办法。
并列立法目的与制定依据
-/
def check_dc69ed600c13_1 : Rule :=
  ⟨"保障省人民代表大会代表（以下简称代表）依法行使提出建议、批评和意见的权利", "做好代表建议、批评和意见办理工作", [], (some "根据《中华人民共和国地方各级人民代表大会和地方各级人民政府组织法》《中华人民共和国全国人民代表大会和地方各级人民代表大会代表法》等有关法律"), (some "结合本省实际情况")⟩
theorem rule_dc69ed600c13_1 (e : Evidence) :
    review check_dc69ed600c13_1 e = .allSupported ↔ aligned check_dc69ed600c13_1 e :=
  allSupported_iff check_dc69ed600c13_1 e
example : tests check_dc69ed600c13_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《江苏省人民代表大会代表议案处理办法》
https://flk.npc.gov.cn/detail?id=ff80818194a5cf2901954159a9052821
原文节选
第一条（节选）　为了保障省人民代表大会代表（以下简称代表）依法行使提出议案的权利，提高代表议案工作质量，发挥代表作用，发展全过程人民民主，根据《中华人民共和国地方各级人民代表大会和地方各级人民政府组织法》、《中华人民共和国全国人民代表大会和地方各级人民代表大会代表法》等法律，结合本省实际，制定本办法。
并列立法目的与制定依据
-/
def check_c1245f747905_1 : Rule :=
  ⟨"保障省人民代表大会代表（以下简称代表）依法行使提出议案的权利", "提高代表议案工作质量", ["发挥代表作用", "发展全过程人民民主"], (some "根据《中华人民共和国地方各级人民代表大会和地方各级人民政府组织法》、《中华人民共和国全国人民代表大会和地方各级人民代表大会代表法》等法律"), (some "结合本省实际")⟩
theorem rule_c1245f747905_1 (e : Evidence) :
    review check_c1245f747905_1 e = .allSupported ↔ aligned check_c1245f747905_1 e :=
  allSupported_iff check_c1245f747905_1 e
example : tests check_c1245f747905_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《江苏省人民代表大会常务委员会联系省人民代表大会代表办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128349cd574a7
原文节选
第一条（节选）　为了加强省人民代表大会常务委员会（以下简称省人大常委会）同省人民代表大会代表（以下简称省人大代表）的联系，发挥省人大代表的作用，根据《中华人民共和国地方各级人民代表大会和地方各级人民政府组织法》和《中华人民共和国全国人民代表大会和地方各级人民代表大会代表法》，结合本省实际，制定本办法。
并列立法目的与制定依据
-/
def check_9923312a773f_1 : Rule :=
  ⟨"加强省人民代表大会常务委员会（以下简称省人大常委会）同省人民代表大会代表（以下简称省人大代表）的联系", "发挥省人大代表的作用", [], (some "根据《中华人民共和国地方各级人民代表大会和地方各级人民政府组织法》和《中华人民共和国全国人民代表大会和地方各级人民代表大会代表法》"), (some "结合本省实际")⟩
theorem rule_9923312a773f_1 (e : Evidence) :
    review check_9923312a773f_1 e = .allSupported ↔ aligned check_9923312a773f_1 e :=
  allSupported_iff check_9923312a773f_1 e
example : tests check_9923312a773f_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《江苏省人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=ff8081817e9b2546017f00564f886c92
原文节选
第一条（节选）　为了保障省人民代表大会依法有序行使职权，提高议事质量和效率，根据《中华人民共和国宪法》《中华人民共和国地方各级人民代表大会和地方各级人民政府组织法》《中华人民共和国全国人民代表大会和地方各级人民代表大会选举法》《中华人民共和国全国人民代表大会和地方各级人民代表大会代表法》等法律规定，结合本省实际，制定本规则。
并列立法目的与制定依据
-/
def check_294b2a91c307_1 : Rule :=
  ⟨"保障省人民代表大会依法有序行使职权", "提高议事质量和效率", [], (some "根据《中华人民共和国宪法》《中华人民共和国地方各级人民代表大会和地方各级人民政府组织法》《中华人民共和国全国人民代表大会和地方各级人民代表大会选举法》《中华人民共和国全国人民代表大会和地方各级人民代表大会代表法》等法律规定"), (some "结合本省实际")⟩
theorem rule_294b2a91c307_1 (e : Evidence) :
    review check_294b2a91c307_1 e = .allSupported ↔ aligned check_294b2a91c307_1 e :=
  allSupported_iff check_294b2a91c307_1 e
example : tests check_294b2a91c307_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《江苏省企业民主管理条例》
https://flk.npc.gov.cn/detail?id=ff80808174a08a160174bf44d58f1141
原文节选
第一条（节选）　为了建立稳定和谐的劳动关系，保障职工民主权利，促进企业发展，根据《中华人民共和国劳动法》《中华人民共和国工会法》《中华人民共和国公司法》等法律，结合本省实际，制定本条例。
并列立法目的与制定依据
-/
def check_ae37a3ab3520_1 : Rule :=
  ⟨"建立稳定和谐的劳动关系", "保障职工民主权利", ["促进企业发展"], (some "根据《中华人民共和国劳动法》《中华人民共和国工会法》《中华人民共和国公司法》等法律"), (some "结合本省实际")⟩
theorem rule_ae37a3ab3520_1 (e : Evidence) :
    review check_ae37a3ab3520_1 e = .allSupported ↔ aligned check_ae37a3ab3520_1 e :=
  allSupported_iff check_ae37a3ab3520_1 e
example : tests check_ae37a3ab3520_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《江苏省传统工艺美术保护和发展条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72aa4019a51c0d43e1ccd
原文节选
第一条（节选）　为了继承和弘扬中华优秀传统文化，加强传统工艺美术保护，促进传统工艺美术高质量发展，根据国务院《传统工艺美术保护条例》等法律、行政法规，结合本省实际，制定本条例。
并列立法目的与制定依据
-/
def check_3a6dba065945_1 : Rule :=
  ⟨"继承和弘扬中华优秀传统文化", "加强传统工艺美术保护", ["促进传统工艺美术高质量发展"], (some "根据国务院《传统工艺美术保护条例》等法律、行政法规"), (some "结合本省实际")⟩
theorem rule_3a6dba065945_1 (e : Evidence) :
    review check_3a6dba065945_1 e = .allSupported ↔ aligned check_3a6dba065945_1 e :=
  allSupported_iff check_3a6dba065945_1 e
example : tests check_3a6dba065945_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《江苏省促进和保护外商投资条例》
https://flk.npc.gov.cn/detail?id=ff8081818b6b80c1018b6ea8ac090715
原文节选
第一条（节选）　为了进一步推进高水平对外开放，促进外商投资，保护外商投资合法权益，巩固开放先导地位，服务和融入构建新发展格局，根据《中华人民共和国外商投资法》《中华人民共和国外商投资法实施条例》等法律、行政法规，结合本省实际，制定本条例。
并列立法目的与制定依据
-/
def check_1c670f310d5c_1 : Rule :=
  ⟨"进一步推进高水平对外开放", "促进外商投资", ["保护外商投资合法权益", "巩固开放先导地位", "服务和融入构建新发展格局"], (some "根据《中华人民共和国外商投资法》《中华人民共和国外商投资法实施条例》等法律、行政法规"), (some "结合本省实际")⟩
theorem rule_1c670f310d5c_1 (e : Evidence) :
    review check_1c670f310d5c_1 e = .allSupported ↔ aligned check_1c670f310d5c_1 e :=
  allSupported_iff check_1c670f310d5c_1 e
example : tests check_1c670f310d5c_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《江苏省促进政务服务便利化条例》
https://flk.npc.gov.cn/detail?id=ff80808172b5fee80172f8e26e281c28
原文节选
第一条（节选）　为了提高行政效能，促进政务服务便利化，建设服务型政府，根据《中华人民共和国行政许可法》和《优化营商环境条例》《国务院关于在线政务服务的若干规定》等法律、行政法规，结合本省实际，制定本条例。
并列立法目的与制定依据
-/
def check_7f9882335c0b_1 : Rule :=
  ⟨"提高行政效能", "促进政务服务便利化", ["建设服务型政府"], (some "根据《中华人民共和国行政许可法》和《优化营商环境条例》《国务院关于在线政务服务的若干规定》等法律、行政法规"), (some "结合本省实际")⟩
theorem rule_7f9882335c0b_1 (e : Evidence) :
    review check_7f9882335c0b_1 e = .allSupported ↔ aligned check_7f9882335c0b_1 e :=
  allSupported_iff check_7f9882335c0b_1 e
example : tests check_7f9882335c0b_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《江苏省保护和促进华侨投资条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d0e6c91094
原文节选
第一条（节选）　为了鼓励和促进华侨在本省投资和创新创业，保护其合法权益，根据有关法律、行政法规，结合本省实际情况，制定本条例。
并列立法目的与制定依据
-/
def check_1787c6279cac_1 : Rule :=
  ⟨"鼓励和促进华侨在本省投资和创新创业", "保护其合法权益", [], (some "根据有关法律、行政法规"), (some "结合本省实际情况")⟩
theorem rule_1787c6279cac_1 (e : Evidence) :
    review check_1787c6279cac_1 e = .allSupported ↔ aligned check_1787c6279cac_1 e :=
  allSupported_iff check_1787c6279cac_1 e
example : tests check_1787c6279cac_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《江苏省保护和促进台湾同胞投资条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01967b799f2e4856
原文节选
第一条（节选）　为了保护和鼓励台湾同胞在本省投资，促进江苏与台湾两地经济合作和发展，根据《中华人民共和国台湾同胞投资保护法》等有关法律、行政法规，结合本省实际情况，制定本条例。
并列立法目的与制定依据
-/
def check_0ceedc21338d_1 : Rule :=
  ⟨"保护和鼓励台湾同胞在本省投资", "促进江苏与台湾两地经济合作和发展", [], (some "根据《中华人民共和国台湾同胞投资保护法》等有关法律、行政法规"), (some "结合本省实际情况")⟩
theorem rule_0ceedc21338d_1 (e : Evidence) :
    review check_0ceedc21338d_1 e = .allSupported ↔ aligned check_0ceedc21338d_1 e :=
  allSupported_iff check_0ceedc21338d_1 e
example : tests check_0ceedc21338d_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《江苏省保护和促进香港澳门投资条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01967b7aa0dc4868
原文节选
第一条（节选）　为了保护和鼓励香港特别行政区、澳门特别行政区投资者在本省投资，促进交流合作，根据国家有关法律、法规的规定，结合本省实际，制定本条例。
并列立法目的与制定依据
-/
def check_9387840c209b_1 : Rule :=
  ⟨"保护和鼓励香港特别行政区、澳门特别行政区投资者在本省投资", "促进交流合作", [], (some "根据国家有关法律、法规的规定"), (some "结合本省实际")⟩
theorem rule_9387840c209b_1 (e : Evidence) :
    review check_9387840c209b_1 e = .allSupported ↔ aligned check_9387840c209b_1 e :=
  allSupported_iff check_9387840c209b_1 e
example : tests check_9387840c209b_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《江苏省全民义务植树条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebbd25b062899
原文节选
第一条（节选）　为推动本省全民义务植树活动的开展，加快国土的绿化进程，保护和改善生态环境，依据国家有关法律、法规，结合本省实际，制定本条例。
并列立法目的与制定依据
-/
def check_b451e5b27fff_1 : Rule :=
  ⟨"推动本省全民义务植树活动的开展", "加快国土的绿化进程", ["保护和改善生态环境"], (some "依据国家有关法律、法规"), (some "结合本省实际")⟩
theorem rule_b451e5b27fff_1 (e : Evidence) :
    review check_b451e5b27fff_1 e = .allSupported ↔ aligned check_b451e5b27fff_1 e :=
  allSupported_iff check_b451e5b27fff_1 e
example : tests check_b451e5b27fff_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《江苏省全民健身条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161283b124b7a81
原文节选
第一条（节选）　为了促进全民健身活动的开展，增强公民体质，适应社会主义物质文明和精神文明建设的需要，根据《中华人民共和国体育法》以及有关法律、行政法规，结合本省实际，制定本条例。
并列立法目的与制定依据
-/
def check_1e18a7c7c51a_1 : Rule :=
  ⟨"促进全民健身活动的开展", "增强公民体质", ["适应社会主义物质文明和精神文明建设的需要"], (some "根据《中华人民共和国体育法》以及有关法律、行政法规"), (some "结合本省实际")⟩
theorem rule_1e18a7c7c51a_1 (e : Evidence) :
    review check_1e18a7c7c51a_1 e = .allSupported ↔ aligned check_1e18a7c7c51a_1 e :=
  allSupported_iff check_1e18a7c7c51a_1 e
example : tests check_1e18a7c7c51a_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《江苏省公共图书馆条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72d6e019a5203554d1bb5
原文节选
第一条（节选）　为了促进公共图书馆事业高质量发展，发挥公共图书馆功能，保障公民基本文化权益，提高公民科学文化素质和社会文明程度，推动文化强省建设，根据《中华人民共和国公共文化服务保障法》、《中华人民共和国公共图书馆法》等法律、行政法规，结合本省实际，制定本条例。
并列立法目的与制定依据
-/
def check_4e288de2f90d_1 : Rule :=
  ⟨"促进公共图书馆事业高质量发展", "发挥公共图书馆功能", ["保障公民基本文化权益", "提高公民科学文化素质和社会文明程度", "推动文化强省建设"], (some "根据《中华人民共和国公共文化服务保障法》、《中华人民共和国公共图书馆法》等法律、行政法规"), (some "结合本省实际")⟩
theorem rule_4e288de2f90d_1 (e : Evidence) :
    review check_4e288de2f90d_1 e = .allSupported ↔ aligned check_4e288de2f90d_1 e :=
  allSupported_iff check_4e288de2f90d_1 e
example : tests check_4e288de2f90d_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《江苏省公共文化服务促进条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c99cb30a7a
原文节选
第一条（节选）　为了保障公民的基本文化权益，促进公共文化服务发展，构建现代公共文化服务体系，提高全社会的文明素质，根据有关法律、行政法规，结合本省实际，制定本条例。
并列立法目的与制定依据
-/
def check_17f09cc88a5e_1 : Rule :=
  ⟨"保障公民的基本文化权益", "促进公共文化服务发展", ["构建现代公共文化服务体系", "提高全社会的文明素质"], (some "根据有关法律、行政法规"), (some "结合本省实际")⟩
theorem rule_17f09cc88a5e_1 (e : Evidence) :
    review check_17f09cc88a5e_1 e = .allSupported ↔ aligned check_17f09cc88a5e_1 e :=
  allSupported_iff check_17f09cc88a5e_1 e
example : tests check_17f09cc88a5e_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《江苏省公共法律服务条例》
https://flk.npc.gov.cn/detail?id=ff808181842c283a018431e85f821539
原文节选
第一条（节选）　为了完善现代公共法律服务体系，加强和规范公共法律服务，提升公共法律服务能力和水平，满足人民群众日益增长的公共法律服务需求，推进治理体系和治理能力现代化，根据有关法律、行政法规，结合本省实际，制定本条例。
并列立法目的与制定依据
-/
def check_0c30386814eb_1 : Rule :=
  ⟨"完善现代公共法律服务体系", "加强和规范公共法律服务", ["提升公共法律服务能力和水平", "满足人民群众日益增长的公共法律服务需求", "推进治理体系和治理能力现代化"], (some "根据有关法律、行政法规"), (some "结合本省实际")⟩
theorem rule_0c30386814eb_1 (e : Evidence) :
    review check_0c30386814eb_1 e = .allSupported ↔ aligned check_0c30386814eb_1 e :=
  allSupported_iff check_0c30386814eb_1 e
example : tests check_0c30386814eb_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《江苏省公路条例》
https://flk.npc.gov.cn/detail?id=ff808181971b83ab0197c3c8baca3b7c
原文节选
第一条（节选）　为了加强公路建设和管理，促进公路事业发展，适应经济建设和人民生活需要，根据《中华人民共和国公路法》、国务院《公路安全保护条例》和有关法律、行政法规，结合本省实际，制定本条例。
并列立法目的与制定依据
-/
def check_e1ae4f51926f_1 : Rule :=
  ⟨"加强公路建设和管理", "促进公路事业发展", ["适应经济建设和人民生活需要"], (some "根据《中华人民共和国公路法》、国务院《公路安全保护条例》和有关法律、行政法规"), (some "结合本省实际")⟩
theorem rule_e1ae4f51926f_1 (e : Evidence) :
    review check_e1ae4f51926f_1 e = .allSupported ↔ aligned check_e1ae4f51926f_1 e :=
  allSupported_iff check_e1ae4f51926f_1 e
example : tests check_e1ae4f51926f_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《江苏省内河水域船舶污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a06bb997a41604
原文节选
第一条（节选）　为了保护本省内河水域环境，防治船舶污染，根据《中华人民共和国生态环境法典》等法律、行政法规，结合本省实际，制定本条例。
并列立法目的与制定依据
-/
def check_7881c7da7e2e_1 : Rule :=
  ⟨"保护本省内河水域环境", "防治船舶污染", [], (some "根据《中华人民共和国生态环境法典》等法律、行政法规"), (some "结合本省实际")⟩
theorem rule_7881c7da7e2e_1 (e : Evidence) :
    review check_7881c7da7e2e_1 e = .allSupported ↔ aligned check_7881c7da7e2e_1 e :=
  allSupported_iff check_7881c7da7e2e_1 e
example : tests check_7881c7da7e2e_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《江苏省农业机械安全监督管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c4c962059f
原文节选
第一条（节选）　为了加强农业机械安全监督管理，预防和减少农业机械事故，保障人民生命和财产安全，根据《中华人民共和国农业机械化促进法》、国务院《农业机械安全监督管理条例》等法律、行政法规的规定，结合本省实际，制定本条例。
并列立法目的与制定依据
-/
def check_911b9463b56c_1 : Rule :=
  ⟨"加强农业机械安全监督管理", "预防和减少农业机械事故", ["保障人民生命和财产安全"], (some "根据《中华人民共和国农业机械化促进法》、国务院《农业机械安全监督管理条例》等法律、行政法规的规定"), (some "结合本省实际")⟩
theorem rule_911b9463b56c_1 (e : Evidence) :
    review check_911b9463b56c_1 e = .allSupported ↔ aligned check_911b9463b56c_1 e :=
  allSupported_iff check_911b9463b56c_1 e
example : tests check_911b9463b56c_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《江苏省农业机械管理条例》
https://flk.npc.gov.cn/detail?id=ff808181971b86bf0197c3c41eb50eab
原文节选
第一条（节选）　为了加强农业机械管理，鼓励、支持农民和农业生产经营组织使用先进、适用的农业机械，提高农业机械化水平，推进农业现代化发展，根据《中华人民共和国农业机械化促进法》等有关法律、法规的规定，结合本省实际，制定本条例。
并列立法目的与制定依据
-/
def check_6b293e4f4efd_1 : Rule :=
  ⟨"加强农业机械管理", "鼓励、支持农民和农业生产经营组织使用先进、适用的农业机械", ["提高农业机械化水平", "推进农业现代化发展"], (some "根据《中华人民共和国农业机械化促进法》等有关法律、法规的规定"), (some "结合本省实际")⟩
theorem rule_6b293e4f4efd_1 (e : Evidence) :
    review check_6b293e4f4efd_1 e = .allSupported ↔ aligned check_6b293e4f4efd_1 e :=
  allSupported_iff check_6b293e4f4efd_1 e
example : tests check_6b293e4f4efd_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《江苏省农业生态环境保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a06bbe2aaf393e
原文节选
第一条（节选）　为保护和改善农业生态环境，合理开发利用农业资源，实现农业可持续发展，提高农产品质量，保障人体健康，根据《中华人民共和国生态环境法典》、《中华人民共和国农业法》等法律、行政法规，结合本省实际，制定本条例。
并列立法目的与制定依据
-/
def check_65d92ce3a959_1 : Rule :=
  ⟨"保护和改善农业生态环境", "合理开发利用农业资源", ["实现农业可持续发展", "提高农产品质量", "保障人体健康"], (some "根据《中华人民共和国生态环境法典》、《中华人民共和国农业法》等法律、行政法规"), (some "结合本省实际")⟩
theorem rule_65d92ce3a959_1 (e : Evidence) :
    review check_65d92ce3a959_1 e = .allSupported ↔ aligned check_65d92ce3a959_1 e :=
  allSupported_iff check_65d92ce3a959_1 e
example : tests check_65d92ce3a959_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《江苏省农产品质量安全条例》
https://flk.npc.gov.cn/detail?id=ff8081819c46fcc5019c97ced31e29c5
原文节选
第一条（节选）　为了保障农产品质量安全，维护公众健康，促进农业和农村经济高质量发展，根据《中华人民共和国农产品质量安全法》等法律、行政法规，结合本省实际，制定本条例。
并列立法目的与制定依据
-/
def check_712c51b3bf79_1 : Rule :=
  ⟨"保障农产品质量安全", "维护公众健康", ["促进农业和农村经济高质量发展"], (some "根据《中华人民共和国农产品质量安全法》等法律、行政法规"), (some "结合本省实际")⟩
theorem rule_712c51b3bf79_1 (e : Evidence) :
    review check_712c51b3bf79_1 e = .allSupported ↔ aligned check_712c51b3bf79_1 e :=
  allSupported_iff check_712c51b3bf79_1 e
example : tests check_712c51b3bf79_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《江苏省农村水利条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd40176d0784e0c4754
原文节选
第一条（节选）　为了加快农村水利发展，服务乡村振兴，促进农业农村现代化，根据《中华人民共和国水法》和《中华人民共和国河道管理条例》、国务院《农田水利条例》等法律、行政法规，结合本省实际，制定本条例。
并列立法目的与制定依据
-/
def check_f9e081984c0b_1 : Rule :=
  ⟨"加快农村水利发展", "服务乡村振兴", ["促进农业农村现代化"], (some "根据《中华人民共和国水法》和《中华人民共和国河道管理条例》、国务院《农田水利条例》等法律、行政法规"), (some "结合本省实际")⟩
theorem rule_f9e081984c0b_1 (e : Evidence) :
    review check_f9e081984c0b_1 e = .allSupported ↔ aligned check_f9e081984c0b_1 e :=
  allSupported_iff check_f9e081984c0b_1 e
example : tests check_f9e081984c0b_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《江苏省农村集体资产管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb6200722a01645f4357f27f33
原文节选
第一条（节选）　为了规范农村集体资产管理，维护农村集体经济组织及其成员的合法权益，促进农村集体经济发展和乡村振兴，根据有关法律、行政法规，结合本省实际，制定本条例。
并列立法目的与制定依据
-/
def check_59d375b99fa9_1 : Rule :=
  ⟨"规范农村集体资产管理", "维护农村集体经济组织及其成员的合法权益", ["促进农村集体经济发展和乡村振兴"], (some "根据有关法律、行政法规"), (some "结合本省实际")⟩
theorem rule_59d375b99fa9_1 (e : Evidence) :
    review check_59d375b99fa9_1 e = .allSupported ↔ aligned check_59d375b99fa9_1 e :=
  allSupported_iff check_59d375b99fa9_1 e
example : tests check_59d375b99fa9_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《江苏省制定和批准地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff8081818d736e08018dc59da2e2017e
原文节选
第一条（节选）　为了规范制定和批准地方性法规活动，提高立法质量，发挥立法的引领和推动作用，全面推进依法治省，根据《中华人民共和国宪法》《中华人民共和国地方各级人民代表大会和地方各级人民政府组织法》《中华人民共和国立法法》，结合本省实际，制定本条例。
并列立法目的与制定依据
-/
def check_b6c8d2f959a6_1 : Rule :=
  ⟨"规范制定和批准地方性法规活动", "提高立法质量", ["发挥立法的引领和推动作用", "全面推进依法治省"], (some "根据《中华人民共和国宪法》《中华人民共和国地方各级人民代表大会和地方各级人民政府组织法》《中华人民共和国立法法》"), (some "结合本省实际")⟩
theorem rule_b6c8d2f959a6_1 (e : Evidence) :
    review check_b6c8d2f959a6_1 e = .allSupported ↔ aligned check_b6c8d2f959a6_1 e :=
  allSupported_iff check_b6c8d2f959a6_1 e
example : tests check_b6c8d2f959a6_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《江苏省劳动合同条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161283c39577ba8
原文节选
第一条（节选）　为了完善劳动合同制度，明确劳动合同双方当事人的权利和义务，维护劳动者的合法权益，规范劳动用工管理，构建和发展和谐稳定的劳动关系，根据《中华人民共和国劳动法》、《中华人民共和国劳动合同法》、《中华人民共和国劳动合同法实施条例》等法律、行政法规，结合本省实际，制定本条例。
并列立法目的与制定依据
-/
def check_8878110c6bcf_1 : Rule :=
  ⟨"完善劳动合同制度", "明确劳动合同双方当事人的权利和义务", ["维护劳动者的合法权益", "规范劳动用工管理", "构建和发展和谐稳定的劳动关系"], (some "根据《中华人民共和国劳动法》、《中华人民共和国劳动合同法》、《中华人民共和国劳动合同法实施条例》等法律、行政法规"), (some "结合本省实际")⟩
theorem rule_8878110c6bcf_1 (e : Evidence) :
    review check_8878110c6bcf_1 e = .allSupported ↔ aligned check_8878110c6bcf_1 e :=
  allSupported_iff check_8878110c6bcf_1 e
example : tests check_8878110c6bcf_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《江苏省历史文化名城名镇保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161283890247808
原文节选
第一条（节选）　为加强对历史文化名城、名镇和历史文化保护区的保护，继承优秀历史文化遗产，促进社会主义物质文明与精神文明建设，根据有关法律、法规，结合本省实际，制定本条例。
并列立法目的与制定依据
-/
def check_2890a8c09f0c_1 : Rule :=
  ⟨"加强对历史文化名城、名镇和历史文化保护区的保护", "继承优秀历史文化遗产", ["促进社会主义物质文明与精神文明建设"], (some "根据有关法律、法规"), (some "结合本省实际")⟩
theorem rule_2890a8c09f0c_1 (e : Evidence) :
    review check_2890a8c09f0c_1 e = .allSupported ↔ aligned check_2890a8c09f0c_1 e :=
  allSupported_iff check_2890a8c09f0c_1 e
example : tests check_2890a8c09f0c_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《江苏省发展规划条例》
https://flk.npc.gov.cn/detail?id=ff8081819150458d01919d50d12e3bfd
原文节选
第一条（节选）　为了健全发展规划制度体系，规范发展规划编制管理，保障发展规划实施，根据有关法律、行政法规和国家规定，结合本省实际，制定本条例。
并列立法目的与制定依据
-/
def check_e55bd150b552_1 : Rule :=
  ⟨"健全发展规划制度体系", "规范发展规划编制管理", ["保障发展规划实施"], (some "根据有关法律、行政法规和国家规定"), (some "结合本省实际")⟩
theorem rule_e55bd150b552_1 (e : Evidence) :
    review check_e55bd150b552_1 e = .allSupported ↔ aligned check_e55bd150b552_1 e :=
  allSupported_iff check_e55bd150b552_1 e
example : tests check_e55bd150b552_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《江苏省发展高新技术条例》
https://flk.npc.gov.cn/detail?id=ff8081817cbae2b2017cc99cefc148c3
原文节选
第一条（节选）　为贯彻实施科教兴省战略，推动本省高新技术的发展，根据有关法律、法规，结合本省实际，制定本条例。
并列立法目的与制定依据
-/
def check_84326c0042c0_1 : Rule :=
  ⟨"贯彻实施科教兴省战略", "推动本省高新技术的发展", [], (some "根据有关法律、法规"), (some "结合本省实际")⟩
theorem rule_84326c0042c0_1 (e : Evidence) :
    review check_84326c0042c0_1 e = .allSupported ↔ aligned check_84326c0042c0_1 e :=
  allSupported_iff check_84326c0042c0_1 e
example : tests check_84326c0042c0_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《江苏省司法鉴定管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e76b192696
原文节选
第一条（节选）　为了规范司法鉴定活动，保障当事人的合法权益，维护司法公正，根据《全国人民代表大会常务委员会关于司法鉴定管理问题的决定》和有关法律、行政法规，结合本省实际，制定本条例。
并列立法目的与制定依据
-/
def check_8fa0cd95c18d_1 : Rule :=
  ⟨"规范司法鉴定活动", "保障当事人的合法权益", ["维护司法公正"], (some "根据《全国人民代表大会常务委员会关于司法鉴定管理问题的决定》和有关法律、行政法规"), (some "结合本省实际")⟩
theorem rule_8fa0cd95c18d_1 (e : Evidence) :
    review check_8fa0cd95c18d_1 e = .allSupported ↔ aligned check_8fa0cd95c18d_1 e :=
  allSupported_iff check_8fa0cd95c18d_1 e
example : tests check_8fa0cd95c18d_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《江苏省各级人民代表大会常务委员会人事任免工作条例》
https://flk.npc.gov.cn/detail?id=ff80818182d99bf60182edd716782e40
原文节选
第一条（节选）　为了规范本省各级人民代表大会常务委员会（以下简称人大常委会）的人事任免工作，保障其依法行使任免权，根据《中华人民共和国地方各级人民代表大会和地方各级人民政府组织法》《中华人民共和国监察法》《中华人民共和国人民法院组织法》《中华人民共和国人民检察院组织法》等法律的有关规定，结合本省实际情况，制定本条例。
并列立法目的与制定依据
-/
def check_b945cfbd49e3_1 : Rule :=
  ⟨"规范本省各级人民代表大会常务委员会（以下简称人大常委会）的人事任免工作", "保障其依法行使任免权", [], (some "根据《中华人民共和国地方各级人民代表大会和地方各级人民政府组织法》《中华人民共和国监察法》《中华人民共和国人民法院组织法》《中华人民共和国人民检察院组织法》等法律的有关规定"), (some "结合本省实际情况")⟩
theorem rule_b945cfbd49e3_1 (e : Evidence) :
    review check_b945cfbd49e3_1 e = .allSupported ↔ aligned check_b945cfbd49e3_1 e :=
  allSupported_iff check_b945cfbd49e3_1 e
example : tests check_b945cfbd49e3_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《江苏省各级人民代表大会常务委员会规范性文件备案审查条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760194168c3da86639
原文节选
第一条（节选）　为了规范本省各级人民代表大会常务委员会规范性文件备案审查工作，提高备案审查能力和质量，加强对规范性文件的监督，维护社会主义法制统一，根据《中华人民共和国立法法》、《中华人民共和国各级人民代表大会常务委员会监督法》等法律和《全国人民代表大会常务委员会关于完善和加强备案审查制度的决定》，结合本省实际，制定本条例。
并列立法目的与制定依据
-/
def check_9e5d8d8cfb92_1 : Rule :=
  ⟨"规范本省各级人民代表大会常务委员会规范性文件备案审查工作", "提高备案审查能力和质量", ["加强对规范性文件的监督", "维护社会主义法制统一"], (some "根据《中华人民共和国立法法》、《中华人民共和国各级人民代表大会常务委员会监督法》等法律和《全国人民代表大会常务委员会关于完善和加强备案审查制度的决定》"), (some "结合本省实际")⟩
theorem rule_9e5d8d8cfb92_1 (e : Evidence) :
    review check_9e5d8d8cfb92_1 e = .allSupported ↔ aligned check_9e5d8d8cfb92_1 e :=
  allSupported_iff check_9e5d8d8cfb92_1 e
example : tests check_9e5d8d8cfb92_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《江苏省哲学社会科学促进条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601953c2bb9e721bf
原文节选
第一条（节选）　为了加强哲学社会科学工作，推动新时代哲学社会科学事业高质量发展，发挥哲学社会科学认识世界、传承文明、创新理论、咨政育人、服务社会的重要作用，根据国家有关规定，结合本省实际，制定本条例。
并列立法目的与制定依据
-/
def check_2d0a2d9c3018_1 : Rule :=
  ⟨"加强哲学社会科学工作", "推动新时代哲学社会科学事业高质量发展", ["发挥哲学社会科学认识世界、传承文明、创新理论、咨政育人、服务社会的重要作用"], (some "根据国家有关规定"), (some "结合本省实际")⟩
theorem rule_2d0a2d9c3018_1 (e : Evidence) :
    review check_2d0a2d9c3018_1 e = .allSupported ↔ aligned check_2d0a2d9c3018_1 e :=
  allSupported_iff check_2d0a2d9c3018_1 e
example : tests check_2d0a2d9c3018_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《江苏省固体废物污染环境防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a06bb553dc47f7
原文节选
第一条（节选）　为了保护和改善生态环境，节约和合理利用资源，防治固体废物污染环境，保障公众健康，维护生态安全，推动绿色低碳发展，建设美丽江苏，根据《中华人民共和国生态环境法典》等法律、行政法规，结合本省实际，制定本条例。
并列立法目的与制定依据
-/
def check_b3896a6eb331_1 : Rule :=
  ⟨"保护和改善生态环境", "节约和合理利用资源", ["防治固体废物污染环境", "保障公众健康", "维护生态安全", "推动绿色低碳发展", "建设美丽江苏"], (some "根据《中华人民共和国生态环境法典》等法律、行政法规"), (some "结合本省实际")⟩
theorem rule_b3896a6eb331_1 (e : Evidence) :
    review check_b3896a6eb331_1 e = .allSupported ↔ aligned check_b3896a6eb331_1 e :=
  allSupported_iff check_b3896a6eb331_1 e
example : tests check_b3896a6eb331_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《江苏省土地管理条例》
https://flk.npc.gov.cn/detail?id=ff808081777d07c501777f713ffd02b6
原文节选
第一条（节选）　为了加强土地管理，促进经济和社会的可持续发展，根据《中华人民共和国土地管理法》《中华人民共和国土地管理法实施条例》等法律、行政法规，结合本省实际，制定本条例。
并列立法目的与制定依据
-/
def check_9ab3ca9b6267_1 : Rule :=
  ⟨"加强土地管理", "促进经济和社会的可持续发展", [], (some "根据《中华人民共和国土地管理法》《中华人民共和国土地管理法实施条例》等法律、行政法规"), (some "结合本省实际")⟩
theorem rule_9ab3ca9b6267_1 (e : Evidence) :
    review check_9ab3ca9b6267_1 e = .allSupported ↔ aligned check_9ab3ca9b6267_1 e :=
  allSupported_iff check_9ab3ca9b6267_1 e
example : tests check_9ab3ca9b6267_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《江苏省土壤污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a06bb4549015e3
原文节选
第一条（节选）　为了保护和改善生态环境，防治土壤污染，保障公众健康，推动土壤资源永续利用，推进生态文明建设，推动绿色低碳发展，根据《中华人民共和国生态环境法典》等法律、行政法规，结合本省实际，制定本条例。
并列立法目的与制定依据
-/
def check_0a2b1f5bf235_1 : Rule :=
  ⟨"保护和改善生态环境", "防治土壤污染", ["保障公众健康", "推动土壤资源永续利用", "推进生态文明建设", "推动绿色低碳发展"], (some "根据《中华人民共和国生态环境法典》等法律、行政法规"), (some "结合本省实际")⟩
theorem rule_0a2b1f5bf235_1 (e : Evidence) :
    review check_0a2b1f5bf235_1 e = .allSupported ↔ aligned check_0a2b1f5bf235_1 e :=
  allSupported_iff check_0a2b1f5bf235_1 e
example : tests check_0a2b1f5bf235_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《江苏省地下水管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f09310194168303c658e2
原文节选
第一条（节选）　为了加强地下水管理，防治地下水超采和污染，保障地下水质量和可持续利用，推进生态文明建设，根据《中华人民共和国水法》和国务院《地下水管理条例》等法律、行政法规，结合本省实际，制定本条例。
并列立法目的与制定依据
-/
def check_3aa230e66e8c_1 : Rule :=
  ⟨"加强地下水管理", "防治地下水超采和污染", ["保障地下水质量和可持续利用", "推进生态文明建设"], (some "根据《中华人民共和国水法》和国务院《地下水管理条例》等法律、行政法规"), (some "结合本省实际")⟩
theorem rule_3aa230e66e8c_1 (e : Evidence) :
    review check_3aa230e66e8c_1 e = .allSupported ↔ aligned check_3aa230e66e8c_1 e :=
  allSupported_iff check_3aa230e66e8c_1 e
example : tests check_3aa230e66e8c_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《江苏省地名管理条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72d6e019a51fb7de21b58
原文节选
第一条（节选）　为了加强和规范地名管理，适应经济社会发展、人民生产生活和对外交往的需要，传承发展中华优秀文化，根据国务院《地名管理条例》等法律、行政法规，结合本省实际，制定本条例。
并列立法目的与制定依据
-/
def check_fb58d434371f_1 : Rule :=
  ⟨"加强和规范地名管理", "适应经济社会发展、人民生产生活和对外交往的需要", ["传承发展中华优秀文化"], (some "根据国务院《地名管理条例》等法律、行政法规"), (some "结合本省实际")⟩
theorem rule_fb58d434371f_1 (e : Evidence) :
    review check_fb58d434371f_1 e = .allSupported ↔ aligned check_fb58d434371f_1 e :=
  allSupported_iff check_fb58d434371f_1 e
example : tests check_fb58d434371f_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《江苏省地方志工作条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba65c68cf70166a39a0ea6067e
原文节选
第一条（节选）　为了规范地方志工作，促进地方志的开发利用，发挥地方志记录历史、传承文明、资政育人、服务发展的作用，根据国务院《地方志工作条例》和有关法律、行政法规，结合本省实际，制定本条例。
并列立法目的与制定依据
-/
def check_d1b8ff1eb0d5_1 : Rule :=
  ⟨"规范地方志工作", "促进地方志的开发利用", ["发挥地方志记录历史、传承文明、资政育人、服务发展的作用"], (some "根据国务院《地方志工作条例》和有关法律、行政法规"), (some "结合本省实际")⟩
theorem rule_d1b8ff1eb0d5_1 (e : Evidence) :
    review check_d1b8ff1eb0d5_1 e = .allSupported ↔ aligned check_d1b8ff1eb0d5_1 e :=
  allSupported_iff check_d1b8ff1eb0d5_1 e
example : tests check_d1b8ff1eb0d5_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《江苏省地质环境保护条例》
https://flk.npc.gov.cn/detail?id=ff80808174a08a160174bf2d022f105e
原文节选
第一条（节选）　为了保护和改善地质环境，维护生态平衡，防治地质灾害，促进经济和社会可持续发展，根据有关法律、行政法规，结合本省实际，制定本条例。
并列立法目的与制定依据
-/
def check_e47db444bd04_1 : Rule :=
  ⟨"保护和改善地质环境", "维护生态平衡", ["防治地质灾害", "促进经济和社会可持续发展"], (some "根据有关法律、行政法规"), (some "结合本省实际")⟩
theorem rule_e47db444bd04_1 (e : Evidence) :
    review check_e47db444bd04_1 e = .allSupported ↔ aligned check_e47db444bd04_1 e :=
  allSupported_iff check_e47db444bd04_1 e
example : tests check_e47db444bd04_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《江苏省城乡供水管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a06bb8c5393907
原文节选
第一条（节选）　为了实现城乡供水统筹发展，满足城乡生活、生产用水以及其他用水需求，保障居民饮用水质量和安全，维护供水单位和用户的合法权益，促进节约用水，根据有关法律、行政法规，结合本省实际，制定本条例。
并列立法目的与制定依据
-/
def check_447d787a3cf1_1 : Rule :=
  ⟨"实现城乡供水统筹发展", "满足城乡生活、生产用水以及其他用水需求", ["保障居民饮用水质量和安全", "维护供水单位和用户的合法权益", "促进节约用水"], (some "根据有关法律、行政法规"), (some "结合本省实际")⟩
theorem rule_447d787a3cf1_1 (e : Evidence) :
    review check_447d787a3cf1_1 e = .allSupported ↔ aligned check_447d787a3cf1_1 e :=
  allSupported_iff check_447d787a3cf1_1 e
example : tests check_447d787a3cf1_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《江苏省城乡规划条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016eba6f154f668d
原文节选
第一条（节选）　为加强城乡规划管理，保障科学合理地制定和规范有序地实施城乡规划，根据《中华人民共和国城乡规划法》等法律、行政法规，结合本省实际，制定本条例。
并列立法目的与制定依据
-/
def check_29cc7912d1b1_1 : Rule :=
  ⟨"加强城乡规划管理", "保障科学合理地制定和规范有序地实施城乡规划", [], (some "根据《中华人民共和国城乡规划法》等法律、行政法规"), (some "结合本省实际")⟩
theorem rule_29cc7912d1b1_1 (e : Evidence) :
    review check_29cc7912d1b1_1 e = .allSupported ↔ aligned check_29cc7912d1b1_1 e :=
  allSupported_iff check_29cc7912d1b1_1 e
example : tests check_29cc7912d1b1_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《江苏省城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a06bb784813906
原文节选
第一条（节选）　为了加强城市市容和环境卫生管理，推进垃圾分类，创造和维护整洁、有序、安全、优美的人居环境，促进美丽江苏建设和绿色低碳高质量发展，根据《中华人民共和国生态环境法典》和国务院《城市市容和环境卫生管理条例》等法律、行政法规，结合本省实际，制定本条例。
并列立法目的与制定依据
-/
def check_1761c1f1f33c_1 : Rule :=
  ⟨"加强城市市容和环境卫生管理", "推进垃圾分类", ["创造和维护整洁、有序、安全、优美的人居环境", "促进美丽江苏建设和绿色低碳高质量发展"], (some "根据《中华人民共和国生态环境法典》和国务院《城市市容和环境卫生管理条例》等法律、行政法规"), (some "结合本省实际")⟩
theorem rule_1761c1f1f33c_1 (e : Evidence) :
    review check_1761c1f1f33c_1 e = .allSupported ↔ aligned check_1761c1f1f33c_1 e :=
  allSupported_iff check_1761c1f1f33c_1 e
example : tests check_1761c1f1f33c_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《江苏省基本农田保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612839ffa37969
原文节选
第一条（节选）　为了加强对基本农田的保护和管理，确保全省基本农田面积的稳定，提高基本农田的质量，保证国民经济发展和人民生活对耕地的基本需求，根据《中华人民共和国农业法》、《中华人民共和国土地管理法》和有关法律、法规的规定，结合本省实际，制定本条例。
并列立法目的与制定依据
-/
def check_34af40edb745_1 : Rule :=
  ⟨"加强对基本农田的保护和管理", "确保全省基本农田面积的稳定", ["提高基本农田的质量", "保证国民经济发展和人民生活对耕地的基本需求"], (some "根据《中华人民共和国农业法》、《中华人民共和国土地管理法》和有关法律、法规的规定"), (some "结合本省实际")⟩
theorem rule_34af40edb745_1 (e : Evidence) :
    review check_34af40edb745_1 e = .allSupported ↔ aligned check_34af40edb745_1 e :=
  allSupported_iff check_34af40edb745_1 e
example : tests check_34af40edb745_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《江苏省大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a06bb2cad515db
原文节选
第一条（节选）　为了防治大气污染，保护和改善大气环境，保障公众健康，推进生态文明建设，推动绿色低碳发展，根据《中华人民共和国生态环境法典》等法律、行政法规，结合本省实际，制定本条例。
并列立法目的与制定依据
-/
def check_30fd59594ff7_1 : Rule :=
  ⟨"防治大气污染", "保护和改善大气环境", ["保障公众健康", "推进生态文明建设", "推动绿色低碳发展"], (some "根据《中华人民共和国生态环境法典》等法律、行政法规"), (some "结合本省实际")⟩
theorem rule_30fd59594ff7_1 (e : Evidence) :
    review check_30fd59594ff7_1 e = .allSupported ↔ aligned check_30fd59594ff7_1 e :=
  allSupported_iff check_30fd59594ff7_1 e
example : tests check_30fd59594ff7_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《江苏省太湖水污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081817cbae136017ccb03cd3b4dae
原文节选
第一条（节选）　为了加强太湖水污染防治，保护和改善太湖水质，保障饮用水水源安全和人体健康，促进经济社会与环境协调发展，根据《中华人民共和国环境保护法》《中华人民共和国水污染防治法》等法律、法规，制定本条例。
并列立法目的与制定依据
-/
def check_f5c26ac4078e_1 : Rule :=
  ⟨"加强太湖水污染防治", "保护和改善太湖水质", ["保障饮用水水源安全和人体健康", "促进经济社会与环境协调发展"], (some "根据《中华人民共和国环境保护法》《中华人民共和国水污染防治法》等法律、法规"), none⟩
theorem rule_f5c26ac4078e_1 (e : Evidence) :
    review check_f5c26ac4078e_1 e = .allSupported ↔ aligned check_f5c26ac4078e_1 e :=
  allSupported_iff check_f5c26ac4078e_1 e
example : tests check_f5c26ac4078e_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .allSupported, .allSupported] := by rfl

/- 《江苏省太湖风景名胜区条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c5f7d306c6
原文节选
第一条（节选）　为了加强太湖风景名胜区管理，严格保护和合理利用太湖风景名胜资源，根据有关法律、行政法规，结合太湖风景名胜区实际，制定本条例。
并列立法目的与制定依据
-/
def check_7cb34833cf75_1 : Rule :=
  ⟨"加强太湖风景名胜区管理", "严格保护和合理利用太湖风景名胜资源", [], (some "根据有关法律、行政法规"), (some "结合太湖风景名胜区实际")⟩
theorem rule_7cb34833cf75_1 (e : Evidence) :
    review check_7cb34833cf75_1 e = .allSupported ↔ aligned check_7cb34833cf75_1 e :=
  allSupported_iff check_7cb34833cf75_1 e
example : tests check_7cb34833cf75_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《江苏省奖励和保护见义勇为人员条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb65c68cfd0167df32362d40a9
原文节选
第一条（节选）　为了加强和规范见义勇为人员奖励和保护工作，保障见义勇为人员的合法权益，弘扬社会正气，培育和践行社会主义核心价值观，根据有关法律、行政法规，结合本省实际，制定本条例。
并列立法目的与制定依据
-/
def check_2e4bcff4c1f2_1 : Rule :=
  ⟨"加强和规范见义勇为人员奖励和保护工作", "保障见义勇为人员的合法权益", ["弘扬社会正气", "培育和践行社会主义核心价值观"], (some "根据有关法律、行政法规"), (some "结合本省实际")⟩
theorem rule_2e4bcff4c1f2_1 (e : Evidence) :
    review check_2e4bcff4c1f2_1 e = .allSupported ↔ aligned check_2e4bcff4c1f2_1 e :=
  allSupported_iff check_2e4bcff4c1f2_1 e
example : tests check_2e4bcff4c1f2_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《江苏省妇女权益保障条例》
https://flk.npc.gov.cn/detail?id=ff80818198a7eafa0198f36ecf976597
原文节选
第一条（节选）　为了保障妇女合法权益，促进男女平等和妇女全面发展，充分发挥妇女在全面建设社会主义现代化国家中的作用，弘扬社会主义核心价值观，根据《中华人民共和国妇女权益保障法》等法律、行政法规，结合本省实际，制定本条例。
并列立法目的与制定依据
-/
def check_d09616cdb5f5_1 : Rule :=
  ⟨"保障妇女合法权益", "促进男女平等和妇女全面发展", ["充分发挥妇女在全面建设社会主义现代化国家中的作用", "弘扬社会主义核心价值观"], (some "根据《中华人民共和国妇女权益保障法》等法律、行政法规"), (some "结合本省实际")⟩
theorem rule_d09616cdb5f5_1 (e : Evidence) :
    review check_d09616cdb5f5_1 e = .allSupported ↔ aligned check_d09616cdb5f5_1 e :=
  allSupported_iff check_d09616cdb5f5_1 e
example : tests check_d09616cdb5f5_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《江苏省学生体质健康促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697249019b720953e2465a
原文节选
第一条（节选）　为了增强学生体质，促进学生健康成长，根据《中华人民共和国教育法》等法律、行政法规，结合本省实际，制定本条例。
并列立法目的与制定依据
-/
def check_13606added3b_1 : Rule :=
  ⟨"增强学生体质", "促进学生健康成长", [], (some "根据《中华人民共和国教育法》等法律、行政法规"), (some "结合本省实际")⟩
theorem rule_13606added3b_1 (e : Evidence) :
    review check_13606added3b_1 e = .allSupported ↔ aligned check_13606added3b_1 e :=
  allSupported_iff check_13606added3b_1 e
example : tests check_13606added3b_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《江苏省安全生产条例》
https://flk.npc.gov.cn/detail?id=ff80818187aa33300187bb03311b48a8
原文节选
第一条（节选）　为了加强安全生产工作，防止和减少生产安全事故，保障人民群众生命和财产安全，促进经济社会高质量发展，根据《中华人民共和国安全生产法》等法律、行政法规，结合本省实际，制定本条例。
并列立法目的与制定依据
-/
def check_003a0d56f5bc_1 : Rule :=
  ⟨"加强安全生产工作", "防止和减少生产安全事故", ["保障人民群众生命和财产安全", "促进经济社会高质量发展"], (some "根据《中华人民共和国安全生产法》等法律、行政法规"), (some "结合本省实际")⟩
theorem rule_003a0d56f5bc_1 (e : Evidence) :
    review check_003a0d56f5bc_1 e = .allSupported ↔ aligned check_003a0d56f5bc_1 e :=
  allSupported_iff check_003a0d56f5bc_1 e
example : tests check_003a0d56f5bc_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《江苏省宗教事务条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c101705b2e196f6796
原文节选
第一条（节选）　为了保障公民宗教信仰自由，维护宗教和睦与社会和谐，规范宗教事务管理，提高宗教工作法治化水平，根据国务院《宗教事务条例》和有关法律、行政法规，结合本省实际，制定本条例。
并列立法目的与制定依据
-/
def check_35d9f85b351c_1 : Rule :=
  ⟨"保障公民宗教信仰自由", "维护宗教和睦与社会和谐", ["规范宗教事务管理", "提高宗教工作法治化水平"], (some "根据国务院《宗教事务条例》和有关法律、行政法规"), (some "结合本省实际")⟩
theorem rule_35d9f85b351c_1 (e : Evidence) :
    review check_35d9f85b351c_1 e = .allSupported ↔ aligned check_35d9f85b351c_1 e :=
  allSupported_iff check_35d9f85b351c_1 e
example : tests check_35d9f85b351c_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《江苏省实施《中华人民共和国农业技术推广法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612818233258ca
原文节选
第一条（节选）　为了贯彻实施《中华人民共和国农业技术推广法》，加强农业技术推广工作，优化农业结构，推进农业现代化进程，制定本办法。
并列立法目的分项核对
-/
def check_ca67efd60384_1 : Rule :=
  ⟨"贯彻实施《中华人民共和国农业技术推广法》", "加强农业技术推广工作", ["优化农业结构", "推进农业现代化进程"], none, none⟩
theorem rule_ca67efd60384_1 (e : Evidence) :
    review check_ca67efd60384_1 e = .allSupported ↔ aligned check_ca67efd60384_1 e :=
  allSupported_iff check_ca67efd60384_1 e
example : tests check_ca67efd60384_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .allSupported, .allSupported, .allSupported, .allSupported] := by rfl

/- 《江苏省实施《中华人民共和国教师法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161283b59da7ac7
原文节选
第一条（节选）　为了保障教师的合法权益，加强教师队伍建设，促进我省教育事业发展，根据《中华人民共和国教师法》（以下简称《教师法》）和国家有关法律、法规的规定，结合本省实际，制定本办法。
并列立法目的与制定依据
-/
def check_59e9445b233c_1 : Rule :=
  ⟨"保障教师的合法权益", "加强教师队伍建设", ["促进我省教育事业发展"], (some "根据《中华人民共和国教师法》（以下简称《教师法》）和国家有关法律、法规的规定"), (some "结合本省实际")⟩
theorem rule_59e9445b233c_1 (e : Evidence) :
    review check_59e9445b233c_1 e = .allSupported ↔ aligned check_59e9445b233c_1 e :=
  allSupported_iff check_59e9445b233c_1 e
example : tests check_59e9445b233c_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《江苏省实施《中华人民共和国村民委员会组织法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819e48b44c019eee47ffbc01ac
原文节选
第一条（节选）　为了健全基层群众自治制度，发展基层民主，维护村民合法权益，促进乡村全面振兴，推进基层治理体系和治理能力现代化，根据《中华人民共和国村民委员会组织法》等法律、行政法规，结合本省实际，制定本办法。
并列立法目的与制定依据
-/
def check_390bd60ff713_1 : Rule :=
  ⟨"健全基层群众自治制度", "发展基层民主", ["维护村民合法权益", "促进乡村全面振兴", "推进基层治理体系和治理能力现代化"], (some "根据《中华人民共和国村民委员会组织法》等法律、行政法规"), (some "结合本省实际")⟩
theorem rule_390bd60ff713_1 (e : Evidence) :
    review check_390bd60ff713_1 e = .allSupported ↔ aligned check_390bd60ff713_1 e :=
  allSupported_iff check_390bd60ff713_1 e
example : tests check_390bd60ff713_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《江苏省实施《中华人民共和国母婴保健法》办法》
https://flk.npc.gov.cn/detail?id=ff8081818180929401818f73ab237679
原文节选
第一条（节选）　为了保障母婴健康，提高出生人口素质，根据《中华人民共和国母婴保健法》《中华人民共和国母婴保健法实施办法》等法律、行政法规，结合本省实际，制定本办法。
并列立法目的与制定依据
-/
def check_74545fd0383b_1 : Rule :=
  ⟨"保障母婴健康", "提高出生人口素质", [], (some "根据《中华人民共和国母婴保健法》《中华人民共和国母婴保健法实施办法》等法律、行政法规"), (some "结合本省实际")⟩
theorem rule_74545fd0383b_1 (e : Evidence) :
    review check_74545fd0383b_1 e = .allSupported ↔ aligned check_74545fd0383b_1 e :=
  allSupported_iff check_74545fd0383b_1 e
example : tests check_74545fd0383b_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《江苏省家庭农场促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818b6b80c1018b6ea47fc206ea
原文节选
第一条（节选）　为了促进家庭农场高质量发展，引导农业适度规模经营，推进农业现代化和乡村振兴，根据《中华人民共和国乡村振兴促进法》《中华人民共和国农村土地承包法》等法律、行政法规，结合本省实际，制定本条例。
并列立法目的与制定依据
-/
def check_6974c5038d16_1 : Rule :=
  ⟨"促进家庭农场高质量发展", "引导农业适度规模经营", ["推进农业现代化和乡村振兴"], (some "根据《中华人民共和国乡村振兴促进法》《中华人民共和国农村土地承包法》等法律、行政法规"), (some "结合本省实际")⟩
theorem rule_6974c5038d16_1 (e : Evidence) :
    review check_6974c5038d16_1 e = .allSupported ↔ aligned check_6974c5038d16_1 e :=
  allSupported_iff check_6974c5038d16_1 e
example : tests check_6974c5038d16_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《江苏省对台经济文化交流合作促进条例》
https://flk.npc.gov.cn/detail?id=ff808181971b83ab0197c3c612883b5a
原文节选
第一条（节选）　为了促进本省与台湾地区经济文化交流合作，推动两岸关系和平发展、融合发展，根据有关法律、行政法规，结合本省实际，制定本条例。
并列立法目的与制定依据
-/
def check_d012392b9e7c_1 : Rule :=
  ⟨"促进本省与台湾地区经济文化交流合作", "推动两岸关系和平发展、融合发展", [], (some "根据有关法律、行政法规"), (some "结合本省实际")⟩
theorem rule_d012392b9e7c_1 (e : Evidence) :
    review check_d012392b9e7c_1 e = .allSupported ↔ aligned check_d012392b9e7c_1 e :=
  allSupported_iff check_d012392b9e7c_1 e
example : tests check_d012392b9e7c_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《江苏省就业促进条例》
https://flk.npc.gov.cn/detail?id=ff8081817e9b236f017f005b55a117e9
原文节选
第一条（节选）　为了促进更加充分、更高质量的就业，推动经济发展与扩大就业相协调，推进共同富裕，保障社会和谐稳定，根据《中华人民共和国劳动法》《中华人民共和国就业促进法》等法律、行政法规，结合本省实际，制定本条例。
并列立法目的与制定依据
-/
def check_496d2491ef89_1 : Rule :=
  ⟨"促进更加充分、更高质量的就业", "推动经济发展与扩大就业相协调", ["推进共同富裕", "保障社会和谐稳定"], (some "根据《中华人民共和国劳动法》《中华人民共和国就业促进法》等法律、行政法规"), (some "结合本省实际")⟩
theorem rule_496d2491ef89_1 (e : Evidence) :
    review check_496d2491ef89_1 e = .allSupported ↔ aligned check_496d2491ef89_1 e :=
  allSupported_iff check_496d2491ef89_1 e
example : tests check_496d2491ef89_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《江苏省工会劳动法律监督条例》
https://flk.npc.gov.cn/detail?id=ff80808174a08a160174bf4111d71108
原文节选
第一条（节选）　为了保障和规范工会劳动法律监督，维护劳动者合法权益，促进劳动关系和谐稳定，根据《中华人民共和国工会法》《中华人民共和国劳动法》《中华人民共和国劳动合同法》等法律、行政法规，结合本省实际，制定本条例。
并列立法目的与制定依据
-/
def check_9ceba6c05c3d_1 : Rule :=
  ⟨"保障和规范工会劳动法律监督", "维护劳动者合法权益", ["促进劳动关系和谐稳定"], (some "根据《中华人民共和国工会法》《中华人民共和国劳动法》《中华人民共和国劳动合同法》等法律、行政法规"), (some "结合本省实际")⟩
theorem rule_9ceba6c05c3d_1 (e : Evidence) :
    review check_9ceba6c05c3d_1 e = .allSupported ↔ aligned check_9ceba6c05c3d_1 e :=
  allSupported_iff check_9ceba6c05c3d_1 e
example : tests check_9ceba6c05c3d_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《江苏省广告条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb688822730168abe434380a63
原文节选
第一条（节选）　为了规范广告活动，保护消费者的合法权益，促进广告业的健康发展，维护社会经济秩序，发挥广告在社会主义市场经济中的积极作用，根据《中华人民共和国广告法》等法律、行政法规，结合本省实际，制定本条例。
并列立法目的与制定依据
-/
def check_48cf6f57df5d_1 : Rule :=
  ⟨"规范广告活动", "保护消费者的合法权益", ["促进广告业的健康发展", "维护社会经济秩序", "发挥广告在社会主义市场经济中的积极作用"], (some "根据《中华人民共和国广告法》等法律、行政法规"), (some "结合本省实际")⟩
theorem rule_48cf6f57df5d_1 (e : Evidence) :
    review check_48cf6f57df5d_1 e = .allSupported ↔ aligned check_48cf6f57df5d_1 e :=
  allSupported_iff check_48cf6f57df5d_1 e
example : tests check_48cf6f57df5d_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《江苏省广播电视管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5b9617a3e490161c5a59f3305d7
原文节选
第一条（节选）　为了加强广播电视管理，促进广播电视事业发展，丰富人民群众精神文化生活，根据《中华人民共和国公共文化服务保障法》和国务院《广播电视管理条例》等法律、行政法规，结合本省实际，制定本条例。
并列立法目的与制定依据
-/
def check_5d84512d94fc_1 : Rule :=
  ⟨"加强广播电视管理", "促进广播电视事业发展", ["丰富人民群众精神文化生活"], (some "根据《中华人民共和国公共文化服务保障法》和国务院《广播电视管理条例》等法律、行政法规"), (some "结合本省实际")⟩
theorem rule_5d84512d94fc_1 (e : Evidence) :
    review check_5d84512d94fc_1 e = .allSupported ↔ aligned check_5d84512d94fc_1 e :=
  allSupported_iff check_5d84512d94fc_1 e
example : tests check_5d84512d94fc_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《江苏省开发区条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb617a3f0f0161c5aad95e059e
原文节选
第一条（节选）　为了加强开发区建设，规范开发区管理和服务，提升开发区发展质量和水平，发挥开发区功能优势和开放引领作用，促进经济社会发展，根据有关法律、行政法规，结合本省实际，制定本条例。
并列立法目的与制定依据
-/
def check_4b9c0512a750_1 : Rule :=
  ⟨"加强开发区建设", "规范开发区管理和服务", ["提升开发区发展质量和水平", "发挥开发区功能优势和开放引领作用", "促进经济社会发展"], (some "根据有关法律、行政法规"), (some "结合本省实际")⟩
theorem rule_4b9c0512a750_1 (e : Evidence) :
    review check_4b9c0512a750_1 e = .allSupported ↔ aligned check_4b9c0512a750_1 e :=
  allSupported_iff check_4b9c0512a750_1 e
example : tests check_4b9c0512a750_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《江苏省循环经济促进条例》
https://flk.npc.gov.cn/detail?id=ff8081817cbae2b2017cc9c9c8cf4b99
原文节选
第一条（节选）　为了促进循环经济发展，提高资源利用效率，保护和改善环境，加快转变经济发展方式，实现经济社会可持续发展，根据《中华人民共和国循环经济促进法》和相关法律、行政法规，结合本省实际，制定本条例。
并列立法目的与制定依据
-/
def check_e3de8dab7a2d_1 : Rule :=
  ⟨"促进循环经济发展", "提高资源利用效率", ["保护和改善环境", "加快转变经济发展方式", "实现经济社会可持续发展"], (some "根据《中华人民共和国循环经济促进法》和相关法律、行政法规"), (some "结合本省实际")⟩
theorem rule_e3de8dab7a2d_1 (e : Evidence) :
    review check_e3de8dab7a2d_1 e = .allSupported ↔ aligned check_e3de8dab7a2d_1 e :=
  allSupported_iff check_e3de8dab7a2d_1 e
example : tests check_e3de8dab7a2d_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《江苏省志愿服务条例》
https://flk.npc.gov.cn/detail?id=ff808081777d07c501777f5a90f7026c
原文节选
第一条（节选）　为了保障志愿者、志愿服务组织、志愿服务对象的合法权益，鼓励和规范志愿服务，发展志愿服务事业，弘扬奉献、友爱、互助、进步的志愿精神，培育和践行社会主义核心价值观，促进社会文明进步，根据国务院《志愿服务条例》和有关法律、行政法规，结合本省实际，制定本条例。
并列立法目的与制定依据
-/
def check_1baaeea07f40_1 : Rule :=
  ⟨"保障志愿者、志愿服务组织、志愿服务对象的合法权益", "鼓励和规范志愿服务", ["发展志愿服务事业", "弘扬奉献、友爱、互助、进步的志愿精神", "培育和践行社会主义核心价值观", "促进社会文明进步"], (some "根据国务院《志愿服务条例》和有关法律、行政法规"), (some "结合本省实际")⟩
theorem rule_1baaeea07f40_1 (e : Evidence) :
    review check_1baaeea07f40_1 e = .allSupported ↔ aligned check_1baaeea07f40_1 e :=
  allSupported_iff check_1baaeea07f40_1 e
example : tests check_1baaeea07f40_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《江苏省招标投标条例》
https://flk.npc.gov.cn/detail?id=ff808181864a5d91018653f9f1044f99
原文节选
第一条（节选）　为了规范招标投标活动，保护国家利益、社会公共利益和招标投标活动当事人的合法权益，提高市场配置资源的效益和效率，推动经济高质量发展，根据《中华人民共和国招标投标法》《中华人民共和国招标投标法实施条例》等法律、行政法规，结合本省实际，制定本条例。
并列立法目的与制定依据
-/
def check_1f012bf1d8d5_1 : Rule :=
  ⟨"规范招标投标活动", "保护国家利益、社会公共利益和招标投标活动当事人的合法权益", ["提高市场配置资源的效益和效率", "推动经济高质量发展"], (some "根据《中华人民共和国招标投标法》《中华人民共和国招标投标法实施条例》等法律、行政法规"), (some "结合本省实际")⟩
theorem rule_1f012bf1d8d5_1 (e : Evidence) :
    review check_1f012bf1d8d5_1 e = .allSupported ↔ aligned check_1f012bf1d8d5_1 e :=
  allSupported_iff check_1f012bf1d8d5_1 e
example : tests check_1f012bf1d8d5_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《江苏省数字经济促进条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601953c23eb232052
原文节选
第一条（节选）　为了推动数字经济与实体经济深度融合，推进数据要素依法有序流动，保障数据安全，建设数字经济强省，促进经济高质量发展，根据有关法律、行政法规，结合本省实际，制定本条例。
并列立法目的与制定依据
-/
def check_fbaa91550a49_1 : Rule :=
  ⟨"推动数字经济与实体经济深度融合", "推进数据要素依法有序流动", ["保障数据安全", "建设数字经济强省", "促进经济高质量发展"], (some "根据有关法律、行政法规"), (some "结合本省实际")⟩
theorem rule_fbaa91550a49_1 (e : Evidence) :
    review check_fbaa91550a49_1 e = .allSupported ↔ aligned check_fbaa91550a49_1 e :=
  allSupported_iff check_fbaa91550a49_1 e
example : tests check_fbaa91550a49_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《江苏省数据条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0195415f3e4813cb
原文节选
第一条（节选）　为了加强数据资源管理，保护数据权益，保障数据安全，促进数据依法有序流通和应用，推动数据要素赋能新质生产力发展，加快建设数实融合强省，根据《中华人民共和国数据安全法》、《中华人民共和国个人信息保护法》等法律、行政法规，结合本省实际，制定本条例。
并列立法目的与制定依据
-/
def check_6b8312be9606_1 : Rule :=
  ⟨"加强数据资源管理", "保护数据权益", ["保障数据安全", "促进数据依法有序流通和应用", "推动数据要素赋能新质生产力发展", "加快建设数实融合强省"], (some "根据《中华人民共和国数据安全法》、《中华人民共和国个人信息保护法》等法律、行政法规"), (some "结合本省实际")⟩
theorem rule_6b8312be9606_1 (e : Evidence) :
    review check_6b8312be9606_1 e = .allSupported ↔ aligned check_6b8312be9606_1 e :=
  allSupported_iff check_6b8312be9606_1 e
example : tests check_6b8312be9606_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《江苏省文物保护条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72d6e019a520b7f9e1c09
原文节选
第一条（节选）　为加强对文物的保护和管理，继承优秀历史文化遗产，根据《中华人民共和国文物保护法》等有关法律、行政法规，结合本省实际，制定本条例。
并列立法目的与制定依据
-/
def check_42e7901bd425_1 : Rule :=
  ⟨"加强对文物的保护和管理", "继承优秀历史文化遗产", [], (some "根据《中华人民共和国文物保护法》等有关法律、行政法规"), (some "结合本省实际")⟩
theorem rule_42e7901bd425_1 (e : Evidence) :
    review check_42e7901bd425_1 e = .allSupported ↔ aligned check_42e7901bd425_1 e :=
  allSupported_iff check_42e7901bd425_1 e
example : tests check_42e7901bd425_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《江苏省旅游条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c5093105dd
原文节选
第一条（节选）　为了保障旅游者、旅游经营者和旅游从业人员的合法权益，规范旅游市场秩序，保护和合理开发利用旅游资源，促进旅游业持续健康发展，根据《中华人民共和国旅游法》以及有关法律、行政法规，结合本省实际，制定本条例。
并列立法目的与制定依据
-/
def check_744ed1c0d3b9_1 : Rule :=
  ⟨"保障旅游者、旅游经营者和旅游从业人员的合法权益", "规范旅游市场秩序", ["保护和合理开发利用旅游资源", "促进旅游业持续健康发展"], (some "根据《中华人民共和国旅游法》以及有关法律、行政法规"), (some "结合本省实际")⟩
theorem rule_744ed1c0d3b9_1 (e : Evidence) :
    review check_744ed1c0d3b9_1 e = .allSupported ↔ aligned check_744ed1c0d3b9_1 e :=
  allSupported_iff check_744ed1c0d3b9_1 e
example : tests check_744ed1c0d3b9_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《江苏省无线电管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b493019eee3570bd5a4c
原文节选
第一条（节选）　为了加强无线电管理，维护空中电波秩序，有效开发、利用、保护无线电频谱资源，服务经济社会高质量发展，根据《中华人民共和国无线电管理条例》和有关法律、行政法规，结合本省实际，制定本条例。
并列立法目的与制定依据
-/
def check_e2af60b177f9_1 : Rule :=
  ⟨"加强无线电管理", "维护空中电波秩序", ["有效开发、利用、保护无线电频谱资源", "服务经济社会高质量发展"], (some "根据《中华人民共和国无线电管理条例》和有关法律、行政法规"), (some "结合本省实际")⟩
theorem rule_e2af60b177f9_1 (e : Evidence) :
    review check_e2af60b177f9_1 e = .allSupported ↔ aligned check_e2af60b177f9_1 e :=
  allSupported_iff check_e2af60b177f9_1 e
example : tests check_e2af60b177f9_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《江苏省未成年人保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c69c04076a
原文节选
第一条（节选）　为了保护未成年人身心健康，保障未成年人合法权益，促进未成年人在品德、智力、体质等方面全面发展，根据《中华人民共和国未成年人保护法》、《中华人民共和国预防未成年人犯罪法》等法律、行政法规，结合本省实际，制定本条例。
并列立法目的与制定依据
-/
def check_46d6ebc11c89_1 : Rule :=
  ⟨"保护未成年人身心健康", "保障未成年人合法权益", ["促进未成年人在品德、智力、体质等方面全面发展"], (some "根据《中华人民共和国未成年人保护法》、《中华人民共和国预防未成年人犯罪法》等法律、行政法规"), (some "结合本省实际")⟩
theorem rule_46d6ebc11c89_1 (e : Evidence) :
    review check_46d6ebc11c89_1 e = .allSupported ↔ aligned check_46d6ebc11c89_1 e :=
  allSupported_iff check_46d6ebc11c89_1 e
example : tests check_46d6ebc11c89_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《江苏省村民委员会选举办法》
https://flk.npc.gov.cn/detail?id=ff8081819e48b3aa019eee475d17029b
原文节选
第一条（节选）　为了规范村民委员会选举工作，保障村民依法行使民主权利，推进农村基层群众自治，根据《中华人民共和国村民委员会组织法》，结合本省实际，制定本办法。
并列立法目的与制定依据
-/
def check_64d5cea611c1_1 : Rule :=
  ⟨"规范村民委员会选举工作", "保障村民依法行使民主权利", ["推进农村基层群众自治"], (some "根据《中华人民共和国村民委员会组织法》"), (some "结合本省实际")⟩
theorem rule_64d5cea611c1_1 (e : Evidence) :
    review check_64d5cea611c1_1 e = .allSupported ↔ aligned check_64d5cea611c1_1 e :=
  allSupported_iff check_64d5cea611c1_1 e
example : tests check_64d5cea611c1_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《江苏省检验检测条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72c4f019a51ed98ec0c08
原文节选
第一条（节选）　为了规范检验检测活动，维护检验检测的公信力和有效性，营造公平竞争的市场环境，促进经济社会高质量发展，根据有关法律、行政法规，结合本省实际，制定本条例。
并列立法目的与制定依据
-/
def check_b8e7e3acf88d_1 : Rule :=
  ⟨"规范检验检测活动", "维护检验检测的公信力和有效性", ["营造公平竞争的市场环境", "促进经济社会高质量发展"], (some "根据有关法律、行政法规"), (some "结合本省实际")⟩
theorem rule_b8e7e3acf88d_1 (e : Evidence) :
    review check_b8e7e3acf88d_1 e = .allSupported ↔ aligned check_b8e7e3acf88d_1 e :=
  allSupported_iff check_b8e7e3acf88d_1 e
example : tests check_b8e7e3acf88d_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《江苏省殡葬管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817ca258e9017ca6d0db560d7c
原文节选
第一条（节选）　为了加强殡葬管理，推进殡葬改革，满足殡葬服务需求，维护逝者尊严，促进社会主义精神文明和生态文明建设，根据国务院《殡葬管理条例》等法律、行政法规，结合本省实际，制定本条例。
并列立法目的与制定依据
-/
def check_13b1277af2ef_1 : Rule :=
  ⟨"加强殡葬管理", "推进殡葬改革", ["满足殡葬服务需求", "维护逝者尊严", "促进社会主义精神文明和生态文明建设"], (some "根据国务院《殡葬管理条例》等法律、行政法规"), (some "结合本省实际")⟩
theorem rule_13b1277af2ef_1 (e : Evidence) :
    review check_13b1277af2ef_1 e = .allSupported ↔ aligned check_13b1277af2ef_1 e :=
  allSupported_iff check_13b1277af2ef_1 e
example : tests check_13b1277af2ef_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《江苏省民用航空条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612825f0a06862
原文节选
第一条（节选）　为了促进民用航空发展，加强民用航空管理，保障民用机场安全和有序运营，维护当事人的合法权益，根据《中华人民共和国民用航空法》、国务院《民用机场管理条例》等法律、行政法规，结合本省实际，制定本条例。
并列立法目的与制定依据
-/
def check_7995fee0d640_1 : Rule :=
  ⟨"促进民用航空发展", "加强民用航空管理", ["保障民用机场安全和有序运营", "维护当事人的合法权益"], (some "根据《中华人民共和国民用航空法》、国务院《民用机场管理条例》等法律、行政法规"), (some "结合本省实际")⟩
theorem rule_7995fee0d640_1 (e : Evidence) :
    review check_7995fee0d640_1 e = .allSupported ↔ aligned check_7995fee0d640_1 e :=
  allSupported_iff check_7995fee0d640_1 e
example : tests check_7995fee0d640_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《江苏省民营经济促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819c46f9bb019c97c7c12638b6
原文节选
第一条（节选）　为了优化民营经济发展环境，保证各类经济组织公平参与市场竞争，促进民营经济健康发展和民营经济人士健康成长，发挥民营经济在中国式现代化江苏新实践中的重要作用，根据《中华人民共和国民营经济促进法》等法律、行政法规，结合本省实际，制定本条例。
并列立法目的与制定依据
-/
def check_4db926376db4_1 : Rule :=
  ⟨"优化民营经济发展环境", "保证各类经济组织公平参与市场竞争", ["促进民营经济健康发展和民营经济人士健康成长", "发挥民营经济在中国式现代化江苏新实践中的重要作用"], (some "根据《中华人民共和国民营经济促进法》等法律、行政法规"), (some "结合本省实际")⟩
theorem rule_4db926376db4_1 (e : Evidence) :
    review check_4db926376db4_1 e = .allSupported ↔ aligned check_4db926376db4_1 e :=
  allSupported_iff check_4db926376db4_1 e
example : tests check_4db926376db4_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《江苏省水利工程管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a06bbbaa7f1621
原文节选
第一条（节选）　为了加强水利工程管理，保证工程完好和安全，充分发挥水利工程的防洪、排涝、灌溉、供水、航运等综合效益，保障人民生命财产和国家财产的安全，促进社会主义建设事业的发展，根据《中华人民共和国水法》等法律、行政法规，结合本省实际，制定本条例。
并列立法目的与制定依据
-/
def check_09d692cefa33_1 : Rule :=
  ⟨"加强水利工程管理", "保证工程完好和安全", ["充分发挥水利工程的防洪、排涝、灌溉、供水、航运等综合效益", "保障人民生命财产和国家财产的安全", "促进社会主义建设事业的发展"], (some "根据《中华人民共和国水法》等法律、行政法规"), (some "结合本省实际")⟩
theorem rule_09d692cefa33_1 (e : Evidence) :
    review check_09d692cefa33_1 e = .allSupported ↔ aligned check_09d692cefa33_1 e :=
  allSupported_iff check_09d692cefa33_1 e
example : tests check_09d692cefa33_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《江苏省水污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a06bb032da389a
原文节选
第一条（节选）　为了保护和改善生态环境，防治水污染，保障饮用水安全，维护公众健康，推进生态文明建设，推动绿色低碳发展，根据《中华人民共和国生态环境法典》等法律、行政法规，结合本省实际，制定本条例。
并列立法目的与制定依据
-/
def check_68c7c935e7ba_1 : Rule :=
  ⟨"保护和改善生态环境", "防治水污染", ["保障饮用水安全", "维护公众健康", "推进生态文明建设", "推动绿色低碳发展"], (some "根据《中华人民共和国生态环境法典》等法律、行政法规"), (some "结合本省实际")⟩
theorem rule_68c7c935e7ba_1 (e : Evidence) :
    review check_68c7c935e7ba_1 e = .allSupported ↔ aligned check_68c7c935e7ba_1 e :=
  allSupported_iff check_68c7c935e7ba_1 e
example : tests check_68c7c935e7ba_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《江苏省水路交通运输条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601967b7f46801885
原文节选
第一条（节选）　为了合理开发利用和保护水运资源，维护水路交通运输秩序，保障水路交通运输安全，促进水路交通运输事业发展，根据《中华人民共和国航道法》《中华人民共和国港口法》《中华人民共和国内河交通安全管理条例》和国务院《国内水路运输管理条例》等法律、行政法规，结合本省实际，制定本条例。
并列立法目的与制定依据
-/
def check_cea0c0e1bcaa_1 : Rule :=
  ⟨"合理开发利用和保护水运资源", "维护水路交通运输秩序", ["保障水路交通运输安全", "促进水路交通运输事业发展"], (some "根据《中华人民共和国航道法》《中华人民共和国港口法》《中华人民共和国内河交通安全管理条例》和国务院《国内水路运输管理条例》等法律、行政法规"), (some "结合本省实际")⟩
theorem rule_cea0c0e1bcaa_1 (e : Evidence) :
    review check_cea0c0e1bcaa_1 e = .allSupported ↔ aligned check_cea0c0e1bcaa_1 e :=
  allSupported_iff check_cea0c0e1bcaa_1 e
example : tests check_cea0c0e1bcaa_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《江苏省法律援助条例》
https://flk.npc.gov.cn/detail?id=ff808181927f09310192b2f7ae1a077c
原文节选
第一条（节选）　为了规范和促进法律援助工作，保障公民和有关当事人的合法权益，保障法律正确实施，维护社会公平正义，根据《中华人民共和国法律援助法》等法律、行政法规，结合本省实际，制定本条例。
并列立法目的与制定依据
-/
def check_32614bfcebe5_1 : Rule :=
  ⟨"规范和促进法律援助工作", "保障公民和有关当事人的合法权益", ["保障法律正确实施", "维护社会公平正义"], (some "根据《中华人民共和国法律援助法》等法律、行政法规"), (some "结合本省实际")⟩
theorem rule_32614bfcebe5_1 (e : Evidence) :
    review check_32614bfcebe5_1 e = .allSupported ↔ aligned check_32614bfcebe5_1 e :=
  allSupported_iff check_32614bfcebe5_1 e
example : tests check_32614bfcebe5_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《江苏省海域使用管理条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd40176d160256f48a5
原文节选
第一条（节选）　为了加强海域使用管理，合理开发和科学利用海域资源，维护国家海域所有权和海域使用权人的合法权益，促进海洋经济的可持续发展，根据《中华人民共和国海域使用管理法》（以下简称海域使用管理法）和有关法律、行政法规，结合本省实际，制定本条例。
并列立法目的与制定依据
-/
def check_4a1e892b9c1c_1 : Rule :=
  ⟨"加强海域使用管理", "合理开发和科学利用海域资源", ["维护国家海域所有权和海域使用权人的合法权益", "促进海洋经济的可持续发展"], (some "根据《中华人民共和国海域使用管理法》（以下简称海域使用管理法）和有关法律、行政法规"), (some "结合本省实际")⟩
theorem rule_4a1e892b9c1c_1 (e : Evidence) :
    review check_4a1e892b9c1c_1 e = .allSupported ↔ aligned check_4a1e892b9c1c_1 e :=
  allSupported_iff check_4a1e892b9c1c_1 e
example : tests check_4a1e892b9c1c_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《江苏省海洋环境保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a06bb249bb38d0
原文节选
第一条（节选）　为了保护和改善海洋生态环境，保护海洋资源，防治污染，维护生态安全，保障人体健康，推动绿色低碳发展，根据《中华人民共和国生态环境法典》等有关法律、行政法规，结合本省实际，制定本条例。
并列立法目的与制定依据
-/
def check_aed9ba28e3b9_1 : Rule :=
  ⟨"保护和改善海洋生态环境", "保护海洋资源", ["防治污染", "维护生态安全", "保障人体健康", "推动绿色低碳发展"], (some "根据《中华人民共和国生态环境法典》等有关法律、行政法规"), (some "结合本省实际")⟩
theorem rule_aed9ba28e3b9_1 (e : Evidence) :
    review check_aed9ba28e3b9_1 e = .allSupported ↔ aligned check_aed9ba28e3b9_1 e :=
  allSupported_iff check_aed9ba28e3b9_1 e
example : tests check_aed9ba28e3b9_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《江苏省海洋经济促进条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016a6731f94606e9
原文节选
第一条（节选）　为了落实海洋强国战略，提高海洋经济发展质量，促进资源科学利用，实现海洋经济可持续发展，根据有关法律、行政法规，结合本省实际，制定本条例。
并列立法目的与制定依据
-/
def check_0a7fe08d0cdf_1 : Rule :=
  ⟨"落实海洋强国战略", "提高海洋经济发展质量", ["促进资源科学利用", "实现海洋经济可持续发展"], (some "根据有关法律、行政法规"), (some "结合本省实际")⟩
theorem rule_0a7fe08d0cdf_1 (e : Evidence) :
    review check_0a7fe08d0cdf_1 e = .allSupported ↔ aligned check_0a7fe08d0cdf_1 e :=
  allSupported_iff check_0a7fe08d0cdf_1 e
example : tests check_0a7fe08d0cdf_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《江苏省消费者权益保护条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72c4f019a520c49ed0d11
原文节选
第一条（节选）　为了保护消费者的合法权益，维护社会经济秩序，促进社会主义市场经济健康发展，根据《中华人民共和国消费者权益保护法》等法律、行政法规，结合本省实际，制定本条例。
并列立法目的与制定依据
-/
def check_5105daa0642a_1 : Rule :=
  ⟨"保护消费者的合法权益", "维护社会经济秩序", ["促进社会主义市场经济健康发展"], (some "根据《中华人民共和国消费者权益保护法》等法律、行政法规"), (some "结合本省实际")⟩
theorem rule_5105daa0642a_1 (e : Evidence) :
    review check_5105daa0642a_1 e = .allSupported ↔ aligned check_5105daa0642a_1 e :=
  allSupported_iff check_5105daa0642a_1 e
example : tests check_5105daa0642a_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《江苏省消防条例》
https://flk.npc.gov.cn/detail?id=ff808181864a5d91018653f61bbd4f61
原文节选
第一条（节选）　为了预防火灾和减少火灾危害，加强应急救援工作，提高防灾减灾救灾能力，保护人身、财产安全，维护社会公共安全，根据《中华人民共和国消防法》等有关法律、行政法规，结合本省实际，制定本条例。
并列立法目的与制定依据
-/
def check_01a9c73ee46d_1 : Rule :=
  ⟨"预防火灾和减少火灾危害", "加强应急救援工作", ["提高防灾减灾救灾能力", "保护人身、财产安全", "维护社会公共安全"], (some "根据《中华人民共和国消防法》等有关法律、行政法规"), (some "结合本省实际")⟩
theorem rule_01a9c73ee46d_1 (e : Evidence) :
    review check_01a9c73ee46d_1 e = .allSupported ↔ aligned check_01a9c73ee46d_1 e :=
  allSupported_iff check_01a9c73ee46d_1 e
example : tests check_01a9c73ee46d_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《江苏省渔业港口和渔业船舶管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b3aa019eee403f840242
原文节选
第一条（节选）　为了加强渔业港口和渔业船舶管理，保护渔业港口和渔业船舶所有人、经营人的合法权益，保障渔业港口和渔业船舶从业人员的人身、财产安全，促进渔业可持续发展，根据《中华人民共和国渔业法》、《中华人民共和国港口法》以及有关法律、行政法规，结合本省实际，制定本条例。
并列立法目的与制定依据
-/
def check_8b440ac3f355_1 : Rule :=
  ⟨"加强渔业港口和渔业船舶管理", "保护渔业港口和渔业船舶所有人、经营人的合法权益", ["保障渔业港口和渔业船舶从业人员的人身、财产安全", "促进渔业可持续发展"], (some "根据《中华人民共和国渔业法》、《中华人民共和国港口法》以及有关法律、行政法规"), (some "结合本省实际")⟩
theorem rule_8b440ac3f355_1 (e : Evidence) :
    review check_8b440ac3f355_1 e = .allSupported ↔ aligned check_8b440ac3f355_1 e :=
  allSupported_iff check_8b440ac3f355_1 e
example : tests check_8b440ac3f355_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《江苏省渔业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b3aa019eee3fa133023a
原文节选
第一条（节选）　为了加强渔业资源的保护、开发和可持续利用，保护渔业水域生态环境，保障渔业生产者的合法权益，促进渔业高质量发展，根据《中华人民共和国渔业法》等法律、行政法规，结合本省实际，制定本条例。
并列立法目的与制定依据
-/
def check_9467bd115ba2_1 : Rule :=
  ⟨"加强渔业资源的保护、开发和可持续利用", "保护渔业水域生态环境", ["保障渔业生产者的合法权益", "促进渔业高质量发展"], (some "根据《中华人民共和国渔业法》等法律、行政法规"), (some "结合本省实际")⟩
theorem rule_9467bd115ba2_1 (e : Evidence) :
    review check_9467bd115ba2_1 e = .allSupported ↔ aligned check_9467bd115ba2_1 e :=
  allSupported_iff check_9467bd115ba2_1 e
example : tests check_9467bd115ba2_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《江苏省燃气管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01953c29103a4a11
原文节选
第一条（节选）　为了加强燃气管理，保障燃气供应，保障公民生命财产安全和社会公共安全，维护用户和燃气经营者的合法权益，促进燃气事业的健康发展，根据国务院《城镇燃气管理条例》以及相关法律、行政法规，结合本省实际，制定本条例。
并列立法目的与制定依据
-/
def check_bd58f25bb91e_1 : Rule :=
  ⟨"加强燃气管理", "保障燃气供应", ["保障公民生命财产安全和社会公共安全", "维护用户和燃气经营者的合法权益", "促进燃气事业的健康发展"], (some "根据国务院《城镇燃气管理条例》以及相关法律、行政法规"), (some "结合本省实际")⟩
theorem rule_bd58f25bb91e_1 (e : Evidence) :
    review check_bd58f25bb91e_1 e = .allSupported ↔ aligned check_bd58f25bb91e_1 e :=
  allSupported_iff check_bd58f25bb91e_1 e
example : tests check_bd58f25bb91e_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《江苏省物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817cbae136017ccb1bc36f505e
原文节选
第一条（节选）　为了规范物业管理活动，维护物业管理各方的合法权益，营造良好的居住和工作环境，促进和谐社区建设，根据《中华人民共和国民法典》、国务院《物业管理条例》等法律、行政法规，结合本省实际，制定本条例。
并列立法目的与制定依据
-/
def check_4ba1afce5484_1 : Rule :=
  ⟨"规范物业管理活动", "维护物业管理各方的合法权益", ["营造良好的居住和工作环境", "促进和谐社区建设"], (some "根据《中华人民共和国民法典》、国务院《物业管理条例》等法律、行政法规"), (some "结合本省实际")⟩
theorem rule_4ba1afce5484_1 (e : Evidence) :
    review check_4ba1afce5484_1 e = .allSupported ↔ aligned check_4ba1afce5484_1 e :=
  allSupported_iff check_4ba1afce5484_1 e
example : tests check_4ba1afce5484_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《江苏省特种设备安全条例》
https://flk.npc.gov.cn/detail?id=ff8081817a332fe2017a36c0026c0348
原文节选
第一条（节选）　为了加强特种设备安全工作，预防和减少特种设备事故，保障人身和财产安全，促进经济社会发展，根据《中华人民共和国特种设备安全法》等法律、行政法规，结合本省实际，制定本条例。
并列立法目的与制定依据
-/
def check_0f7841316b79_1 : Rule :=
  ⟨"加强特种设备安全工作", "预防和减少特种设备事故", ["保障人身和财产安全", "促进经济社会发展"], (some "根据《中华人民共和国特种设备安全法》等法律、行政法规"), (some "结合本省实际")⟩
theorem rule_0f7841316b79_1 (e : Evidence) :
    review check_0f7841316b79_1 e = .allSupported ↔ aligned check_0f7841316b79_1 e :=
  allSupported_iff check_0f7841316b79_1 e
example : tests check_0f7841316b79_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《江苏省生态公益林条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161283ab0d47a25
原文节选
第一条（节选）　为了加强生态公益林的建设和保护，改善生态状况，维护生态安全，保护生态公益林所有者、经营者的合法权益，根据《中华人民共和国森林法》和有关法律、行政法规，结合本省实际，制定本条例。
并列立法目的与制定依据
-/
def check_d0f5e6a79d4f_1 : Rule :=
  ⟨"加强生态公益林的建设和保护", "改善生态状况", ["维护生态安全", "保护生态公益林所有者、经营者的合法权益"], (some "根据《中华人民共和国森林法》和有关法律、行政法规"), (some "结合本省实际")⟩
theorem rule_d0f5e6a79d4f_1 (e : Evidence) :
    review check_d0f5e6a79d4f_1 e = .allSupported ↔ aligned check_d0f5e6a79d4f_1 e :=
  allSupported_iff check_d0f5e6a79d4f_1 e
example : tests check_d0f5e6a79d4f_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《江苏省电力条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c101703c67cee753a2
原文节选
第一条（节选）　为了促进电力事业发展，保障电力建设、生产供应和使用，维护电力投资者、经营者和使用者合法权益，根据《中华人民共和国电力法》《中华人民共和国可再生能源法》和国务院《电力供应与使用条例》等法律、行政法规，结合本省实际，制定本条例。
并列立法目的与制定依据
-/
def check_f19cabe5c762_1 : Rule :=
  ⟨"促进电力事业发展", "保障电力建设、生产供应和使用", ["维护电力投资者、经营者和使用者合法权益"], (some "根据《中华人民共和国电力法》《中华人民共和国可再生能源法》和国务院《电力供应与使用条例》等法律、行政法规"), (some "结合本省实际")⟩
theorem rule_f19cabe5c762_1 (e : Evidence) :
    review check_f19cabe5c762_1 e = .allSupported ↔ aligned check_f19cabe5c762_1 e :=
  allSupported_iff check_f19cabe5c762_1 e
example : tests check_f19cabe5c762_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《江苏省知识产权促进和保护条例》
https://flk.npc.gov.cn/detail?id=ff8081817e9b1ec8017efb5e763668f8
原文节选
第一条（节选）　为了全面加强知识产权保护，促进知识产权高质量发展，激发全社会创新活力，推动知识产权强省建设，根据有关法律、行政法规，结合本省实际，制定本条例。
并列立法目的与制定依据
-/
def check_62f02681b3e1_1 : Rule :=
  ⟨"全面加强知识产权保护", "促进知识产权高质量发展", ["激发全社会创新活力", "推动知识产权强省建设"], (some "根据有关法律、行政法规"), (some "结合本省实际")⟩
theorem rule_62f02681b3e1_1 (e : Evidence) :
    review check_62f02681b3e1_1 e = .allSupported ↔ aligned check_62f02681b3e1_1 e :=
  allSupported_iff check_62f02681b3e1_1 e
example : tests check_62f02681b3e1_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《江苏省社会保险基金监督条例》
https://flk.npc.gov.cn/detail?id=ff80808174a08f0e0174bf4dc82b116f
原文节选
第一条（节选）　为了加强社会保险基金监督管理，保障社会保险基金安全完整，维护社会保险参保人员合法权益，根据《中华人民共和国劳动法》《中华人民共和国社会保险法》等法律、行政法规，结合本省实际，制定本条例。
并列立法目的与制定依据
-/
def check_c4ffbea6240c_1 : Rule :=
  ⟨"加强社会保险基金监督管理", "保障社会保险基金安全完整", ["维护社会保险参保人员合法权益"], (some "根据《中华人民共和国劳动法》《中华人民共和国社会保险法》等法律、行政法规"), (some "结合本省实际")⟩
theorem rule_c4ffbea6240c_1 (e : Evidence) :
    review check_c4ffbea6240c_1 e = .allSupported ↔ aligned check_c4ffbea6240c_1 e :=
  allSupported_iff check_c4ffbea6240c_1 e
example : tests check_c4ffbea6240c_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《江苏省社会保险费征缴条例》
https://flk.npc.gov.cn/detail?id=ff80808174a08a160174bf48e3b51160
原文节选
第一条（节选）　为了加强和规范社会保险费征缴工作，保障社会保险金的发放，维护参保单位和参保个人的合法权益，根据《中华人民共和国劳动法》和有关法律、行政法规，结合本省实际，制定本条例。
并列立法目的与制定依据
-/
def check_5503d16dbad6_1 : Rule :=
  ⟨"加强和规范社会保险费征缴工作", "保障社会保险金的发放", ["维护参保单位和参保个人的合法权益"], (some "根据《中华人民共和国劳动法》和有关法律、行政法规"), (some "结合本省实际")⟩
theorem rule_5503d16dbad6_1 (e : Evidence) :
    review check_5503d16dbad6_1 e = .allSupported ↔ aligned check_5503d16dbad6_1 e :=
  allSupported_iff check_5503d16dbad6_1 e
example : tests check_5503d16dbad6_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《江苏省社会信用条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601953c237e762036
原文节选
第一条（节选）　为了加强社会信用管理，规范社会信用服务，健全社会信用体系，保护信用主体合法权益，提高社会诚信水平，推进治理体系和治理能力现代化，根据有关法律、行政法规，结合本省实际，制定本条例。
并列立法目的与制定依据
-/
def check_1e7b9c7ee0a1_1 : Rule :=
  ⟨"加强社会信用管理", "规范社会信用服务", ["健全社会信用体系", "保护信用主体合法权益", "提高社会诚信水平", "推进治理体系和治理能力现代化"], (some "根据有关法律、行政法规"), (some "结合本省实际")⟩
theorem rule_1e7b9c7ee0a1_1 (e : Evidence) :
    review check_1e7b9c7ee0a1_1 e = .allSupported ↔ aligned check_1e7b9c7ee0a1_1 e :=
  allSupported_iff check_1e7b9c7ee0a1_1 e
example : tests check_1e7b9c7ee0a1_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《江苏省社会科学普及促进条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c5735e0648
原文节选
第一条（节选）　为了加强和规范社会科学普及工作，提高公民的人文社会科学素质，促进人的全面发展和社会文明程度的提高，根据有关法律、行政法规，结合本省实际，制定本条例。
并列立法目的与制定依据
-/
def check_7c737ddaa256_1 : Rule :=
  ⟨"加强和规范社会科学普及工作", "提高公民的人文社会科学素质", ["促进人的全面发展和社会文明程度的提高"], (some "根据有关法律、行政法规"), (some "结合本省实际")⟩
theorem rule_7c737ddaa256_1 (e : Evidence) :
    review check_7c737ddaa256_1 e = .allSupported ↔ aligned check_7c737ddaa256_1 e :=
  allSupported_iff check_7c737ddaa256_1 e
example : tests check_7c737ddaa256_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《江苏省社区矫正工作条例》
https://flk.npc.gov.cn/detail?id=ff8081818b6b8423018b6e9b0880069d
原文节选
第一条（节选）　为了规范和保障社区矫正工作，提高社区矫正工作质量，维护社会和谐稳定，根据《中华人民共和国社区矫正法》等法律、行政法规，结合本省实际，制定本条例。
并列立法目的与制定依据
-/
def check_a6691669b07e_1 : Rule :=
  ⟨"规范和保障社区矫正工作", "提高社区矫正工作质量", ["维护社会和谐稳定"], (some "根据《中华人民共和国社区矫正法》等法律、行政法规"), (some "结合本省实际")⟩
theorem rule_a6691669b07e_1 (e : Evidence) :
    review check_a6691669b07e_1 e = .allSupported ↔ aligned check_a6691669b07e_1 e :=
  allSupported_iff check_a6691669b07e_1 e
example : tests check_a6691669b07e_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《江苏省粮食流通条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601953c26e57f2101
原文节选
第一条（节选）　为了确保粮食有效供给，规范粮食流通秩序，促进粮食产业发展，保障地方粮食安全，根据《中华人民共和国粮食安全保障法》和国务院《粮食流通管理条例》等法律、行政法规，结合本省实际，制定本条例。
并列立法目的与制定依据
-/
def check_41ab8e815aa6_1 : Rule :=
  ⟨"确保粮食有效供给", "规范粮食流通秩序", ["促进粮食产业发展", "保障地方粮食安全"], (some "根据《中华人民共和国粮食安全保障法》和国务院《粮食流通管理条例》等法律、行政法规"), (some "结合本省实际")⟩
theorem rule_41ab8e815aa6_1 (e : Evidence) :
    review check_41ab8e815aa6_1 e = .allSupported ↔ aligned check_41ab8e815aa6_1 e :=
  allSupported_iff check_41ab8e815aa6_1 e
example : tests check_41ab8e815aa6_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《江苏省精神卫生条例》
https://flk.npc.gov.cn/detail?id=ff8081818180a12d01818f69ba6e0058
原文节选
第一条（节选）　为了发展精神卫生事业，规范和完善精神卫生服务，促进公民心理健康，维护精神障碍患者的合法权益，根据《中华人民共和国精神卫生法》等法律、行政法规，结合本省实际，制定本条例。
并列立法目的与制定依据
-/
def check_ac36e71ba5c1_1 : Rule :=
  ⟨"发展精神卫生事业", "规范和完善精神卫生服务", ["促进公民心理健康", "维护精神障碍患者的合法权益"], (some "根据《中华人民共和国精神卫生法》等法律、行政法规"), (some "结合本省实际")⟩
theorem rule_ac36e71ba5c1_1 (e : Evidence) :
    review check_ac36e71ba5c1_1 e = .allSupported ↔ aligned check_ac36e71ba5c1_1 e :=
  allSupported_iff check_ac36e71ba5c1_1 e
example : tests check_ac36e71ba5c1_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《江苏省红十字会条例》
https://flk.npc.gov.cn/detail?id=ff8081817cbae2b2017cc5ae95203886
原文节选
第一条（节选）　为了发展红十字事业，弘扬人道、博爱、奉献的红十字精神，保护人的生命和健康，维护人的尊严，保障和规范红十字会依法履行职责，根据《中华人民共和国红十字会法》等法律、行政法规，结合本省实际，制定本条例。
并列立法目的与制定依据
-/
def check_b65dfe32da79_1 : Rule :=
  ⟨"发展红十字事业", "弘扬人道、博爱、奉献的红十字精神", ["保护人的生命和健康", "维护人的尊严", "保障和规范红十字会依法履行职责"], (some "根据《中华人民共和国红十字会法》等法律、行政法规"), (some "结合本省实际")⟩
theorem rule_b65dfe32da79_1 (e : Evidence) :
    review check_b65dfe32da79_1 e = .allSupported ↔ aligned check_b65dfe32da79_1 e :=
  allSupported_iff check_b65dfe32da79_1 e
example : tests check_b65dfe32da79_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《江苏省红色资源保护利用条例》
https://flk.npc.gov.cn/detail?id=ff8081818d736e08018dc4165a521a35
原文节选
第一条（节选）　为了加强红色资源保护利用，传承红色基因，弘扬红色文化，深化爱国主义、集体主义、社会主义教育，培育和践行社会主义核心价值观，根据《中华人民共和国爱国主义教育法》《中华人民共和国英雄烈士保护法》《中华人民共和国文物保护法》等法律、行政法规，结合本省实际，制定本条例。
并列立法目的与制定依据
-/
def check_0b778cd6cc46_1 : Rule :=
  ⟨"加强红色资源保护利用", "传承红色基因", ["弘扬红色文化", "深化爱国主义、集体主义、社会主义教育", "培育和践行社会主义核心价值观"], (some "根据《中华人民共和国爱国主义教育法》《中华人民共和国英雄烈士保护法》《中华人民共和国文物保护法》等法律、行政法规"), (some "结合本省实际")⟩
theorem rule_0b778cd6cc46_1 (e : Evidence) :
    review check_0b778cd6cc46_1 e = .allSupported ↔ aligned check_0b778cd6cc46_1 e :=
  allSupported_iff check_0b778cd6cc46_1 e
example : tests check_0b778cd6cc46_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《江苏省统计条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440cda01a199ac5d7f7701
原文节选
第一条（节选）　为了加强统计管理和监督，规范统计活动，维护统计调查对象的合法权益，保障统计资料的真实性、准确性、完整性和及时性，发挥统计服务经济社会发展的作用，根据《中华人民共和国统计法》等法律、行政法规，结合本省实际，制定本条例。
并列立法目的与制定依据
-/
def check_b2af5621c42d_1 : Rule :=
  ⟨"加强统计管理和监督", "规范统计活动", ["维护统计调查对象的合法权益", "保障统计资料的真实性、准确性、完整性和及时性", "发挥统计服务经济社会发展的作用"], (some "根据《中华人民共和国统计法》等法律、行政法规"), (some "结合本省实际")⟩
theorem rule_b2af5621c42d_1 (e : Evidence) :
    review check_b2af5621c42d_1 e = .allSupported ↔ aligned check_b2af5621c42d_1 e :=
  allSupported_iff check_b2af5621c42d_1 e
example : tests check_b2af5621c42d_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《江苏省绿色建筑发展条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601953c288b012159
原文节选
第一条（节选）　为了促进绿色建筑发展，规范绿色建筑活动，节约资源，提高人居环境质量，推动新型城镇化建设，根据《中华人民共和国建筑法》以及国家绿色建筑相关规定，结合本省实际，制定本条例。
并列立法目的与制定依据
-/
def check_8714c60de370_1 : Rule :=
  ⟨"促进绿色建筑发展", "规范绿色建筑活动", ["节约资源", "提高人居环境质量", "推动新型城镇化建设"], (some "根据《中华人民共和国建筑法》以及国家绿色建筑相关规定"), (some "结合本省实际")⟩
theorem rule_8714c60de370_1 (e : Evidence) :
    review check_8714c60de370_1 e = .allSupported ↔ aligned check_8714c60de370_1 e :=
  allSupported_iff check_8714c60de370_1 e
example : tests check_8714c60de370_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《江苏省老年人权益保障条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601953c21dae01fc7
原文节选
第一条（节选）　为了保障老年人合法权益，发展老龄事业，弘扬中华民族敬老、养老、助老的美德，促进社会和谐，根据《中华人民共和国老年人权益保障法》等法律、行政法规，结合本省实际，制定本条例。
并列立法目的与制定依据
-/
def check_a0eebf2a4b94_1 : Rule :=
  ⟨"保障老年人合法权益", "发展老龄事业", ["弘扬中华民族敬老、养老、助老的美德", "促进社会和谐"], (some "根据《中华人民共和国老年人权益保障法》等法律、行政法规"), (some "结合本省实际")⟩
theorem rule_a0eebf2a4b94_1 (e : Evidence) :
    review check_a0eebf2a4b94_1 e = .allSupported ↔ aligned check_a0eebf2a4b94_1 e :=
  allSupported_iff check_a0eebf2a4b94_1 e
example : tests check_a0eebf2a4b94_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《江苏省耕地质量管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127cc99dd0ceb
原文节选
第一条（节选）　为了保护和提高耕地质量，保障农产品有效供给和质量安全，促进农业可持续发展，根据《中华人民共和国农业法》、《中华人民共和国土地管理法》、国务院《基本农田保护条例》等法律、行政法规，结合本省实际，制定本条例。
并列立法目的与制定依据
-/
def check_997d26a5c758_1 : Rule :=
  ⟨"保护和提高耕地质量", "保障农产品有效供给和质量安全", ["促进农业可持续发展"], (some "根据《中华人民共和国农业法》、《中华人民共和国土地管理法》、国务院《基本农田保护条例》等法律、行政法规"), (some "结合本省实际")⟩
theorem rule_997d26a5c758_1 (e : Evidence) :
    review check_997d26a5c758_1 e = .allSupported ↔ aligned check_997d26a5c758_1 e :=
  allSupported_iff check_997d26a5c758_1 e
example : tests check_997d26a5c758_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《江苏省职业教育校企合作促进条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb6a291f86016a67bf710406a4
原文节选
第一条（节选）　为了促进职业教育学校与企业深度合作，推动产教融合，完善现代职业教育制度，服务经济社会发展，根据《中华人民共和国职业教育法》等法律、行政法规，结合本省实际，制定本条例。
并列立法目的与制定依据
-/
def check_0b90049f13c7_1 : Rule :=
  ⟨"促进职业教育学校与企业深度合作", "推动产教融合", ["完善现代职业教育制度", "服务经济社会发展"], (some "根据《中华人民共和国职业教育法》等法律、行政法规"), (some "结合本省实际")⟩
theorem rule_0b90049f13c7_1 (e : Evidence) :
    review check_0b90049f13c7_1 e = .allSupported ↔ aligned check_0b90049f13c7_1 e :=
  allSupported_iff check_0b90049f13c7_1 e
example : tests check_0b90049f13c7_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《江苏省节约用水条例》
https://flk.npc.gov.cn/detail?id=ff80818194a5cf2901953c2981ec6299
原文节选
第一条（节选）　为了推动全社会节约水资源，提高用水效率，保护和改善生态环境，建设节水型社会，促进经济社会可持续发展，根据《中华人民共和国水法》等法律、行政法规，结合本省实际，制定本条例。
并列立法目的与制定依据
-/
def check_9398348b5efe_1 : Rule :=
  ⟨"推动全社会节约水资源", "提高用水效率", ["保护和改善生态环境", "建设节水型社会", "促进经济社会可持续发展"], (some "根据《中华人民共和国水法》等法律、行政法规"), (some "结合本省实际")⟩
theorem rule_9398348b5efe_1 (e : Evidence) :
    review check_9398348b5efe_1 e = .allSupported ↔ aligned check_9398348b5efe_1 e :=
  allSupported_iff check_9398348b5efe_1 e
example : tests check_9398348b5efe_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《江苏省节约能源条例》
https://flk.npc.gov.cn/detail?id=ff8081817cbadfae017ccaeaee704d2c
原文节选
第一条（节选）　为了推进全社会节约能源，合理有效地利用能源，保护和改善环境，促进经济社会全面协调可持续发展，根据《中华人民共和国节约能源法》等法律、行政法规，结合本省实际，制定本条例。
并列立法目的与制定依据
-/
def check_aab5993d91c1_1 : Rule :=
  ⟨"推进全社会节约能源", "合理有效地利用能源", ["保护和改善环境", "促进经济社会全面协调可持续发展"], (some "根据《中华人民共和国节约能源法》等法律、行政法规"), (some "结合本省实际")⟩
theorem rule_aab5993d91c1_1 (e : Evidence) :
    review check_aab5993d91c1_1 e = .allSupported ↔ aligned check_aab5993d91c1_1 e :=
  allSupported_iff check_aab5993d91c1_1 e
example : tests check_aab5993d91c1_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《江苏省行政程序条例》
https://flk.npc.gov.cn/detail?id=ff80818182d99bf60182edacac912ca8
原文节选
第一条（节选）　为了规范、保障和监督行政机关依法行使行政职权，提高依法行政水平，促进法治政府建设，维护公民、法人和其他组织的合法权益，根据有关法律、行政法规，结合本省实际，制定本条例。
并列立法目的与制定依据
-/
def check_9058c6e11002_1 : Rule :=
  ⟨"规范、保障和监督行政机关依法行使行政职权", "提高依法行政水平", ["促进法治政府建设", "维护公民、法人和其他组织的合法权益"], (some "根据有关法律、行政法规"), (some "结合本省实际")⟩
theorem rule_9058c6e11002_1 (e : Evidence) :
    review check_9058c6e11002_1 e = .allSupported ↔ aligned check_9058c6e11002_1 e :=
  allSupported_iff check_9058c6e11002_1 e
example : tests check_9058c6e11002_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《江苏省软件产业促进条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01953b1bcbdc3413
原文节选
第一条（节选）　为了深入实施国家软件发展战略，优化软件产业发展环境，推动软件产业高质量发展，促进实体经济和数字经济深度融合，培育发展新质生产力，根据有关法律、行政法规，结合本省实际，制定本条例。
并列立法目的与制定依据
-/
def check_07f71b14e6f5_1 : Rule :=
  ⟨"深入实施国家软件发展战略", "优化软件产业发展环境", ["推动软件产业高质量发展", "促进实体经济和数字经济深度融合", "培育发展新质生产力"], (some "根据有关法律、行政法规"), (some "结合本省实际")⟩
theorem rule_07f71b14e6f5_1 (e : Evidence) :
    review check_07f71b14e6f5_1 e = .allSupported ↔ aligned check_07f71b14e6f5_1 e :=
  allSupported_iff check_07f71b14e6f5_1 e
example : tests check_07f71b14e6f5_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《江苏省通榆河水污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a06b9cdd6514fb
原文节选
第一条（节选）　为了防治通榆河水污染，保障饮用水安全，维护公众健康，促进本省沿海地区经济社会高质量发展，根据《中华人民共和国生态环境法典》等法律、行政法规，结合本省实际，制定本条例。
并列立法目的与制定依据
-/
def check_0da37261e464_1 : Rule :=
  ⟨"防治通榆河水污染", "保障饮用水安全", ["维护公众健康", "促进本省沿海地区经济社会高质量发展"], (some "根据《中华人民共和国生态环境法典》等法律、行政法规"), (some "结合本省实际")⟩
theorem rule_0da37261e464_1 (e : Evidence) :
    review check_0da37261e464_1 e = .allSupported ↔ aligned check_0da37261e464_1 e :=
  allSupported_iff check_0da37261e464_1 e
example : tests check_0da37261e464_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《江苏省道路交通安全条例》
https://flk.npc.gov.cn/detail?id=ff8081818a22132f018a24f073b103fe
原文节选
第一条（节选）　为了维护道路交通秩序，预防和减少道路交通事故，保护人身和财产安全及其他合法权益，提高通行效率，根据《中华人民共和国道路交通安全法》及其实施条例等法律、行政法规，结合本省实际，制定本条例。
并列立法目的与制定依据
-/
def check_ea992f929534_1 : Rule :=
  ⟨"维护道路交通秩序", "预防和减少道路交通事故", ["保护人身和财产安全及其他合法权益", "提高通行效率"], (some "根据《中华人民共和国道路交通安全法》及其实施条例等法律、行政法规"), (some "结合本省实际")⟩
theorem rule_ea992f929534_1 (e : Evidence) :
    review check_ea992f929534_1 e = .allSupported ↔ aligned check_ea992f929534_1 e :=
  allSupported_iff check_ea992f929534_1 e
example : tests check_ea992f929534_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《江苏省道路运输条例》
https://flk.npc.gov.cn/detail?id=ff808181905e691701907296f8973b89
原文节选
第一条（节选）　为了规范道路运输市场秩序，保障道路运输安全，保护道路运输有关各方当事人的合法权益，促进道路运输业高质量发展，根据《中华人民共和国道路运输条例》等法律、行政法规，结合本省实际，制定本条例。
并列立法目的与制定依据
-/
def check_11c787d5efb1_1 : Rule :=
  ⟨"规范道路运输市场秩序", "保障道路运输安全", ["保护道路运输有关各方当事人的合法权益", "促进道路运输业高质量发展"], (some "根据《中华人民共和国道路运输条例》等法律、行政法规"), (some "结合本省实际")⟩
theorem rule_11c787d5efb1_1 (e : Evidence) :
    review check_11c787d5efb1_1 e = .allSupported ↔ aligned check_11c787d5efb1_1 e :=
  allSupported_iff check_11c787d5efb1_1 e
example : tests check_11c787d5efb1_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《江苏省邮政条例》
https://flk.npc.gov.cn/detail?id=ff808181971b86bf0197c3c853c10eec
原文节选
第一条（节选）　为了保障邮政普遍服务，加强对邮政市场的监督管理，维护邮政通信和信息安全，保护通信自由和通信秘密，保护用户合法权益，促进邮政业健康发展，根据《中华人民共和国邮政法》等法律、行政法规，结合本省实际，制定本条例。
并列立法目的与制定依据
-/
def check_9bfbcb0f3f29_1 : Rule :=
  ⟨"保障邮政普遍服务", "加强对邮政市场的监督管理", ["维护邮政通信和信息安全", "保护通信自由和通信秘密", "保护用户合法权益", "促进邮政业健康发展"], (some "根据《中华人民共和国邮政法》等法律、行政法规"), (some "结合本省实际")⟩
theorem rule_9bfbcb0f3f29_1 (e : Evidence) :
    review check_9bfbcb0f3f29_1 e = .allSupported ↔ aligned check_9bfbcb0f3f29_1 e :=
  allSupported_iff check_9bfbcb0f3f29_1 e
example : tests check_9bfbcb0f3f29_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《江苏省铁路安全管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817e008c43017e0a1df89122be
原文节选
第一条（节选）　为了加强铁路安全管理，保障铁路安全和畅通，预防和减少安全事故，保护人身和财产安全，根据《中华人民共和国铁路法》和国务院《铁路安全管理条例》等法律、行政法规，结合本省实际，制定本条例。
并列立法目的与制定依据
-/
def check_3dd2126df802_1 : Rule :=
  ⟨"加强铁路安全管理", "保障铁路安全和畅通", ["预防和减少安全事故", "保护人身和财产安全"], (some "根据《中华人民共和国铁路法》和国务院《铁路安全管理条例》等法律、行政法规"), (some "结合本省实际")⟩
theorem rule_3dd2126df802_1 (e : Evidence) :
    review check_3dd2126df802_1 e = .allSupported ↔ aligned check_3dd2126df802_1 e :=
  allSupported_iff check_3dd2126df802_1 e
example : tests check_3dd2126df802_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《江苏省长江水污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a06bb0edf338ad
原文节选
第一条（节选）　为了防治长江水污染，保障公众健康，保护生态环境，推动绿色低碳发展，根据《中华人民共和国生态环境法典》等法律、行政法规，结合本省实际，制定本条例。
并列立法目的与制定依据
-/
def check_d9f6219c5c9a_1 : Rule :=
  ⟨"防治长江水污染", "保障公众健康", ["保护生态环境", "推动绿色低碳发展"], (some "根据《中华人民共和国生态环境法典》等法律、行政法规"), (some "结合本省实际")⟩
theorem rule_d9f6219c5c9a_1 (e : Evidence) :
    review check_d9f6219c5c9a_1 e = .allSupported ↔ aligned check_d9f6219c5c9a_1 e :=
  allSupported_iff check_d9f6219c5c9a_1 e
example : tests check_d9f6219c5c9a_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《江苏省长江船舶污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a06bc764374857
原文节选
第一条（节选）　为了保护长江水域生态环境，防治船舶污染，保障饮用水水源安全，推进生态文明建设，促进经济社会高质量发展，根据《中华人民共和国生态环境法典》、《中华人民共和国长江保护法》等法律、行政法规，结合本省实际，制定本条例。
并列立法目的与制定依据
-/
def check_f7c43b52ef60_1 : Rule :=
  ⟨"保护长江水域生态环境", "防治船舶污染", ["保障饮用水水源安全", "推进生态文明建设", "促进经济社会高质量发展"], (some "根据《中华人民共和国生态环境法典》、《中华人民共和国长江保护法》等法律、行政法规"), (some "结合本省实际")⟩
theorem rule_f7c43b52ef60_1 (e : Evidence) :
    review check_f7c43b52ef60_1 e = .allSupported ↔ aligned check_f7c43b52ef60_1 e :=
  allSupported_iff check_f7c43b52ef60_1 e
example : tests check_f7c43b52ef60_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《江苏省非物质文化遗产保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612836de547662
原文节选
第一条（节选）　为了继承和弘扬中华民族优秀传统文化，加强对非物质文化遗产的保护，根据《中华人民共和国非物质文化遗产法》等法律、行政法规，结合本省实际，制定本条例。
并列立法目的与制定依据
-/
def check_3790a84de09f_1 : Rule :=
  ⟨"继承和弘扬中华民族优秀传统文化", "加强对非物质文化遗产的保护", [], (some "根据《中华人民共和国非物质文化遗产法》等法律、行政法规"), (some "结合本省实际")⟩
theorem rule_3790a84de09f_1 (e : Evidence) :
    review check_3790a84de09f_1 e = .allSupported ↔ aligned check_3790a84de09f_1 e :=
  allSupported_iff check_3790a84de09f_1 e
example : tests check_3790a84de09f_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《江苏省非税收入管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01953c278e7f49e3
原文节选
第一条（节选）　为了规范非税收入管理，完善预算管理制度，健全公共财政职能，优化经济和社会发展环境，根据《中华人民共和国预算法》等法律、行政法规，结合本省实际，制定本条例。
并列立法目的与制定依据
-/
def check_77baf3d05e85_1 : Rule :=
  ⟨"规范非税收入管理", "完善预算管理制度", ["健全公共财政职能", "优化经济和社会发展环境"], (some "根据《中华人民共和国预算法》等法律、行政法规"), (some "结合本省实际")⟩
theorem rule_77baf3d05e85_1 (e : Evidence) :
    review check_77baf3d05e85_1 e = .allSupported ↔ aligned check_77baf3d05e85_1 e :=
  allSupported_iff check_77baf3d05e85_1 e
example : tests check_77baf3d05e85_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《江苏省预防化解矛盾纠纷条例》
https://flk.npc.gov.cn/detail?id=ff808181971b89730197c3baea9809ad
原文节选
第一条（节选）　为了规范和促进预防化解矛盾纠纷工作，保障人民群众合法权益，维护社会和谐稳定，推进省域社会治理体系和治理能力现代化，根据有关法律、行政法规，结合本省实际，制定本条例。
并列立法目的与制定依据
-/
def check_bfddedf5b047_1 : Rule :=
  ⟨"规范和促进预防化解矛盾纠纷工作", "保障人民群众合法权益", ["维护社会和谐稳定", "推进省域社会治理体系和治理能力现代化"], (some "根据有关法律、行政法规"), (some "结合本省实际")⟩
theorem rule_bfddedf5b047_1 (e : Evidence) :
    review check_bfddedf5b047_1 e = .allSupported ↔ aligned check_bfddedf5b047_1 e :=
  allSupported_iff check_bfddedf5b047_1 e
example : tests check_bfddedf5b047_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《江苏省风景名胜区管理条例》
https://flk.npc.gov.cn/detail?id=ff808181971b89730197c3caee6c0aa6
原文节选
第一条（节选）　为了加强对本省风景名胜区的管理，更好地保护、开发和利用风景名胜资源，根据国家有关法律、法规，结合本省实际情况，制定本条例。
并列立法目的与制定依据
-/
def check_2f536304f663_1 : Rule :=
  ⟨"加强对本省风景名胜区的管理", "更好地保护、开发和利用风景名胜资源", [], (some "根据国家有关法律、法规"), (some "结合本省实际情况")⟩
theorem rule_2f536304f663_1 (e : Evidence) :
    review check_2f536304f663_1 e = .allSupported ↔ aligned check_2f536304f663_1 e :=
  allSupported_iff check_2f536304f663_1 e
example : tests check_2f536304f663_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《江苏省食品安全条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d612018f55cd5fe57cb8
原文节选
第一条（节选）　为了保证食品安全，保障公众身体健康和生命安全，根据《中华人民共和国食品安全法》《中华人民共和国农产品质量安全法》等法律、行政法规，结合本省实际，制定本条例。
并列立法目的与制定依据
-/
def check_62d68ff1a1b0_1 : Rule :=
  ⟨"保证食品安全", "保障公众身体健康和生命安全", [], (some "根据《中华人民共和国食品安全法》《中华人民共和国农产品质量安全法》等法律、行政法规"), (some "结合本省实际")⟩
theorem rule_62d68ff1a1b0_1 (e : Evidence) :
    review check_62d68ff1a1b0_1 e = .allSupported ↔ aligned check_62d68ff1a1b0_1 e :=
  allSupported_iff check_62d68ff1a1b0_1 e
example : tests check_62d68ff1a1b0_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《江苏省高速公路条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72d6e019a520a40511bf3
原文节选
第一条（节选）　为了促进高速公路事业的发展，保障高速公路完好、安全、畅通，根据《中华人民共和国公路法》、《中华人民共和国道路交通安全法》和国务院《公路安全保护条例》等有关法律、行政法规，结合本省实际，制定本条例。
并列立法目的与制定依据
-/
def check_c88e4faede7c_1 : Rule :=
  ⟨"促进高速公路事业的发展", "保障高速公路完好、安全、畅通", [], (some "根据《中华人民共和国公路法》、《中华人民共和国道路交通安全法》和国务院《公路安全保护条例》等有关法律、行政法规"), (some "结合本省实际")⟩
theorem rule_c88e4faede7c_1 (e : Evidence) :
    review check_c88e4faede7c_1 e = .allSupported ↔ aligned check_c88e4faede7c_1 e :=
  allSupported_iff check_c88e4faede7c_1 e
example : tests check_c88e4faede7c_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《江苏省高速公路灭火与应急救援条例》
https://flk.npc.gov.cn/detail?id=ff8081818a1cb546018a24f8ed671438
原文节选
第一条（节选）　为了落实高速公路经营管理单位安全生产主体责任，加强和规范高速公路灭火与应急救援工作，提升高速公路灭火与应急救援能力，保护人身、财产安全，根据《中华人民共和国安全生产法》《中华人民共和国消防法》等法律、行政法规，结合本省实际，制定本条例。
并列立法目的与制定依据
-/
def check_aef4f1b806b2_1 : Rule :=
  ⟨"落实高速公路经营管理单位安全生产主体责任", "加强和规范高速公路灭火与应急救援工作", ["提升高速公路灭火与应急救援能力", "保护人身、财产安全"], (some "根据《中华人民共和国安全生产法》《中华人民共和国消防法》等法律、行政法规"), (some "结合本省实际")⟩
theorem rule_aef4f1b806b2_1 (e : Evidence) :
    review check_aef4f1b806b2_1 e = .allSupported ↔ aligned check_aef4f1b806b2_1 e :=
  allSupported_iff check_aef4f1b806b2_1 e
example : tests check_aef4f1b806b2_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《苏南国家自主创新示范区条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282f24147294
原文节选
第一条（节选）　为了促进和保障苏南国家自主创新示范区建设，加快提升自主创新能力，发挥示范和辐射带动作用，根据有关法律、行政法规，结合实际，制定本条例。
并列立法目的与制定依据
-/
def check_b469cd6bb122_1 : Rule :=
  ⟨"促进和保障苏南国家自主创新示范区建设", "加快提升自主创新能力", ["发挥示范和辐射带动作用"], (some "根据有关法律、行政法规"), (some "结合实际")⟩
theorem rule_b469cd6bb122_1 (e : Evidence) :
    review check_b469cd6bb122_1 e = .allSupported ↔ aligned check_b469cd6bb122_1 e :=
  allSupported_iff check_b469cd6bb122_1 e
example : tests check_b469cd6bb122_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

end LocalLaw.Supplement

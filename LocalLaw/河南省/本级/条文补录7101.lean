import LocalLaw.StatedAims

/- 第一条的立法目的按并列短语分项建模，不给目的排序或赋权。
制定依据和地方实际另列为背景。给定同一方案对各目的的影响，区分支持、冲突和证据不足。
这只是目的对照，不由此认定具体义务、效力或方案合法性。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.StatedAims

/- 《河南省《中华人民共和国集会游行示威法》实施办法》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612837464776c6
原文节选
第一条（节选）　为了保障公民依法行使集会、游行、示威的权利，维护社会安定和公共秩序，根据《中华人民共和国集会游行示威法》（简称《集会游行示威法》），结合本省实际情况，制定本办法。
并列立法目的与制定依据
-/
def check_8fdd60fcc0de_1 : Rule :=
  ⟨"保障公民依法行使集会、游行、示威的权利", "维护社会安定和公共秩序", [], (some "根据《中华人民共和国集会游行示威法》（简称《集会游行示威法》）"), (some "结合本省实际情况")⟩
theorem rule_8fdd60fcc0de_1 (e : Evidence) :
    review check_8fdd60fcc0de_1 e = .allSupported ↔ aligned check_8fdd60fcc0de_1 e :=
  allSupported_iff check_8fdd60fcc0de_1 e
example : tests check_8fdd60fcc0de_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《河南省专利促进和保护条例》
https://flk.npc.gov.cn/detail?id=ff808181927f09310192acdd9e576c8f
原文节选
第一条（节选）　为了鼓励发明创造，保护专利权人的合法权益，推动发明创造的应用，提高创新能力，建设国家创新高地，促进科学技术进步和经济社会高质量发展，根据《中华人民共和国专利法》和国务院《中华人民共和国专利法实施细则》等法律、行政法规，结合本省实际，制定本条例。
并列立法目的与制定依据
-/
def check_7c9c807c1a6a_1 : Rule :=
  ⟨"鼓励发明创造", "保护专利权人的合法权益", ["推动发明创造的应用", "提高创新能力", "建设国家创新高地", "促进科学技术进步和经济社会高质量发展"], (some "根据《中华人民共和国专利法》和国务院《中华人民共和国专利法实施细则》等法律、行政法规"), (some "结合本省实际")⟩
theorem rule_7c9c807c1a6a_1 (e : Evidence) :
    review check_7c9c807c1a6a_1 e = .allSupported ↔ aligned check_7c9c807c1a6a_1 e :=
  allSupported_iff check_7c9c807c1a6a_1 e
example : tests check_7c9c807c1a6a_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《河南省中原农谷发展促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819014efb401902a507fc5748b
原文节选
第一条（节选）　为了促进中原农谷创新发展，建设国家现代农业科技创新高地，推动实现种业科技自立自强、种源自主可控，维护国家粮食安全，根据有关法律、行政法规，结合本省实际，制定本条例。
并列立法目的与制定依据
-/
def check_1fe9cc259ca2_1 : Rule :=
  ⟨"促进中原农谷创新发展", "建设国家现代农业科技创新高地", ["推动实现种业科技自立自强、种源自主可控", "维护国家粮食安全"], (some "根据有关法律、行政法规"), (some "结合本省实际")⟩
theorem rule_1fe9cc259ca2_1 (e : Evidence) :
    review check_1fe9cc259ca2_1 e = .allSupported ↔ aligned check_1fe9cc259ca2_1 e :=
  allSupported_iff check_1fe9cc259ca2_1 e
example : tests check_1fe9cc259ca2_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《河南省中原科技城总体规划管理条例》
https://flk.npc.gov.cn/detail?id=ff808181857bca5e018594bfa7d63289
原文节选
第一条（节选）　为了加强中原科技城总体规划管理，保障中原科技城科研用地，发挥中原科技城在实施创新驱动、科教兴省、人才强省战略中的引领作用，建设国家创新高地，根据有关法律、行政法规，结合本省实际，制定本条例。
并列立法目的与制定依据
-/
def check_118ab34e5335_1 : Rule :=
  ⟨"加强中原科技城总体规划管理", "保障中原科技城科研用地", ["发挥中原科技城在实施创新驱动、科教兴省、人才强省战略中的引领作用", "建设国家创新高地"], (some "根据有关法律、行政法规"), (some "结合本省实际")⟩
theorem rule_118ab34e5335_1 (e : Evidence) :
    review check_118ab34e5335_1 e = .allSupported ↔ aligned check_118ab34e5335_1 e :=
  allSupported_iff check_118ab34e5335_1 e
example : tests check_118ab34e5335_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《河南省中小微企业发展促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818e750bc6018f03d2736a4fc7
原文节选
第一条（节选）　为了优化中小微企业发展环境，保障中小微企业公平参与市场竞争，维护中小微企业合法权益，促进中小微企业健康发展，发挥中小微企业在推动高质量发展中的重要作用，根据《中华人民共和国中小企业促进法》和有关法律、行政法规，结合本省实际，制定本条例。
并列立法目的与制定依据
-/
def check_5c94361fb9ef_1 : Rule :=
  ⟨"优化中小微企业发展环境", "保障中小微企业公平参与市场竞争", ["维护中小微企业合法权益", "促进中小微企业健康发展", "发挥中小微企业在推动高质量发展中的重要作用"], (some "根据《中华人民共和国中小企业促进法》和有关法律、行政法规"), (some "结合本省实际")⟩
theorem rule_5c94361fb9ef_1 (e : Evidence) :
    review check_5c94361fb9ef_1 e = .allSupported ↔ aligned check_5c94361fb9ef_1 e :=
  allSupported_iff check_5c94361fb9ef_1 e
example : tests check_5c94361fb9ef_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《河南省义务植树条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ec0149d896ae4
原文节选
第一条（节选）　为推动义务植树活动的深入开展，保护和改善生态环境，依据国家有关法律、法规，结合本省实际，制定本条例。
并列立法目的与制定依据
-/
def check_cc9f9c34a959_1 : Rule :=
  ⟨"推动义务植树活动的深入开展", "保护和改善生态环境", [], (some "依据国家有关法律、法规"), (some "结合本省实际")⟩
theorem rule_cc9f9c34a959_1 (e : Evidence) :
    review check_cc9f9c34a959_1 e = .allSupported ↔ aligned check_cc9f9c34a959_1 e :=
  allSupported_iff check_cc9f9c34a959_1 e
example : tests check_cc9f9c34a959_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《河南省乡村振兴促进条例》
https://flk.npc.gov.cn/detail?id=ff8081817e9b2546017ed8788fa973e3
原文节选
第一条（节选）　为了全面实施乡村振兴战略，促进农业全面升级、农村全面进步、农民全面发展，加快建设现代农业强省，实现农业农村现代化，根据《中华人民共和国乡村振兴促进法》等有关法律、行政法规，结合本省实际，制定本条例。
并列立法目的与制定依据
-/
def check_5f8b6588fa94_1 : Rule :=
  ⟨"全面实施乡村振兴战略", "促进农业全面升级、农村全面进步、农民全面发展", ["加快建设现代农业强省", "实现农业农村现代化"], (some "根据《中华人民共和国乡村振兴促进法》等有关法律、行政法规"), (some "结合本省实际")⟩
theorem rule_5f8b6588fa94_1 (e : Evidence) :
    review check_5f8b6588fa94_1 e = .allSupported ↔ aligned check_5f8b6588fa94_1 e :=
  allSupported_iff check_5f8b6588fa94_1 e
example : tests check_5f8b6588fa94_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《河南省云台山景区保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a040e2766e531a
原文节选
第一条（节选）　为了加强云台山景区的保护和管理，合理利用景区资源，根据国家有关法律法规，结合云台山景区实际，制定本条例。
并列立法目的与制定依据
-/
def check_9d14d090eaf7_1 : Rule :=
  ⟨"加强云台山景区的保护和管理", "合理利用景区资源", [], (some "根据国家有关法律法规"), (some "结合云台山景区实际")⟩
theorem rule_9d14d090eaf7_1 (e : Evidence) :
    review check_9d14d090eaf7_1 e = .allSupported ↔ aligned check_9d14d090eaf7_1 e :=
  allSupported_iff check_9d14d090eaf7_1 e
example : tests check_9d14d090eaf7_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《河南省产品质量监督管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161284031007fb0
原文节选
第一条（节选）　为了加强对产品质量的监督管理，提高产品质量水平，明确产品质量责任，保护消费者的合法权益，维护社会经济秩序，根据《中华人民共和国产品质量法》和国家有关法律、法规的规定，结合我省实际，制定本条例。
并列立法目的与制定依据
-/
def check_b58a1ca4ad30_1 : Rule :=
  ⟨"加强对产品质量的监督管理", "提高产品质量水平", ["明确产品质量责任", "保护消费者的合法权益", "维护社会经济秩序"], (some "根据《中华人民共和国产品质量法》和国家有关法律、法规的规定"), (some "结合我省实际")⟩
theorem rule_b58a1ca4ad30_1 (e : Evidence) :
    review check_b58a1ca4ad30_1 e = .allSupported ↔ aligned check_b58a1ca4ad30_1 e :=
  allSupported_iff check_b58a1ca4ad30_1 e
example : tests check_b58a1ca4ad30_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《河南省人力资源市场条例》
https://flk.npc.gov.cn/detail?id=ff808181844230ec01847ad060c233cb
原文节选
第一条（节选）　为了规范人力资源市场活动，促进人力资源合理流动和优化配置，促进就业创业，服务经济社会高质量发展，根据《中华人民共和国就业促进法》《人力资源市场暂行条例》等法律、行政法规，结合本省实际，制定本条例。
并列立法目的与制定依据
-/
def check_60274f72c4ac_1 : Rule :=
  ⟨"规范人力资源市场活动", "促进人力资源合理流动和优化配置", ["促进就业创业", "服务经济社会高质量发展"], (some "根据《中华人民共和国就业促进法》《人力资源市场暂行条例》等法律、行政法规"), (some "结合本省实际")⟩
theorem rule_60274f72c4ac_1 (e : Evidence) :
    review check_60274f72c4ac_1 e = .allSupported ↔ aligned check_60274f72c4ac_1 e :=
  allSupported_iff check_60274f72c4ac_1 e
example : tests check_60274f72c4ac_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《河南省人民代表大会专门委员会工作条例》
https://flk.npc.gov.cn/detail?id=ff8081818e750bc6018f04f4bb115693
原文节选
第一条（节选）　为了加强和完善省人民代表大会专门委员会（以下简称专门委员会）工作，保障专门委员会依法履行职责，增强专门委员会的履职能力，根据《中华人民共和国地方各级人民代表大会和地方各级人民政府组织法》和《河南省人民代表大会议事规则》等有关法律、法规，结合工作实际，制定本条例。
并列立法目的与制定依据
-/
def check_5030e1fb82bc_1 : Rule :=
  ⟨"加强和完善省人民代表大会专门委员会（以下简称专门委员会）工作", "保障专门委员会依法履行职责", ["增强专门委员会的履职能力"], (some "根据《中华人民共和国地方各级人民代表大会和地方各级人民政府组织法》和《河南省人民代表大会议事规则》等有关法律、法规"), (some "结合工作实际")⟩
theorem rule_5030e1fb82bc_1 (e : Evidence) :
    review check_5030e1fb82bc_1 e = .allSupported ↔ aligned check_5030e1fb82bc_1 e :=
  allSupported_iff check_5030e1fb82bc_1 e
example : tests check_5030e1fb82bc_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《河南省人民代表大会代表建议、批评和意见办理办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282ed230723b
原文节选
第一条（节选）　为了做好省人民代表大会代表(以下简称代表)建议、批评和意见的办理工作，保障代表依法行使职权，充分发挥代表作用，根据《中华人民共和国地方各级人民代表大会和地方各级人民政府组织法》《中华人民共和国全国人民代表大会和地方各级人民代表大会代表法》等法律的有关规定，结合本省实际，制定本办法。
并列立法目的与制定依据
-/
def check_399f28a2a29b_1 : Rule :=
  ⟨"做好省人民代表大会代表(以下简称代表)建议、批评和意见的办理工作", "保障代表依法行使职权", ["充分发挥代表作用"], (some "根据《中华人民共和国地方各级人民代表大会和地方各级人民政府组织法》《中华人民共和国全国人民代表大会和地方各级人民代表大会代表法》等法律的有关规定"), (some "结合本省实际")⟩
theorem rule_399f28a2a29b_1 (e : Evidence) :
    review check_399f28a2a29b_1 e = .allSupported ↔ aligned check_399f28a2a29b_1 e :=
  allSupported_iff check_399f28a2a29b_1 e
example : tests check_399f28a2a29b_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《河南省人民代表大会常务委员会关于办理省人大代表建议、批评和意见的办法》
https://flk.npc.gov.cn/detail?id=2c90e5b9688824190168ffe8e4f7143e
原文节选
第一条（节选）　为了做好省人大代表（以下简称代表）向省人民代表大会及闭会期间向常务委员会提出的对各方面工作的建议、批评和意见的办理工作，保证代表依法行使职权，充分发挥代表作用，根据《中华人民共和国地方各级人民代表大会和地方各级人民政府组织法》、《中华人民共和国全国人民代表大会和地方各级人民代表大会代表法》的规定，结合本省实际，制定本办法。
并列立法目的与制定依据
-/
def check_a88871655d06_1 : Rule :=
  ⟨"做好省人大代表（以下简称代表）向省人民代表大会及闭会期间向常务委员会提出的对各方面工作的建议、批评和意见的办理工作", "保证代表依法行使职权", ["充分发挥代表作用"], (some "根据《中华人民共和国地方各级人民代表大会和地方各级人民政府组织法》、《中华人民共和国全国人民代表大会和地方各级人民代表大会代表法》的规定"), (some "结合本省实际")⟩
theorem rule_a88871655d06_1 (e : Evidence) :
    review check_a88871655d06_1 e = .allSupported ↔ aligned check_a88871655d06_1 e :=
  allSupported_iff check_a88871655d06_1 e
example : tests check_a88871655d06_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《河南省人民代表大会常务委员会组成人员守则》
https://flk.npc.gov.cn/detail?id=2c90e5bb6200722a0164d44e9d030788
原文节选
第一条（节选）　为了加强省人民代表大会常务委员会（以下简称常委会）自身建设，保证常委会组成人员更好地履行职责，依据宪法、法律和法规的有关规定，结合常委会工作实际，制定本守则。
并列立法目的与制定依据
-/
def check_f5dfc67c0671_1 : Rule :=
  ⟨"加强省人民代表大会常务委员会（以下简称常委会）自身建设", "保证常委会组成人员更好地履行职责", [], (some "依据宪法、法律和法规的有关规定"), (some "结合常委会工作实际")⟩
theorem rule_f5dfc67c0671_1 (e : Evidence) :
    review check_f5dfc67c0671_1 e = .allSupported ↔ aligned check_f5dfc67c0671_1 e :=
  allSupported_iff check_f5dfc67c0671_1 e
example : tests check_f5dfc67c0671_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《河南省人民代表大会常务委员会联系省人民代表大会代表办法》
https://flk.npc.gov.cn/detail?id=ff8081819aedd759019b4e0eb47838b2
原文节选
第一条（节选）　为加强省人民代表大会常务委员会（以下简称省人大常委会）同省人民代表大会代表（以下简称代表）的联系，保证代表依法执行代表职务，充分发挥代表作用，根据《中华人民共和国地方各级人民代表大会和地方各级人民政府组织法》和《中华人民共和国全国人民代表大会和地方各级人民代表大会代表法》的规定，结合本省实际，制定本办法。
并列立法目的与制定依据
-/
def check_8d91c0076f87_1 : Rule :=
  ⟨"加强省人民代表大会常务委员会（以下简称省人大常委会）同省人民代表大会代表（以下简称代表）的联系", "保证代表依法执行代表职务", ["充分发挥代表作用"], (some "根据《中华人民共和国地方各级人民代表大会和地方各级人民政府组织法》和《中华人民共和国全国人民代表大会和地方各级人民代表大会代表法》的规定"), (some "结合本省实际")⟩
theorem rule_8d91c0076f87_1 (e : Evidence) :
    review check_8d91c0076f87_1 e = .allSupported ↔ aligned check_8d91c0076f87_1 e :=
  allSupported_iff check_8d91c0076f87_1 e
example : tests check_8d91c0076f87_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《河南省企业职工民主权利保障条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c8163d08f6
原文节选
第一条（节选）　为保障企业职工民主权利，促进企业发展，根据《中华人民共和国劳动法》、《中华人民共和国公司法》、《中华人民共和国工会法》等有关法律、法规，结合本省实际，制定本条例。
并列立法目的与制定依据
-/
def check_f0fc8ef0cdff_1 : Rule :=
  ⟨"保障企业职工民主权利", "促进企业发展", [], (some "根据《中华人民共和国劳动法》、《中华人民共和国公司法》、《中华人民共和国工会法》等有关法律、法规"), (some "结合本省实际")⟩
theorem rule_f0fc8ef0cdff_1 (e : Evidence) :
    review check_f0fc8ef0cdff_1 e = .allSupported ↔ aligned check_f0fc8ef0cdff_1 e :=
  allSupported_iff check_f0fc8ef0cdff_1 e
example : tests check_f0fc8ef0cdff_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《河南省住房公积金管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127df1e481df4
原文节选
第一条（节选）　为加强对住房公积金的管理，维护住房公积金所有者的合法权益，促进城镇住房建设，提高城镇居民的居住水平，根据国务院《住房公积金管理条例》和其他相关法律、法规，结合本省实际，制定本条例。
并列立法目的与制定依据
-/
def check_df76a975640b_1 : Rule :=
  ⟨"加强对住房公积金的管理", "维护住房公积金所有者的合法权益", ["促进城镇住房建设", "提高城镇居民的居住水平"], (some "根据国务院《住房公积金管理条例》和其他相关法律、法规"), (some "结合本省实际")⟩
theorem rule_df76a975640b_1 (e : Evidence) :
    review check_df76a975640b_1 e = .allSupported ↔ aligned check_df76a975640b_1 e :=
  allSupported_iff check_df76a975640b_1 e
example : tests check_df76a975640b_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《河南省体育发展条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd494019b4e0f059f30e1
原文节选
第一条（节选）　为了发展体育事业，增强人民体质，提高体育运动水平，促进社会全面进步，根据《中华人民共和国体育法》和国务院《全民健身条例》等有关法律、法规，结合本省实际，制定本条例。
并列立法目的与制定依据
-/
def check_4568346432a9_1 : Rule :=
  ⟨"发展体育事业", "增强人民体质", ["提高体育运动水平", "促进社会全面进步"], (some "根据《中华人民共和国体育法》和国务院《全民健身条例》等有关法律、法规"), (some "结合本省实际")⟩
theorem rule_4568346432a9_1 (e : Evidence) :
    review check_4568346432a9_1 e = .allSupported ↔ aligned check_4568346432a9_1 e :=
  allSupported_iff check_4568346432a9_1 e
example : tests check_4568346432a9_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《河南省促进高新技术产业发展条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d883b11777
原文节选
第一条（节选）　为促进高新技术产业的发展，发挥高新技术产业在经济建设和社会发展中的作用，加快转变经济发展方式，推动中原经济区建设，根据有关法律、法规的规定，结合本省实际，制定本条例。
并列立法目的与制定依据
-/
def check_5e5278600723_1 : Rule :=
  ⟨"促进高新技术产业的发展", "发挥高新技术产业在经济建设和社会发展中的作用", ["加快转变经济发展方式", "推动中原经济区建设"], (some "根据有关法律、法规的规定"), (some "结合本省实际")⟩
theorem rule_5e5278600723_1 (e : Evidence) :
    review check_5e5278600723_1 e = .allSupported ↔ aligned check_5e5278600723_1 e :=
  allSupported_iff check_5e5278600723_1 e
example : tests check_5e5278600723_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《河南省保障税收服务发展条例》
https://flk.npc.gov.cn/detail?id=ff8081818b2884d0018b4072373550bb
原文节选
第一条（节选）　为了加强税收征收管理，保障税收收入，保护纳税人合法权益，激发市场主体活力，营造良好的税收营商环境，发挥税收在国家治理中的基础性、支柱性、保障性作用，促进经济社会高质量发展，根据《中华人民共和国税收征收管理法》《中华人民共和国税收征收管理法实施细则》等法律、行政法规，结合本省实际，制定本条例。
并列立法目的与制定依据
-/
def check_79443357d75e_1 : Rule :=
  ⟨"加强税收征收管理", "保障税收收入", ["保护纳税人合法权益", "激发市场主体活力", "营造良好的税收营商环境", "发挥税收在国家治理中的基础性、支柱性、保障性作用", "促进经济社会高质量发展"], (some "根据《中华人民共和国税收征收管理法》《中华人民共和国税收征收管理法实施细则》等法律、行政法规"), (some "结合本省实际")⟩
theorem rule_79443357d75e_1 (e : Evidence) :
    review check_79443357d75e_1 e = .allSupported ↔ aligned check_79443357d75e_1 e :=
  allSupported_iff check_79443357d75e_1 e
example : tests check_79443357d75e_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《河南省信息化条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127efefe62fc0
原文节选
第一条（节选）　为了加强信息化建设，规范信息化管理，促进经济和社会发展，根据有关法律、行政法规的规定，结合本省实际，制定本条例。
并列立法目的与制定依据
-/
def check_87e005b3f4a7_1 : Rule :=
  ⟨"加强信息化建设", "规范信息化管理", ["促进经济和社会发展"], (some "根据有关法律、行政法规的规定"), (some "结合本省实际")⟩
theorem rule_87e005b3f4a7_1 (e : Evidence) :
    review check_87e005b3f4a7_1 e = .allSupported ↔ aligned check_87e005b3f4a7_1 e :=
  allSupported_iff check_87e005b3f4a7_1 e
example : tests check_87e005b3f4a7_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《河南省信阳南湾水库饮用水水源保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a040e2250046dd
原文节选
第一条（节选）　为加强对南湾水库饮用水水源的保护和管理，防治水污染，保障饮用水安全，根据《中华人民共和国生态环境法典》等法律、行政法规，结合实际，制定本条例。
并列立法目的与制定依据
-/
def check_396681e8ad0c_1 : Rule :=
  ⟨"加强对南湾水库饮用水水源的保护和管理", "防治水污染", ["保障饮用水安全"], (some "根据《中华人民共和国生态环境法典》等法律、行政法规"), (some "结合实际")⟩
theorem rule_396681e8ad0c_1 (e : Evidence) :
    review check_396681e8ad0c_1 e = .allSupported ↔ aligned check_396681e8ad0c_1 e :=
  allSupported_iff check_396681e8ad0c_1 e
example : tests check_396681e8ad0c_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《河南省公共文化服务保障促进条例》
https://flk.npc.gov.cn/detail?id=ff808181842c261c01847ade477b3785
原文节选
第一条（节选）　为了促进公共文化服务高质量发展，传承中华优秀传统文化，弘扬社会主义核心价值观，推进文化强省建设，满足人民群众对美好文化生活的需求，提高全民文明素质，根据《中华人民共和国公共文化服务保障法》等有关法律、行政法规，结合本省实际，制定本条例。
并列立法目的与制定依据
-/
def check_b66457cdcfc8_1 : Rule :=
  ⟨"促进公共文化服务高质量发展", "传承中华优秀传统文化", ["弘扬社会主义核心价值观", "推进文化强省建设", "满足人民群众对美好文化生活的需求", "提高全民文明素质"], (some "根据《中华人民共和国公共文化服务保障法》等有关法律、行政法规"), (some "结合本省实际")⟩
theorem rule_b66457cdcfc8_1 (e : Evidence) :
    review check_b66457cdcfc8_1 e = .allSupported ↔ aligned check_b66457cdcfc8_1 e :=
  allSupported_iff check_b66457cdcfc8_1 e
example : tests check_b66457cdcfc8_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《河南省公路管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd759019b4e0dfe41389b
原文节选
第一条（节选）　为了加强公路建设、养护和管理，发展公路事业，促进社会主义现代化建设，根据国家有关规定，结合本省实际情况，制定本条例。
并列立法目的与制定依据
-/
def check_23b4da955db5_1 : Rule :=
  ⟨"加强公路建设、养护和管理", "发展公路事业", ["促进社会主义现代化建设"], (some "根据国家有关规定"), (some "结合本省实际情况")⟩
theorem rule_23b4da955db5_1 (e : Evidence) :
    review check_23b4da955db5_1 e = .allSupported ↔ aligned check_23b4da955db5_1 e :=
  allSupported_iff check_23b4da955db5_1 e
example : tests check_23b4da955db5_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《河南省养老服务条例》
https://flk.npc.gov.cn/detail?id=ff80818182ee363f0182ee60df8f0071
原文节选
第一条（节选）　为了积极应对人口老龄化，规范养老服务工作，完善养老服务体系，促进养老服务事业健康发展，满足老年人多样化、多层次养老服务需求，根据《中华人民共和国老年人权益保障法》和有关法律、行政法规，结合本省实际，制定本条例。
并列立法目的与制定依据
-/
def check_6c7ad6bbc85f_1 : Rule :=
  ⟨"积极应对人口老龄化", "规范养老服务工作", ["完善养老服务体系", "促进养老服务事业健康发展", "满足老年人多样化、多层次养老服务需求"], (some "根据《中华人民共和国老年人权益保障法》和有关法律、行政法规"), (some "结合本省实际")⟩
theorem rule_6c7ad6bbc85f_1 (e : Evidence) :
    review check_6c7ad6bbc85f_1 e = .allSupported ↔ aligned check_6c7ad6bbc85f_1 e :=
  allSupported_iff check_6c7ad6bbc85f_1 e
example : tests check_6c7ad6bbc85f_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《河南省农业机械化促进条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f1fd1f31c7
原文节选
第一条（节选）　为了促进农业机械化，发展现代农业，根据《中华人民共和国农业机械化促进法》和有关法律、法规，结合本省实际，制定本条例。
并列立法目的与制定依据
-/
def check_479d8f8e07ee_1 : Rule :=
  ⟨"促进农业机械化", "发展现代农业", [], (some "根据《中华人民共和国农业机械化促进法》和有关法律、法规"), (some "结合本省实际")⟩
theorem rule_479d8f8e07ee_1 (e : Evidence) :
    review check_479d8f8e07ee_1 e = .allSupported ↔ aligned check_479d8f8e07ee_1 e :=
  allSupported_iff check_479d8f8e07ee_1 e
example : tests check_479d8f8e07ee_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《河南省农村公路条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd63e019b4e0e91060eb2
原文节选
第一条（节选）　为了加强农村公路的规划、建设、养护和管理，保障农村公路安全畅通，促进农村经济社会发展，根据《中华人民共和国公路法》和有关法律、法规的规定，结合本省实际，制定本条例。
并列立法目的与制定依据
-/
def check_9104310cc12f_1 : Rule :=
  ⟨"加强农村公路的规划、建设、养护和管理", "保障农村公路安全畅通", ["促进农村经济社会发展"], (some "根据《中华人民共和国公路法》和有关法律、法规的规定"), (some "结合本省实际")⟩
theorem rule_9104310cc12f_1 (e : Evidence) :
    review check_9104310cc12f_1 e = .allSupported ↔ aligned check_9104310cc12f_1 e :=
  allSupported_iff check_9104310cc12f_1 e
example : tests check_9104310cc12f_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《河南省创新驱动高质量发展条例》
https://flk.npc.gov.cn/detail?id=ff808181857bbb760185944e390b29ce
原文节选
第一条（节选）　为了深入实施创新驱动、科教兴省、人才强省战略，确保高质量建设现代化河南、高水平实现现代化河南，根据《中华人民共和国科学技术进步法》等法律、行政法规，结合本省实际，制定本条例。
并列立法目的与制定依据
-/
def check_10eb2a81027e_1 : Rule :=
  ⟨"深入实施创新驱动、科教兴省、人才强省战略", "确保高质量建设现代化河南、高水平实现现代化河南", [], (some "根据《中华人民共和国科学技术进步法》等法律、行政法规"), (some "结合本省实际")⟩
theorem rule_10eb2a81027e_1 (e : Evidence) :
    review check_10eb2a81027e_1 e = .allSupported ↔ aligned check_10eb2a81027e_1 e :=
  allSupported_iff check_10eb2a81027e_1 e
example : tests check_10eb2a81027e_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《河南省南水北调饮用水水源保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a040e1cbc646d3
原文节选
第一条（节选）　为了加强南水北调饮用水水源的保护，保障一泓清水永续北送，促进经济社会高质量发展，根据《中华人民共和国生态环境法典》等有关法律、行政法规，结合本省实际，制定本条例。
并列立法目的与制定依据
-/
def check_8c4887704ab6_1 : Rule :=
  ⟨"加强南水北调饮用水水源的保护", "保障一泓清水永续北送", ["促进经济社会高质量发展"], (some "根据《中华人民共和国生态环境法典》等有关法律、行政法规"), (some "结合本省实际")⟩
theorem rule_8c4887704ab6_1 (e : Evidence) :
    review check_8c4887704ab6_1 e = .allSupported ↔ aligned check_8c4887704ab6_1 e :=
  allSupported_iff check_8c4887704ab6_1 e
example : tests check_8c4887704ab6_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《河南省发展民营科技企业条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161283e34f47db2
原文节选
第一条（节选）　为了发展民营科技企业，保障民营科技企业的合法权益，推动科技进步和经济发展，根据《中华人民共和国科学技术进步法》及有关法律、法规，结合本省实际，制定本条例。
并列立法目的与制定依据
-/
def check_dbcb42a5546b_1 : Rule :=
  ⟨"发展民营科技企业", "保障民营科技企业的合法权益", ["推动科技进步和经济发展"], (some "根据《中华人民共和国科学技术进步法》及有关法律、法规"), (some "结合本省实际")⟩
theorem rule_dbcb42a5546b_1 (e : Evidence) :
    review check_dbcb42a5546b_1 e = .allSupported ↔ aligned check_dbcb42a5546b_1 e :=
  allSupported_iff check_dbcb42a5546b_1 e
example : tests check_dbcb42a5546b_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《河南省发展老年助餐服务规定》
https://flk.npc.gov.cn/detail?id=ff8081819b5e239c019b67e31eb624f9
原文节选
第一条（节选）　为了规范老年助餐服务，方便老年人用餐，提升老年助餐服务水平，促进老年助餐服务可持续发展，根据《中华人民共和国老年人权益保障法》和有关法律、行政法规，结合本省实际，制定本规定。
并列立法目的与制定依据
-/
def check_29f7a5152ef7_1 : Rule :=
  ⟨"规范老年助餐服务", "方便老年人用餐", ["提升老年助餐服务水平", "促进老年助餐服务可持续发展"], (some "根据《中华人民共和国老年人权益保障法》和有关法律、行政法规"), (some "结合本省实际")⟩
theorem rule_29f7a5152ef7_1 (e : Evidence) :
    review check_29f7a5152ef7_1 e = .allSupported ↔ aligned check_29f7a5152ef7_1 e :=
  allSupported_iff check_29f7a5152ef7_1 e
example : tests check_29f7a5152ef7_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《河南省司法鉴定管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127cb3a6b0b8d
原文节选
第一条（节选）　为规范司法鉴定工作，维护当事人的合法权益，保障司法公正，根据《中华人民共和国刑事诉讼法》、《中华人民共和国民事诉讼法》、《中华人民共和国行政诉讼法》、《中华人民共和国立法法》以及其他有关法律、法规的规定，结合本省实际，制定本条例。
并列立法目的与制定依据
-/
def check_d3a4547c00b5_1 : Rule :=
  ⟨"规范司法鉴定工作", "维护当事人的合法权益", ["保障司法公正"], (some "根据《中华人民共和国刑事诉讼法》、《中华人民共和国民事诉讼法》、《中华人民共和国行政诉讼法》、《中华人民共和国立法法》以及其他有关法律、法规的规定"), (some "结合本省实际")⟩
theorem rule_d3a4547c00b5_1 (e : Evidence) :
    review check_d3a4547c00b5_1 e = .allSupported ↔ aligned check_d3a4547c00b5_1 e :=
  allSupported_iff check_d3a4547c00b5_1 e
example : tests check_d3a4547c00b5_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《河南省各级人民代表大会常务委员会规范性文件备案审查条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b019402286b2f1501
原文节选
第一条（节选）　为了加强规范性文件备案审查工作，保障宪法、法律和法规实施，保护公民、法人和其他组织的合法权益，维护国家法制统一，根据宪法和《中华人民共和国立法法》、《中华人民共和国各级人民代表大会常务委员会监督法》等有关法律以及《全国人民代表大会常务委员会关于完善和加强备案审查制度的决定》，结合本省实际，制定本条例。
并列立法目的与制定依据
-/
def check_d76a9909748f_1 : Rule :=
  ⟨"加强规范性文件备案审查工作", "保障宪法、法律和法规实施", ["保护公民、法人和其他组织的合法权益", "维护国家法制统一"], (some "根据宪法和《中华人民共和国立法法》、《中华人民共和国各级人民代表大会常务委员会监督法》等有关法律以及《全国人民代表大会常务委员会关于完善和加强备案审查制度的决定》"), (some "结合本省实际")⟩
theorem rule_d76a9909748f_1 (e : Evidence) :
    review check_d76a9909748f_1 e = .allSupported ↔ aligned check_d76a9909748f_1 e :=
  allSupported_iff check_d76a9909748f_1 e
example : tests check_d76a9909748f_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《河南省固体废物污染环境防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a040dcec2c466c
原文节选
第一条（节选）　为了保护和改善生态环境，防治固体废物污染，保障公众健康，维护生态安全，促进资源综合利用，推动经济社会高质量发展，根据《中华人民共和国生态环境法典》和有关法律、行政法规，结合本省实际，制定本条例。
并列立法目的与制定依据
-/
def check_044d9136fc0b_1 : Rule :=
  ⟨"保护和改善生态环境", "防治固体废物污染", ["保障公众健康", "维护生态安全", "促进资源综合利用", "推动经济社会高质量发展"], (some "根据《中华人民共和国生态环境法典》和有关法律、行政法规"), (some "结合本省实际")⟩
theorem rule_044d9136fc0b_1 (e : Evidence) :
    review check_044d9136fc0b_1 e = .allSupported ↔ aligned check_044d9136fc0b_1 e :=
  allSupported_iff check_044d9136fc0b_1 e
example : tests check_044d9136fc0b_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《河南省土壤污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a040dc92fc7ebc
原文节选
第一条（节选）　为了保护和改善生态环境，防治土壤污染，保障公众健康，推动土壤资源永续利用，推进生态文明建设，促进经济社会可持续发展，根据《中华人民共和国生态环境法典》和有关法律、行政法规，结合本省实际，制定本条例。
并列立法目的与制定依据
-/
def check_e299141fd178_1 : Rule :=
  ⟨"保护和改善生态环境", "防治土壤污染", ["保障公众健康", "推动土壤资源永续利用", "推进生态文明建设", "促进经济社会可持续发展"], (some "根据《中华人民共和国生态环境法典》和有关法律、行政法规"), (some "结合本省实际")⟩
theorem rule_e299141fd178_1 (e : Evidence) :
    review check_e299141fd178_1 e = .allSupported ↔ aligned check_e299141fd178_1 e :=
  allSupported_iff check_e299141fd178_1 e
example : tests check_e299141fd178_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《河南省地方立法条例》
https://flk.npc.gov.cn/detail?id=ff8081818d736dae018dc48c44085066
原文节选
第一条（节选）　为了规范地方立法活动，健全地方立法制度，提高地方立法质量，发挥立法的引领和推动作用，全面推进依法治省，根据《中华人民共和国宪法》《中华人民共和国地方各级人民代表大会和地方各级人民政府组织法》《中华人民共和国立法法》和其他相关法律的规定，结合本省实际，制定本条例。
并列立法目的与制定依据
-/
def check_8f72b9c1c125_1 : Rule :=
  ⟨"规范地方立法活动", "健全地方立法制度", ["提高地方立法质量", "发挥立法的引领和推动作用", "全面推进依法治省"], (some "根据《中华人民共和国宪法》《中华人民共和国地方各级人民代表大会和地方各级人民政府组织法》《中华人民共和国立法法》和其他相关法律的规定"), (some "结合本省实际")⟩
theorem rule_8f72b9c1c125_1 (e : Evidence) :
    review check_8f72b9c1c125_1 e = .allSupported ↔ aligned check_8f72b9c1c125_1 e :=
  allSupported_iff check_8f72b9c1c125_1 e
example : tests check_8f72b9c1c125_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《河南省地方铁路管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161283730e076b4
原文节选
第一条（节选）　为了加快地方铁路建设，保障运营安全畅通，满足人民生产、生活的需要，促进经济发展，根据《中华人民共和国铁路法》（以下简称《铁路法》）和国家有关规定，结合本省实际情况，制定本条例。
并列立法目的与制定依据
-/
def check_0a94fb1f6351_1 : Rule :=
  ⟨"加快地方铁路建设", "保障运营安全畅通", ["满足人民生产、生活的需要", "促进经济发展"], (some "根据《中华人民共和国铁路法》（以下简称《铁路法》）和国家有关规定"), (some "结合本省实际情况")⟩
theorem rule_0a94fb1f6351_1 (e : Evidence) :
    review check_0a94fb1f6351_1 e = .allSupported ↔ aligned check_0a94fb1f6351_1 e :=
  allSupported_iff check_0a94fb1f6351_1 e
example : tests check_0a94fb1f6351_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《河南省地质环境保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd63e019b4e0d29aa0e8d
原文节选
第一条（节选）　为保护和改善地质环境，防治地质灾害，保障公民生命财产安全和公共利益，建设生态文明，促进经济和社会可持续发展，根据有关法律、法规，结合本省实际，制定本条例。
并列立法目的与制定依据
-/
def check_c9dd69faef50_1 : Rule :=
  ⟨"保护和改善地质环境", "防治地质灾害", ["保障公民生命财产安全和公共利益", "建设生态文明", "促进经济和社会可持续发展"], (some "根据有关法律、法规"), (some "结合本省实际")⟩
theorem rule_c9dd69faef50_1 (e : Evidence) :
    review check_c9dd69faef50_1 e = .allSupported ↔ aligned check_c9dd69faef50_1 e :=
  allSupported_iff check_c9dd69faef50_1 e
example : tests check_c9dd69faef50_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《河南省城镇排水与污水处理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a040e1550252ff
原文节选
第一条（节选）　为了加强城镇排水与污水处理的管理，保障城镇排水与污水处理设施安全运行，防治城镇水污染和内涝灾害，提升城市安全韧性，保障公民生命、财产安全和公共安全，保护环境，根据《中华人民共和国生态环境法典》和国务院《城镇排水与污水处理条例》等法律、行政法规，结合本省实际，制定本条例。
并列立法目的与制定依据
-/
def check_3cca5c803ff5_1 : Rule :=
  ⟨"加强城镇排水与污水处理的管理", "保障城镇排水与污水处理设施安全运行", ["防治城镇水污染和内涝灾害", "提升城市安全韧性", "保障公民生命、财产安全和公共安全", "保护环境"], (some "根据《中华人民共和国生态环境法典》和国务院《城镇排水与污水处理条例》等法律、行政法规"), (some "结合本省实际")⟩
theorem rule_3cca5c803ff5_1 (e : Evidence) :
    review check_3cca5c803ff5_1 e = .allSupported ↔ aligned check_3cca5c803ff5_1 e :=
  allSupported_iff check_3cca5c803ff5_1 e
example : tests check_3cca5c803ff5_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《河南省大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a040cee9ad7d67
原文节选
第一条（节选）　为了保护和改善大气环境，防治大气污染，保障公众健康和生态环境权益，维护生态安全，推动绿色低碳发展，建设生态文明，全面推进美丽河南建设，加快推进人与自然和谐共生的现代化，根据《中华人民共和国生态环境法典》等法律、行政法规，结合本省实际，制定本条例。
并列立法目的与制定依据
-/
def check_770015c23e98_1 : Rule :=
  ⟨"保护和改善大气环境", "防治大气污染", ["保障公众健康和生态环境权益", "维护生态安全", "推动绿色低碳发展", "建设生态文明", "全面推进美丽河南建设", "加快推进人与自然和谐共生的现代化"], (some "根据《中华人民共和国生态环境法典》等法律、行政法规"), (some "结合本省实际")⟩
theorem rule_770015c23e98_1 (e : Evidence) :
    review check_770015c23e98_1 e = .allSupported ↔ aligned check_770015c23e98_1 e :=
  allSupported_iff check_770015c23e98_1 e
example : tests check_770015c23e98_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《河南省失业保险条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601944e3471db145f
原文节选
第一条（节选）　为了保障失业人员的基本生活，预防失业，促进就业，根据《中华人民共和国社会保险法》和国务院《失业保险条例》等有关法律、行政法规，结合本省实际，制定本条例。
并列立法目的与制定依据
-/
def check_7cb307de9bd4_1 : Rule :=
  ⟨"保障失业人员的基本生活", "预防失业", ["促进就业"], (some "根据《中华人民共和国社会保险法》和国务院《失业保险条例》等有关法律、行政法规"), (some "结合本省实际")⟩
theorem rule_7cb307de9bd4_1 (e : Evidence) :
    review check_7cb307de9bd4_1 e = .allSupported ↔ aligned check_7cb307de9bd4_1 e :=
  allSupported_iff check_7cb307de9bd4_1 e
example : tests check_7cb307de9bd4_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《河南省安全生产条例》
https://flk.npc.gov.cn/detail?id=ff80818187c29b500187c5bb30701280
原文节选
第一条（节选）　为了加强安全生产工作，防止和减少生产安全事故，保障人民群众生命和财产安全，促进经济社会持续健康发展，根据《中华人民共和国安全生产法》和有关法律、行政法规，结合本省实际，制定本条例。
并列立法目的与制定依据
-/
def check_7112b0c8b543_1 : Rule :=
  ⟨"加强安全生产工作", "防止和减少生产安全事故", ["保障人民群众生命和财产安全", "促进经济社会持续健康发展"], (some "根据《中华人民共和国安全生产法》和有关法律、行政法规"), (some "结合本省实际")⟩
theorem rule_7112b0c8b543_1 (e : Evidence) :
    review check_7112b0c8b543_1 e = .allSupported ↔ aligned check_7112b0c8b543_1 e :=
  allSupported_iff check_7112b0c8b543_1 e
example : tests check_7112b0c8b543_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《河南省安阳殷墟保护条例》
https://flk.npc.gov.cn/detail?id=ff8081817b2f45b2017b33409fdc0704
原文节选
第一条（节选）　为了加强对安阳殷墟的保护，弘扬优秀传统文化，传承中华文明，根据《中华人民共和国文物保护法》《中华人民共和国文物保护法实施条例》等有关法律、行政法规，结合本省实际，制定本条例。
并列立法目的与制定依据
-/
def check_76fb7f13717f_1 : Rule :=
  ⟨"加强对安阳殷墟的保护", "弘扬优秀传统文化", ["传承中华文明"], (some "根据《中华人民共和国文物保护法》《中华人民共和国文物保护法实施条例》等有关法律、行政法规"), (some "结合本省实际")⟩
theorem rule_76fb7f13717f_1 (e : Evidence) :
    review check_76fb7f13717f_1 e = .allSupported ↔ aligned check_76fb7f13717f_1 e :=
  allSupported_iff check_76fb7f13717f_1 e
example : tests check_76fb7f13717f_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《河南省宗教事务条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c1016fcc4a49ce1e9a
原文节选
第一条（节选）　为了保障公民宗教信仰自由，维护宗教和睦与社会和谐，规范宗教事务管理，提高宗教工作法治化水平，根据宪法、国务院《宗教事务条例》及其他有关法律、行政法规，结合本省实际，制定本条例。
并列立法目的与制定依据
-/
def check_8ac7202f8442_1 : Rule :=
  ⟨"保障公民宗教信仰自由", "维护宗教和睦与社会和谐", ["规范宗教事务管理", "提高宗教工作法治化水平"], (some "根据宪法、国务院《宗教事务条例》及其他有关法律、行政法规"), (some "结合本省实际")⟩
theorem rule_8ac7202f8442_1 (e : Evidence) :
    review check_8ac7202f8442_1 e = .allSupported ↔ aligned check_8ac7202f8442_1 e :=
  allSupported_iff check_8ac7202f8442_1 e
example : tests check_8ac7202f8442_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《河南省实施《中华人民共和国义务教育法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c67af40744
原文节选
第一条（节选）　为了保障适龄儿童、少年接受义务教育的权利，保证义务教育的实施，提高公民素质，根据《中华人民共和国义务教育法》等法律、法规，结合本省实际，制定本办法。
并列立法目的与制定依据
-/
def check_4f5560a58513_1 : Rule :=
  ⟨"保障适龄儿童、少年接受义务教育的权利", "保证义务教育的实施", ["提高公民素质"], (some "根据《中华人民共和国义务教育法》等法律、法规"), (some "结合本省实际")⟩
theorem rule_4f5560a58513_1 (e : Evidence) :
    review check_4f5560a58513_1 e = .allSupported ↔ aligned check_4f5560a58513_1 e :=
  allSupported_iff check_4f5560a58513_1 e
example : tests check_4f5560a58513_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《河南省实施《中华人民共和国农产品质量安全法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c677450740
原文节选
第一条（节选）　为保障农产品质量安全，维护公众健康，促进农业和农村经济发展，根据《中华人民共和国农产品质量安全法》及有关法律、法规，结合本省实际，制定本办法。
并列立法目的与制定依据
-/
def check_b94ffa642ef2_1 : Rule :=
  ⟨"保障农产品质量安全", "维护公众健康", ["促进农业和农村经济发展"], (some "根据《中华人民共和国农产品质量安全法》及有关法律、法规"), (some "结合本省实际")⟩
theorem rule_b94ffa642ef2_1 (e : Evidence) :
    review check_b94ffa642ef2_1 e = .allSupported ↔ aligned check_b94ffa642ef2_1 e :=
  allSupported_iff check_b94ffa642ef2_1 e
example : tests check_b94ffa642ef2_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《河南省实施《中华人民共和国台湾同胞投资保护法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161283913c5788b
原文节选
第一条（节选）　为了保护和鼓励台湾同胞在本省投资，保障台湾同胞投资者合法权益，促进经济发展，根据《中华人民共和国台湾同胞投资保护法》及有关法律、法规的规定，结合本省实际，制定本办法。
并列立法目的与制定依据
-/
def check_2ff30bc3e53e_1 : Rule :=
  ⟨"保护和鼓励台湾同胞在本省投资", "保障台湾同胞投资者合法权益", ["促进经济发展"], (some "根据《中华人民共和国台湾同胞投资保护法》及有关法律、法规的规定"), (some "结合本省实际")⟩
theorem rule_2ff30bc3e53e_1 (e : Evidence) :
    review check_2ff30bc3e53e_1 e = .allSupported ↔ aligned check_2ff30bc3e53e_1 e :=
  allSupported_iff check_2ff30bc3e53e_1 e
example : tests check_2ff30bc3e53e_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《河南省实施《中华人民共和国各级人民代表大会常务委员会监督法》办法》
https://flk.npc.gov.cn/detail?id=ff80818198a7ecd40198eecff867741d
原文节选
第一条（节选）　为了保障本省各级人民代表大会常务委员会依法行使监督职权，坚持好、完善好、运行好人民代表大会制度，发展社会主义民主政治，推进全面依法治国，根据《中华人民共和国各级人民代表大会常务委员会监督法》（以下简称《监督法》）等法律，结合本省实际，制定本办法。
并列立法目的与制定依据
-/
def check_139da42093eb_1 : Rule :=
  ⟨"保障本省各级人民代表大会常务委员会依法行使监督职权", "坚持好、完善好、运行好人民代表大会制度", ["发展社会主义民主政治", "推进全面依法治国"], (some "根据《中华人民共和国各级人民代表大会常务委员会监督法》（以下简称《监督法》）等法律"), (some "结合本省实际")⟩
theorem rule_139da42093eb_1 (e : Evidence) :
    review check_139da42093eb_1 e = .allSupported ↔ aligned check_139da42093eb_1 e :=
  allSupported_iff check_139da42093eb_1 e
example : tests check_139da42093eb_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《河南省实施《中华人民共和国土地管理法》办法》
https://flk.npc.gov.cn/detail?id=ff8081818c24df58018ca3f57671398e
原文节选
第一条（节选）　为了加强土地管理，促进经济社会高质量发展，根据《中华人民共和国土地管理法》《中华人民共和国土地管理法实施条例》等法律、行政法规，结合本省实际，制定本办法。
并列立法目的与制定依据
-/
def check_c587b7d92cc5_1 : Rule :=
  ⟨"加强土地管理", "促进经济社会高质量发展", [], (some "根据《中华人民共和国土地管理法》《中华人民共和国土地管理法实施条例》等法律、行政法规"), (some "结合本省实际")⟩
theorem rule_c587b7d92cc5_1 (e : Evidence) :
    review check_c587b7d92cc5_1 e = .allSupported ↔ aligned check_c587b7d92cc5_1 e :=
  allSupported_iff check_c587b7d92cc5_1 e
example : tests check_c587b7d92cc5_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《河南省实施《中华人民共和国城乡规划法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e9acf72914
原文节选
第一条（节选）　为了科学合理地制定城乡规划，保障城乡规划的实施，统筹城乡空间布局，改善人居环境，促进城乡经济社会全面协调可持续发展，根据《中华人民共和国城乡规划法》（以下简称《城乡规划法》）等有关法律、法规，结合本省实际，制定本办法。
并列立法目的与制定依据
-/
def check_dfa23be1148e_1 : Rule :=
  ⟨"科学合理地制定城乡规划", "保障城乡规划的实施", ["统筹城乡空间布局", "改善人居环境", "促进城乡经济社会全面协调可持续发展"], (some "根据《中华人民共和国城乡规划法》（以下简称《城乡规划法》）等有关法律、法规"), (some "结合本省实际")⟩
theorem rule_dfa23be1148e_1 (e : Evidence) :
    review check_dfa23be1148e_1 e = .allSupported ↔ aligned check_dfa23be1148e_1 e :=
  allSupported_iff check_dfa23be1148e_1 e
example : tests check_dfa23be1148e_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《河南省实施《中华人民共和国教师法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612844efa30456
原文节选
第一条（节选）　为了保障教师的合法权益，建设具有良好思想品德修养和业务素质的教师队伍，促进社会主义教育事业的发展，根据《中华人民共和国教师法》，结合我省实际，制定本办法。
并列立法目的与制定依据
-/
def check_4b1068a9293d_1 : Rule :=
  ⟨"保障教师的合法权益", "建设具有良好思想品德修养和业务素质的教师队伍", ["促进社会主义教育事业的发展"], (some "根据《中华人民共和国教师法》"), (some "结合我省实际")⟩
theorem rule_4b1068a9293d_1 (e : Evidence) :
    review check_4b1068a9293d_1 e = .allSupported ↔ aligned check_4b1068a9293d_1 e :=
  allSupported_iff check_4b1068a9293d_1 e
example : tests check_4b1068a9293d_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《河南省实施《中华人民共和国文物保护法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128508f17104c
原文节选
第一条（节选）　为了加强文物保护，继承优秀历史文化遗产，根据《中华人民共和国文物保护法》、《中华人民共和国文物保护法实施条例》等有关法律、法规，结合本省实际，制定本办法。
并列立法目的与制定依据
-/
def check_25ba3f7da0ea_1 : Rule :=
  ⟨"加强文物保护", "继承优秀历史文化遗产", [], (some "根据《中华人民共和国文物保护法》、《中华人民共和国文物保护法实施条例》等有关法律、法规"), (some "结合本省实际")⟩
theorem rule_25ba3f7da0ea_1 (e : Evidence) :
    review check_25ba3f7da0ea_1 e = .allSupported ↔ aligned check_25ba3f7da0ea_1 e :=
  allSupported_iff check_25ba3f7da0ea_1 e
example : tests check_25ba3f7da0ea_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《河南省实施《中华人民共和国水法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a040df6e1c46af
原文节选
第一条（节选）　为了合理开发、利用、节约和保护水资源，建设节水型社会，保障经济社会可持续发展，根据《中华人民共和国生态环境法典》、《中华人民共和国水法》等有关法律、行政法规，结合本省实际，制定本办法。
并列立法目的与制定依据
-/
def check_3241d34b8d9a_1 : Rule :=
  ⟨"合理开发、利用、节约和保护水资源", "建设节水型社会", ["保障经济社会可持续发展"], (some "根据《中华人民共和国生态环境法典》、《中华人民共和国水法》等有关法律、行政法规"), (some "结合本省实际")⟩
theorem rule_3241d34b8d9a_1 (e : Evidence) :
    review check_3241d34b8d9a_1 e = .allSupported ↔ aligned check_3241d34b8d9a_1 e :=
  allSupported_iff check_3241d34b8d9a_1 e
example : tests check_3241d34b8d9a_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《河南省实施《中华人民共和国矿山安全法》办法》
https://flk.npc.gov.cn/detail?id=ff8081818e750bc6018f03c580384ef0
原文节选
第一条（节选）　为了保障矿山生产安全，防止矿山事故，保护矿山职工人身安全，促进采矿业的发展，根据《中华人民共和国矿山安全法》（以下简称《矿山安全法》）和有关法律、法规的规定，结合本省实际情况，制定本办法。
并列立法目的与制定依据
-/
def check_6ecc53321c72_1 : Rule :=
  ⟨"保障矿山生产安全", "防止矿山事故", ["保护矿山职工人身安全", "促进采矿业的发展"], (some "根据《中华人民共和国矿山安全法》（以下简称《矿山安全法》）和有关法律、法规的规定"), (some "结合本省实际情况")⟩
theorem rule_6ecc53321c72_1 (e : Evidence) :
    review check_6ecc53321c72_1 e = .allSupported ↔ aligned check_6ecc53321c72_1 e :=
  allSupported_iff check_6ecc53321c72_1 e
example : tests check_6ecc53321c72_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《河南省实施《中华人民共和国红十字会法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612845978904d6
原文节选
第一条（节选）　为了保护人的生命和健康，发扬人道主义精神，促进和平进步事业，保障红十字会依法履行职责，根据《中华人民共和国红十字会法》，结合本省实际，制定本办法。
并列立法目的与制定依据
-/
def check_43d84fba478b_1 : Rule :=
  ⟨"保护人的生命和健康", "发扬人道主义精神", ["促进和平进步事业", "保障红十字会依法履行职责"], (some "根据《中华人民共和国红十字会法》"), (some "结合本省实际")⟩
theorem rule_43d84fba478b_1 (e : Evidence) :
    review check_43d84fba478b_1 e = .allSupported ↔ aligned check_43d84fba478b_1 e :=
  allSupported_iff check_43d84fba478b_1 e
example : tests check_43d84fba478b_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《河南省实施《矿产资源法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161283e24b97da1
原文节选
第一条（节选）　为了发展矿业，加强矿产资源的勘查、开发、利用和保护工作，根据《中华人民共和国矿产资源法》和国家有关行政法规，结合本省实际情况，制定本办法。
并列立法目的与制定依据
-/
def check_82a48a07c49f_1 : Rule :=
  ⟨"发展矿业", "加强矿产资源的勘查、开发、利用和保护工作", [], (some "根据《中华人民共和国矿产资源法》和国家有关行政法规"), (some "结合本省实际情况")⟩
theorem rule_82a48a07c49f_1 (e : Evidence) :
    review check_82a48a07c49f_1 e = .allSupported ↔ aligned check_82a48a07c49f_1 e :=
  allSupported_iff check_82a48a07c49f_1 e
example : tests check_82a48a07c49f_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《河南省少数民族权益保障条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612839545578ce
原文节选
第一条（节选）　为保障少数民族的合法权益，维护和发展平等、团结、互助的社会主义民族关系，促进各民族的共同繁荣，根据宪法和有关法律、法规规定，结合本省实际，制定本条例。
并列立法目的与制定依据
-/
def check_07f843d22685_1 : Rule :=
  ⟨"保障少数民族的合法权益", "维护和发展平等、团结、互助的社会主义民族关系", ["促进各民族的共同繁荣"], (some "根据宪法和有关法律、法规规定"), (some "结合本省实际")⟩
theorem rule_07f843d22685_1 (e : Evidence) :
    review check_07f843d22685_1 e = .allSupported ↔ aligned check_07f843d22685_1 e :=
  allSupported_iff check_07f843d22685_1 e
example : tests check_07f843d22685_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《河南省就业促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd63e019b4e0e73e90eb0
原文节选
第一条（节选）　为了促进就业，推动经济社会发展与扩大就业相协调，实现社会和谐稳定，根据《中华人民共和国就业促进法》及有关法律、法规，结合本省实际，制定本条例。
并列立法目的与制定依据
-/
def check_c4e74e50d9c5_1 : Rule :=
  ⟨"促进就业", "推动经济社会发展与扩大就业相协调", ["实现社会和谐稳定"], (some "根据《中华人民共和国就业促进法》及有关法律、法规"), (some "结合本省实际")⟩
theorem rule_c4e74e50d9c5_1 (e : Evidence) :
    review check_c4e74e50d9c5_1 e = .allSupported ↔ aligned check_c4e74e50d9c5_1 e :=
  allSupported_iff check_c4e74e50d9c5_1 e
example : tests check_c4e74e50d9c5_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《河南省工会条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760192ace302a7004c
原文节选
第一条（节选）　为保障工会依法行使权利和履行义务，发挥工会在推进中国式现代化建设事业中的作用，根据《中华人民共和国工会法》和有关法律、行政法规，结合本省实际，制定本条例。
并列立法目的与制定依据
-/
def check_7ed7c9915be5_1 : Rule :=
  ⟨"保障工会依法行使权利和履行义务", "发挥工会在推进中国式现代化建设事业中的作用", [], (some "根据《中华人民共和国工会法》和有关法律、行政法规"), (some "结合本省实际")⟩
theorem rule_7ed7c9915be5_1 (e : Evidence) :
    review check_7ed7c9915be5_1 e = .allSupported ↔ aligned check_7ed7c9915be5_1 e :=
  allSupported_iff check_7ed7c9915be5_1 e
example : tests check_7ed7c9915be5_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《河南省广播电视管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612834f46674ff
原文节选
第一条（节选）　为加强广播电视管理，发展和繁荣广播电视事业，促进社会主义物质文明和精神文明建设，根据国家有关法律、法规，结合本省实际，制定本条例。
并列立法目的与制定依据
-/
def check_ea0cb3dc4372_1 : Rule :=
  ⟨"加强广播电视管理", "发展和繁荣广播电视事业", ["促进社会主义物质文明和精神文明建设"], (some "根据国家有关法律、法规"), (some "结合本省实际")⟩
theorem rule_ea0cb3dc4372_1 (e : Evidence) :
    review check_ea0cb3dc4372_1 e = .allSupported ↔ aligned check_ea0cb3dc4372_1 e :=
  allSupported_iff check_ea0cb3dc4372_1 e
example : tests check_ea0cb3dc4372_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《河南省建筑市场管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819b5e2525019b67e5c3b0247c
原文节选
第一条（节选）　为了加强建筑市场监督管理，规范建筑市场秩序，保障建筑市场主体的合法权益，保证建筑工程的质量和安全，促进建筑业高质量发展，根据《中华人民共和国建筑法》、国务院《建设工程质量管理条例》等有关法律、行政法规，结合本省实际，制定本条例。
并列立法目的与制定依据
-/
def check_7e283fb819b8_1 : Rule :=
  ⟨"加强建筑市场监督管理", "规范建筑市场秩序", ["保障建筑市场主体的合法权益", "保证建筑工程的质量和安全", "促进建筑业高质量发展"], (some "根据《中华人民共和国建筑法》、国务院《建设工程质量管理条例》等有关法律、行政法规"), (some "结合本省实际")⟩
theorem rule_7e283fb819b8_1 (e : Evidence) :
    review check_7e283fb819b8_1 e = .allSupported ↔ aligned check_7e283fb819b8_1 e :=
  allSupported_iff check_7e283fb819b8_1 e
example : tests check_7e283fb819b8_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《河南省建设工程质量管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161283924d5789d
原文节选
第一条（节选）　为了加强对建设工程质量的监督管理，保证建设工程质量，维护建设工程各方及用户的合法权益，根据国家有关法律、法规，结合本省实际，制定本条例。
并列立法目的与制定依据
-/
def check_904001405ac8_1 : Rule :=
  ⟨"加强对建设工程质量的监督管理", "保证建设工程质量", ["维护建设工程各方及用户的合法权益"], (some "根据国家有关法律、法规"), (some "结合本省实际")⟩
theorem rule_904001405ac8_1 (e : Evidence) :
    review check_904001405ac8_1 e = .allSupported ↔ aligned check_904001405ac8_1 e :=
  allSupported_iff check_904001405ac8_1 e
example : tests check_904001405ac8_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《河南省开发区高质量发展促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24df58018ca50562ea51d0
原文节选
第一条（节选）　为了促进开发区高质量发展和改革创新，发挥开发区经济建设主阵地、主战场、主引擎作用，加快现代化河南建设，根据有关法律、行政法规的规定，结合本省实际，制定本条例。
并列立法目的与制定依据
-/
def check_1674a4dea68b_1 : Rule :=
  ⟨"促进开发区高质量发展和改革创新", "发挥开发区经济建设主阵地、主战场、主引擎作用", ["加快现代化河南建设"], (some "根据有关法律、行政法规的规定"), (some "结合本省实际")⟩
theorem rule_1674a4dea68b_1 (e : Evidence) :
    review check_1674a4dea68b_1 e = .allSupported ↔ aligned check_1674a4dea68b_1 e :=
  allSupported_iff check_1674a4dea68b_1 e
example : tests check_1674a4dea68b_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《河南省志愿服务条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb681ce128016870396b2015db
原文节选
第一条（节选）　为了弘扬奉献、友爱、互助、进步的志愿服务精神，培育和践行社会主义核心价值观，保障志愿者、志愿服务组织和志愿服务对象的合法权益，鼓励和规范志愿服务，推进志愿服务制度化，根据有关法律和国务院《志愿服务条例》等行政法规，结合本省实际，制定本条例。
并列立法目的与制定依据
-/
def check_e57ef731a3a7_1 : Rule :=
  ⟨"弘扬奉献、友爱、互助、进步的志愿服务精神", "培育和践行社会主义核心价值观", ["保障志愿者、志愿服务组织和志愿服务对象的合法权益", "鼓励和规范志愿服务", "推进志愿服务制度化"], (some "根据有关法律和国务院《志愿服务条例》等行政法规"), (some "结合本省实际")⟩
theorem rule_e57ef731a3a7_1 (e : Evidence) :
    review check_e57ef731a3a7_1 e = .allSupported ↔ aligned check_e57ef731a3a7_1 e :=
  allSupported_iff check_e57ef731a3a7_1 e
example : tests check_e57ef731a3a7_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《河南省技术市场条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161283e592d7dd4
原文节选
第一条（节选）　为了发展和繁荣技术市场，加强技术市场管理，保护技术贸易当事人的合法权益，促进科学技术为社会主义现代化建设服务，根据《中华人民共和国科学技术进步法》，结合本省实际情况，制定本条例。
并列立法目的与制定依据
-/
def check_d08c58887238_1 : Rule :=
  ⟨"发展和繁荣技术市场", "加强技术市场管理", ["保护技术贸易当事人的合法权益", "促进科学技术为社会主义现代化建设服务"], (some "根据《中华人民共和国科学技术进步法》"), (some "结合本省实际情况")⟩
theorem rule_d08c58887238_1 (e : Evidence) :
    review check_d08c58887238_1 e = .allSupported ↔ aligned check_d08c58887238_1 e :=
  allSupported_iff check_d08c58887238_1 e
example : tests check_d08c58887238_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《河南省教育督导条例》
https://flk.npc.gov.cn/detail?id=ff8081817dfa1225017e0019e93f19fa
原文节选
第一条（节选）　为了保证教育法律、法规、党和国家教育方针、政策的贯彻执行，实施素质教育，提高教育质量，促进教育公平，推动教育事业科学发展，根据《中华人民共和国教育法》和国务院《教育督导条例》等法律、行政法规，结合本省实际，制定本条例。
并列立法目的与制定依据
-/
def check_7fe741706a5f_1 : Rule :=
  ⟨"保证教育法律、法规、党和国家教育方针、政策的贯彻执行", "实施素质教育", ["提高教育质量", "促进教育公平", "推动教育事业科学发展"], (some "根据《中华人民共和国教育法》和国务院《教育督导条例》等法律、行政法规"), (some "结合本省实际")⟩
theorem rule_7fe741706a5f_1 (e : Evidence) :
    review check_7fe741706a5f_1 e = .allSupported ↔ aligned check_7fe741706a5f_1 e :=
  allSupported_iff check_7fe741706a5f_1 e
example : tests check_7fe741706a5f_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《河南省数字经济促进条例》
https://flk.npc.gov.cn/detail?id=ff8081817e9b1ec8017ed3a72f9f4ebd
原文节选
第一条（节选）　为了促进数字经济发展，全面建设数字经济强省，推动经济社会高质量发展，根据有关法律、行政法规，结合本省实际，制定本条例。
并列立法目的与制定依据
-/
def check_377cd21f679c_1 : Rule :=
  ⟨"促进数字经济发展", "全面建设数字经济强省", ["推动经济社会高质量发展"], (some "根据有关法律、行政法规"), (some "结合本省实际")⟩
theorem rule_377cd21f679c_1 (e : Evidence) :
    review check_377cd21f679c_1 e = .allSupported ↔ aligned check_377cd21f679c_1 e :=
  allSupported_iff check_377cd21f679c_1 e
example : tests check_377cd21f679c_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《河南省文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a040e324537f74
原文节选
第一条（节选）　为了培育和践行社会主义核心价值观，引导和推动公民树立文明观念，促进文明行为养成，提升社会文明程度，根据有关法律、行政法规，结合本省实际，制定本条例。
并列立法目的与制定依据
-/
def check_ac54bbdeaf28_1 : Rule :=
  ⟨"培育和践行社会主义核心价值观", "引导和推动公民树立文明观念", ["促进文明行为养成", "提升社会文明程度"], (some "根据有关法律、行政法规"), (some "结合本省实际")⟩
theorem rule_ac54bbdeaf28_1 (e : Evidence) :
    review check_ac54bbdeaf28_1 e = .allSupported ↔ aligned check_ac54bbdeaf28_1 e :=
  allSupported_iff check_ac54bbdeaf28_1 e
example : tests check_ac54bbdeaf28_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《河南省旅游条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c1016fcc3d289d1e05
原文节选
第一条（节选）　为了保障旅游者、旅游经营者和旅游从业人员的合法权益，规范旅游市场秩序，保护和合理利用旅游资源，促进旅游业高质量发展，根据《中华人民共和国旅游法》及有关法律、行政法规，结合本省实际，制定本条例。
并列立法目的与制定依据
-/
def check_3a12a0ee0679_1 : Rule :=
  ⟨"保障旅游者、旅游经营者和旅游从业人员的合法权益", "规范旅游市场秩序", ["保护和合理利用旅游资源", "促进旅游业高质量发展"], (some "根据《中华人民共和国旅游法》及有关法律、行政法规"), (some "结合本省实际")⟩
theorem rule_3a12a0ee0679_1 (e : Evidence) :
    review check_3a12a0ee0679_1 e = .allSupported ↔ aligned check_3a12a0ee0679_1 e :=
  allSupported_iff check_3a12a0ee0679_1 e
example : tests check_3a12a0ee0679_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《河南省机关运行保障条例》
https://flk.npc.gov.cn/detail?id=ff808181857bbb7601859464a6bd2a66
原文节选
第一条（节选）　为了规范机关运行保障工作，节约机关运行成本，促进机关高效有序运行，根据国务院《机关事务管理条例》等有关法律、行政法规，结合本省实际，制定本条例。
并列立法目的与制定依据
-/
def check_adac27b83a11_1 : Rule :=
  ⟨"规范机关运行保障工作", "节约机关运行成本", ["促进机关高效有序运行"], (some "根据国务院《机关事务管理条例》等有关法律、行政法规"), (some "结合本省实际")⟩
theorem rule_adac27b83a11_1 (e : Evidence) :
    review check_adac27b83a11_1 e = .allSupported ↔ aligned check_adac27b83a11_1 e :=
  allSupported_iff check_adac27b83a11_1 e
example : tests check_adac27b83a11_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《河南省标准化条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24e05b018ca4fd7b617fb3
原文节选
第一条（节选）　为了加强标准化工作，提升产品和服务质量，促进科学技术进步和创新，保障人身健康和生命财产安全，维护国家安全、生态环境安全，加快标准河南建设，推动高质量发展，根据《中华人民共和国标准化法》和有关法律、行政法规，结合本省实际，制定本条例。
并列立法目的与制定依据
-/
def check_e1751eec006a_1 : Rule :=
  ⟨"加强标准化工作", "提升产品和服务质量", ["促进科学技术进步和创新", "保障人身健康和生命财产安全", "维护国家安全、生态环境安全", "加快标准河南建设", "推动高质量发展"], (some "根据《中华人民共和国标准化法》和有关法律、行政法规"), (some "结合本省实际")⟩
theorem rule_e1751eec006a_1 (e : Evidence) :
    review check_e1751eec006a_1 e = .allSupported ↔ aligned check_e1751eec006a_1 e :=
  allSupported_iff check_e1751eec006a_1 e
example : tests check_e1751eec006a_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《河南省森林防火条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a040ddb21b7edc
原文节选
第一条（节选）　为了有效预防和扑救森林火灾，保障人民生命财产安全，保护森林资源，维护生态安全，根据《中华人民共和国生态环境法典》、《中华人民共和国森林法》、国务院《森林草原防灭火条例》等有关法律、行政法规，结合本省实际，制定本条例。
并列立法目的与制定依据
-/
def check_af5eaa2da33e_1 : Rule :=
  ⟨"有效预防和扑救森林火灾", "保障人民生命财产安全", ["保护森林资源", "维护生态安全"], (some "根据《中华人民共和国生态环境法典》、《中华人民共和国森林法》、国务院《森林草原防灭火条例》等有关法律、行政法规"), (some "结合本省实际")⟩
theorem rule_af5eaa2da33e_1 (e : Evidence) :
    review check_af5eaa2da33e_1 e = .allSupported ↔ aligned check_af5eaa2da33e_1 e :=
  allSupported_iff check_af5eaa2da33e_1 e
example : tests check_af5eaa2da33e_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《河南省殡葬管理办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161283e289c7da5
原文节选
第一条（节选）　为加强殡葬管理，推进殡葬改革，保护土地资源和环境，促进社会主义精神文明建设，根据国家有关规定，结合我省实际情况，制定本办法。
并列立法目的与制定依据
-/
def check_64bafba1d763_1 : Rule :=
  ⟨"加强殡葬管理", "推进殡葬改革", ["保护土地资源和环境", "促进社会主义精神文明建设"], (some "根据国家有关规定"), (some "结合我省实际情况")⟩
theorem rule_64bafba1d763_1 (e : Evidence) :
    review check_64bafba1d763_1 e = .allSupported ↔ aligned check_64bafba1d763_1 e :=
  allSupported_iff check_64bafba1d763_1 e
example : tests check_64bafba1d763_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《河南省母婴保健条例》
https://flk.npc.gov.cn/detail?id=ff808181971b86bf01975dd98e366cc3
原文节选
第一条（节选）　为了保障母亲和婴儿健康，提高出生人口素质，根据《中华人民共和国母婴保健法》，结合本省实际，制定本条例。
并列立法目的与制定依据
-/
def check_e2026acef7d8_1 : Rule :=
  ⟨"保障母亲和婴儿健康", "提高出生人口素质", [], (some "根据《中华人民共和国母婴保健法》"), (some "结合本省实际")⟩
theorem rule_e2026acef7d8_1 (e : Evidence) :
    review check_e2026acef7d8_1 e = .allSupported ↔ aligned check_e2026acef7d8_1 e :=
  allSupported_iff check_e2026acef7d8_1 e
example : tests check_e2026acef7d8_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《河南省民用运输机场管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a040e2d4347f6f
原文节选
第一条（节选）　为加强民用运输机场管理，保障民用运输机场安全和有序运营，维护民用航空活动当事人合法权益，促进民用航空事业发展，根据《中华人民共和国民用航空法》、国务院《民用机场管理条例》以及其他有关法律、法规，结合本省实际，制定本条例。
并列立法目的与制定依据
-/
def check_4f52c375c26f_1 : Rule :=
  ⟨"加强民用运输机场管理", "保障民用运输机场安全和有序运营", ["维护民用航空活动当事人合法权益", "促进民用航空事业发展"], (some "根据《中华人民共和国民用航空法》、国务院《民用机场管理条例》以及其他有关法律、法规"), (some "结合本省实际")⟩
theorem rule_4f52c375c26f_1 (e : Evidence) :
    review check_4f52c375c26f_1 e = .allSupported ↔ aligned check_4f52c375c26f_1 e :=
  allSupported_iff check_4f52c375c26f_1 e
example : tests check_4f52c375c26f_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《河南省气候资源保护与开发利用条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96214c5010164d43074736f9e
原文节选
第一条（节选）　为了规范气候资源的保护与开发利用，应对气候变化，加强生态文明建设，促进经济社会绿色可持续发展，根据《中华人民共和国气象法》《气象灾害防御条例》等有关法律、行政法规，结合本省实际，制定本条例。
并列立法目的与制定依据
-/
def check_aa763e748043_1 : Rule :=
  ⟨"规范气候资源的保护与开发利用", "应对气候变化", ["加强生态文明建设", "促进经济社会绿色可持续发展"], (some "根据《中华人民共和国气象法》《气象灾害防御条例》等有关法律、行政法规"), (some "结合本省实际")⟩
theorem rule_aa763e748043_1 (e : Evidence) :
    review check_aa763e748043_1 e = .allSupported ↔ aligned check_aa763e748043_1 e :=
  allSupported_iff check_aa763e748043_1 e
example : tests check_aa763e748043_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《河南省气象信息服务条例》
https://flk.npc.gov.cn/detail?id=ff80818182ee363f0182ee99448100c8
原文节选
第一条（节选）　为了规范气象信息服务活动，发挥气象防灾减灾第一道防线作用，推动气象事业高质量发展，保障生命安全、生产发展、生活富裕、生态良好，根据《中华人民共和国气象法》《气象灾害防御条例》等有关法律、行政法规规定，结合本省实际，制定本条例。
并列立法目的与制定依据
-/
def check_f6cfb5b52b2d_1 : Rule :=
  ⟨"规范气象信息服务活动", "发挥气象防灾减灾第一道防线作用", ["推动气象事业高质量发展", "保障生命安全、生产发展、生活富裕、生态良好"], (some "根据《中华人民共和国气象法》《气象灾害防御条例》等有关法律、行政法规规定"), (some "结合本省实际")⟩
theorem rule_f6cfb5b52b2d_1 (e : Evidence) :
    review check_f6cfb5b52b2d_1 e = .allSupported ↔ aligned check_f6cfb5b52b2d_1 e :=
  allSupported_iff check_f6cfb5b52b2d_1 e
example : tests check_f6cfb5b52b2d_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《河南省水污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a040dc2f6e7ea8
原文节选
第一条（节选）　为了保护和改善环境，防治水污染，保护水生态，保障饮用水安全，维护公众健康，推进生态文明建设，促进经济社会绿色可持续发展，根据《中华人民共和国生态环境法典》和有关法律、行政法规规定，结合本省实际，制定本条例。
并列立法目的与制定依据
-/
def check_59572cad7cb7_1 : Rule :=
  ⟨"保护和改善环境", "防治水污染", ["保护水生态", "保障饮用水安全", "维护公众健康", "推进生态文明建设", "促进经济社会绿色可持续发展"], (some "根据《中华人民共和国生态环境法典》和有关法律、行政法规规定"), (some "结合本省实际")⟩
theorem rule_59572cad7cb7_1 (e : Evidence) :
    review check_59572cad7cb7_1 e = .allSupported ↔ aligned check_59572cad7cb7_1 e :=
  allSupported_iff check_59572cad7cb7_1 e
example : tests check_59572cad7cb7_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《河南省法律援助条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72aa40199e733a3df0077
原文节选
第一条（节选）　为了规范和促进法律援助工作，保障公民和有关当事人的合法权益，保障法律正确实施，维护社会公平正义，根据《中华人民共和国法律援助法》和有关法律、行政法规，结合本省实际，制定本条例。
并列立法目的与制定依据
-/
def check_72ee10df47e5_1 : Rule :=
  ⟨"规范和促进法律援助工作", "保障公民和有关当事人的合法权益", ["保障法律正确实施", "维护社会公平正义"], (some "根据《中华人民共和国法律援助法》和有关法律、行政法规"), (some "结合本省实际")⟩
theorem rule_72ee10df47e5_1 (e : Evidence) :
    review check_72ee10df47e5_1 e = .allSupported ↔ aligned check_72ee10df47e5_1 e :=
  allSupported_iff check_72ee10df47e5_1 e
example : tests check_72ee10df47e5_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《河南省测绘条例》
https://flk.npc.gov.cn/detail?id=ff8081819951068f0199516af1670720
原文节选
第一条（节选）　为了加强测绘工作，促进地理信息产业发展，推动测绘事业转型升级，满足人民群众对美好生活的需要，保障测绘事业为经济社会高质量发展和高水平安全服务，根据《中华人民共和国测绘法》、《基础测绘条例》等法律、行政法规，结合本省实际，制定本条例。
并列立法目的与制定依据
-/
def check_8d56befcd458_1 : Rule :=
  ⟨"加强测绘工作", "促进地理信息产业发展", ["推动测绘事业转型升级", "满足人民群众对美好生活的需要", "保障测绘事业为经济社会高质量发展和高水平安全服务"], (some "根据《中华人民共和国测绘法》、《基础测绘条例》等法律、行政法规"), (some "结合本省实际")⟩
theorem rule_8d56befcd458_1 (e : Evidence) :
    review check_8d56befcd458_1 e = .allSupported ↔ aligned check_8d56befcd458_1 e :=
  allSupported_iff check_8d56befcd458_1 e
example : tests check_8d56befcd458_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《河南省消防条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161283e38867db6
原文节选
第一条（节选）　为了预防火灾和减少火灾危害，加强应急救援工作，保护人身、财产安全，维护公共安全，根据《中华人民共和国消防法》和有关法律、法规，结合本省实际，制定本条例。
并列立法目的与制定依据
-/
def check_c61207ddad50_1 : Rule :=
  ⟨"预防火灾和减少火灾危害", "加强应急救援工作", ["保护人身、财产安全", "维护公共安全"], (some "根据《中华人民共和国消防法》和有关法律、法规"), (some "结合本省实际")⟩
theorem rule_c61207ddad50_1 (e : Evidence) :
    review check_c61207ddad50_1 e = .allSupported ↔ aligned check_c61207ddad50_1 e :=
  allSupported_iff check_c61207ddad50_1 e
example : tests check_c61207ddad50_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《河南省涉案财物管理条例》
https://flk.npc.gov.cn/detail?id=ff80818198a7eafa0198ef848ba456f2
原文节选
第一条（节选）　为了加强涉案财物管理，保障监察、司法、行政执法活动的正常进行，保护自然人、法人和非法人组织的合法权益，维护国家利益和社会公共利益，根据有关法律、行政法规，结合本省实际，制定本条例。
并列立法目的与制定依据
-/
def check_7a7a9e3bc31f_1 : Rule :=
  ⟨"加强涉案财物管理", "保障监察、司法、行政执法活动的正常进行", ["保护自然人、法人和非法人组织的合法权益", "维护国家利益和社会公共利益"], (some "根据有关法律、行政法规"), (some "结合本省实际")⟩
theorem rule_7a7a9e3bc31f_1 (e : Evidence) :
    review check_7a7a9e3bc31f_1 e = .allSupported ↔ aligned check_7a7a9e3bc31f_1 e :=
  allSupported_iff check_7a7a9e3bc31f_1 e
example : tests check_7a7a9e3bc31f_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《河南省湿地保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a040de5e004692
原文节选
第一条（节选）　为加强湿地保护，维护湿地生态功能，改善生态环境，促进经济社会可持续发展，根据《中华人民共和国生态环境法典》、《中华人民共和国湿地保护法》等有关法律、行政法规，结合本省实际，制定本条例。
并列立法目的与制定依据
-/
def check_759913f3cad4_1 : Rule :=
  ⟨"加强湿地保护", "维护湿地生态功能", ["改善生态环境", "促进经济社会可持续发展"], (some "根据《中华人民共和国生态环境法典》、《中华人民共和国湿地保护法》等有关法律、行政法规"), (some "结合本省实际")⟩
theorem rule_759913f3cad4_1 (e : Evidence) :
    review check_759913f3cad4_1 e = .allSupported ↔ aligned check_759913f3cad4_1 e :=
  allSupported_iff check_759913f3cad4_1 e
example : tests check_759913f3cad4_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《河南省烟草专卖管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819b5e1d61019b67e8821b2408
原文节选
第一条（节选）　为了加强烟草专卖管理，提高烟草制品质量，维护消费者利益，保证国家和地方财政收入，根据《中华人民共和国烟草专卖法》、《中华人民共和国烟草专卖法实施条例》等法律、行政法规，结合本省实际，制定本条例。
并列立法目的与制定依据
-/
def check_c80d7d012819_1 : Rule :=
  ⟨"加强烟草专卖管理", "提高烟草制品质量", ["维护消费者利益", "保证国家和地方财政收入"], (some "根据《中华人民共和国烟草专卖法》、《中华人民共和国烟草专卖法实施条例》等法律、行政法规"), (some "结合本省实际")⟩
theorem rule_c80d7d012819_1 (e : Evidence) :
    review check_c80d7d012819_1 e = .allSupported ↔ aligned check_c80d7d012819_1 e :=
  allSupported_iff check_c80d7d012819_1 e
example : tests check_c80d7d012819_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《河南省煤炭条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612847c7a406d9
原文节选
第一条（节选）　为了合理开发利用和保护煤炭资源，规范煤炭生产、经营和管理活动，促进和保障煤炭行业的健康发展，根据《中华人民共和国煤炭法》和其他有关法律、行政法规的规定，结合本省实际，制定本条例。
并列立法目的与制定依据
-/
def check_8ea8d7d183af_1 : Rule :=
  ⟨"合理开发利用和保护煤炭资源", "规范煤炭生产、经营和管理活动", ["促进和保障煤炭行业的健康发展"], (some "根据《中华人民共和国煤炭法》和其他有关法律、行政法规的规定"), (some "结合本省实际")⟩
theorem rule_8ea8d7d183af_1 (e : Evidence) :
    review check_8ea8d7d183af_1 e = .allSupported ↔ aligned check_8ea8d7d183af_1 e :=
  allSupported_iff check_8ea8d7d183af_1 e
example : tests check_8ea8d7d183af_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《河南省燃气管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760194024608a42082
原文节选
第一条（节选）　为了加强燃气管理，保障燃气供应，规范燃气经营使用，防止和减少燃气安全事故，保障公民生命、财产安全和公共安全，维护燃气用户和经营者的合法权益，促进燃气事业高质量发展，根据《中华人民共和国安全生产法》和国务院《城镇燃气管理条例》等法律、行政法规，结合本省实际，制定本条例。
并列立法目的与制定依据
-/
def check_1132a22bf4fd_1 : Rule :=
  ⟨"加强燃气管理", "保障燃气供应", ["规范燃气经营使用", "防止和减少燃气安全事故", "保障公民生命、财产安全和公共安全", "维护燃气用户和经营者的合法权益", "促进燃气事业高质量发展"], (some "根据《中华人民共和国安全生产法》和国务院《城镇燃气管理条例》等法律、行政法规"), (some "结合本省实际")⟩
theorem rule_1132a22bf4fd_1 (e : Evidence) :
    review check_1132a22bf4fd_1 e = .allSupported ↔ aligned check_1132a22bf4fd_1 e :=
  allSupported_iff check_1132a22bf4fd_1 e
example : tests check_1132a22bf4fd_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《河南省物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817b2f490f017b3356cd8c0612
原文节选
第一条（节选）　为了规范物业管理活动，维护业主、物业服务企业以及物业管理各方的合法权益，营造良好的生活和工作环境，构建共建共治共享的社会治理格局，促进社会和谐稳定，根据《中华人民共和国民法典》、国务院《物业管理条例》等法律、法规，结合本省实际，制定本条例。
并列立法目的与制定依据
-/
def check_f97e84ca3def_1 : Rule :=
  ⟨"规范物业管理活动", "维护业主、物业服务企业以及物业管理各方的合法权益", ["营造良好的生活和工作环境", "构建共建共治共享的社会治理格局", "促进社会和谐稳定"], (some "根据《中华人民共和国民法典》、国务院《物业管理条例》等法律、法规"), (some "结合本省实际")⟩
theorem rule_f97e84ca3def_1 (e : Evidence) :
    review check_f97e84ca3def_1 e = .allSupported ↔ aligned check_f97e84ca3def_1 e :=
  allSupported_iff check_f97e84ca3def_1 e
example : tests check_f97e84ca3def_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《河南省盐业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818e750883018f03c5ad8c1ec5
原文节选
第一条（节选）　为了加强盐业管理，合理开发盐资源，促进盐业生产的发展，保证食盐专营和消除碘缺乏危害，保护公民身体健康，根据国家有关法律、法规，结合本省实际，制定本条例。
并列立法目的与制定依据
-/
def check_8dffd0848354_1 : Rule :=
  ⟨"加强盐业管理", "合理开发盐资源", ["促进盐业生产的发展", "保证食盐专营和消除碘缺乏危害", "保护公民身体健康"], (some "根据国家有关法律、法规"), (some "结合本省实际")⟩
theorem rule_8dffd0848354_1 (e : Evidence) :
    review check_8dffd0848354_1 e = .allSupported ↔ aligned check_8dffd0848354_1 e :=
  allSupported_iff check_8dffd0848354_1 e
example : tests check_8dffd0848354_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《河南省矛盾纠纷多元预防化解条例》
https://flk.npc.gov.cn/detail?id=ff8081817fd986250180506950253cae
原文节选
第一条（节选）　为了促进和规范矛盾纠纷多元预防化解工作，依法保障人民群众合法权益，维护社会和谐稳定，推进社会治理体系和治理能力现代化，根据有关法律、行政法规，结合本省实际，制定本条例。
并列立法目的与制定依据
-/
def check_2b4ffb3c0643_1 : Rule :=
  ⟨"促进和规范矛盾纠纷多元预防化解工作", "依法保障人民群众合法权益", ["维护社会和谐稳定", "推进社会治理体系和治理能力现代化"], (some "根据有关法律、行政法规"), (some "结合本省实际")⟩
theorem rule_2b4ffb3c0643_1 (e : Evidence) :
    review check_2b4ffb3c0643_1 e = .allSupported ↔ aligned check_2b4ffb3c0643_1 e :=
  allSupported_iff check_2b4ffb3c0643_1 e
example : tests check_2b4ffb3c0643_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《河南省社会信用条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f880178c89826c17b46
原文节选
第一条（节选）　为了增强社会诚信意识，保障信用主体的合法权益，推进社会信用体系建设，加强社会信用监管，营造良好的营商环境，提高社会信用水平，根据有关法律、行政法规，结合本省实际，制定本条例。
并列立法目的与制定依据
-/
def check_d26d6050f7b1_1 : Rule :=
  ⟨"增强社会诚信意识", "保障信用主体的合法权益", ["推进社会信用体系建设", "加强社会信用监管", "营造良好的营商环境", "提高社会信用水平"], (some "根据有关法律、行政法规"), (some "结合本省实际")⟩
theorem rule_d26d6050f7b1_1 (e : Evidence) :
    review check_d26d6050f7b1_1 e = .allSupported ↔ aligned check_d26d6050f7b1_1 e :=
  allSupported_iff check_d26d6050f7b1_1 e
example : tests check_d26d6050f7b1_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《河南省社会科学普及条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127ec1dac2bd2
原文节选
第一条（节选）　为了加强社会科学普及工作，提高公民社会科学文化素质，促进人与社会的全面发展，根据宪法及有关法律、法规，结合本省实际，制定本条例。
并列立法目的与制定依据
-/
def check_6dc7fcfb8e83_1 : Rule :=
  ⟨"加强社会科学普及工作", "提高公民社会科学文化素质", ["促进人与社会的全面发展"], (some "根据宪法及有关法律、法规"), (some "结合本省实际")⟩
theorem rule_6dc7fcfb8e83_1 (e : Evidence) :
    review check_6dc7fcfb8e83_1 e = .allSupported ↔ aligned check_6dc7fcfb8e83_1 e :=
  allSupported_iff check_6dc7fcfb8e83_1 e
example : tests check_6dc7fcfb8e83_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《河南省禁止和限制不可降解一次性塑料制品规定》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a040e0e7157f18
原文节选
第一条（节选）　为了防治不可降解一次性塑料制品污染，保护和改善生态环境，保障公众健康和生态环境权益，促进经济社会高质量发展，根据《中华人民共和国生态环境法典》等有关法律、行政法规，结合本省实际，制定本规定。
并列立法目的与制定依据
-/
def check_ac3f254e8c13_1 : Rule :=
  ⟨"防治不可降解一次性塑料制品污染", "保护和改善生态环境", ["保障公众健康和生态环境权益", "促进经济社会高质量发展"], (some "根据《中华人民共和国生态环境法典》等有关法律、行政法规"), (some "结合本省实际")⟩
theorem rule_ac3f254e8c13_1 (e : Evidence) :
    review check_ac3f254e8c13_1 e = .allSupported ↔ aligned check_ac3f254e8c13_1 e :=
  allSupported_iff check_ac3f254e8c13_1 e
example : tests check_ac3f254e8c13_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《河南省科学技术协会条例》
https://flk.npc.gov.cn/detail?id=ff808181842c261c01847ad57d573753
原文节选
第一条（节选）　为了保障科学技术协会依法开展活动，发挥科学技术在建设社会主义现代化河南和国家创新高地中的作用，促进科学技术进步和经济社会高质量发展，根据《中华人民共和国科学技术进步法》《中华人民共和国科学技术普及法》等法律、行政法规，结合本省实际，制定本条例。
并列立法目的与制定依据
-/
def check_4fce27b38f0f_1 : Rule :=
  ⟨"保障科学技术协会依法开展活动", "发挥科学技术在建设社会主义现代化河南和国家创新高地中的作用", ["促进科学技术进步和经济社会高质量发展"], (some "根据《中华人民共和国科学技术进步法》《中华人民共和国科学技术普及法》等法律、行政法规"), (some "结合本省实际")⟩
theorem rule_4fce27b38f0f_1 (e : Evidence) :
    review check_4fce27b38f0f_1 e = .allSupported ↔ aligned check_4fce27b38f0f_1 e :=
  allSupported_iff check_4fce27b38f0f_1 e
example : tests check_4fce27b38f0f_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《河南省科学技术普及条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d1afbc1149
原文节选
第一条（节选）　为了实施科教兴豫战略和可持续发展战略，加强科学技术普及工作，提高公民的科学文化素质，推动经济发展和社会进步，根据《中华人民共和国科学技术普及法》和有关法律、法规，结合本省实际，制定本条例。
并列立法目的与制定依据
-/
def check_0f80bf35f19a_1 : Rule :=
  ⟨"实施科教兴豫战略和可持续发展战略", "加强科学技术普及工作", ["提高公民的科学文化素质", "推动经济发展和社会进步"], (some "根据《中华人民共和国科学技术普及法》和有关法律、法规"), (some "结合本省实际")⟩
theorem rule_0f80bf35f19a_1 (e : Evidence) :
    review check_0f80bf35f19a_1 e = .allSupported ↔ aligned check_0f80bf35f19a_1 e :=
  allSupported_iff check_0f80bf35f19a_1 e
example : tests check_0f80bf35f19a_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《河南省科学技术进步条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161284d66f20c27
原文节选
第一条（节选）　为了促进科学技术进步，发挥科学技术第一生产力的作用，推动科学技术为经济建设和社会发展服务，根据《中华人民共和国科学技术进步法》和国家有关规定，结合本省实际，制定本条例。
并列立法目的与制定依据
-/
def check_5f8c0b41b568_1 : Rule :=
  ⟨"促进科学技术进步", "发挥科学技术第一生产力的作用", ["推动科学技术为经济建设和社会发展服务"], (some "根据《中华人民共和国科学技术进步法》和国家有关规定"), (some "结合本省实际")⟩
theorem rule_5f8c0b41b568_1 (e : Evidence) :
    review check_5f8c0b41b568_1 e = .allSupported ↔ aligned check_5f8c0b41b568_1 e :=
  allSupported_iff check_5f8c0b41b568_1 e
example : tests check_5f8c0b41b568_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《河南省科学院发展促进条例》
https://flk.npc.gov.cn/detail?id=ff80818182ee3a4d0182eea8229f010b
原文节选
第一条（节选）　为了促进河南省科学院创新发展，发挥科学技术第一生产力、创新第一动力、人才第一资源的作用，实施创新驱动、科教兴省、人才强省战略，建设国家创新高地，推动经济社会高质量发展，根据有关法律、行政法规，结合本省实际，制定本条例。
并列立法目的与制定依据
-/
def check_beedab703199_1 : Rule :=
  ⟨"促进河南省科学院创新发展", "发挥科学技术第一生产力、创新第一动力、人才第一资源的作用", ["实施创新驱动、科教兴省、人才强省战略", "建设国家创新高地", "推动经济社会高质量发展"], (some "根据有关法律、行政法规"), (some "结合本省实际")⟩
theorem rule_beedab703199_1 (e : Evidence) :
    review check_beedab703199_1 e = .allSupported ↔ aligned check_beedab703199_1 e :=
  allSupported_iff check_beedab703199_1 e
example : tests check_beedab703199_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《河南省粮食安全保障条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72d6e019a049ca7a77274
原文节选
第一条（节选）　为了保障粮食有效供给，提高防范和抵御粮食安全风险能力，促进粮食产业高质量发展，建设农业强省，确保国家粮食安全，维护经济社会稳定和国家安全，根据《中华人民共和国粮食安全保障法》、国务院《粮食流通管理条例》等法律、行政法规，结合本省实际，制定本条例。
并列立法目的与制定依据
-/
def check_0ff8642d12ef_1 : Rule :=
  ⟨"保障粮食有效供给", "提高防范和抵御粮食安全风险能力", ["促进粮食产业高质量发展", "建设农业强省", "确保国家粮食安全", "维护经济社会稳定和国家安全"], (some "根据《中华人民共和国粮食安全保障法》、国务院《粮食流通管理条例》等法律、行政法规"), (some "结合本省实际")⟩
theorem rule_0ff8642d12ef_1 (e : Evidence) :
    review check_0ff8642d12ef_1 e = .allSupported ↔ aligned check_0ff8642d12ef_1 e :=
  allSupported_iff check_0ff8642d12ef_1 e
example : tests check_0ff8642d12ef_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《河南省老年人权益保障条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba65c68cf70165d0eed8020053
原文节选
第一条（节选）　为了保障老年人合法权益，发展老龄事业，弘扬中华民族敬老、养老、助老的美德，积极应对人口老龄化，根据《中华人民共和国老年人权益保障法》和有关法律、行政法规，结合本省实际，制定本条例。
并列立法目的与制定依据
-/
def check_74d5716a033c_1 : Rule :=
  ⟨"保障老年人合法权益", "发展老龄事业", ["弘扬中华民族敬老、养老、助老的美德", "积极应对人口老龄化"], (some "根据《中华人民共和国老年人权益保障法》和有关法律、行政法规"), (some "结合本省实际")⟩
theorem rule_74d5716a033c_1 (e : Evidence) :
    review check_74d5716a033c_1 e = .allSupported ↔ aligned check_74d5716a033c_1 e :=
  allSupported_iff check_74d5716a033c_1 e
example : tests check_74d5716a033c_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《河南省职业培训条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282af9de6dee
原文节选
第一条（节选）　为了规范职业培训活动，提高劳动者的职业技能和素养，促进就业创业，服务经济社会发展，根据《中华人民共和国劳动法》《中华人民共和国职业教育法》《中华人民共和国就业促进法》等法律、法规，结合本省实际，制定本条例。
并列立法目的与制定依据
-/
def check_04015588d653_1 : Rule :=
  ⟨"规范职业培训活动", "提高劳动者的职业技能和素养", ["促进就业创业", "服务经济社会发展"], (some "根据《中华人民共和国劳动法》《中华人民共和国职业教育法》《中华人民共和国就业促进法》等法律、法规"), (some "结合本省实际")⟩
theorem rule_04015588d653_1 (e : Evidence) :
    review check_04015588d653_1 e = .allSupported ↔ aligned check_04015588d653_1 e :=
  allSupported_iff check_04015588d653_1 e
example : tests check_04015588d653_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《河南省职业病防治条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161283d0a177c81
原文节选
第一条（节选）　为了防治职业病，保护劳动者身体健康，促进经济发展，根据国家有关法律、法规，结合我省实际，制定本条例。
并列立法目的与制定依据
-/
def check_4b98b7353f48_1 : Rule :=
  ⟨"防治职业病", "保护劳动者身体健康", ["促进经济发展"], (some "根据国家有关法律、法规"), (some "结合我省实际")⟩
theorem rule_4b98b7353f48_1 (e : Evidence) :
    review check_4b98b7353f48_1 e = .allSupported ↔ aligned check_4b98b7353f48_1 e :=
  allSupported_iff check_4b98b7353f48_1 e
example : tests check_4b98b7353f48_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《河南省节约用水条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd759019b4e0e39c738a0
原文节选
第一条（节选）　为了促进节约用水，科学合理利用、保护水资源，建设节水型社会，推动经济社会高质量发展，根据《中华人民共和国水法》、国务院《节约用水条例》等有关法律、行政法规，结合本省实际，制定本条例。
并列立法目的与制定依据
-/
def check_4e4c26197269_1 : Rule :=
  ⟨"促进节约用水", "科学合理利用、保护水资源", ["建设节水型社会", "推动经济社会高质量发展"], (some "根据《中华人民共和国水法》、国务院《节约用水条例》等有关法律、行政法规"), (some "结合本省实际")⟩
theorem rule_4e4c26197269_1 (e : Evidence) :
    review check_4e4c26197269_1 e = .allSupported ↔ aligned check_4e4c26197269_1 e :=
  allSupported_iff check_4e4c26197269_1 e
example : tests check_4e4c26197269_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《河南省节约能源条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282fe4cb7368
原文节选
第一条（节选）　为了推进全社会节约能源，提高能源利用效率，保护和改善生态环境，促进经济社会全面协调绿色可持续发展，根据《中华人民共和国节约能源法》和有关法律、法规的规定，结合本省实际，制定本条例。
并列立法目的与制定依据
-/
def check_2c3736ee30c7_1 : Rule :=
  ⟨"推进全社会节约能源", "提高能源利用效率", ["保护和改善生态环境", "促进经济社会全面协调绿色可持续发展"], (some "根据《中华人民共和国节约能源法》和有关法律、法规的规定"), (some "结合本省实际")⟩
theorem rule_2c3736ee30c7_1 (e : Evidence) :
    review check_2c3736ee30c7_1 e = .allSupported ↔ aligned check_2c3736ee30c7_1 e :=
  allSupported_iff check_2c3736ee30c7_1 e
example : tests check_2c3736ee30c7_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《河南省街道人大工作条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0195c741f8da3282
原文节选
第一条（节选）　为了加强和规范街道人大工作，坚持和发展全过程人民民主，推进基层民主法治建设，推动基层高效能治理，根据《中华人民共和国地方各级人民代表大会和地方各级人民政府组织法》和有关法律规定，结合本省实际，制定本条例。
并列立法目的与制定依据
-/
def check_b24ce65ddeb5_1 : Rule :=
  ⟨"加强和规范街道人大工作", "坚持和发展全过程人民民主", ["推进基层民主法治建设", "推动基层高效能治理"], (some "根据《中华人民共和国地方各级人民代表大会和地方各级人民政府组织法》和有关法律规定"), (some "结合本省实际")⟩
theorem rule_b24ce65ddeb5_1 (e : Evidence) :
    review check_b24ce65ddeb5_1 e = .allSupported ↔ aligned check_b24ce65ddeb5_1 e :=
  allSupported_iff check_b24ce65ddeb5_1 e
example : tests check_b24ce65ddeb5_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《河南省计量监督管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161283d7f717cfb
原文节选
第一条（节选）　为了加强计量监督管理，保障国家计量单位制的统一和量值的准确可靠，保护消费者和经营者的合法权益，维护社会主义市场经济秩序，根据《中华人民共和国计量法》和有关法律、法规，结合本省实际，制定本条例。
并列立法目的与制定依据
-/
def check_12406aee531a_1 : Rule :=
  ⟨"加强计量监督管理", "保障国家计量单位制的统一和量值的准确可靠", ["保护消费者和经营者的合法权益", "维护社会主义市场经济秩序"], (some "根据《中华人民共和国计量法》和有关法律、法规"), (some "结合本省实际")⟩
theorem rule_12406aee531a_1 (e : Evidence) :
    review check_12406aee531a_1 e = .allSupported ↔ aligned check_12406aee531a_1 e :=
  allSupported_iff check_12406aee531a_1 e
example : tests check_12406aee531a_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《河南省豫剧保护传承发展条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b493019ed8825e5a1d10
原文节选
第一条（节选）　为了保护传承发展豫剧，推动中原文化繁荣兴盛，弘扬中华优秀传统文化，服务社会主义精神文明建设，坚定文化自信，根据《中华人民共和国非物质文化遗产法》、《中华人民共和国公共文化服务保障法》等法律、行政法规，结合本省实际，制定本条例。
并列立法目的与制定依据
-/
def check_53b46cfad359_1 : Rule :=
  ⟨"保护传承发展豫剧", "推动中原文化繁荣兴盛", ["弘扬中华优秀传统文化", "服务社会主义精神文明建设", "坚定文化自信"], (some "根据《中华人民共和国非物质文化遗产法》、《中华人民共和国公共文化服务保障法》等法律、行政法规"), (some "结合本省实际")⟩
theorem rule_53b46cfad359_1 (e : Evidence) :
    review check_53b46cfad359_1 e = .allSupported ↔ aligned check_53b46cfad359_1 e :=
  allSupported_iff check_53b46cfad359_1 e
example : tests check_53b46cfad359_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《河南省进城务工人员权益保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd494019b4e0e529330d2
原文节选
第一条（节选）　为了保护进城务工人员（以下简称务工人员）的合法权益，促进经济发展和社会和谐，根据《中华人民共和国劳动法》、《中华人民共和国劳动合同法》以及有关法律、法规，结合本省实际，制定本条例。
并列立法目的与制定依据
-/
def check_22cf6d0080c0_1 : Rule :=
  ⟨"保护进城务工人员（以下简称务工人员）的合法权益", "促进经济发展和社会和谐", [], (some "根据《中华人民共和国劳动法》、《中华人民共和国劳动合同法》以及有关法律、法规"), (some "结合本省实际")⟩
theorem rule_22cf6d0080c0_1 (e : Evidence) :
    review check_22cf6d0080c0_1 e = .allSupported ↔ aligned check_22cf6d0080c0_1 e :=
  allSupported_iff check_22cf6d0080c0_1 e
example : tests check_22cf6d0080c0_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《河南省邮政条例》
https://flk.npc.gov.cn/detail?id=ff8081819b5e239c019b67eb1e2e25e5
原文节选
第一条（节选）　为了保障邮政普遍服务，加强对邮政市场的监督管理，维护邮政通信与信息安全，保护通信自由和通信秘密，保护用户合法权益，促进邮政业高质量发展，根据《中华人民共和国邮政法》、国务院《快递暂行条例》等法律、行政法规，结合本省实际，制定本条例。
并列立法目的与制定依据
-/
def check_4bce119aadf3_1 : Rule :=
  ⟨"保障邮政普遍服务", "加强对邮政市场的监督管理", ["维护邮政通信与信息安全", "保护通信自由和通信秘密", "保护用户合法权益", "促进邮政业高质量发展"], (some "根据《中华人民共和国邮政法》、国务院《快递暂行条例》等法律、行政法规"), (some "结合本省实际")⟩
theorem rule_4bce119aadf3_1 (e : Evidence) :
    review check_4bce119aadf3_1 e = .allSupported ↔ aligned check_4bce119aadf3_1 e :=
  allSupported_iff check_4bce119aadf3_1 e
example : tests check_4bce119aadf3_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《河南省露天矿山综合治理和生态修复条例》
https://flk.npc.gov.cn/detail?id=ff80818187c296200187c5efc4a013f4
原文节选
第一条（节选）　为了加强露天矿山综合治理和生态修复，保护和改善生态环境，推动生态文明建设，促进高质量发展，根据有关法律、行政法规，结合本省实际，制定本条例。
并列立法目的与制定依据
-/
def check_b8bf1e4c36dc_1 : Rule :=
  ⟨"加强露天矿山综合治理和生态修复", "保护和改善生态环境", ["推动生态文明建设", "促进高质量发展"], (some "根据有关法律、行政法规"), (some "结合本省实际")⟩
theorem rule_b8bf1e4c36dc_1 (e : Evidence) :
    review check_b8bf1e4c36dc_1 e = .allSupported ↔ aligned check_b8bf1e4c36dc_1 e :=
  allSupported_iff check_b8bf1e4c36dc_1 e
example : tests check_b8bf1e4c36dc_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《河南省非物质文化遗产保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127ec00542bb2
原文节选
第一条（节选）　为继承和弘扬优秀传统文化，加强非物质文化遗产保护、保存工作，根据《中华人民共和国非物质文化遗产法》和有关法律、法规，结合本省实际，制定本条例。
并列立法目的与制定依据
-/
def check_29e69fa4323d_1 : Rule :=
  ⟨"继承和弘扬优秀传统文化", "加强非物质文化遗产保护、保存工作", [], (some "根据《中华人民共和国非物质文化遗产法》和有关法律、法规"), (some "结合本省实际")⟩
theorem rule_29e69fa4323d_1 (e : Evidence) :
    review check_29e69fa4323d_1 e = .allSupported ↔ aligned check_29e69fa4323d_1 e :=
  allSupported_iff check_29e69fa4323d_1 e
example : tests check_29e69fa4323d_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《河南省革命文物保护条例》
https://flk.npc.gov.cn/detail?id=ff8081818b288414018b408344986f31
原文节选
第一条（节选）　为了加强对革命文物的保护，弘扬革命文化，传承红色基因，培育和践行社会主义核心价值观，激发实现中华民族伟大复兴中国梦的强大精神力量，根据《中华人民共和国文物保护法》《中华人民共和国文物保护法实施条例》等有关法律、行政法规，结合本省实际，制定本条例。
并列立法目的与制定依据
-/
def check_79fafb9e3bc0_1 : Rule :=
  ⟨"加强对革命文物的保护", "弘扬革命文化", ["传承红色基因", "培育和践行社会主义核心价值观", "激发实现中华民族伟大复兴中国梦的强大精神力量"], (some "根据《中华人民共和国文物保护法》《中华人民共和国文物保护法实施条例》等有关法律、行政法规"), (some "结合本省实际")⟩
theorem rule_79fafb9e3bc0_1 (e : Evidence) :
    review check_79fafb9e3bc0_1 e = .allSupported ↔ aligned check_79fafb9e3bc0_1 e :=
  allSupported_iff check_79fafb9e3bc0_1 e
example : tests check_79fafb9e3bc0_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《河南省高标准粮田保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e4d53b23dc
原文节选
第一条（节选）　为加强高标准粮田规划、建设、管理和保护工作，提高粮食综合生产能力，保障粮食安全，根据《中华人民共和国农业法》、《基本农田保护条例》等法律、法规，结合本省实际，制定本条例。
并列立法目的与制定依据
-/
def check_5a858afb2679_1 : Rule :=
  ⟨"加强高标准粮田规划、建设、管理和保护工作", "提高粮食综合生产能力", ["保障粮食安全"], (some "根据《中华人民共和国农业法》、《基本农田保护条例》等法律、法规"), (some "结合本省实际")⟩
theorem rule_5a858afb2679_1 (e : Evidence) :
    review check_5a858afb2679_1 e = .allSupported ↔ aligned check_5a858afb2679_1 e :=
  allSupported_iff check_5a858afb2679_1 e
example : tests check_5a858afb2679_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《河南省高速公路条例》
https://flk.npc.gov.cn/detail?id=ff80818187c296200187c5c8a103124d
原文节选
第一条（节选）　为了加强高速公路建设和管理，保障高速公路的质量、安全、畅通和智慧运营，促进枢纽经济建设，服务人民群众美好出行需求，实现高质量发展，根据《中华人民共和国公路法》《中华人民共和国道路交通安全法》等有关法律、行政法规，结合本省实际，制定本条例。
并列立法目的与制定依据
-/
def check_36a9e4726305_1 : Rule :=
  ⟨"加强高速公路建设和管理", "保障高速公路的质量、安全、畅通和智慧运营", ["促进枢纽经济建设", "服务人民群众美好出行需求", "实现高质量发展"], (some "根据《中华人民共和国公路法》《中华人民共和国道路交通安全法》等有关法律、行政法规"), (some "结合本省实际")⟩
theorem rule_36a9e4726305_1 (e : Evidence) :
    review check_36a9e4726305_1 e = .allSupported ↔ aligned check_36a9e4726305_1 e :=
  allSupported_iff check_36a9e4726305_1 e
example : tests check_36a9e4726305_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《河南省黄河河道管理条例》
https://flk.npc.gov.cn/detail?id=ff80818187c29b140187c5f564a614e8
原文节选
第一条（节选）　为了加强黄河河道管理与保护，保障黄河长治久安，促进黄河流域生态保护和高质量发展，根据《中华人民共和国黄河保护法》等法律、行政法规，结合本省实际，制定本条例。
并列立法目的与制定依据
-/
def check_af5bc69ebd3e_1 : Rule :=
  ⟨"加强黄河河道管理与保护", "保障黄河长治久安", ["促进黄河流域生态保护和高质量发展"], (some "根据《中华人民共和国黄河保护法》等法律、行政法规"), (some "结合本省实际")⟩
theorem rule_af5bc69ebd3e_1 (e : Evidence) :
    review check_af5bc69ebd3e_1 e = .allSupported ↔ aligned check_af5bc69ebd3e_1 e :=
  allSupported_iff check_af5bc69ebd3e_1 e
example : tests check_af5bc69ebd3e_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《漯河市居民住宅区消防安全管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819f12cba7019f446153205cb6
原文节选
第一条（节选）　为了加强居民住宅区消防安全管理，落实基层消防安全责任，预防火灾和减少火灾危害，保护人身、财产安全，维护公共安全，根据《中华人民共和国消防法》、《河南省消防条例》等法律、法规，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_0c1eaaead68c_1 : Rule :=
  ⟨"加强居民住宅区消防安全管理", "落实基层消防安全责任", ["预防火灾和减少火灾危害", "保护人身、财产安全", "维护公共安全"], (some "根据《中华人民共和国消防法》、《河南省消防条例》等法律、法规"), (some "结合本市实际")⟩
theorem rule_0c1eaaead68c_1 (e : Evidence) :
    review check_0c1eaaead68c_1 e = .allSupported ↔ aligned check_0c1eaaead68c_1 e :=
  allSupported_iff check_0c1eaaead68c_1 e
example : tests check_0c1eaaead68c_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《郑州航空港经济综合实验区条例》
https://flk.npc.gov.cn/detail?id=ff808181857bbb76018594c90d542c33
原文节选
第一条（节选）　为了促进和保障郑州航空港经济综合实验区的开发建设和开放发展，发挥其示范引领作用，根据有关法律、行政法规和国务院批准的《郑州航空港经济综合实验区发展规划》，结合本省实际，制定本条例。
并列立法目的与制定依据
-/
def check_06a9b1e47c9b_1 : Rule :=
  ⟨"促进和保障郑州航空港经济综合实验区的开发建设和开放发展", "发挥其示范引领作用", [], (some "根据有关法律、行政法规和国务院批准的《郑州航空港经济综合实验区发展规划》"), (some "结合本省实际")⟩
theorem rule_06a9b1e47c9b_1 (e : Evidence) :
    review check_06a9b1e47c9b_1 e = .allSupported ↔ aligned check_06a9b1e47c9b_1 e :=
  allSupported_iff check_06a9b1e47c9b_1 e
example : tests check_06a9b1e47c9b_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《郑洛新国家自主创新示范区条例》
https://flk.npc.gov.cn/detail?id=ff80808174bf97d20174c44a1912043c
原文节选
第一条（节选）　为了深入实施创新驱动发展战略，促进和保障郑洛新国家自主创新示范区建设，充分发挥其示范引领和辐射带动作用，推动高质量发展，根据有关法律、行政法规，结合实际，制定本条例。
并列立法目的与制定依据
-/
def check_031ee4911312_1 : Rule :=
  ⟨"深入实施创新驱动发展战略", "促进和保障郑洛新国家自主创新示范区建设", ["充分发挥其示范引领和辐射带动作用", "推动高质量发展"], (some "根据有关法律、行政法规"), (some "结合实际")⟩
theorem rule_031ee4911312_1 (e : Evidence) :
    review check_031ee4911312_1 e = .allSupported ↔ aligned check_031ee4911312_1 e :=
  allSupported_iff check_031ee4911312_1 e
example : tests check_031ee4911312_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

end LocalLaw.Supplement
